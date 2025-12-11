ENTRY ( Reset_Handler )
MEMORY
{
   FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 1024K
   RAM   (xrw) : ORIGIN = 0x20000000, LENGTH = 128K
  
}
_estack = ORIGIN(RAM) + LENGTH(RAM);   /* initial stack pointer (top of RAM) */

SECTIONS
{
    .isr_vector :
  {
     . = ALIGN(4);
    KEEP(*(.isr_vector))     /* startup.s must place vector here (first word = _estack) */
    . = ALIGN(4);
  } > FLASH
  
  /* Code and read-only data in flash */
  .text :
  {
     . = ALIGN(4);
    *(.text*)
    *(.rodata*)
    KEEP(*(.init))
    KEEP(*(.fini))
    . = ALIGN(4);
  }>FLASH
__etext = ADDR(.text) + SIZEOF(.text);
  
   /* Initialized data: load in flash, run-time in RAM */
  .data : AT(ADDR(.text) + SIZEOF(.text))
  {
    . = ALIGN(4);
    _sdata = .;
    *(.data*)
    . = ALIGN(4);
    _edata = .;
  } > RAM
   /* Uninitialized data (zeroed at startup) */
  .bss (NOLOAD) :
  {
    . = ALIGN(4);
    _sbss = .;
    *(.bss*)
    *(COMMON)
    . = ALIGN(4);
    _ebss = .;
  } > RAM
}