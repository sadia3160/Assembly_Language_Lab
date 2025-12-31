.model small
.stack 256h 

.data  

.code   
main proc
      
       
       mov ah, 1
       int 21h
       mov bl, al  
       sub bl, 48  ;must subtract 2 from the input value
       
       mov ah, 1
       int 21h
       mov cl, al  ;using cl as bl is used before 
       sub cl, 48 
       
       add bl, cl  ;result will be stored in bl
       
      
       mov ah, 2 
       add bl, 48  ;adding 48 to bl to get the exact value
       mov dl, bl  
       int 21h   
       
              
              
     
        
      
       exit:
       mov ah, 4ch
       int 21h                                                                                           
    
    main endp
end main