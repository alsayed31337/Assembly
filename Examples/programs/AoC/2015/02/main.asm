format ELF64 executable

MAX_INPUT = 8096

include "io/const.inc"
include "io/macro.inc"

segment readable executable
entry main
main:
    open inputFileText, O_READONLY
    readFile rax, inputParenthesis, MAX_INPUT 
    write inputParenthesis, MAX_INPUT, 1
halt:
    exit 0
segment readable writeable
    inputFileText db 'input.txt'
    inputParenthesis rb MAX_INPUT