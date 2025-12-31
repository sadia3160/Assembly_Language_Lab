.model small
.stack 256h 

.data  
a db 45h
b db 6Eh
c db 74h
d db 65h
e db 72h

.code   
main proc 
    mov ax, @data   ; two line code to align code segment and data segment
    mov ds, ax      ; must be stored in data segment register
    
    mov ah, 2       ; output for a
    mov dl, a       
    int 21h 
    
    mov ah, 2       ; output for b
    mov dl, b
    int 21h  
    
    mov ah, 2       ; output for c
    mov dl, c       
    int 21h 
    
    mov ah, 2       ; output for d
    mov dl, d
    int 21h 
    
    mov ah, 2       ; output for e
    mov dl, e       
    int 21h 
    
   
    
    exit:
    mov ah, 4ch
    int 21h 
    
    main endp
end main