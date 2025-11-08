mov ah, 0x0e

mov al, 97
int 0x10

loop:
  inc al
  times 32 dec al
  int 0x10

  inc al
  times 32 inc al
  int 0x10

  cmp al, 121
  jge lastly

  jmp loop

lastly:
  inc al
  int 0x10

  jmp exit
  
exit: 
  jmp $

times 510-($-$$) db 0
db 0x55, 0xaa