; elfinfo - minimal ELF64 header and section inspector (Linux x86-64, NASM)
; Build: ./build.sh    Usage: ./elfinfo [--help] <elf64-file>
bits 64
default rel

%define SYS_read  0
%define SYS_open  2
%define SYS_close 3
%define SYS_exit  60
%define BUFSZ     1048576
%define MAXSECS   48

%macro EMIT 2
    lea rsi, [%1]
    mov rdx, %2
    call write_str
%endmacro

%include "io.asm"

section .bss
buf:         resb BUFSZ
file_len:    resq 1
sec_count:   resq 1
strtab_ptr:  resq 1
strtab_size: resq 1

section .data
nl: db 10
usage_msg: db "usage: elfinfo [--help] <elf64-file>", 10
usage_len equ $ - usage_msg
open_err: db "elfinfo: open failed", 10
open_err_len equ $ - open_err
read_err: db "elfinfo: read failed", 10
read_err_len equ $ - read_err
not_elf: db "elfinfo: not an ELF64 little-endian file", 10
not_elf_len equ $ - not_elf
msg_class: db "class:    ELF64", 10
msg_class_len equ $ - msg_class
lbl_type: db "type:     0x"
lbl_type_len equ $ - lbl_type
lbl_machine: db "machine:  0x"
lbl_machine_len equ $ - lbl_machine
lbl_entry: db "entry:    0x"
lbl_entry_len equ $ - lbl_entry
lbl_phoff: db "phoff:    0x"
lbl_phoff_len equ $ - lbl_phoff
lbl_shoff: db "shoff:    0x"
lbl_shoff_len equ $ - lbl_shoff
lbl_phnum: db "phnum:    "
lbl_phnum_len equ $ - lbl_phnum
lbl_shnum: db "shnum:    "
lbl_shnum_len equ $ - lbl_shnum
lbl_shstrndx: db "shstrndx: "
lbl_shstrndx_len equ $ - lbl_shstrndx
lbl_secsum: db "sections: "
lbl_secsum_len equ $ - lbl_secsum
sec_prefix: db "  ["
sec_prefix_len equ $ - sec_prefix
sec_mid: db "] "
sec_mid_len equ $ - sec_mid
sec_size: db " size=0x"
sec_size_len equ $ - sec_size
sec_off: db " off=0x"
sec_off_len equ $ - sec_off
sec_pad: times 20 db ' '
sec_pad_len equ 20
bad_name: db "<bad>"
bad_name_len equ $ - bad_name
msg_too_many: db "  (listing truncated)", 10
msg_too_many_len equ $ - msg_too_many
msg_bad_table: db "  (section table out of range)", 10
msg_bad_table_len equ $ - msg_bad_table

section .text
global _start
_start:
    mov rax, [rsp]                  ; argc
    cmp rax, 2
    jl .usage
    mov rdi, [rsp + 16]             ; argv[1]
    cmp byte [rdi], '-'
    jne .open
    cmp byte [rdi + 1], 'h'
    je .help
    cmp byte [rdi + 1], '-'
    jne .open
    cmp byte [rdi + 2], 'h'
    je .help
.open:
    mov rax, SYS_open
    xor esi, esi                    ; O_RDONLY
    xor edx, edx
    syscall
    test rax, rax
    js .open_fail
    mov r12, rax                    ; fd
    xor r13, r13                    ; total bytes read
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
    cmp r13, 64
    jb .bad_elf
    lea r14, [buf]
    cmp dword [r14], 0x464c457f     ; 0x7f 'E' 'L' 'F'
    jne .bad_elf
    cmp byte [r14 + 4], 2           ; ELFCLASS64
    jne .bad_elf
    cmp byte [r14 + 5], 1           ; ELFDATA2LSB
    jne .bad_elf
    EMIT msg_class, msg_class_len
    EMIT lbl_type, lbl_type_len
    movzx rax, word [r14 + 16]
    mov rcx, 4
    call print_hex
    EMIT nl, 1
    EMIT lbl_machine, lbl_machine_len
    movzx rax, word [r14 + 18]
    mov rcx, 4
    call print_hex
    EMIT nl, 1
    EMIT lbl_entry, lbl_entry_len
    mov rax, [r14 + 24]
    mov rcx, 16
    call print_hex
    EMIT nl, 1
    EMIT lbl_phoff, lbl_phoff_len
    mov rax, [r14 + 32]
    mov rcx, 16
    call print_hex
    EMIT nl, 1
    EMIT lbl_shoff, lbl_shoff_len
    mov rax, [r14 + 40]
    mov rcx, 16
    call print_hex
    EMIT nl, 1
    EMIT lbl_phnum, lbl_phnum_len
    movzx rax, word [r14 + 56]
    call print_dec
    EMIT nl, 1
    EMIT lbl_shnum, lbl_shnum_len
    movzx rax, word [r14 + 60]
    call print_dec
    EMIT nl, 1
    EMIT lbl_shstrndx, lbl_shstrndx_len
    movzx rax, word [r14 + 62]
    call print_dec
    EMIT nl, 1
    EMIT lbl_secsum, lbl_secsum_len
    movzx rax, word [r14 + 60]
    call print_dec
    EMIT nl, 1
    call list_sections
    xor edi, edi
    jmp .exit
.help:
    EMIT usage_msg, usage_len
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
    jmp .exit
.bad_elf:
    EMIT not_elf, not_elf_len
    mov edi, 65
.exit:
    mov rax, SYS_exit
    syscall

%include "sections.asm"
