#🟦 STM32F407 Bare-Metal Project (Custom Startup + Linker Script + GCC Toolchain)

This project demonstrates a fully bare-metal firmware setup for the STM32F407 microcontroller:

Custom startup.s (vector table + Reset_Handler)

Custom linker.ld (memory layout)

Minimal main.c

Built entirely with ARM GCC toolchain

No HAL, no CMSIS, no CubeIDE

This is the best way to learn how Cortex-M4 boots, how memory is initialized, and how C code begins executing on real hardware.

📁 Project Structure
/project-root
 ├── main.c          // Application code (LED blink or test code)
 ├── startup.s       // Vector table + Reset_Handler + .data/.bss initialization
 ├── linker.ld       // Memory layout for STM32F407
 ├── Makefile        // (optional) automated build system
 └── README.md

🚀 Features

✔ Custom vector table placed at 0x08000000

✔ Pure assembly Reset_Handler

✔ Manual .data copy and .bss zeroing

✔ Stack pointer initialized from linker script

✔ No vendor libraries (true bare-metal)

✔ GCC / OpenOCD / ST-Link support

🧠 Requirements

Install:

ARM GNU Toolchain
https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads

(Optional) OpenOCD for flashing/debugging

(Optional) st-flash or STM32CubeProgrammer

🔧 Build Steps (Using arm-none-eabi-gcc)
Compile & Assemble

Compile main application:

arm-none-eabi-gcc -c -mcpu=cortex-m4 -mthumb -O2 main.c -o main.o


Assemble startup file:

arm-none-eabi-gcc -c -mcpu=cortex-m4 -mthumb -O2 startup.s -o startup.o

Link

⚠️ IMPORTANT for PowerShell users: Quote the -Wl arguments.

arm-none-eabi-gcc -mcpu=cortex-m4 -mthumb -nostartfiles "-Wl,-T,linker.ld" "-Wl,--gc-sections" startup.o main.o -o main.elf

Convert ELF → BIN
arm-none-eabi-objcopy -O binary main.elf main.bin

🔧 Debugging & Inspection Tools
Read ELF sections
arm-none-eabi-readelf -S main.elf

Inspect important runtime symbols
arm-none-eabi-nm --defined-only main.elf

Dump vector table
arm-none-eabi-objdump -s -j .isr_vector main.elf

🔥 Flashing to STM32F407
Using st-flash
st-flash write main.bin 0x08000000

Using OpenOCD + GDB

Start OpenOCD:

openocd -f interface/stlink.cfg -f target/stm32f4x.cfg


Open GDB in another terminal:

arm-none-eabi-gdb main.elf


Inside gdb:

(gdb) target extended-remote :3333
(gdb) monitor reset halt
(gdb) load
(gdb) monitor reset init
(gdb) continue

🟦 Git & GitHub Workflow

(Adds version control + publishing your project)

Initialize Local Git Repo
git init

Add Files
git add .

Commit
git commit -m "Initial commit: STM32F407 bare-metal project"

Create GitHub Repo

Go to: https://github.com/new

Enter repository name

Do NOT add README/.gitignore automatically

Create repo

Connect Local Repo to GitHub
git remote add origin https://github.com/<your-username>/<repo>.git
git branch -M main

Push Code
git push -u origin main

🎯 Learning Outcomes

By building this project you learn:

How ARM Cortex-M4 boots from Flash

How vector tables are constructed

How Reset_Handler initializes memory

How .data and .bss are created manually

How linker scripts define embedded memory layouts

How to flash and debug without HAL/SPL

How to use GCC toolchain bare-metal

These are fundamental skills for becoming a professional Firmware Engineer.
