# CH01-L03 时间与周期调度API

## 1. 本节目标
- 会使用 `osal_time_now_monotonic`、`osal_sleep_ms`、`osal_delay_until`。
- 能正确处理周期任务中的超期和回绕场景。

## 2. 前置条件
- 已包含 `osal/osal_time.h`。
- 调用发生在线程上下文。

## 3. 最小步骤
1. 读取 `osal_time_now_monotonic()`。作用：建立单调时基，避免受系统时间回拨影响。
2. 用 `osal_sleep_ms(ms)` 做普通延时。作用：快速实现非严格周期任务。
3. 用 `osal_delay_until(&cursor, period, &missed)` 做固定周期。作用：稳定周期节拍并反馈过期周期数。
4. 首次设置 `cursor=0`，后续原样回传。作用：让 API 内部维护下一周期游标，减少手工计算错误。

## 4. 错误保护与返回值判断
- 触发条件：`osal_sleep_ms(OSAL_WAIT_FOREVER)`。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：无限等待请改用同步原语（事件/信号量/队列）。
- 触发条件：`osal_delay_until(NULL, ...)` 或 `period_ms == 0`。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：修正参数再进入周期循环。

### 复杂点说明
1. `deadline_cursor` 是 in/out 游标，不是“一次性输入参数”。
2. 时间比较应使用 `osal_time_before/after`，避免 32 位回绕误判。

## 5. 标准使用片段
```c
#include "osal/osal.h"

static void periodic_task(void* arg)
{
    (void)arg;
    OsalTimeMs cursor = 0u;
    uint32_t missed = 0u;
    OsalStatus ret;

    ret = osal_sleep_ms(OSAL_WAIT_FOREVER);
    if (ret != OSAL_INVALID) {
        // 教学保护：确保非法用法被识别
        for (;;) {}
    }

    for (;;) {
        // 周期业务

        ret = osal_delay_until(&cursor, 10u, &missed);
        if (ret != OSAL_OK) {
            // 参数或上下文异常，进入保护路径
            break;
        }

        if (missed > 0u) {
            // 发生过期追赶，可在这里记录监控数据
        }
    }
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/osal/include/osal/osal_time.h`
- 样例：
  - `oh-my-robot-framework/samples/osal/osal_time/main.c`
- 实现：
  - `oh-my-robot-framework/platform/osal/freertos/osal_time_freertos.c`

## 7. 本节完成检查
- 能实现固定周期任务并正确维护 `cursor`。
- 能解释为什么要用回绕安全比较函数。
