# CH01-L05 互斥锁API

## 1. 本节目标
- 会使用 `osal_mutex_create/lock/unlock/delete`。
- 能正确处理非递归锁和 owner 约束。

## 2. 前置条件
- 已包含 `osal/osal_mutex.h`。
- 已有共享资源需要跨线程保护。

## 3. 最小步骤
1. 创建 `OsalMutex*` 对象。作用：为共享资源建立唯一互斥入口。
2. 进入共享区前 `osal_mutex_lock`。作用：保证同一时刻只有一个线程访问。
3. 在锁保护区内完成数据修改。作用：防止竞态条件。
4. 退出共享区时 `osal_mutex_unlock`。作用：释放资源访问权，恢复并发能力。
5. 结束阶段 `osal_mutex_delete`。作用：回收互斥锁资源。

## 4. 错误保护与返回值判断
- 触发条件：未持锁直接解锁。
  判定方式：`osal_mutex_unlock(...) == OSAL_INVALID`。
  处理动作：检查调用路径，确保 lock/unlock 成对。
- 触发条件：同线程重复加锁（非递归）。
  判定方式：`OSAL_WOULD_BLOCK` 或 `OSAL_TIMEOUT`。
  处理动作：重构代码避免重入加锁。
- 触发条件：非 owner 解锁。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：把解锁动作放回持锁线程。

### 复杂点说明
`osal_mutex` 是非递归语义，且严格 owner 校验。不要把“谁加锁”和“谁解锁”分散在不同线程中。

## 5. 标准使用片段
```c
#include "osal/osal.h"

static OsalMutex* g_lock = NULL;
static volatile uint32_t g_shared = 0u;

static OsalStatus lock_init(void)
{
    return osal_mutex_create(&g_lock);
}

static OsalStatus safe_inc(void)
{
    OsalStatus ret = osal_mutex_lock(g_lock, 20u);
    if (ret != OSAL_OK) {
        return ret;
    }

    g_shared++;

    ret = osal_mutex_unlock(g_lock);
    if (ret != OSAL_OK) {
        return ret;
    }

    return OSAL_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/osal/include/osal/osal_mutex.h`
- 样例：
  - `oh-my-robot-framework/samples/osal/osal_mutex/main.c`
- 实现：
  - `oh-my-robot-framework/platform/osal/freertos/osal_mutex_freertos.c`

## 7. 本节完成检查
- 能实现共享计数器的线程安全累加。
- 能解释非递归锁和 owner 约束的意义。
