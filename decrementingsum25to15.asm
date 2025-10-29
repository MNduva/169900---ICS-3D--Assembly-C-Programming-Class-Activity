%if 0
section .data
    sum db 0              ; variable to hold the sum

section .text
    global _start

_start:
    mov ecx, 25           ; start counting from 25
    mov eax, 0            ; initialize sum = 0

add_loop:
    add eax, ecx          ; add current (ecx) to sum
    dec ecx               ; move to the previous number
    cmp ecx, 14           ; stop when ecx == 14
    jg add_loop           ; if ecx > 14, keep looping

    mov ebx, eax          ; move final sum to ebx (exit code)
    mov eax, 1            ; syscall number for exit
    int 0x80              ; system call (end program)
%endif

    ; You’ll need to run 'echo $?' after executing to see the result.

    
                       ;OR this version below


section .data
    msg db "The sum is: ", 0
    result db "000", 10, 0       ; space for number + newline

section .text
    global _start

_start:
    mov ecx, 25                  ; start number
    mov eax, 0                   ; sum = 0

add_loop:
    add eax, ecx
    dec ecx
    cmp ecx, 14
    jg add_loop                  ; loop until ecx == 15

    ; EAX now holds the total (220)
    mov ebx, eax

    ; Convert number to ASCII (3-digit simple version)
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

    ; print the result (and newline)
    mov eax, 4
    mov ebx, 1
    mov ecx, result
    mov edx, 4
    int 0x80

    ; exit
    mov eax, 1
    xor ebx, ebx
    int 0x80