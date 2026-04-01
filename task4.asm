%include "st_io.inc"

section .data
    xa  dd -2147483645d      ; signed:   0x80000003
    xb  dd 4294967293d       ; unsigned: 0xFFFFFFFD

section .text
    global _start

_start:
    ; --- signed int x++ ---
    mov  eax, [xa]          ; save old value

    ; 32-bit increment using only byte registers (ADD + ADC chain)
    mov  al, byte [xa]
    add  al, 1
    mov  byte [xa], al

    mov  al, byte [xa+1]
    adc  al, 0
    mov  byte [xa+1], al

    mov  al, byte [xa+2]
    adc  al, 0
    mov  byte [xa+2], al

    mov  al, byte [xa+3]
    adc  al, 0
    mov  byte [xa+3], al

    PRINT "signed int: "
    SIGNINT eax
    PRINT " -> "
    SIGNINT [xa]
    PUTCHAR 10

    ; --- unsigned int x++ ---
    mov  eax, [xb]

    mov  al, byte [xb]
    add  al, 1
    mov  byte [xb], al

    mov  al, byte [xb+1]
    adc  al, 0
    mov  byte [xb+1], al

    mov  al, byte [xb+2]
    adc  al, 0
    mov  byte [xb+2], al

    mov  al, byte [xb+3]
    adc  al, 0
    mov  byte [xb+3], al

    PRINT "unsigned int: "
    UNSINT eax
    PRINT " -> "
    UNSINT [xb]
    PUTCHAR 10

    FINISH
