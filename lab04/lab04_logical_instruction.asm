.model small
.stack 256h

.data
.code
main proc    
    
    ;perform 01h OR 02h
    mov bl, 01h
    mov cl, 02h
    
    or bl, cl  ;result will be stored in bl 
    ;and bl, cl
    ;xor bl, cl
    ;not bl
    ;not cl 
    
    mov ah, 2
    mov dl, bl
    int 21h
    
    
    
    
    
    main endp
end main