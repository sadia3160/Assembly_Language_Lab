 include 'emu8086.inc'     ;to print (multiline is not allowed) 
.model small
.stack 256h 

.data  

.code   
main proc 
    mov ax, @data   ; two line code to align code segment and data segment
    mov ds, ax      ; must be stored in data segment register
       
       
    print 'Input your character:'
    
    mov ah, 2
    mov dl, 10      ;code for newline
    int 21h  
    mov dl, 13
    int 21h
    
    mov ah, 1 
    int 21h         ;input
    mov bl, al
    
    mov ah, 2
    mov dl, 10      ;code for newline
    int 21h  
    mov dl, 13
    int 21h    
    
    print 'Output'
    
    mov ah, 2       ; output 
    mov dl, bl       
    int 21h 
    
  
    exit:
    mov ah, 4ch
    int 21h                                                                                           
    
    main endp
end main