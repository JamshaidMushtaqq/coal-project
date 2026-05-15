[org 0x100]

section .text
start:
    ; --- Step 1: Clear Everything ---
    mov byte [guess], 0
    xor ax, ax
    xor bx, bx
    xor cx, cx
    xor dx, dx

    ; Display Prompt
    mov dx, prompt
    mov ah, 09h
    int 21h

read_loop:
    mov ah, 01h      ; Get single character
    int 21h

    cmp al, 13       ; If Enter is pressed (ASCII 13)
    je check_guess

    cmp al, '0'      ; Check if it's below '0'
    jb invalid_digit
    cmp al, '9'      ; Check if it's above '9'
    ja invalid_digit

    ; --- Step 2: Build the number carefully ---
    sub al, '0'      ; Convert ASCII to digit (e.g., '5' becomes 5)
    mov cl, al       ; Save digit in CL

    mov al, [guess]  ; Get current total
    mov bl, 10
    mul bl           ; AL = AL * 10
    
    add al, cl       ; Add new digit
    mov [guess], al  ; Store it back
    jmp read_loop

invalid_digit:
    mov dx, invalidMsg
    mov ah, 09h
    int 21h
    jmp start        ; Start over on bad input

check_guess:
    ; Print Newline for clean display
    mov dx, newline
    mov ah, 09h
    int 21h

    mov al, [guess]  ; Final User Guess
    mov bl, [number] ; The Target (169)

    cmp al, bl
    je equal_label
    jb guess_too_low
    ja guess_too_high

guess_too_low:
    ; If Guess (e.g. 100) < Target (169)
    mov dx, moreMsg  ; "Value is More" (Target is higher)
    mov ah, 09h
    int 21h
    jmp start

guess_too_high:
    ; If Guess (e.g. 200) > Target (169)
    mov dx, lessMsg  ; "Value is Less" (Target is lower)
    mov ah, 09h
    int 21h
    jmp start

equal_label:
    mov dx, equalMsg
    mov ah, 09h
    int 21h
    
    ; Exit to DOS
    mov ax, 4c00h
    int 21h

section .data
    number      db 169      ; Target number
    newline     db 13, 10, '$'
    prompt      db 13, 10, 'Enter number (0-255): $'
    lessMsg     db 'Value is Less (Target is smaller)', 13, 10, '$'
    moreMsg     db 'Value is More (Target is bigger)', 13, 10, '$'
    equalMsg    db 'Bingo! Correct Guess!', 13, 10, '$'
    invalidMsg  db 13, 10, 'Invalid input! Use 0-9 only.', 13, 10, '$'
    guess       db 0