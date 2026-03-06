# CH04-L01 RingBuffer环形缓冲区API

## 1. 本节目标
- 会使用 `ringbuf_init/in/out/out_peek/len/avail`。
- 能在 SPSC 前提下稳定使用环形缓冲区。

## 2. 前置条件
- 已包含 `core/data_struct/ringbuffer.h`。
- 已确认业务模型是单生产者单消费者（SPSC）。

## 3. 最小步骤
1. 定义 `Ringbuf` 和底层存储区。作用：建立环形缓冲区实体和容量边界。
2. 调用 `ringbuf_init` 或 `ringbuf_alloc`。作用：初始化读写游标与容量掩码。
3. 生产侧调用 `ringbuf_in`。作用：批量写入可用数据。
4. 消费侧调用 `ringbuf_out`。作用：按先入先出读取数据。
5. 需要预读时调用 `ringbuf_out_peek`。作用：查看数据而不推进读指针。

## 4. 错误保护与返回值判断
- 触发条件：按 MPMC 模型使用 ringbuffer。
  判定方式：出现偶发错序、丢数据、重复数据。
  处理动作：限制为 SPSC 或在外层加同步。
- 触发条件：忽略 `ringbuf_in/out` 返回值。
  判定方式：以为全量写入/读出，实际发生截断。
  处理动作：以返回条数作为真实处理数量。

### 复杂点说明
该 ringbuffer 的并发正确性依赖 SPSC 前提。多生产者或多消费者场景不能直接套用。

## 5. 标准使用片段
```c
#include "core/data_struct/ringbuffer.h"

static Ringbuf g_rb;
static uint32_t g_store[64];

static int rb_pipeline(void)
{
    uint32_t tx[4] = {1u, 2u, 3u, 4u};
    uint32_t rx[4] = {0u};
    unsigned int n;

    if (!ringbuf_init(&g_rb, (uint8_t*)g_store, sizeof(uint32_t), 64u)) {
        return -1;
    }

    n = ringbuf_in(&g_rb, tx, 4u);
    if (n != 4u) {
        return -2;
    }

    n = ringbuf_out(&g_rb, rx, 4u);
    if (n != 4u) {
        return -3;
    }

    return 0;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/include/core/data_struct/ringbuffer.h`
- 样例：
  - `oh-my-robot-framework/samples/host/ringbuf/ringbuffer_concurrency_main.c`
- 实现：
  - `oh-my-robot-framework/lib/source/data_struct/ringbuffer.c`

## 7. 本节完成检查
- 能在 SPSC 场景稳定收发数据。
- 能基于返回值识别“部分写入/读取”。
