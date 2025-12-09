%include 'in_out.asm'

SECTION .data
    prompt db 'Как Вас зовут? ', 0h
    msg db 'Меня зовут ', 0h
    filename db 'name.txt', 0h

SECTION .bss
    name resb 255

SECTION .text
    global _start

_start:
    mov eax, prompt
    call sprint

    mov ecx, name
    mov edx, 255
    call sread

    mov ecx, 0644o     ;rw-r--r--
    mov ebx, filename
    mov eax, 8
    int 80h

    mov esi, eax

    mov eax, msg
    call slen
    mov edx, eax
    mov ecx, msg
    mov ebx, esi
    mov eax, 4     ; sys_write
    int 80h

    mov eax, name
    call slen
    mov edx, eax
    mov ecx, name
    mov ebx, esi
    mov eax, 4     ; sys_write
    int 80h

    mov ebx, esi
    mov eax, 6     ; sys_close
    int 80h

    call quit
