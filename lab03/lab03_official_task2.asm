.model small
.stack 256h 

.data  
a db 35h ; variable_name db_or_dw value_in_hexa_or_decimal (decimal val: a db 53)
b db ?   ; for user input value, use -> ? 

.code   
main proc 
    mov ax, @data   ; two line code to align code segment and data segment
    mov ds, ax      ; must be stored in data segment register
    
    mov ah, 2       ; output for a
    mov dl, a       
    int 21h 
    
    mov ah, 8       ; b input without echo
    int 21h
    mov b, al
    
    mov ah, 2       ; output for b
    mov dl, b
    int 21h 
    
    exit:
    mov ah, 4ch
    int 21h 
    
    main endp
end main