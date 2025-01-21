[bits 16]
[org 0x7c00]

start:
	xor ax,ax
	mov ds,ax
	mov ax,0xb800
	mov es,ax
	mov si,msg
	mov di,0
	mov bl,0x0E
print_loop:
	mov al,[ds:si]
	cmp al,0
	je halt
	mov byte[es:di],al
	inc di
	mov byte[es:di],bl
	inc bl
	inc si
	inc di
	jmp print_loop
halt:
	hlt
	jmp halt

msg:db "Hello,User!!",0
times 510-($-$$) db 0
dw 0xaa55
