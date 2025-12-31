.model small
.stack 256h
.data       
a db "hi $"
b db "hello $"
c db "how are you $"
.code
main proc 
    mov ax, @data
    mov ds, ax
    
    lea dx, a 
    mov ah, 9
    int 21h  
    
    mov ah, 2
    mov dl, 10
    int 21h
    mov dl, 13
    int 21h   
    
    
    lea dx, b 
    mov ah, 9
    int 21h  
    
    mov ah, 2
    mov dl, 10
    int 21h
    mov dl, 13
    int 21h 
    
    
    lea dx, c 
    mov ah, 9
    int 21h
    
    
    
    
    main endp
end main