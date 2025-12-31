.model small  
.stack 256h
.data
a db "hi $"
.code  
main proc
     mov ax, @data
     mov ds, ax
     
     lea dx, a   ;for string output
     mov ah, 9   ;for string 9 not 2
     int 21h
     
     
    
    
 main endp
end main
