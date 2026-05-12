org 100h

section .data
msg1 db 'Enter Password: $'
granted db 0Dh,0Ah,'Access Granted! $'
denied db 0Dh,0Ah,'Access Denied! $'
newline db 0Dh,0Ah,'$'

password db '1234'   ; correct password
len equ 4

attempts db 3

section .bss
input resb 10

section .text
start:

check_again:

    ; print message
    mov dx, msg1
    mov ah, 09h
    int 21h

    ; take input (character by character)
    mov si, input
    mov cx, len

input_loop:
    mov ah, 01h
    int 21h
    mov [si], al
    inc si
    loop input_loop

    ; compare password
    mov si, input
    mov di, password
    mov cx, len

compare_loop:
    mov al, [si]
    cmp al, [di]
    jne wrong_pass
    inc si
    inc di
    loop compare_loop

    ; correct password
    mov dx, granted
    mov ah, 09h
    int 21h
    jmp exit

wrong_pass:
    dec byte [attempts]

    ; new line
    mov dx, newline
    mov ah, 09h
    int 21h

    cmp byte [attempts], 0
    jne check_again

    ; if attempts finished
    mov dx, denied
    mov ah, 09h
    int 21h

exit:
    mov ah, 4Ch
    int 21h