{
    depfiles_format = "gcc",
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-Ioh-my-robot-framework\lib\async\include]],
            [[-Ioh-my-robot-framework\lib\systems\include]],
            [[-Ioh-my-robot-framework\lib\drivers\include]],
            [[-Ioh-my-robot-framework\lib\sync\include]],
            [[-Ioh-my-robot-framework\lib\osal\include]],
            [[-Ioh-my-robot-framework\lib\include]],
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\"",
            "-DOM_OSAL_EVENT_FLAGS_USABLE_MASK=0x00FFFFFFu",
            "-mcpu=cortex-m4",
            "-mthumb",
            "-mfpu=fpv4-sp-d16",
            "-mfloat-abi=hard"
        }
    },
    files = {
        [[a-board-function-test\source\test.c]]
    },
    depfiles = "test.o: a-board-function-test\\source\\test.c  a-board-function-test\\source\\../include/test.h  oh-my-robot-framework\\lib\\include/core/om_cpu.h  oh-my-robot-framework\\lib\\include/core/om_config.h  oh-my-robot-framework\\lib\\include/core/om_def.h  oh-my-robot-framework\\lib\\include/port/om_port_compiler.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/model/device.h  oh-my-robot-framework\\lib\\include/atomic/atomic_simple.h  oh-my-robot-framework\\lib\\include/atomic/atomic.h  oh-my-robot-framework\\lib\\include/atomic/atomic_base.h  oh-my-robot-framework\\lib\\include/core/data_struct/corelist.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/peripheral/can/pal_can_dev.h  oh-my-robot-framework\\lib\\include/core/data_struct/bitmap.h  oh-my-robot-framework\\lib\\include/atomic/atomic.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_timer.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_config.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_port.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/peripheral/serial/pal_serial_dev.h  oh-my-robot-framework\\lib\\include/core/data_struct/ringbuffer.h  oh-my-robot-framework\\lib\\sync\\include/sync/completion.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_sem.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_thread.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_event.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_mutex.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_queue.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_sem.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_thread.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_time.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_timer.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_config.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_time.h\
"
}