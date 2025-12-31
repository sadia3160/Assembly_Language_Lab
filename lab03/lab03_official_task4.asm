 include 'emu8086.inc'     ;to print (multiline is not allowed) 
.model small
.stack 256h 

.data  
a db 53

.code   
main proc 
    mov ax, @data   ; two line code to align code segment and data segment
    mov ds, ax      ; must be stored in data segment register
       
       
    print 'Enter the value for this variable: '
    mov ah, 2       ; output for a
    mov dl, a       
    int 21h 
    
  
    exit:
    mov ah, 4ch
    int 21h 
    
    main endp
end main