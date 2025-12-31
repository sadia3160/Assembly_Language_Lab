.model small
.stack 256h

.data

.code
main proc  
    
    ;N input
    mov ah, 1
    int 21h
    mov bl, al   
    sub bl, 48
    
    ;D input
    mov ah, 1
    int 21h
    mov cl, al
    sub cl, 48  
    
    mov bh, 00h  ;converting to 16bit
    mov ax, bx
    
    div cl
    mov bx, ax ;result stored in bx (bh-> rem, bl-> quo)
    
    add bh, 48
    add bl, 48   
    
    ;print
    mov ah, 2
    mov dl, bh
    int 21h
    mov dl, bl
    int 21h
    
    
    
    
    
    
    
    main endp
end main
