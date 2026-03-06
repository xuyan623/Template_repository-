# CH05-L01 CRC校验API

## 1. 本节目标
- 会使用 `append_crc8/append_crc16` 和 `verify_crc8/verify_crc16`。
- 能避免长度参数不一致导致的误判。

## 2. 前置条件
- 已包含 `core/algorithm/protocol/crc.h`。
- 已有确定的协议帧结构和长度定义。

## 3. 最小步骤
1. 先构造帧头与载荷。作用：保证 CRC 计算输入完整。
2. 对帧头附加 CRC8。作用：先快速校验头部有效性。
3. 对整帧附加 CRC16。作用：保障整包数据完整性。
4. 接收端先验 CRC8 再验 CRC16。作用：降低无效包处理成本。

## 4. 错误保护与返回值判断
- 触发条件：长度传错。
  判定方式：`verify_crc*` 返回 0。
  处理动作：统一维护长度宏，避免硬编码数字。
- 触发条件：未按顺序校验。
  判定方式：异常包仍进入后续解包逻辑。
  处理动作：强制“CRC8 失败即丢弃”。

### 复杂点说明
CRC 逻辑常见问题不是算法错误，而是“参与计算的长度和数据区边界不一致”。

## 5. 标准使用片段
```c
#include "core/algorithm/protocol/crc.h"
#include <stdint.h>

static int packet_check(uint8_t* frame, uint16_t header_len, uint32_t total_len)
{
    if (!frame || (header_len == 0u) || (total_len == 0u)) {
        return 0;
    }

    if (!verify_crc8_check_sum(frame, header_len)) {
        return 0;
    }

    if (!verify_crc16_check_sum(frame, total_len)) {
        return 0;
    }

    return 1;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/include/core/algorithm/protocol/crc.h`
- 样例：
  - `oh-my-robot-framework/samples/pal/serial_crc/protocol.c`
- 实现：
  - `oh-my-robot-framework/lib/source/algorithm/protocol/crc.c`

## 7. 本节完成检查
- 能完成打包附加 CRC 与接收校验闭环。
- 能通过长度宏统一规避 CRC 误判。
