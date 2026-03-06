# CH01-L02 线程管理API

## 1. 本节目标
- 会使用 `osal_thread_create/self/yield/exit/terminate/join`。
- 能正确处理线程管理中的高风险边界。

## 2. 前置条件
- 已包含 `osal/osal_thread.h` 或 `osal/osal.h`。
- 已理解线程优先级和栈大小的基本含义。

## 3. 最小步骤
1. 定义 `OsalThread*` 与 `OsalThreadAttr`。作用：明确线程生命周期入口和调度属性。
2. 调用 `osal_thread_create(...)` 创建线程。作用：把业务入口纳入 OSAL 调度体系。
3. 在线程内按需调用 `osal_thread_self()`。作用：获取当前线程句柄用于自检或日志。
4. 调用 `osal_thread_yield()` 主动让出 CPU。作用：在紧循环场景减少对其他任务的调度压制。
5. 线程结束时调用 `osal_thread_exit()`。作用：以协作方式退出，避免外部粗暴终止。
6. 仅在受控场景调用 `osal_thread_terminate(other)`。作用：处理异常线程，但要接受资源清理风险。

## 4. 错误保护与返回值判断
- 触发条件：参数非法创建线程。
  判定方式：`osal_thread_create(NULL, ...)` 或 entry 为 `NULL` 返回 `OSAL_INVALID`。
  处理动作：修正参数并拒绝继续后续流程。
- 触发条件：调用 `osal_thread_join` 但端口不支持。
  判定方式：返回 `OSAL_NOT_SUPPORTED`。
  处理动作：改为事件/信号量协作退出方案。
- 触发条件：尝试 `terminate(self)`。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：改用 `osal_thread_exit()`。

### 复杂点说明
1. `join` 不支持：当前 FreeRTOS 端口常见 `OSAL_NOT_SUPPORTED`，这是能力边界，不是业务 bug。
2. `terminate(self)` 非法：线程应自退出，避免清理语义混乱。
3. 跨线程终止风险：`terminate(other)` 不保证自动清理目标线程持有的锁、队列或设备状态。

## 5. 标准使用片段
```c
#include "osal/osal.h"

static OsalThread* g_worker = NULL;

static void worker_entry(void* arg)
{
    (void)arg;
    for (;;) {
        // 紧循环里让出 CPU，避免独占调度
        osal_thread_yield();
        (void)osal_sleep_ms(5u);
    }
}

static OsalStatus start_worker(void)
{
    OsalThreadAttr attr = {"worker", 768u * OSAL_STACK_WORD_BYTES, 2u};
    OsalStatus ret;

    ret = osal_thread_create(&g_worker, &attr, worker_entry, NULL);
    if (ret != OSAL_OK) {
        return ret;
    }

    // join 在当前端口可能不支持：将其作为能力探测，不当作致命错误
    ret = osal_thread_join(g_worker, 0u);
    if ((ret != OSAL_OK) && (ret != OSAL_NOT_SUPPORTED)) {
        (void)osal_thread_terminate(g_worker);
        g_worker = NULL;
        return ret;
    }

    return OSAL_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/osal/include/osal/osal_thread.h`
- 样例：
  - `oh-my-robot-framework/samples/osal/osal_thread/main.c`
- 实现：
  - `oh-my-robot-framework/platform/osal/freertos/osal_thread_freertos.c`

## 7. 本节完成检查
- 能创建线程并加入返回值判定。
- 能解释 `join` 不支持与 `terminate(other)` 风险。
