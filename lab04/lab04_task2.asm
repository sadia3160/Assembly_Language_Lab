.model small
.stack 256h

.data    
a db ?
b db ?

.code
main proc
    mov ax, @data
    mov ds, ax 
    
    mov ah, 1
    int 21h
    mov a, al 
    sub a, 48
    
    mov ah, 1
    int 21h
    mov b, al
    sub b, 48   
    
    mov bl, a
    mov cl, b
    
    add bl, cl ;add a, b is wrong bcz add reg1, reg2 valid syntax for add 
    
    mov ah, 2
    mov dl, bl
    add dl, 48
    int 21h
        
    
    main endp
end main