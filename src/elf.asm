; elfinfo - minimal ELF64 header and section inspector (Linux x86-64, NASM)
; Build: ./build.sh
bits 64
default rel

%macro EMIT 2
    lea rsi, [%1]
    mov rdx, %2
    call write_str
%endmacro

%include "io.asm"

section .data
usage_msg: db "usage: elfinfo <elf64-file>", 10
usage_len equ $ - usage_msg

section .text
global _start
_start:
    EMIT usage_msg, usage_len
    mov rax, 60
    mov rdi, 64
    syscall
