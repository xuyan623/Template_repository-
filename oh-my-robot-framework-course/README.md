# oh-my-robot-framework API 使用教程

本课程面向 `oh-my-robot-framework` 使用者，聚焦“如何正确调用 API”。

- 不讲实现细节推导，只讲调用流程、边界和错误保护。
- 每节统一 7 段结构：目标、前置、步骤、错误保护、标准代码、探索路径、完成检查。
- 每节都提供 3 类路径：头文件 / 样例 / 实现。

## 学习建议

1. 先学 `CH01` 与 `CH02`，建立 OSAL 与同步原语心智模型。
2. 再学 `CH03~CH06`，理解 core、数据结构、算法、设备模型与 PAL。
3. 最后学 `CH07~CH08`，进入电机驱动与系统模块。

## 章节索引

- [CH00-总览与写法/CH00-L01-课程导航与学习路径.md](CH00-总览与写法/CH00-L01-课程导航与学习路径.md)
- [CH00-总览与写法/CH00-L02-统一教程模板与代码探索方法.md](CH00-总览与写法/CH00-L02-统一教程模板与代码探索方法.md)
- [CH01-OSAL系统抽象层/CH01-L01-启动顺序与内核启动API.md](CH01-OSAL系统抽象层/CH01-L01-启动顺序与内核启动API.md)
- [CH01-OSAL系统抽象层/CH01-L02-线程管理API.md](CH01-OSAL系统抽象层/CH01-L02-线程管理API.md)
- [CH01-OSAL系统抽象层/CH01-L03-时间与周期调度API.md](CH01-OSAL系统抽象层/CH01-L03-时间与周期调度API.md)
- [CH01-OSAL系统抽象层/CH01-L04-事件标志API.md](CH01-OSAL系统抽象层/CH01-L04-事件标志API.md)
- [CH01-OSAL系统抽象层/CH01-L05-互斥锁API.md](CH01-OSAL系统抽象层/CH01-L05-互斥锁API.md)
- [CH01-OSAL系统抽象层/CH01-L06-信号量API.md](CH01-OSAL系统抽象层/CH01-L06-信号量API.md)
- [CH01-OSAL系统抽象层/CH01-L07-队列API.md](CH01-OSAL系统抽象层/CH01-L07-队列API.md)
- [CH01-OSAL系统抽象层/CH01-L08-定时器与综合同步用法.md](CH01-OSAL系统抽象层/CH01-L08-定时器与综合同步用法.md)
- [CH02-同步原语Sync/CH02-L01-Completion完成量API.md](CH02-同步原语Sync/CH02-L01-Completion完成量API.md)
- [CH03-核心基础Core/CH03-L01-核心初始化与返回码约定.md](CH03-核心基础Core/CH03-L01-核心初始化与返回码约定.md)
- [CH03-核心基础Core/CH03-L02-端口抽象中断与原子能力入口.md](CH03-核心基础Core/CH03-L02-端口抽象中断与原子能力入口.md)
- [CH04-数据结构DataStruct/CH04-L01-RingBuffer环形缓冲区API.md](CH04-数据结构DataStruct/CH04-L01-RingBuffer环形缓冲区API.md)
- [CH04-数据结构DataStruct/CH04-L02-Bitmap位图资源管理API.md](CH04-数据结构DataStruct/CH04-L02-Bitmap位图资源管理API.md)
- [CH04-数据结构DataStruct/CH04-L03-CoreList与AvlTree容器API.md](CH04-数据结构DataStruct/CH04-L03-CoreList与AvlTree容器API.md)
- [CH05-算法Algorithm/CH05-L01-CRC校验API.md](CH05-算法Algorithm/CH05-L01-CRC校验API.md)
- [CH05-算法Algorithm/CH05-L02-PID控制器API.md](CH05-算法Algorithm/CH05-L02-PID控制器API.md)
- [CH06-设备模型与PAL/CH06-L01-Device设备模型API.md](CH06-设备模型与PAL/CH06-L01-Device设备模型API.md)
- [CH06-设备模型与PAL/CH06-L02-串口PAL接口API.md](CH06-设备模型与PAL/CH06-L02-串口PAL接口API.md)
- [CH06-设备模型与PAL/CH06-L03-CAN-PAL接口API.md](CH06-设备模型与PAL/CH06-L03-CAN-PAL接口API.md)
- [CH07-电机驱动Motor/CH07-L01-DJI电机驱动API.md](CH07-电机驱动Motor/CH07-L01-DJI电机驱动API.md)
- [CH07-电机驱动Motor/CH07-L02-P1010B直驱电机API.md](CH07-电机驱动Motor/CH07-L02-P1010B直驱电机API.md)
- [CH08-Systems与Services/CH08-L01-Supercap与模块占位接口说明.md](CH08-Systems与Services/CH08-L01-Supercap与模块占位接口说明.md)
