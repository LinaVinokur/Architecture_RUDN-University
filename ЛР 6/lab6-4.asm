;--------------------------------
; Программа вычисления выражения
;--------------------------------

%include 'in_out.asm'   ; подключение внешнего файла

SECTION .data

    msg     DB 'Введите x: ', 0
    res     DB 'Результат: ', 0

SECTION .bss
    x   RESB 10

SECTION .text
GLOBAL _start
_start:

    mov eax, msg    ; вызов подпрограммы печати
    call sprint     ; сообщения 'Введите x: '
    
    mov ecx, x      ; вызов подпрограммы чтения
    mov edx, 10     ; пользовательского ввода
    call sread      ; в буфер x
    
    mov eax, x  ; вызов подпрограммы преобразования
    call atoi   ; ASCII кода в число, `eax=x`
    
    ; ---- Вычисление выражения
    mov ebx,eax     ; EBX=EAX
    mul ebx         ; EAX=EAX*EBX
    mul ebx         ; EAX=EAX*EBX
    mov ebx,2       ; EBX=2
    div ebx         ; EAX=EAX/2
    inc eax         ; EAX=EAX+1
    mov edi,eax     ; запись результата вычисления в 'edi'
    
    ; ---- Вывод результата на экран
    
    mov eax,res     ; вызов подпрограммы печати
    call sprint     ; сообщения 'Результат: '
    mov eax,edi     ; вызов подпрограммы печати значения
    call iprintLF   ; из 'edi' в виде символов

    call quit       ; вызов подпрограммы завершения
    
