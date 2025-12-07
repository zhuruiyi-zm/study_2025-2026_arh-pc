%include 'in_out.asm'

SECTION .data
    msg: DB 'Введите x: ',0
    result: DB 'f(x)=30x-11=',0

SECTION .bss
    x: RESB 80
    res: RESB 80

SECTION .text
GLOBAL _start
_start:

    mov eax, msg
    call sprint

    mov ecx, x
    mov edx, 80
    call sread

    mov eax, x
    call atoi         ; eax = x

    call _calculate_fx

    mov eax, result
    call sprint
    mov eax, [res]
    call iprintLF

    call quit

_calculate_fx:
    push ebx
    push edx

    mov ebx, 30
    mul ebx       ; eax = x * 30

    sub eax, 11   ; eax = 30x - 11

    mov [res], eax

    pop edx
    pop ebx

    ret
