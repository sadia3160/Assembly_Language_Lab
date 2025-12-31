.model small
.stack 256h
.data       

.code
main proc 
    mov al, '3'
    mov bl, '4'
    cmp al, bl
    
    Jg forGreater     ;you can use Jl for lower instead
    mov ah, 2
    mov dl, bl
    int 21h
    jmp exit
    
    forGreater:
    mov ah, 2
    mov dl, al
    int 21h  
    
   
    exit:
    mov ah, 4ch
    int 21h
    
    
    
    
    
    main endp
end main