section .text
    global factorial

factorial:
    mov rax, 1           ; result = 1
    cmp rdi, 1
    jle done             ; if n <= 1, return 1

loop_start:
    imul rax, rdi        ; rax *= rdi
    dec rdi              ; n--
    cmp rdi, 1
    jg loop_start

done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits