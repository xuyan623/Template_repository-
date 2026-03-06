# CH06-L02 串口PAL接口API

## 1. 本节目标
- 会使用串口 PAL 接口和设备模型完成收发链路。
- 能处理串口回调中的错误路径。

## 2. 前置条件
- 已包含 `drivers/peripheral/serial/pal_serial_dev.h`。
- 已完成板级串口初始化与中断接入。

## 3. 最小步骤
1. 查找并打开串口设备。作用：建立业务线程对串口的访问能力。
2. 注册读写/错误回调。作用：把中断或 DMA 事件转为业务处理入口。
3. 调用 `device_read/write` 收发。作用：完成线程态数据交互。
4. 中断路径调用 `serial_hw_isr`。作用：把硬件事件统一汇入 PAL 状态机。

## 4. 错误保护与返回值判断
- 触发条件：串口设备不存在。
  判定方式：`device_find` 返回 `NULL`。
  处理动作：直接返回并记录设备名错误。
- 触发条件：`device_open` 失败。
  判定方式：返回非 `OM_OK`。
  处理动作：停止收发流程，避免空句柄访问。
- 触发条件：错误回调收到异常码。
  判定方式：`errcode` 为溢出/超时等错误。
  处理动作：按错误类型执行重置、清缓冲或故障上报。

### 复杂点说明
串口回调应保持短路径，重逻辑放到线程执行，避免在回调里形成长阻塞链。

## 5. 标准使用片段
```c
#include "drivers/peripheral/serial/pal_serial_dev.h"
#include <string.h>

static void serial_err_cb(Device* dev, uint32_t errcode, void* param, size_t paramsz)
{
    (void)dev; (void)param; (void)paramsz;
    // 按错误码分类处理，示例中保留最小动作
    if (errcode == ERR_SERIAL_INVALID_MEM) {
        // 触发保护路径
    }
}

static OmRet serial_echo_once(void)
{
    Device* serial = device_find("usart6");
    OmRet ret;
    uint8_t b = 0u;

    if (!serial) return OM_ERROR_NULL;

    ret = device_open(serial, SERIAL_O_BLCK_TX | SERIAL_O_BLCK_RX);
    if (ret != OM_OK) return ret;

    device_set_err_cb(serial, serial_err_cb);
    (void)device_read(serial, NULL, &b, 1u);
    (void)device_write(serial, NULL, &b, 1u);

    return device_close(serial);
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/drivers/include/drivers/peripheral/serial/pal_serial_dev.h`
- 样例：
  - `oh-my-robot-framework/samples/pal/serial_crc/main.c`
- 实现：
  - `oh-my-robot-framework/lib/drivers/src/peripheral/serial/hal_serial.c`
  - `oh-my-robot-framework/platform/bsp/boards/rm-a-board/source/peripherals/serial/serial_it.c`

## 7. 本节完成检查
- 能完成串口查找、打开、回调、收发、关闭流程。
- 能在错误回调中给出可执行处理动作。
