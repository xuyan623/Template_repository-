# CH05-L02 PID控制器API

## 1. 本节目标
- 会使用 `pid_init`、`pid_set_*`、`pid_compute`。
- 能在控制循环中保持时基与限幅一致性。

## 2. 前置条件
- 已包含 `core/algorithm/controller/pid.h`。
- 已有稳定周期时间戳输入。

## 3. 最小步骤
1. 初始化 PID 对象并设置模式。作用：建立控制器基础参数和状态。
2. 配置输出限幅/积分限幅。作用：把控制输出约束在执行器可承受范围。
3. 周期读取测量值并调用 `pid_compute`。作用：按时基计算闭环输出。
4. 把输出写回驱动。作用：形成“测量 -> 计算 -> 执行”闭环。

## 4. 错误保护与返回值判断
- 触发条件：采样周期不一致（tick 单位混乱）。
  判定方式：输出抖动大、调参无效、响应异常。
  处理动作：统一 `current_tick` 单位并保持周期稳定。
- 触发条件：输出无限放大。
  判定方式：执行器饱和或异常震荡。
  处理动作：配置输出限幅与积分限幅，必要时重置 PID 状态。

### 复杂点说明
PID 参数调优前，先保证“采样周期稳定 + 单位一致 + 限幅正确”，否则参数本身很难收敛。

## 5. 标准使用片段
```c
#include "core/algorithm/controller/pid.h"

static PidController g_pid;

static int pid_loop_init(void)
{
    if (!pid_init(&g_pid, PID_POSITIONAL_MODE, 1.0f, 0.1f, 0.0f)) {
        return -1;
    }
    pid_set_output_limit(&g_pid, -100.0f, 100.0f);
    pid_set_integral_limit(&g_pid, 50.0f);
    return 0;
}

static float pid_step(float setpoint, float measure, float tick_s)
{
    if (tick_s < 0.0f) {
        return 0.0f;
    }
    return pid_compute(&g_pid, setpoint, measure, tick_s);
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/include/core/algorithm/controller/pid.h`
- 样例：
  - `oh-my-robot-framework/samples/motor/dji_motor/main.c`
  - `oh-my-robot-framework/samples/motor/p1010b/main.c`
- 实现：
  - `oh-my-robot-framework/lib/source/algorithm/controller/pid.c`

## 7. 本节完成检查
- 能搭建稳定时基的 PID 控制循环。
- 能解释“时基一致性”和“限幅”对调参结果的影响。
