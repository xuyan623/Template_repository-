# CH08-L01 Supercap与模块占位接口说明

## 1. 本节目标
- 明确当前 `systems/services` 的可用程度。
- 会使用 supercap 入口并做好空能力保护。

## 2. 前置条件
- 已包含 `systems/supercap/supercap.h`。
- 已理解“稳定接口”与“占位接口”的差异。

## 3. 最小步骤
1. 调用 `supercap_init(cfg)` 获取对象。作用：建立系统级 supercap 实例。
2. 周期调用 `supercap_update(cap)`。作用：驱动状态更新和业务联动。
3. 结束时调用 `supercap_shutdown(cap)`。作用：执行收尾与释放。
4. 阅读 `systems.h/services.h`。作用：识别当前占位模块边界，避免超前假设。

## 4. 错误保护与返回值判断
- 触发条件：初始化失败返回空对象。
  判定方式：`cap == NULL`。
  处理动作：停止 update 路径并上报能力不可用。
- 触发条件：把占位模块当成完整契约使用。
  判定方式：调用路径依赖不存在的功能行为。
  处理动作：回退到已落地模块，按版本迭代接入。

### 复杂点说明
`systems/services` 当前存在占位接口，教程重点是“可用边界识别”，而不是推测未来行为。

## 5. 标准使用片段
```c
#include "systems/supercap/supercap.h"

static int supercap_run_once(void* cfg)
{
    Supercap* cap = supercap_init(cfg);
    if (cap == NULL) {
        return -1;
    }

    supercap_update(cap);
    supercap_shutdown(cap);
    return 0;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/systems/include/systems/supercap/supercap.h`
  - `oh-my-robot-framework/lib/systems/include/systems/systems.h`
  - `oh-my-robot-framework/lib/services/include/services/services.h`
- 样例：
  - 当前无独立 sample（占位/待扩展）
- 实现：
  - `oh-my-robot-framework/lib/systems/src/supercap/supercap.c`

## 7. 本节完成检查
- 能写出包含空指针保护的 supercap 调用流程。
- 能指出 systems/services 的占位属性与使用边界。
