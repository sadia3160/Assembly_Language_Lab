.model small
.stack 256h
.data  
a db 35h ; variable_name db_or_dw value_in_hexa_or_decimal (decimal val: a db 53)

.code
main proc 
    mov ax, @data   ; two line code to align code segment and data segment
    mov ds, ax      ; must be stored in data segment register
    
    mov ah, 2
    mov dl, a
    int 21h
    
    exit:
    mov ah, 4ch
    int 21h 
    
    main endp
end main