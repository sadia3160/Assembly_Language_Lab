 include 'emu8086.inc'     ;to print  
.model small
.stack 256h 
.data
a db ?  
b db 83
c db 65
e db 68
.code   
main proc 
    mov ax, @data  
    mov ds, ax          
       
    print 'Enter any value: '
    mov ah, 8
    int 21h         ;input
    mov a, al
    
    mov ah, 2      ; output 
    mov dl, a       
    int 21h   
    
    mov ah, 2
    mov dl, 10      ;code for newline
    int 21h  
    mov dl, 13
    int 21h
    
    mov ah, 2       ; output 
    mov dl, b       
    int 21h 
    
    mov ah, 2       ; output 
    mov dl, c       
    int 21h 
    
    mov ah, 2       ; output 
    mov dl, e       
    int 21h    
  
    exit:
    mov ah, 4ch
    int 21h                                                                                           
  
    main endp
end main