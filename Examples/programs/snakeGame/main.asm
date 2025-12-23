format ELF64 executable

include "io/const.inc"
include "io/macro.inc"

include "string/macro.inc"
include "string/func.inc"

include "cursor/macro.inc"

segment readable executable
entry main
main:
    ; mov rax, 55
    ; mov rbx, 0
    ; mov rcx, 4
    ; syscall

    ; mov rsi, rax
    ; mov rax, 55
    ; mov rbx, 0
    ; mov rcx, 4
    ; or rsi, 04000h
    ; mov rdx, rsi
    ; syscall

    write ClearTerm, ClearTermSize, 1, 0
    mov r15, topWall
    mov r12b, 40
    call loopWriting
    write newLine, 1, 1, 0

    mov r13b, 10
.xSideLoop:
    call xSide
    dec r13b
    cmp r13b, 0
    jne .xSideLoop

    mov r15, topWall
    mov r12b, 40
    call loopWriting
    write newLine, 1, 1, 0

.gameLoop:
    itoa [playerPos]
    mov word [tempPos], ax

    itoa [playerPos+1]
    mov word [tempPos+2], ax

    setCursor tempPos, tempPos+2
    write player, 3, 1, 0

    mov word [tempPos], '50'
    mov word [tempPos+2], '01'
    setCursor tempPos, tempPos+2
    mov rcx, 500000000
    call sleep
    ; readFd buffer, 1
    
    itoa [playerPos]
    mov word [cursorPos+2], ax
    
    itoa [playerPos+1]
    mov word [cursorPos+5], ax

    write cursorPos, cursorPosSize, 1, 0
    write space, 1, 1, 0

    call moveDirection
    call safeMove

    jmp .gameLoop
halt:
    mov word [tempPos], '50'
    mov word [tempPos+2], '01'
    setCursor tempPos, tempPos+2
    exit 0
sleep:
    loop sleep
    ret
loopWriting:
.loop:
    write r15, 1, 1, 0
    dec r12b
    cmp r12b, 0
    jne .loop
    ret
xSide:
    write sideWall, 1, 1, 0
    mov r12b, 38
.loop:
    write space, 1, 1, 1
    dec r12b
    cmp r12b, 0
    jne .loop
    write sideWall, 1, 1, 1
    write newLine, 1, 1, 1
    ret
changeDirection:
    ret
moveDirection:
    cmp [direction], 2
    je .up
    jg .down
    cmp [direction],1
    je .right
.left:
    sub [playerPos+1],1
    mov qword [player], "⬅"
    jmp .end
.right:
    add [playerPos+1],1
    mov qword [player], "⮕"
    jmp .end
.down:
    add [playerPos],1
    mov qword [player], "⬇"
    jmp .end
.up:
    sub [playerPos],1
    mov qword [player], "⬆"
    jmp .end
.end:
    ret
safeMove:
    ; itoa [minPos]
    ; mov word [tempPos], ax
    ; write tempPos, 2, 1, 0
    ; exit 0

    mov r14b, [playerPos]
    mov r15b, [playerPos+1]
    cmp r14b, [minPos]
    jle gameOver
    cmp r15b, [minPos+1]
    jle gameOver
    cmp r14b, [maxPos]
    jge gameOver
    cmp r15b, [maxPos+1]
    jge gameOver
.end:
    ret
gameOver:
    jmp halt
segment readable writeable
    tempPos rw 2
    ClearTerm: db   27,"[H",27,"[2J"    ; <ESC> [H <ESC> [2J
    ClearTermSize = $-ClearTerm
    cursorPos db 0x1B, '[07;07H'
    cursorPosSize = $-cursorPos
    playerPos db 8, 10
    player db "⮕", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    minPos db 1, 1
    maxPos db 12, 39
    sideWall db "|"
    topWall db "-"
    space db " "
    newLine db 10
    direction db 1
    buffer db 0