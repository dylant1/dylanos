/*
    Multiboot
*/
.set MAGIC , 0xE85250D6
.set I386 ,  0

.section .multiboot
.align 8
multiboot_header:
    .long MAGIC
    .long I386
    .long (multiboot_header_end - multiboot_header)
    .long -(MAGIC + I386 + (multiboot_header_end - multiboot_header))

    .align 8
    .short 0
    .short 0
    .long 8
multiboot_header_end:

/*
    Stack
*/
.set STACK_SIZE , 16384
.section .bss
.align 16
stack_bottom:
    .skip STACK_SIZE
stack_top:

/*
    Run kernel
*/
.section .text
.global _start
_start:
    mov $stack_top, %esp
    call kernel_main

/*
    Shouldnt get here
*/
loop:
    jmp loop
