# CH04-L02 Bitmap位图资源管理API

## 1. 本节目标
- 会使用 `om_bitmap_atomic_alloc_first_zero` 管理资源位。
- 能处理资源耗尽与参数非法场景。

## 2. 前置条件
- 已包含 `core/data_struct/bitmap.h`。
- 已确认需要 raw 还是 atomic 位图。

## 3. 最小步骤
1. 计算位图容量并准备 buffer。作用：确保位图有正确的底层存储空间。
2. 调用 `om_bitmap_atomic_init`。作用：建立线程安全位图对象。
3. 调用 `om_bitmap_atomic_alloc_first_zero`。作用：申请一个空闲槽位。
4. 业务完成后调用 `om_bitmap_atomic_clear`。作用：归还槽位。
5. 动态分配路径用 `om_bitmap_buffer_free` 收尾。作用：避免内存泄漏。

## 4. 错误保护与返回值判断
- 触发条件：`bit_count==0` 或空指针。
  判定方式：返回 `OM_ERROR_PARAM`。
  处理动作：修正参数后重新初始化。
- 触发条件：槽位耗尽。
  判定方式：`alloc_first_zero` 返回 `OM_ERROR_BUSY`。
  处理动作：等待释放、扩容或降级。

### 复杂点说明
位图经常用于资源池管理。`OM_ERROR_BUSY` 不是错误实现，通常表示资源达到上限。

## 5. 标准使用片段
```c
#include "core/data_struct/bitmap.h"

static OmAtomicUlong g_words[2];
static AwBitmapAtomic g_map;

static OmRet alloc_and_release_once(void)
{
    size_t slot = 0u;
    OmRet ret;

    ret = om_bitmap_atomic_init(&g_map, g_words, 128u);
    if (ret != OM_OK) {
        return ret;
    }

    ret = om_bitmap_atomic_alloc_first_zero(&g_map, 0u, &slot);
    if (ret != OM_OK) {
        return ret;
    }

    om_bitmap_atomic_clear(&g_map, slot);
    return OM_OK;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/include/core/data_struct/bitmap.h`
- 样例：
  - `oh-my-robot-framework/lib/drivers/include/drivers/peripheral/can/pal_can_dev.h`
- 实现：
  - `oh-my-robot-framework/lib/source/data_struct/bitmap.c`

## 7. 本节完成检查
- 能完成“申请-使用-释放”位图槽位流程。
- 能识别资源耗尽并给出业务处理策略。
