; lab4.asm
; Программа выводит на экран строку с ФИО и завершает работу

SECTION .data
    msg:    db "Зайцев Андрей", 0x0A   ; строка с ФИО и перевод строки
    msgLen: equ $ - msg                ; длина строки

SECTION .text
    global _start

_start:
    ; sys_write (номер 4)
    mov eax, 4          ; номер системного вызова write
    mov ebx, 1          ; дескриптор файла 1 — стандартный вывод (stdout)
    mov ecx, msg        ; адрес строки
    mov edx, msgLen     ; длина строки
    int 0x80            ; вызов ядра

    ; sys_exit (номер 1)
    mov eax, 1          ; номер системного вызова exit
    mov ebx, 0          ; код возврата 0 (без ошибок)
    int 0x80            ; вызов ядра для завершения программы
