%include 'in_out.asm'

SECTION .data
    msg: DB 'Результат: ',0

SECTION .bss
    result: RESB 80

SECTION .text
GLOBAL _start
_start:

    ; ---- Вычисление выражения (3+2)*4+5
    mov ebx,3     ; ebx = 3
    mov eax,2     ; eax = 5
    add ebx,eax   ; ebx = 5
    mov eax,ebx
    mov ecx,4     ; ecx = 4
    mul ecx       ; eax = 5 * 4 = 20
    add eax,5     ; eax = 20 + 5 = 25
    mov edi,eax   ; edi = 25

    mov [result],edi

    ; ---- Вывод результата на экран
    mov eax,msg
    call sprint
    mov eax,[result]
    call iprintLF

    call quit
