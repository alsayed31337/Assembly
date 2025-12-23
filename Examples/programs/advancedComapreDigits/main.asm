;; Using index of and left to right higher value

format ELF64 executable

include "io/const.inc"
include "io/macro.inc"

include "string/func.inc"
include "string/macro.inc"

segment readable executable
entry main
main:
    write digitPickMessage, digitPickMessageSize, 1
    read firstDigits, 21
    write digitPickMessage, digitPickMessageSize, 1
    read secondDigits, 21

    indexOf secondDigits, newLine
    mov [secondDigitsLength], al

    indexOf firstDigits, newLine
    mov [firstDigitsLength], al

    cmp al, [secondDigitsLength]
    jg greater
    jl lower

    xor rdi,rdi
.loop:
    mov al, [firstDigits+rdi]
    cmp al, [secondDigits+rdi]
    jg greater
    jl lower

    inc rdi
    cmp rdi, rax
    jne .loop
equal:
    write bothDigitEqualMessage, bothDigitEqualMessageSize, 1
    jmp halt
greater:
    write firstDigitGreaterMessage, firstDigitGreaterMessageSize, 1
    jmp halt
lower:
    write secondDigitGreaterMessage, secondDigitGreaterMessageSize, 1
    jmp halt
halt:
    exit 0
segment readable writeable
    digitPickMessage db 'Pick a digit: '
    digitPickMessageSize = $-digitPickMessage
    firstDigitGreaterMessage db 'First digit is greater', 10
    firstDigitGreaterMessageSize = $-firstDigitGreaterMessage
    secondDigitGreaterMessage db 'Second digit is greater', 10
    secondDigitGreaterMessageSize = $-secondDigitGreaterMessage
    bothDigitEqualMessage db 'Both digits are equal', 10
    bothDigitEqualMessageSize = $-bothDigitEqualMessage
    newLine db 10
    firstDigitsLength db 0
    secondDigitsLength db 0
    firstDigits rb 21 ; 20 digits + newLine
    secondDigits rb 21 ; 20 digits + newLine
