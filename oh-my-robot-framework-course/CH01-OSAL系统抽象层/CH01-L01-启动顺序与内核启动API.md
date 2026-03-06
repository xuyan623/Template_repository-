# CH01-L01 启动顺序与内核启动API

## 1. 本节目标
- 掌握 `om_board_init -> om_core_init -> osal_thread_create -> osal_kernel_start` 的标准顺序。
- 能在启动路径加入可执行错误保护。

## 2. 前置条件
- 已包含 `core/om_cpu.h` 与 `osal/osal.h`。
- 已有一个可运行的线程入口函数。

## 3. 最小步骤
1. 定义线程句柄与属性。作用：提前确定任务栈大小和优先级，避免运行时隐式默认值造成不确定行为。
2. 调用 `om_board_init()`。作用：完成板级外设、时钟和底层环境准备。
3. 调用 `om_core_init()`。作用：完成框架核心状态初始化。
4. 调用 `osal_thread_create(...)`。作用：把业务入口注册到调度体系。
5. 调用 `osal_kernel_start()`。作用：启动调度器，让已创建任务真正运行。

## 4. 错误保护与返回值判断
- 触发条件：线程创建失败。
  判定方式：`osal_thread_create(...) != OSAL_OK`。
  处理动作：立即返回错误码，不继续启动内核。
- 触发条件：内核启动失败。
  判定方式：`osal_kernel_start() != OSAL_OK`。
  处理动作：返回错误码并保留现场，便于调试。

### 复杂点说明
`osal_kernel_start()` 之后通常不会再回到 `main` 正常路径，因此所有关键资源与线程应在启动前准备完成。

## 5. 标准使用片段
```c
#include "core/om_cpu.h"
#include "osal/osal.h"

static void app_thread(void* arg)
{
    (void)arg;
    for (;;) {
        (void)osal_sleep_ms(10u);
    }
}

int main(void)
{
    OsalThread* app = NULL;
    OsalThreadAttr attr = {"app", 1024u * OSAL_STACK_WORD_BYTES, 2u};
    OsalStatus ret;

    om_board_init();
    om_core_init();

    ret = osal_thread_create(&app, &attr, app_thread, NULL);
    if (ret != OSAL_OK) {
        return -1;
    }

    ret = osal_kernel_start();
    if (ret != OSAL_OK) {
        return -2;
    }

    return 0;
}
```

## 6. 源码探索路径
- 头文件：
  - `oh-my-robot-framework/lib/include/core/om_cpu.h`
  - `oh-my-robot-framework/lib/osal/include/osal/osal_thread.h`
- 样例：
  - `oh-my-robot-framework/samples/osal/osal_thread/main.c`
- 实现：
  - `oh-my-robot-framework/platform/bsp/boards/rm-a-board/source/core/bsp_cpu.c`
  - `oh-my-robot-framework/platform/osal/freertos/osal_thread_freertos.c`

## 7. 本节完成检查
- 能写出正确启动顺序并解释每步作用。
- 启动路径已包含可执行错误分支。
