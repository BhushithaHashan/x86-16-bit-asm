[bits 16]
[org 0x7C00]
start:
	xor ax,ax
	xor cx,cx
	mov cx,2000
	mov ds,ax
	mov di,0
	mov ax,0xB800
	mov es,ax
	mov bl,0x0

clear_terminal:
	cmp cx,0
	je exit_clear_terminal
	mov byte [es:di],bl
	mov byte [es:di+1],bl
	add di,2
	dec cx
	jmp clear_terminal
exit_clear_terminal:
	xor ax,ax
	mov di,0
	mov si,msg
	mov bl,0x0E
print_msg:				
	mov al,[ds:si]
	cmp al,0
	je halt
	mov byte[es:di],al
	inc di
	mov byte[es:di],bl
	inc di
	inc si
	jmp print_msg

halt:
	hlt
	jmp halt

msg:db "Hello from x86_16!!",0
times 510-($-$$) db 0
dw 0xaa55 
