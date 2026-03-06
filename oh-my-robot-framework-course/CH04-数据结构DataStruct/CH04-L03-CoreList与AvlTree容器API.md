# CH04-L03 CoreList与AvlTree容器API

## 1. 本节目标
- 会使用 `corelist` 做基础链表组织。
- 会使用 `avl_tree_create` 建立 AVL 容器入口。

## 2. 前置条件
- 已包含 `core/data_struct/corelist.h` 与 `core/data_struct/avltree.h`。
- 已明确节点对象生命周期归属。

## 3. 最小步骤
1. 初始化链表头 `init_list_head`。作用：建立合法空链表状态。
2. 使用 `list_add/list_add_tail` 插入节点。作用：组织有序或队列化结构。
3. 使用 `list_del` 删除节点。作用：避免脏链和重复挂接。
4. 调用 `avl_tree_create` 创建树对象。作用：建立按 key 检索的平衡结构。
5. 释放前清理节点和容器。作用：避免内存泄漏和悬挂指针。

## 4. 错误保护与返回值判断
- 触发条件：节点重复挂接。
  判定方式：链表遍历异常或出现循环。
  处理动作：严格控制“入链前必须不在链中”。
- 触发条件：容器对象创建失败。
  判定方式：返回空指针或错误码。
  处理动作：立即中止后续访问。

### 复杂点说明
链表和树本身不托管业务对象生命周期。需要在业务层明确“谁分配、谁释放”。

## 5. 标准使用片段
```c
#include "core/data_struct/corelist.h"
#include "core/data_struct/avltree.h"

typedef struct {
    ListHead node;
    uint16_t key;
} Item;

static ListHead g_head;

static void containers_init(void)
{
    init_list_head(&g_head);
    // AVL 示例：hash/free 回调需按业务定义
    // AvlTree* t = avl_tree_create(sizeof(Item), hash_fn, free_fn);
    // if (!t) { /* 错误保护 */ }
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/include/core/data_struct/corelist.h`
  - `oh-my-robot-framework/lib/include/core/data_struct/avltree.h`
- 样例：
  - `oh-my-robot-framework/lib/drivers/include/drivers/peripheral/can/pal_can_dev.h`
- 实现：
  - `oh-my-robot-framework/lib/source/data_struct/avltree.c`

## 7. 本节完成检查
- 能独立完成链表初始化、插入、删除。
- 能说明容器与业务对象生命周期的边界。
