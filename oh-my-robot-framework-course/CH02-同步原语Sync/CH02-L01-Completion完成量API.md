# CH02-L01 Completion完成量API

## 1. 本节目标
- 会使用 `completion_init/wait/done/deinit` 实现一次性完成通知。
- 能处理 `OM_ERROR_TIMEOUT` 与 `OM_ERROR_BUSY`。

## 2. 前置条件
- 已包含 `sync/completion.h`。
- 已理解 wait/done 两类线程角色。

## 3. 最小步骤
1. 定义 `Completion` 对象并初始化。作用：建立一次性完成同步状态机。
2. 等待线程调用 `completion_wait`。作用：在完成信号到来前阻塞等待。
3. 触发线程调用 `completion_done`。作用：释放等待方并标记完成态。
4. 使用结束后调用 `completion_deinit`。作用：释放内部依赖资源。

## 4. 错误保护与返回值判断
- 触发条件：空指针参数。
  判定方式：返回 `OM_ERROR_PARAM`。
  处理动作：修正对象初始化与传参路径。
- 触发条件：限时等待超时。
  判定方式：返回 `OM_ERROR_TIMEOUT`。
  处理动作：重试、上报或进入降级流程。
- 触发条件：重复 done。
  判定方式：返回 `OM_ERROR_BUSY`。
  处理动作：保证 done 只由单一完成路径触发。

### 复杂点说明
completion 是 one-shot 消费语义：一次 done 只保证一次 wait 成功消费，重复 done 不是“多发令牌”。

## 5. 标准使用片段
```c
#include "sync/completion.h"

static Completion g_comp;

static OmRet completion_flow(void)
{
    OmRet ret;

    ret = completion_init(&g_comp);
    if (ret != OM_OK) {
        return ret;
    }

    // 业务中可由其他线程调用 completion_done(&g_comp)
    ret = completion_wait(&g_comp, 100u);
    if ((ret != OM_OK) && (ret != OM_ERROR_TIMEOUT)) {
        completion_deinit(&g_comp);
        return ret;
    }

    ret = completion_done(&g_comp);
    if ((ret != OM_OK) && (ret != OM_ERROR_BUSY)) {
        completion_deinit(&g_comp);
        return ret;
    }

    completion_deinit(&g_comp);
    return OM_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/sync/include/sync/completion.h`
- 样例：
  - `oh-my-robot-framework/samples/sync/sync_completion/main.c`
- 实现：
  - `oh-my-robot-framework/lib/sync/src/completion.c`

## 7. 本节完成检查
- 能写出 wait/done/deinit 的完整闭环。
- 能解释 `OM_ERROR_BUSY` 与 `OM_ERROR_TIMEOUT` 的区别。
