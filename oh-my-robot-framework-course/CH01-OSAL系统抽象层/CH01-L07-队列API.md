# CH01-L07 队列API

## 1. 本节目标
- 会使用 `osal_queue_create/send/recv/peek/reset/delete`。
- 能在队列满/空和超时场景下做正确处理。

## 2. 前置条件
- 已包含 `osal/osal_queue.h`。
- 已定义固定大小消息结构体。

## 3. 最小步骤
1. 创建队列对象。作用：建立固定容量的消息通道。
2. 发送侧调用 `osal_queue_send`。作用：把结构化消息交给消费者线程。
3. 接收侧调用 `osal_queue_recv`。作用：按顺序取出消息并处理。
4. 需要无损观察时调用 `osal_queue_peek`。作用：查看队头而不出队。
5. 调试时调用 `messages_waiting/spaces_available`。作用：观测吞吐与背压。
6. 收尾调用 `osal_queue_delete`。作用：释放队列资源。

## 4. 错误保护与返回值判断
- 触发条件：队列满时继续非阻塞发送。
  判定方式：返回 `OSAL_WOULD_BLOCK`。
  处理动作：记录丢包/背压并重试或降速。
- 触发条件：队列空时非阻塞接收。
  判定方式：返回 `OSAL_WOULD_BLOCK`。
  处理动作：短暂休眠后重试或改用阻塞等待。
- 触发条件：参数空指针。
  判定方式：返回 `OSAL_INVALID`。
  处理动作：立即修正调用参数。

### 复杂点说明
`peek` 不会移除消息，适合“先判头再决定是否消费”的策略；但若多个消费者并发，仍需保证外层同步策略一致。

## 5. 标准使用片段
```c
#include "osal/osal.h"

typedef struct {
    uint32_t id;
    uint32_t payload;
} QueueMsg;

static OsalQueue* g_queue = NULL;

static OsalStatus queue_init(void)
{
    return osal_queue_create(&g_queue, 8u, (uint32_t)sizeof(QueueMsg));
}

static OsalStatus queue_send_msg(uint32_t id, uint32_t payload)
{
    QueueMsg msg = {id, payload};
    OsalStatus ret = osal_queue_send(g_queue, &msg, 5u);
    if ((ret != OSAL_OK) && (ret != OSAL_WOULD_BLOCK) && (ret != OSAL_TIMEOUT)) {
        return ret;
    }
    return OSAL_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/osal/include/osal/osal_queue.h`
- 样例：
  - `oh-my-robot-framework/samples/osal/osal_queue/main.c`
- 实现：
  - `oh-my-robot-framework/platform/osal/freertos/osal_queue_freertos.c`

## 7. 本节完成检查
- 能实现可运行的生产者/消费者队列。
- 能正确处理满队列与空队列边界。
