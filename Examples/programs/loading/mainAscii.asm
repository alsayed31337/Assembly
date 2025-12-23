format ELF64 executable

include "io/const.inc"
include "io/macro.inc"

segment readable executable
entry main
main:
    mov byte [spinnerIndex], 0
    write loadingMsg, loadingMsgSize, 1
spinner_loop:
    movzx rbx, byte [spinnerIndex]
    write spinner + rbx, 1, 1
    write space, 2, 1
    mov rcx, 500000000
delay_loop:
    dec rcx
    cmp rcx, 0
    jne delay_loop
    write backspace, 3, 1
    inc byte [spinnerIndex]
    cmp byte [spinnerIndex], 4
    jl continue_spinner
    mov byte [spinnerIndex], 0
continue_spinner:
    jmp spinner_loop
    exit 0
segment readable writeable
    loadingMsg db "Loading ... "
    loadingMsgSize = $-loadingMsg
    backspace db 5 dup(8)
    space db 5 dup(32)
    spinnerIndex rb 1
    spinner db '|', '/', '-', '\', 0