
name: "uso de PROC en TALLER 2_1"

org 100h  

inicio:

mov bl, 9        ; decenas

ciclo_decenas:
    mov bh, 9    ; unidades

ciclo_unidades:

    ; Mostrar decena
    mov dl, bl
    add dl, '0'
    mov ah, 02h
    int 21h

    ; Mostrar unidad
    mov dl, bh
    add dl, '0'
    mov ah, 02h
    int 21h

    ; Salto de linea
    call p1

    ; Verificar si llego a 00
    cmp bl, 0
    jne continuar

    cmp bh, 0
    je fin

continuar:
    dec bh
    cmp bh, -1
    jne ciclo_unidades

    mov bh, 9
    dec bl
    jmp ciclo_unidades

fin: 
    jmp inicio
    ret  

p1 PROC

    push ax
    push dx

    mov dl, 13
    mov ah, 02h
    int 21h

    mov dl, 10
    mov ah, 02h
    int 21h

    pop dx
    pop ax
    ret

p1 ENDP