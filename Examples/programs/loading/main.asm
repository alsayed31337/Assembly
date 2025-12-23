format ELF64 executable

include "io/const.inc"
include "io/macro.inc"

segment readable executable
entry main
main:
    mov byte [spinnerIndex], 0
    write space, 2, 1
spinner_loop:
    mov bl, [spinnerIndex]
    write spinner + rbx, 3, 1
    write space, 2, 1
    mov rcx, 500000000
delay_loop:
    dec rcx
    cmp rcx, 0
    jne delay_loop
    write backspace, 3, 1
    add [spinnerIndex], 3
    cmp [spinnerIndex], spinnerSize
    jl continue_spinner
    mov [spinnerIndex], 0
continue_spinner:
    jmp spinner_loop
segment readable writeable
    backspace db 5 dup(8)
    space db 5 dup(32)
    spinnerIndex rb 1
    spinner db "▁▂▃▄▅▆▇█▇▆▅▄▃"
    spinnerSize = $-spinner