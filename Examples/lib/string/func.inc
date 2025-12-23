;; TODO:
;; isDigit check if a value is an number

indexOf:
    ; push r9
    xor rax, rax
    mov dl, [rcx]
.loop:
    mov dh, [rbx]
    cmp dl, dh
    je .end
    inc rax
    inc rbx
    jmp .loop
.end:
    sub rbx, rax
    ; pop r9
    ret