; sections.asm - ELF64 section table walker (included by elf.asm)
list_sections:
    push rbx
    push r15
    movzx rax, word [r14 + 60]
    mov [sec_count], rax
    test rax, rax
    jz .done
    mov rcx, [r14 + 40]
    mov rdx, rax
    shl rdx, 6
    add rdx, rcx
    cmp rdx, [file_len]
    ja .bad_table
    xor r15, r15
.sec_loop:
    cmp r15, [sec_count]
    jae .done
    cmp r15, MAXSECS
    jae .truncated
    mov rbx, r15
    shl rbx, 6
    add rbx, [r14 + 40]
    add rbx, r14
    EMIT sec_prefix, sec_prefix_len
    mov rax, r15
    call print_dec
    EMIT sec_mid, sec_mid_len
    EMIT sec_size, sec_size_len
    mov rax, [rbx + 32]
    mov rcx, 16
    call print_hex
    EMIT sec_off, sec_off_len
    mov rax, [rbx + 24]
    mov rcx, 16
    call print_hex
    EMIT nl, 1
    inc r15
    jmp .sec_loop
.truncated:
    EMIT msg_too_many, msg_too_many_len
    jmp .done
.bad_table:
    EMIT msg_bad_table, msg_bad_table_len
.done:
    pop r15
    pop rbx
    ret
