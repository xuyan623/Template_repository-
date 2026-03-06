# CH06-L03 CAN-PAL接口API

## 1. 本节目标
- 会使用 CAN PAL 完成注册、过滤、回调与收发流程。
- 能处理过滤器分配失败与回调边界。

## 2. 前置条件
- 已包含 `drivers/peripheral/can/pal_can_dev.h`。
- 已完成板级 CAN 初始化和中断入口。

## 3. 最小步骤
1. 查找并打开 CAN 设备。作用：建立线程态 CAN 控制入口。
2. 分配过滤器并注册回调。作用：只接收目标 ID，减少无效流量。
3. 调用 `CAN_CMD_START` 启动总线。作用：让控制器进入收发工作态。
4. 回调中读取消息并按业务处理。作用：在统一入口处理接收数据。
5. 需要发送时调用 `device_write`。作用：复用设备模型完成回发。

## 4. 错误保护与返回值判断
- 触发条件：过滤器分配失败。
  判定方式：`device_ctrl(..., CAN_CMD_FILTER_ALLOC, ...)` 返回非 `OM_OK`。
  处理动作：停止后续流程并上报配置失败。
- 触发条件：`device_open` 失败。
  判定方式：返回非 `OM_OK`。
  处理动作：不进入收发循环。
- 触发条件：回调参数无效或消息数量异常。
  判定方式：`msg_count==0` 或读取失败。
  处理动作：丢弃当前批次并记录异常计数。

### 复杂点说明
1. 过滤器分配失败通常是资源不足或参数冲突，不应忽略继续运行。
2. 回调是热路径，保持短逻辑；重处理可投递到线程。
3. ISR/线程边界要清晰：ISR 负责事件上报，线程负责复杂处理。

## 5. 标准使用片段
```c
#include "drivers/peripheral/can/pal_can_dev.h"

static void can_filter_cb(Device* dev, void* param, CanFilterHandle handle, size_t msg_count)
{
    (void)param;
    (void)handle;
    if ((dev == NULL) || (msg_count == 0u)) {
        return;
    }
    // 这里可调用 device_read 拉取消息
}

static OmRet can_startup(void)
{
    Device* can = device_find("can1");
    OmRet ret;
    CanFilterAllocArg arg = {
        .request = CAN_FILTER_REQUEST_INIT(CAN_FILTER_MODE_MASK, CAN_FILTER_ID_STD_EXT, 0x101, 0x1F0, can_filter_cb, NULL),
    };

    if (!can) return OM_ERROR_NULL;

    ret = device_open(can, CAN_O_INT_RX | CAN_O_INT_TX);
    if (ret != OM_OK) return ret;

    ret = device_ctrl(can, CAN_CMD_FILTER_ALLOC, &arg);
    if (ret != OM_OK) {
        (void)device_close(can);
        return ret;
    }

    ret = device_ctrl(can, CAN_CMD_START, NULL);
    if (ret != OM_OK) {
        (void)device_close(can);
        return ret;
    }

    return OM_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/drivers/include/drivers/peripheral/can/pal_can_dev.h`
- 样例：
  - `oh-my-robot-framework/samples/pal/can/main.c`
- 实现：
  - `oh-my-robot-framework/lib/drivers/src/peripheral/can/hal_can.c`
  - `oh-my-robot-framework/platform/bsp/boards/rm-a-board/source/peripherals/can/bsp_can_it.c`

## 7. 本节完成检查
- 能完成 CAN 启动与过滤器配置。
- 能说明过滤器失败时为什么必须中止流程。
