
name "Interrupcion 0ah"

org 100h

mov dx, offset buffer
mov ah, 0ah
int 21h
jmp print

print:
xor bx, bx

mov bl, buffer[1]
mov buffer[bx+2], '$'
mov dx, offset buffer +2
mov ah, 9
int 21h


ret
  buffer db 10,?, 10 dup( ' ' )
  msg db 'Ingrese un numero'



