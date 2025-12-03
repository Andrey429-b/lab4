; hello.asm
; Программа выводит строку "Hello world!"

SECTION .data
    hello:      db "Hello world!", 0x0A
    helloLen:   equ $ - hello

SECTION .text
    global _start

_start:
    ; sys_write (номер 4)
    mov eax, 4          ; write
    mov ebx, 1          ; stdout
    mov ecx, hello      ; адрес строки
    mov edx, helloLen   ; длина строки
    int 0x80

    ; sys_exit (номер 1)
    mov eax, 1          ; exit
    mov ebx, 0          ; код возврата 0
    int 0x80
