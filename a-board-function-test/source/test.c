#include "../include/test.h"

#include "core/om_cpu.h"
#include "drivers/model/device.h"
#include "drivers/peripheral/can/pal_can_dev.h"
#include "drivers/peripheral/serial/pal_serial_dev.h"
#include "osal/osal.h"
#include "osal/osal_config.h"
#include "osal/osal_time.h"

#include <stdint.h>
#include <stdio.h>
#include <string.h>

/**
 * @brief 串口设备名称定义宏
 * 
 * 用于标识测试过程中使用的串口设备，这些名称用于 device_find() 函数查找对应设备。
 * UART7 和 UART8 是两个串行通信接口，用于板间通信和数据转发。
 */
#define ABFT_UART7_NAME "uart7"
#define ABFT_UART8_NAME "uart8"

/**
 * @brief CAN2 设备名称定义宏
 * 
 * 用于标识测试过程中使用的 CAN2 设备，该设备将配置为环回模式进行自测。
 */
#define ABFT_CAN2_NAME "can2"

/**
 * @brief CAN 测试标准帧 ID
 * 
 * 定义 CAN 总线测试消息的标准标识符，用于在环回模式下发送和接收测试帧。
 * 该 ID 为 11 位标准标识符，值为 0x521。
 */
#define ABFT_CAN_TEST_STD_ID (0x521u)

/**
 * @brief CAN 发送周期（毫秒）
 * 
 * 定义 CAN 测试帧的发送时间间隔，系统会按照此周期定时发送探测帧。
 * 默认值为 200ms。
 */
#define ABFT_CAN_TX_PERIOD_MS (200u)

/**
 * @brief 状态信息输出周期（毫秒）
 * 
 * 定义系统运行状态信息的输出时间间隔，包括各设备的收发统计等。
 * 默认值为 1000ms（1 秒）。
 */
#define ABFT_STATUS_PERIOD_MS (1000u)

/**
 * @brief 串口轮询字节数
 * 
 * 定义每次从串口读取数据的最大字节数，用于设置接收缓冲区大小。
 * 默认值为 32 字节。
 */
#define ABFT_SERIAL_POLL_BYTES (32u)

/**
 * @brief 任务栈大小定义宏
 * 
 * 定义测试任务的堆栈空间大小，以 OSAL 栈字为单位。
 * 计算公式：2048 * OSAL_STACK_WORD_BYTES，确保任务有足够的栈空间运行。
 */
#define ABFT_TASK_STACK_SIZE (2048u * OSAL_STACK_WORD_BYTES)

/**
 * @brief 任务优先级定义宏
 * 
 * 定义测试任务的优先级，数值越小优先级越高。
 * 默认值为 4。
 */
#define ABFT_TASK_PRIORITY (4u)

/**
 * @brief CAN 接收状态结构体前向声明
 */
typedef struct AbftCanRxState AbftCanRxState;

/**
 * @brief CAN 接收状态结构体，用于跟踪 CAN 总线的接收情况
 * 
 * 该结构体记录了通过特定滤波器接收到的 CAN 消息的统计信息和最近一次接收的详细信息。
 * 所有计数器和状态字段均声明为 volatile，确保在中断回调中访问时的可见性。
 */
typedef struct AbftCanRxState
{
    CanFilterHandle filterHandle;      /**< CAN 滤波器句柄，用于标识关联的滤波器 */
    volatile uint32_t frameCount;      /**< 接收帧计数器，记录成功接收的 CAN 消息总数 */
    volatile uint32_t lastId;          /**< 最近接收帧的 ID，记录最后一次接收到的消息标识符 */
    volatile uint8_t lastLen;          /**< 最近接收帧的数据长度，记录最后一次接收的消息数据字节数 */
    volatile uint8_t lastData0;        /**< 最近接收帧的首字节数据，记录最后一次接收的消息第一个数据字节 */
} AbftCanRxState;

/**
 * @brief 全局 CAN2 接收状态变量
 * 
 * 用于存储 CAN2 通道的接收状态信息，包括帧计数、最近接收帧的 ID、长度和数据。
 * 初始化为全零，表示初始状态下未接收到任何消息。
 */
static AbftCanRxState g_can2_rx_state = {0};

/**
 * @brief 全局 CAN2 发送计数器
 * 
 * 记录通过 CAN2 成功发送的测试帧数量，每次发送成功后递增。
 * volatile 修饰确保在主循环和中断上下文中的可见性。
 */
static volatile uint32_t g_can2_tx_count = 0u;

/**
 * @brief 全局 UART7 接收计数器
 * 
 * 记录 UART7 串口接收到的总字节数，用于统计和状态输出。
 * volatile 修饰确保在多任务环境中的可见性。
 */
static volatile uint32_t g_uart7_rx_count = 0u;

/**
 * @brief 全局 UART8 接收计数器
 * 
 * 记录 UART8 串口接收到的总字节数，用于统计和状态输出。
 * volatile 修饰确保在多任务环境中的可见性。
 */
static volatile uint32_t g_uart8_rx_count = 0u;

/**
 * @brief 通过串口设备发送文本数据
 * 
 * 该函数将指定的字符串文本写入到串口设备中。
 * 在发送前会检查参数的有效性，确保设备和文本指针不为空。
 * 
 * @param serial 串口设备指针，指向要写入数据的串口设备实例
 * @param text 待发送的文本字符串指针，指向要发送的 null 终止字符串
 * 
 * @return 无返回值
 */
static void serial_write_text(Device* serial, const char* text)
{
    if (serial == NULL || text == NULL)
    {
        return;
    }
    (void)device_write(serial, NULL, (void*)text, strlen(text));
}

/**
 * @brief 等待设备准备就绪
 * 
 * 该函数通过循环查找指定名称的设备，直到设备可用为止。
 * 如果设备未找到，会休眠 10ms 后继续尝试。
 * 
 * @param name 设备名称字符串指针
 * 
 * @return 设备指针，当设备准备就绪时返回有效的设备实例
 */
static Device* wait_device_ready(const char* name)
{
    Device* dev = NULL;
    while (dev == NULL)
    {
        dev = device_find((char*)name);
        if (dev == NULL)
        {
            (void)osal_sleep_ms(10u);
        }
    }
    return dev;
}

/**
 * @brief 打开测试用的串口设备
 * 
 * 该函数用于初始化并打开测试过程中使用的串口设备。如果打开失败，
 * 将触发致命错误处理。
 * 
 * @param serial 串口设备指针，指向需要打开的设备实例
 */
static void open_serial_for_test(Device* serial)
{
    OmRet ret = device_open(serial, SERIAL_O_NBLCK_RX | SERIAL_O_BLCK_TX);
    if (ret != OM_OK)
    {
        OM_CPU_ERRHANDLER("serial open failed", OM_LOG_LEVEL_FATAL);
    }
}

/**
 * @brief CAN2 接收回调函数，处理接收到的 CAN 消息
 * 
 * 该函数在 CAN2 设备接收到消息时被调用，负责遍历所有接收到的消息帧，
 * 读取消息数据并更新接收状态信息。每条消息包含 8 字节数据载荷。
 * 
 * @param dev CAN2 设备指针，用于读取接收到的消息数据
 * @param param 用户参数指针，类型为 AbftCanRxState*，用于存储接收状态信息
 * @param filter_handle CAN 过滤器句柄，标识触发此回调的过滤器
 * @param msg_count 本次接收的消息数量，表示需要处理的消息帧数
 * 
 * @return 无返回值
 */
static void can2_rx_callback(Device* dev, void* param, CanFilterHandle filter_handle, size_t msg_count)
{
    /* 获取接收状态对象指针 */
    AbftCanRxState* state = (AbftCanRxState*)param;
    
    /* 遍历所有接收到的消息 */
    for (size_t i = 0; i < msg_count; i++)
    {
        uint8_t rx_payload[8] = {0};
        CanUserMsg rx_msg = {
            .dsc = CAN_DATA_MSG_DSC_INIT(0u, CAN_IDE_STD, CAN_DLC_8),
            .filterHandle = filter_handle,
            .userBuf = rx_payload,
        };

        /* 从设备读取消息，读取失败则退出循环 */
        if (device_read(dev, NULL, &rx_msg, 1u) != 1u)
        {
            break;
        }
        
        /* 更新接收状态信息 */
        if (state != NULL)
        {
            state->frameCount++;
            state->lastId = rx_msg.dsc.id;
            state->lastLen = (uint8_t)rx_msg.dsc.dataLen;
            state->lastData0 = rx_payload[0];
        }
    }
}

/**
 * @brief 初始化 CAN2 设备并配置为环回模式用于测试
 * 
 * 该函数完成以下操作:
 * 1. 等待 CAN2 设备就绪
 * 2. 以中断接收和中断发送模式打开设备
 * 3. 配置 CAN 工作模式为环回模式，波特率为 1Mbps
 * 4. 分配并配置 CAN 滤波器，使用掩码模式接收标准帧
 * 5. 启动 CAN2 设备
 * 
 * @return Device* CAN2 设备指针
 * 
 * @note 如果任何步骤失败，将触发致命错误处理
 */
static Device* can2_prepare_loopback(void)
{
    /* 等待 CAN2 设备就绪 */
    Device* can2 = wait_device_ready(ABFT_CAN2_NAME);
    
    /* 以中断接收和中断发送模式打开 CAN2 设备 */
    OmRet ret = device_open(can2, CAN_O_INT_RX | CAN_O_INT_TX);
    if (ret != OM_OK)
    {
        OM_CPU_ERRHANDLER("can2 open failed", OM_LOG_LEVEL_FATAL);
    }

    /* 配置 CAN2 为环回模式，波特率 1Mbps */
    CanCfg can_cfg = CAN_DEFUALT_CFG;
    can_cfg.workMode = CAN_WORK_LOOPBACK;
    can_cfg.normalTimeCfg.baudRate = CAN_BAUD_1M;
    ret = device_ctrl(can2, CAN_CMD_CFG, &can_cfg);
    if (ret != OM_OK)
    {
        OM_CPU_ERRHANDLER("can2 cfg failed", OM_LOG_LEVEL_FATAL);
    }

    /* 配置 CAN 滤波器：使用掩码模式接收标准帧 ID 为 ABFT_CAN_TEST_STD_ID 的消息 */
    CanFilterAllocArg filter_alloc_arg = {
        .request =
            CAN_FILTER_REQUEST_INIT(CAN_FILTER_MODE_MASK, CAN_FILTER_ID_STD, ABFT_CAN_TEST_STD_ID, 0x7FFu,
                                    can2_rx_callback, &g_can2_rx_state),
        .handle = 0u,
    };
    ret = device_ctrl(can2, CAN_CMD_FILTER_ALLOC, &filter_alloc_arg);
    if (ret != OM_OK)
    {
        OM_CPU_ERRHANDLER("can2 filter alloc failed", OM_LOG_LEVEL_FATAL);
    }
    g_can2_rx_state.filterHandle = filter_alloc_arg.handle;

    /* 启动 CAN2 设备 */
    ret = device_ctrl(can2, CAN_CMD_START, NULL);
    if (ret != OM_OK)
    {
        OM_CPU_ERRHANDLER("can2 start failed", OM_LOG_LEVEL_FATAL);
    }
    return can2;
}

/**
 * @brief 发送 CAN2 探测帧
 * 
 * 该函数用于发送 CAN 总线探测帧，用于测试 CAN 通信链路是否正常。
 * 构造包含序列号的 8 字节 payload，通过 device_write 发送到 CAN2 设备，
 * 并在发送成功时累加发送计数器。
 * 
 * @param can2 CAN2 设备指针，指向已初始化的 CAN 设备实例
 * @param sequence 序列号，用于标识探测帧的顺序，会作为 payload 的第一个字节
 * 
 * @note payload 结构: [sequence, 0xA5, 0x5A, 0xC3, 0x3C, 0x11, 0x22, 0x33]
 *       其中 sequence 为可变参数，其余为固定魔数
 */
static void can2_send_probe(Device* can2, uint8_t sequence)
{
    // 构造 8 字节的 CAN 发送数据，包含序列号和固定魔数
    uint8_t tx_payload[8] = {
        sequence, 0xA5u, 0x5Au, 0xC3u, 0x3Cu, 0x11u, 0x22u, 0x33u,
    };
    
    // 初始化 CAN 用户消息结构体，配置消息描述符、过滤器句柄和数据缓冲区
    CanUserMsg tx_msg = {
        .dsc = CAN_DATA_MSG_DSC_INIT(ABFT_CAN_TEST_STD_ID, CAN_IDE_STD, CAN_DLC_8),
        .filterHandle = 0u,
        .userBuf = tx_payload,
    };

    // 尝试发送 CAN 消息，如果发送成功则累加发送计数
    if (device_write(can2, NULL, &tx_msg, 1u) == 1u)
    {
        g_can2_tx_count++;
    }
}

/**
 * @brief 从源设备读取数据并转发到目标设备，同时统计接收字节数
 * 
 * 该函数用于在两个设备之间泵送数据。它从源设备读取串口数据，
 * 如果读取到有效数据，则累加接收计数并将数据写入目标设备。
 * 
 * @param src 源设备指针，数据将从此设备读取
 * @param dst 目标设备指针，数据将写入此设备
 * @param rx_count 接收字节计数器指针（volatile 类型），用于累加接收到的字节数
 */
static void pump_uart(Device* src, Device* dst, volatile uint32_t* rx_count)
{
    /* 定义接收缓冲区并初始化为 0 */
    uint8_t rx_buf[ABFT_SERIAL_POLL_BYTES] = {0};
    
    /* 从源设备读取数据到缓冲区 */
    size_t rx_len = device_read(src, NULL, rx_buf, sizeof(rx_buf));
    
    /* 如果没有读取到数据则直接返回 */
    if (rx_len == 0u)
    {
        return;
    }
    
    /* 累加接收字节计数 */
    *rx_count += (uint32_t)rx_len;
    
    /* 将接收到的数据写入目标设备 */
    (void)device_write(dst, NULL, rx_buf, rx_len);
}

/**
 * @brief 向 UART7 和 UART8 串口发送设备状态信息
 * 
 * 该函数收集并格式化当前的设备运行状态，包括 UART7/UART8 的接收计数、
 * CAN2 的发送/接收计数以及最近接收到的 CAN 帧的详细信息，
 * 然后将状态信息同时发送到两个串口。
 * 
 * @param uart7 UART7 串口设备指针，用于输出状态信息
 * @param uart8 UART8 串口设备指针，用于输出状态信息
 * @note 状态信息格式：[a-board-test] u7_rx=%lu u8_rx=%lu can2_tx=%lu can2_rx=%lu can2_last_id=0x%03lX last_d0=0x%02X len=%u
 */
static void emit_status(Device* uart7, Device* uart8)
{
    char line[192] = {0};
    (void)snprintf(line, sizeof(line),
                   "[a-board-test] u7_rx=%lu u8_rx=%lu can2_tx=%lu can2_rx=%lu "
                   "can2_last_id=0x%03lX last_d0=0x%02X len=%u\r\n",
                   (unsigned long)g_uart7_rx_count, (unsigned long)g_uart8_rx_count, (unsigned long)g_can2_tx_count,
                   (unsigned long)g_can2_rx_state.frameCount, (unsigned long)g_can2_rx_state.lastId,
                   (unsigned int)g_can2_rx_state.lastData0, (unsigned int)g_can2_rx_state.lastLen);
    serial_write_text(uart7, line);
    serial_write_text(uart8, line);
}

/**
 * @brief A-Board 功能测试任务主函数
 * 
 * 该函数实现了 A-Board 硬件板卡的功能测试逻辑，主要功能包括:
 * 1. 初始化并打开 UART7 和 UART8 两个串口设备，实现双向数据转发
 * 2. 配置 CAN2 控制器为回环模式，用于 CAN 通信自测
 * 3. 周期性发送 CAN 测试帧 (标准 ID: 0x521)，验证 CAN 发送功能
 * 4. 实时转发两个串口之间的数据，实现串口互通
 * 5. 周期性输出设备运行状态到两个串口，包括 UART 接收计数、CAN 收发统计等
 * 
 * 任务采用协作式多任务机制，通过 1ms 轮询间隔实现高效调度
 * 
 * @param arg 未使用的参数，函数开始处即被忽略
 * @note 该函数为无限循环任务，不会返回
 * @note UART7 和 UART8 互为转发目标，形成双向透明传输
 * @note CAN2 工作于回环模式，发送的测试帧会被自己接收，用于验证 CAN 控制器功能
 */
void a_board_function_test_task(void* arg)
{
    (void)arg;
    Device* uart7 = wait_device_ready(ABFT_UART7_NAME);
    Device* uart8 = wait_device_ready(ABFT_UART8_NAME);
    Device* can2 = NULL;
    uint8_t can_seq = 0u;

    open_serial_for_test(uart7);
    open_serial_for_test(uart8);
    can2 = can2_prepare_loopback();

    serial_write_text(uart7, "\r\n[a-board-test] uart7 online, forwarding to uart8\r\n");
    serial_write_text(uart8, "\r\n[a-board-test] uart8 online, forwarding to uart7\r\n");
    serial_write_text(uart7, "[a-board-test] can2 loopback enabled, std-id=0x521\r\n");
    serial_write_text(uart8, "[a-board-test] can2 loopback enabled, std-id=0x521\r\n");

    OsalTimeMs next_can_ms = osal_time_now_monotonic() + ABFT_CAN_TX_PERIOD_MS;
    OsalTimeMs next_status_ms = osal_time_now_monotonic() + ABFT_STATUS_PERIOD_MS;

    while (1)
    {
        pump_uart(uart7, uart8, &g_uart7_rx_count);
        pump_uart(uart8, uart7, &g_uart8_rx_count);

        OsalTimeMs now_ms = osal_time_now_monotonic();
        if (!osal_time_before(now_ms, next_can_ms))
        {
            can2_send_probe(can2, can_seq++);
            next_can_ms += ABFT_CAN_TX_PERIOD_MS;
        }
        if (!osal_time_before(now_ms, next_status_ms))
        {
            emit_status(uart7, uart8);
            next_status_ms += ABFT_STATUS_PERIOD_MS;
        }

        (void)osal_sleep_ms(1u);
    }
}

int a_board_function_test_main(void)
{
    OsalThread* test_task = NULL;
    OsalThreadAttr test_attr = {0};
    OsalStatus ret = OSAL_OK;

    om_board_init();
    om_core_init();

    test_attr.name = "ABoardFnTest";
    test_attr.stackSize = ABFT_TASK_STACK_SIZE;
    test_attr.priority = ABFT_TASK_PRIORITY;
    ret = osal_thread_create(&test_task, &test_attr, a_board_function_test_task, NULL);
    if (ret != OSAL_OK)
    {
        OM_CPU_ERRHANDLER("test task create failed", OM_LOG_LEVEL_FATAL);
    }

    (void)osal_kernel_start();
    while (1)
    {
    }
}

int main(void)
{
    return a_board_function_test_main();
}
