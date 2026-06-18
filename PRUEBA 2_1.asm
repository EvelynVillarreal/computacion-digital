org 100h

ordenar: 

    mov al, Letra1
    cmp al, Letra2
    jle comp2           
    mov bl, Letra2
    mov Letra1, bl
    mov Letra2, al
    mov al, Num1
    mov bl, Num2
    mov Num1, bl
    mov Num2, al

comp2:
    ; Comparar 2 y 3
    mov al, Letra2
    cmp al, Letra3
    jle comp3           
    mov bl, Letra3
    mov Letra2, bl
    mov Letra3, al
    mov al, Num2
    mov bl, Num3
    mov Num2, bl
    mov Num3, al

comp3:
    ; Comparar 3 y 4
    mov al, Letra3
    cmp al, Letra4
    jle comp4           
    mov bl, Letra4
    mov Letra3, bl
    mov Letra4, al
    mov al, Num3
    mov bl, Num4
    mov Num3, bl
    mov Num4, al

comp4:
    ; SEGUNDA PASADA
    ; Comparar 1 y 2
    mov al, Letra1
    cmp al, Letra2
    jle comp5           
    mov bl, Letra2
    mov Letra1, bl
    mov Letra2, al
    mov al, Num1
    mov bl, Num2
    mov Num1, bl
    mov Num2, al

comp5:
    ; Comparar 2 y 3
    mov al, Letra2
    cmp al, Letra3
    jle comp6           
    mov bl, Letra3
    mov Letra2, bl
    mov Letra3, al
    mov al, Num2
    mov bl, Num3
    mov Num2, bl
    mov Num3, al

comp6:
    ;  TERCERA PASADA 
    ; Comparar 1 y 2
    mov al, Letra1
    cmp al, Letra2
    jle imprimir           
    mov bl, Letra2
    mov Letra1, bl
    mov Letra2, al
    mov al, Num1
    mov bl, Num2
    mov Num1, bl
    mov Num2, al

imprimir:
    ; IMPRIMIR POSICION 1
    mov ah, 09h
    mov dx, offset msg  
    int 21h
    mov ah, 02h
    mov dl, Num1
    int 21h
    mov dl, 32      ; Espacio en blanco
    int 21h
    mov dl, Letra1
    int 21h
    
    ; Salto de linea
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h

    ; IMPRIMIR POSICION 2
    mov ah, 09h
    mov dx, offset msg  
    int 21h
    mov ah, 02h
    mov dl, Num2
    int 21h
    mov dl, 32
    int 21h
    mov dl, Letra2
    int 21h
    
    ; Salto de linea
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h

    ; IMPRIMIR POSICION 3
    mov ah, 09h
    mov dx, offset msg  
    int 21h
    mov ah, 02h
    mov dl, Num3
    int 21h
    mov dl, 32
    int 21h
    mov dl, Letra3
    int 21h
    
    ; Salto de linea
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h

    ;  IMPRIMIR POSICION 4 
    mov ah, 09h
    mov dx, offset msg  
    int 21h
    mov ah, 02h
    mov dl, Num4
    int 21h
    mov dl, 32
    int 21h
    mov dl, Letra4
    int 21h

ret

Letra1 db 'C'
Letra2 db 'Z'
Letra3 db 'A'
Letra4 db 'L'

Num1 db '1'
Num2 db '2'
Num3 db '3'
Num4 db '4'

msg db 'Letra$'