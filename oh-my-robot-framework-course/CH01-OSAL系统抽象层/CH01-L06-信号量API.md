# CH01-L06 信号量API

## 1. 本节目标
- 会使用 `osal_sem_create/wait/post/delete/get_count`。
- 能识别并处理计数满、阻塞超时等边界。

## 2. 前置条件
- 已包含 `osal/osal_sem.h`。
- 已区分线程上下文和 ISR 上下文。

## 3. 最小步骤
1. 创建信号量 `osal_sem_create(&sem, max, init)`。作用：定义并发令牌上限与初始状态。
2. 消费侧调用 `osal_sem_wait`。作用：在条件满足前阻塞或轮询等待。
3. 生产侧调用 `osal_sem_post`。作用：释放一个令牌，唤醒等待者。
4. 观测侧调用 `osal_sem_get_count`。作用：做运行态统计，不作为强同步条件。
5. 结束后调用 `osal_sem_delete`。作用：释放信号量资源。

## 4. 错误保护与返回值判断
- 触发条件：`init_count > max_count`。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：修正配置参数。
- 触发条件：非阻塞 wait 但无令牌。
  判定方式：返回 `OSAL_WOULD_BLOCK`。
  处理动作：重试或切换到超时等待。
- 触发条件：计数已满再次 post。
  判定方式：返回 `OSAL_NO_RESOURCE`。
  处理动作：记录统计并避免无限 post。

### 复杂点说明
`get_count` 仅用于观测，不保证后续原子条件仍成立。不要写成“先读 count 再假设 wait 一定成功”的逻辑。

## 5. 标准使用片段
```c
#include "osal/osal.h"

static OsalSem* g_sem = NULL;

static OsalStatus sem_init(void)
{
    return osal_sem_create(&g_sem, 2u, 0u);
}

static OsalStatus sem_signal_once(void)
{
    OsalStatus ret = osal_sem_post(g_sem);
    if ((ret != OSAL_OK) && (ret != OSAL_NO_RESOURCE)) {
        return ret;
    }
    return OSAL_OK;
}

static void sem_consumer(void* arg)
{
    (void)arg;
    for (;;) {
        OsalStatus ret = osal_sem_wait(g_sem, 50u);
        if (ret == OSAL_OK) {
            // 正常消费
            continue;
        }
        if ((ret == OSAL_TIMEOUT) || (ret == OSAL_WOULD_BLOCK)) {
            continue;
        }
        break;
    }
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/osal/include/osal/osal_sem.h`
- 样例：
  - `oh-my-robot-framework/samples/osal/osal_sem/main.c`
- 实现：
  - `oh-my-robot-framework/platform/osal/freertos/osal_sem_freertos.c`

## 7. 本节完成检查
- 能写出生产-消费信号同步链路。
- 能正确处理 `OSAL_NO_RESOURCE`、`OSAL_TIMEOUT`。
