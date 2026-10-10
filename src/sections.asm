; sections.asm - ELF64 section table walker with shstrtab name lookup
list_sections:
    push rbx
    push rbp
    push r15

    movzx rax, word [r14 + 60]      ; e_shnum
    test rax, rax
    jnz .have_shnum
    mov rcx, [r14 + 40]             ; extended numbering: shdr[0].sh_size
    lea rdx, [rcx + 64]
    cmp rdx, [file_len]
    ja .bad_table
    lea rbx, [r14 + rcx]
    mov rax, [rbx + 32]
.have_shnum:
    mov [sec_count], rax
    test rax, rax
    jz .done
    mov rcx, [r14 + 40]             ; e_shoff
    mov rdx, rax
    shl rdx, 6
    add rdx, rcx
    jc .bad_table
    cmp rdx, [file_len]
    ja .bad_table

    movzx r15, word [r14 + 62]      ; e_shstrndx
    cmp r15, rax
    jae .bad_table
    mov rbx, r15
    shl rbx, 6
    add rbx, rcx
    add rbx, r14                    ; shstrtab section header
    mov rbp, [rbx + 24]             ; sh_offset
    mov rdx, [rbx + 32]             ; sh_size
    mov rax, rbp
    add rax, rdx
    jc .bad_table
    cmp rax, [file_len]
    ja .bad_table
    add rbp, r14                    ; shstrtab content base
    mov [strtab_ptr], rbp
    mov [strtab_size], rdx

    xor r15, r15
.sec_loop:
    cmp r15, [sec_count]
    jae .done
    cmp r15, MAXSECS
    jae .truncated
    mov rbx, r15
    shl rbx, 6
    mov rcx, [r14 + 40]
    add rbx, rcx
    add rbx, r14                    ; shdr pointer

    EMIT sec_prefix, sec_prefix_len
    mov rax, r15
    call print_dec
    EMIT sec_mid, sec_mid_len

    mov eax, dword [rbx]            ; sh_name
    cmp rax, [strtab_size]
    jae .bad_name
    mov rbp, [strtab_ptr]
    lea rsi, [rbp + rax]
    mov rdx, [strtab_size]
    sub rdx, rax
    cmp rdx, 24
    jbe .scan_start
    mov rdx, 24
.scan_start:
    xor ecx, ecx
.scan_loop:
    cmp rcx, rdx
    jae .name_ready
    cmp byte [rsi + rcx], 0
    je .name_ready
    inc rcx
    jmp .scan_loop
.name_ready:
    mov r8, rcx
    mov rdx, rcx
    call write_str
    mov rdx, 20
    sub rdx, r8
    jbe .after_name
    lea rsi, [sec_pad]
    call write_str
    jmp .after_name
.bad_name:
    EMIT bad_name, bad_name_len
    mov rdx, 15
    lea rsi, [sec_pad]
    call write_str
.after_name:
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
    pop rbp
    pop rbx
    ret
