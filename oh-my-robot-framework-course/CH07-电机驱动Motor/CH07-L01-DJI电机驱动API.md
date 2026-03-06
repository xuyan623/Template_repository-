# CH07-L01 DJI电机驱动API

## 1. 本节目标
- 会使用 `dji_motor_bus_init/register/set_output/bus_sync`。
- 能在控制回路中加入错误保护和输出边界。

## 2. 前置条件
- 已有可用 CAN 设备句柄。
- 已包含 `drivers/motor/vendors/dji/dji_motor_drv.h`。

## 3. 最小步骤
1. 初始化总线 `dji_motor_bus_init`。作用：建立电机驱动与 CAN 设备绑定关系。
2. 注册电机 `dji_motor_register`。作用：建立 ID 到驱动对象映射。
3. 循环设置输出 `dji_motor_set_output`。作用：写入目标控制量。
4. 每轮调用 `dji_motor_bus_sync`。作用：统一打包发送到总线。
5. 读取反馈值辅助保护。作用：监测温度、电流、错误码等异常。

## 4. 错误保护与返回值判断
- 触发条件：总线初始化失败。
  判定方式：返回非 `OM_OK`。
  处理动作：停止注册和控制流程。
- 触发条件：注册冲突或资源不足。
  判定方式：`dji_motor_register` 返回 `OM_ERR_CONFLICT` 或 `OM_ERROR_MEMORY`。
  处理动作：检查电机 ID 规划和资源配置。

### 复杂点说明
`set_output` 与 `bus_sync` 是“写缓存 + 提交发送”两阶段，不是每次 set 都立即上总线。

## 5. 标准使用片段
```c
#include "drivers/motor/vendors/dji/dji_motor_drv.h"

static DJIMotorBus g_bus;
static DJIMotorDrv g_m1;

static OmRet dji_motor_start(Device* can_dev)
{
    OmRet ret;

    ret = dji_motor_bus_init(&g_bus, can_dev);
    if (ret != OM_OK) return ret;

    ret = dji_motor_register(&g_bus, &g_m1, DJI_MOTOR_TYPE_GM6020, 1u, DJI_CTRL_MODE_VOLTAGE);
    if (ret != OM_OK) return ret;

    dji_motor_set_output(&g_m1, 1000);
    dji_motor_bus_sync(&g_bus);

    return OM_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/drivers/include/drivers/motor/vendors/dji/dji_motor_drv.h`
- 样例：
  - `oh-my-robot-framework/samples/motor/dji_motor/main.c`
- 实现：
  - `oh-my-robot-framework/lib/drivers/src/motor/vendors/dji/dji_motor_drv.c`

## 7. 本节完成检查
- 能完成单电机注册与同步发送。
- 能解释两阶段发送语义。
