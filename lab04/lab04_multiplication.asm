.model small
.stack 256h

.data

.code
main proc   
    
    mov ah, 1
    int 21h
    mov bl, al
    sub bl, 48
    
    mov ah, 1
    int 21h
    sub al, 48      ;store two values in al and bl for multiplication
                    
    mul bl          ;value is stored in ax
    aam             ;adjustment after multiplication (always write after mul)
    mov cx, ax      ;dont keep in ax, move to cx
    add ch, 48
    add cl, 48
    
    
    mov ah, 2
    mov dl, ch 
    int 21h  
    mov dl, cl
    int 21h
    
    
    exit:
       mov ah, 4ch
       int 21h
   
    main endp
end main