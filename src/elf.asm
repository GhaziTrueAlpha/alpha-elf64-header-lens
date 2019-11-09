; elfinfo - minimal ELF64 header and section inspector (Linux x86-64, NASM)
; Build: ./build.sh
bits 64
default rel

section .data
usage_msg: db "usage: elfinfo <elf64-file>", 10
usage_len equ $ - usage_msg

section .text
global _start
_start:
    mov rax, 1
    mov rdi, 1
    lea rsi, [usage_msg]
    mov rdx, usage_len
    syscall
    mov rax, 60
    mov rdi, 64
    syscall
