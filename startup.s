/* startup.s - minimal startup for STM32F407 (Cortex-M4, GNU assembler)
   Fixed: copy/zero loops use CMP + branch instead of conditional-suffixed LDR/STR
*/

    .syntax unified
    .cpu cortex-m4
    .thumb

    .section .isr_vector,"a",%progbits
    .align  2
    .word   _estack
    .word   Reset_Handler
    .word   NMI_Handler
    .word   HardFault_Handler
    .word   MemManage_Handler
    .word   BusFault_Handler
    .word   UsageFault_Handler
    .word   0
    .word   0
    .word   0
    .word   0
    .word   SVC_Handler
    .word   DebugMon_Handler
    .word   0
    .word   PendSV_Handler
    .word   SysTick_Handler

    /* optional IRQ placeholders (list more if required) */
    .word   WWDG_IRQHandler
    .word   PVD_IRQHandler
    .word   TAMPER_IRQHandler
    .word   RTC_IRQHandler

    .section .text.Reset_Handler,"ax",%progbits
    .align  1
    .thumb_func
    .global Reset_Handler
Reset_Handler:
    /* disable interrupts during init */
    cpsid   i

    /* Optional: enable FPU if needed (uncomment if using floats) */
    /* LDR r0, =0xE000ED88
       LDR r1, [r0]
       ORR r1, r1, #(0xF << 20)
       STR r1, [r0]
       DSB
       ISB
    */

    /* ---------- Copy .data from flash (LMA __etext) to RAM (.data region) ---------- */
    LDR   r0, =__etext    /* source address in flash (word-aligned) */
    LDR   r1, =_sdata     /* dest start in RAM */
    LDR   r2, =_edata     /* dest end in RAM */

copy_loop:
    CMP   r1, r2          /* while (r1 < r2) */
    BCS   copy_done       /* BCS (>=) handles unsigned compare */
    LDR   r3, [r0], #4    /* load word from flash and post-increment source */
    STR   r3, [r1], #4    /* store to RAM and post-increment dest */
    B     copy_loop
copy_done:

    /* ---------- Zero .bss ---------- */
    LDR   r1, =_sbss
    LDR   r2, =_ebss

zero_loop:
    CMP   r1, r2
    BCS   zero_done
    MOV   r3, #0
    STR   r3, [r1], #4
    B     zero_loop
zero_done:

    /* Optional: call SystemInit (clock setup) if present */
    ; BL    SystemInit

    /* re-enable interrupts */
    cpsie  i

    /* call main */
    BL    main

hang:
    B hang

    /* ========== default weak handlers ========== */
    .section .text.handlers,"ax",%progbits

    .weak NMI_Handler
NMI_Handler:
    B .

    .weak HardFault_Handler
HardFault_Handler:
    B .

    .weak MemManage_Handler
MemManage_Handler:
    B .

    .weak BusFault_Handler
BusFault_Handler:
    B .

    .weak UsageFault_Handler
UsageFault_Handler:
    B .

    .weak SVC_Handler
SVC_Handler:
    B .

    .weak DebugMon_Handler
DebugMon_Handler:
    B .

    .weak PendSV_Handler
PendSV_Handler:
    B .

    .weak SysTick_Handler
SysTick_Handler:
    B .

    .weak WWDG_IRQHandler
WWDG_IRQHandler:
    B .

    .weak PVD_IRQHandler
PVD_IRQHandler:
    B .

    .weak TAMPER_IRQHandler
TAMPER_IRQHandler:
    B .

    .weak RTC_IRQHandler
RTC_IRQHandler:
    B .
    .weak SystemInit
SystemInit:
    bx lr
/* End of file */