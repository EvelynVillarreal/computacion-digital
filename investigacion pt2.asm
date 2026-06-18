
name: "INVESTIGACION 2_1 pt2"

org 100h
inicio:      

    mov ah, 09h
    mov dx, offset msg1
    int 21h
    
    mov ah, 09h
    mov dx, offset msg2
    int 21h 
    
    mov ah, 00h
    int 16h    
    mov dl, al
    mov ah, 02h
    int 21h
    sub al, '0'
    mov D, al
    


    mov ah, 09h
    mov dx, offset msg3
    int 21h       
    
    
    mov ah, 0h
    int 16h
    mov dl, al
    mov ah, 02h
    int 21h
    sub al, '0'
    mov U, al

    mov ah, 09h
    mov dx, offset msg4
    int 21h 
    
    mov ah, 0h
    int 16h 
    mov dl, al
    mov ah, 2h
    int 21h
    sub al, '0'
    mov decre, al

    mov ah, 09h
    mov dx, offset msg5
    int 21h  
    
    mov ah, 00h
    int 16h
    mov dl, al
    mov ah, 2h
    int 21h
    sub al, '0'
    mov reps, al

    mov dl, 13
    mov ah, 02h
    int 21h
    mov dl, 10
    mov ah, 02h
    int 21h

    cmp reps, 0
    je fin

ciclo_principal:
    mov A, 0          
    mov al, D
    mov M, al
    mov bl, decre
    mov al, U
    mov N, al
    jmp ciclo1
ciclo2:
    mov N, 10
    mov bh, A
    add N, bh
ciclo1:
    mov dl, M
    add dl, 48
    mov ah, 2
    int 21h
    mov dl, N
    add dl, 48
    int 21h
    mov dl, 13
    mov ah, 2
    int 21h
    mov dl, 10
    int 21h

    sub N, bl

    jns ciclo1

    mov bh, N
    mov A, bh
    dec M
    jns ciclo2

    dec reps
    jnz ciclo_principal

fin:
    ret

D db ?
U db ?

A db 0

M db ?
N db ?

decre db 3
reps db 0

msg1 db "Ingrese los datos necesarios para la cuenta regresiva $"
msg2 db 13,10,"Ingrese las decenas (0-9): $"
msg3 db 13,10,"Ingrese las unidades (0-9): $"
msg4 db 13,10,"Ingrese el decremento (0-9): $"
msg5 db 13,10,"Cuantas veces quiere que se repita el bucle: $"