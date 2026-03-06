# CH06-L01 Device设备模型API

## 1. 本节目标
- 会使用 `device_find/init/open/read/write/control/close` 标准流程。
- 能处理设备查找失败、打开失败等关键异常。

## 2. 前置条件
- 已包含 `drivers/model/device.h`。
- 已知设备注册名（例如 `usart6`、`can1`）。

## 3. 最小步骤
1. `device_find(name)` 查找设备。作用：获取后续所有操作的统一句柄。
2. `device_open(dev, oparam)` 打开设备。作用：建立读写与控制能力。
3. 按需调用 `device_read/write/control`。作用：完成数据交互与设备配置。
4. 结束时 `device_close(dev)`。作用：释放占用并恢复设备状态。

## 4. 错误保护与返回值判断
- 触发条件：设备名错误或未注册。
  判定方式：`device_find` 返回 `NULL`。
  处理动作：返回 `OM_ERROR_NULL` 并停止流程。
- 触发条件：打开参数与设备能力不匹配。
  判定方式：`device_open` 返回非 `OM_OK`。
  处理动作：调整打开参数或先检查注册参数。

### 复杂点说明
设备模型是统一入口。先通过 `device_*` 走通流程，再下探具体 PAL/驱动层，能显著降低耦合。

## 5. 标准使用片段
```c
#include "drivers/model/device.h"

static OmRet device_rw_once(const char* name)
{
    Device* dev = device_find((char*)name);
    OmRet ret;

    if (!dev) {
        return OM_ERROR_NULL;
    }

    ret = device_open(dev, 0u);
    if (ret != OM_OK) {
        return ret;
    }

    // 业务可在此调用 device_read/device_write/device_ctrl

    ret = device_close(dev);
    if (ret != OM_OK) {
        return ret;
    }

    return OM_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/drivers/include/drivers/model/device.h`
- 样例：
  - `oh-my-robot-framework/samples/pal/serial_crc/main.c`
  - `oh-my-robot-framework/samples/pal/can/main.c`
- 实现：
  - `oh-my-robot-framework/lib/drivers/src/model/device.c`

## 7. 本节完成检查
- 能通过设备名完成 `find -> open -> close` 闭环。
- 能补齐查找失败和打开失败处理分支。
