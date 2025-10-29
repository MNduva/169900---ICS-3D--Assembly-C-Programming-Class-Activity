%if 0
section .data
    sum db 0              ; var to hold the sum 

section .text
    global _start

_start:
    mov ecx, 15           ; start counting from 15
    mov eax, 0            ; initialize sum = 0

add_loop:
    add eax, ecx          ; add current(ecx) to the sum
    inc ecx               ; move to the next number
    cmp ecx, 26           ; check if we've reached 26
    jl add_loop           ; if ecx < 26, keep looping

    mov ebx, eax          ; move final sum into ebx (exit code, just for reference)
    mov eax, 1            ; syscall number for exit
    int 0x80              ; system call (end program)

%endif
    
    ;U have to run echo $?' after executing the program to see the sum

                       ;OR this version below 


section .data
    msg db "The sum is: ", 0
    result db "000", 10, 0        ; placeholder for sum (and newline)

section .text
    global _start

_start:
    mov ecx, 15                   ; start number
    mov eax, 0                    ; sum = 0

add_loop:
    add eax, ecx
    inc ecx
    cmp ecx, 26
    jl add_loop                   ; loop until 25

    ; EAX now holds sum (220)
    mov ebx, eax

    ; Convert to ASCII (only works for 3-digit numbers)
    mov ecx, result
    add ecx, 2
convert:
    xor edx, edx
    mov eax, ebx
    mov ebx, 10
    div ebx
    add dl, '0'
    mov [ecx], dl
    dec ecx
    mov ebx, eax
    test eax, eax
    jnz convert

    ; print message
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, 12
    int 0x80

    ; print result (number + newline)
    mov eax, 4
    mov ebx, 1
    mov ecx, result
    mov edx, 4
    int 0x80

    ; exit
    mov eax, 1
    xor ebx, ebx
    int 0x80