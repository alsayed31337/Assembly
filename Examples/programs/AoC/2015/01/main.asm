format ELF64 executable

MAX_INPUT = 8096

include "io/const.inc"
include "io/macro.inc"

segment readable executable
entry main
main:
    open inputFileText, O_READONLY
    readFile rax, inputParenthesis, MAX_INPUT
    xor rax, rax
    xor rdi, rdi
    mov rbx, inputParenthesis
.loop:
    mov rcx, [rbx + rdi]
    cmp cl, 0
    je displayCount
    cmp cl, 40
    je .dec
    inc rax
    jmp .skip
.dec:
    dec rax
    cmp rax, 0
    js .skip
    mov dx, [leftBasementCount]
    cmp rdx, 0
    jne .skip
    mov [leftBasementCount], di
.skip:
    inc rdi
    jmp .loop
displayCount:
    mov rcx, rax
    cdq
    xor rax, rdx
    sub rax, rdx
    cmp rcx, rax
    mov rdx, 45
    mov rcx, 20
    cmove rcx, rdx
    mov [floor], cl
    mov rdi, 4
    mov rcx, 10
    xor rdx, rdx
    ;; TODO: Fix spacing between output message and hyphen and digits 
.loop:
    xor dx,dx
    div cx
    add dl, '0'
    mov [floor + rdi], dl
    dec di
    cmp ax, 0
    jne .loop
displayLeftBasementCount:
    mov rdi, 6
    mov ax, [leftBasementCount]
    dec ax
    mov rcx, 10
    xor rdx, rdx
    ;; TODO: Fix spacing between output message and digits 
.loop:
    xor dx,dx
    div cx
    add dl, '0'
    mov [leftBasement + rdi], dl
    dec di
    cmp ax, 0
    jne .loop
halt:
    write outputFloorMessage, outputFloorMessageSize, 1
    write floor, 6, 1
    write outputBasementMessage, outputBasementMessageSize, 1
    write leftBasement, 8, 1
    exit 0
segment readable writeable
    floor db "     ", 10
    leftBasement db "       ", 10
    leftBasementCount dw 0
    inputParenthesisMessage db 'Parenthesis: '
    inputParenthesisMessageSize = $-inputParenthesisMessage
    outputFloorMessage db 'Floor: '
    outputFloorMessageSize = $-outputFloorMessage
    outputBasementMessage db 'Basement: '
    outputBasementMessageSize = $-outputBasementMessage
    inputFileText db 'input.txt'
    inputParenthesis rb MAX_INPUT