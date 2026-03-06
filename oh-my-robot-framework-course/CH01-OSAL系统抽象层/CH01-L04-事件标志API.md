# CH01-L04 事件标志API

## 1. 本节目标
- 会使用 `osal_event_flags_create/set/wait/clear/delete` 与 ISR 置位接口。
- 能正确区分 `WAIT_ALL` 与 `NO_CLEAR` 语义。

## 2. 前置条件
- 已包含 `osal/osal_event.h`。
- 已准备事件位掩码定义。

## 3. 最小步骤
1. 创建事件对象 `osal_event_flags_create(&event)`。作用：建立可复用的事件位同步容器。
2. 生产侧 `osal_event_flags_set(event, flags)`。作用：发布事件，唤醒等待侧。
3. 消费侧 `osal_event_flags_wait(...)`。作用：按掩码与选项等待目标事件。
4. 按需 `osal_event_flags_clear(event, flags)`。作用：显式复位事件位，避免历史位干扰。
5. 结束时 `osal_event_flags_delete(event)`。作用：释放事件对象资源。

## 4. 错误保护与返回值判断
- 触发条件：`wait_mask == 0` 或掩码越界。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：修正掩码，确保只使用 `OSAL_EVENT_FLAGS_USABLE_MASK` 范围。
- 触发条件：非阻塞等待条件不满足。
  判定方式：返回 `OSAL_WOULD_BLOCK`。
  处理动作：根据业务选择重试、降级或延后。
- 触发条件：在线程上下文误用 `set_from_isr`。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：切换到 `osal_event_flags_set`。

### 复杂点说明
1. `WAIT_ALL`：必须等到掩码内全部位就绪才返回成功。
2. `NO_CLEAR`：成功返回后保留位状态，适合多消费者观察场景。
3. usable mask：超出可用位范围的掩码必须判定为非法输入。

## 5. 标准使用片段
```c
#include "osal/osal.h"

static OsalEventFlags* g_event = NULL;

static OsalStatus event_init(void)
{
    OsalStatus ret = osal_event_flags_create(&g_event);
    if (ret != OSAL_OK) {
        return ret;
    }
    return OSAL_OK;
}

static void event_consumer(void* arg)
{
    (void)arg;
    uint32_t value = 0u;
    OsalStatus ret;

    for (;;) {
        ret = osal_event_flags_wait(g_event, 0x03u, &value, 50u, OSAL_EVENT_FLAGS_WAIT_ALL);
        if (ret == OSAL_OK) {
            (void)osal_event_flags_clear(g_event, 0x03u);
            continue;
        }
        if ((ret == OSAL_WOULD_BLOCK) || (ret == OSAL_TIMEOUT)) {
            // 可恢复场景，继续等待
            continue;
        }
        break;
    }
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/osal/include/osal/osal_event.h`
- 样例：
  - `oh-my-robot-framework/samples/osal/osal_event/main.c`
- 实现：
  - `oh-my-robot-framework/platform/osal/freertos/osal_event_freertos.c`

## 7. 本节完成检查
- 能完成事件置位、等待、清位的完整流程。
- 能解释 `WAIT_ALL` 与 `NO_CLEAR` 的业务差异。
