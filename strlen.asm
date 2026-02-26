section.data
    msg1 db "Enter Srting", 10
    len1 equ $-msg1

    msg2 db "Length of String is: ", 10
    len2 equ $-msg2

    newline db 10

section.bss
    str: resb 100
    length resb 1
    digit resb 1
section.text
    global _start
_start:
    ; Print the prompt message
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, len1
    syscall

    ; Read the input string
    mov rax, 0
    mov rdi, 0
    mov rsi, str
    mov rdx, 100
    syscall

    ; Calculate the length (until newline)
    mov rsi, str
    xor rcx, rcx
count_loop:
    cmp byte [rsi], 10 
    je done_count
    inc rcx 
    inc rsi
    jmp count_loop
done_count:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, len2
    syscall

    ; Convert length to ASCII(single digit)
    mov rax, [length]
    add al, '0'
    mov [digit], al

    ; Print the length
    mov rax, 1
    mov rdi, 1
    mov rsi, digit
    mov rdx, 1
    syscall

    ; New line
    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall
