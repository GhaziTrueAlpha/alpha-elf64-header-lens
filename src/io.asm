; io.asm - raw syscall output helpers (strings, hex, decimals)
section .data
hexdig: db "0123456789abcdef"

section .bss
hexbuf: resb 16

section .text
write_str:
    ; rsi = pointer, rdx = length
    mov rax, 1
    mov rdi, 1
    syscall
    ret

print_hex:
    ; rax = value, rcx = digit count (1..16)
    push rbx
    push rdx
    push r8
    push rdi
    mov r8, rcx
    lea rdx, [hexdig]
    lea rdi, [hexbuf + 16]
.hloop:
    mov rbx, rax
    and rbx, 15
    mov bl, [rdx + rbx]
    dec rdi
    mov [rdi], bl
    shr rax, 4
    dec rcx
    jnz .hloop
    mov rsi, rdi
    mov rdx, r8
    call write_str
    pop rdi
    pop r8
    pop rdx
    pop rbx
    ret

print_dec:
    ; rax = unsigned value
    push rbx
    push rcx
    push rdx
    push rdi
    lea rdi, [hexbuf + 16]
    xor ebx, ebx
    mov rcx, 10
.dloop:
    xor edx, edx
    div rcx
    add dl, '0'
    dec rdi
    mov [rdi], dl
    inc rbx
    test rax, rax
    jnz .dloop
    mov rsi, rdi
    mov rdx, rbx
    call write_str
    pop rdi
    pop rdx
    pop rcx
    pop rbx
    ret
