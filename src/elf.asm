; elfinfo - minimal ELF64 header and section inspector (Linux x86-64, NASM)
; Build: ./build.sh
bits 64
default rel

%define SYS_read  0
%define SYS_open  2
%define SYS_close 3
%define SYS_exit  60
%define BUFSZ     1048576

%macro EMIT 2
    lea rsi, [%1]
    mov rdx, %2
    call write_str
%endmacro

%include "io.asm"

section .bss
buf:      resb BUFSZ
file_len: resq 1

section .data
usage_msg: db "usage: elfinfo <elf64-file>", 10
usage_len equ $ - usage_msg
open_err: db "elfinfo: open failed", 10
open_err_len equ $ - open_err
read_err: db "elfinfo: read failed", 10
read_err_len equ $ - read_err

section .text
global _start
_start:
    mov rax, [rsp]
    cmp rax, 2
    jl .usage
    mov rdi, [rsp + 16]
    mov rax, SYS_open
    xor esi, esi
    xor edx, edx
    syscall
    test rax, rax
    js .open_fail
    mov r12, rax
    xor r13, r13
.read_loop:
    mov rax, SYS_read
    mov rdi, r12
    lea rsi, [buf]
    add rsi, r13
    mov rdx, BUFSZ
    sub rdx, r13
    jz .read_done
    syscall
    test rax, rax
    js .read_fail
    jz .read_done
    add r13, rax
    jmp .read_loop
.read_done:
    mov rax, SYS_close
    mov rdi, r12
    syscall
    mov [file_len], r13
    xor edi, edi
    jmp .exit
.usage:
    EMIT usage_msg, usage_len
    mov edi, 64
    jmp .exit
.open_fail:
    EMIT open_err, open_err_len
    mov edi, 66
    jmp .exit
.read_fail:
    EMIT read_err, read_err_len
    mov edi, 74
.exit:
    mov rax, SYS_exit
    syscall
