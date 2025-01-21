[bits 16]
[org 0x7c00]

start:
	mov ax,0
	mov ax,ds
	mov ax,0xb800
	mov es,ax

	mov byte [es:0],'H'
	mov byte [es:2],'E'
	mov byte [es:4],'L'
	mov byte [es:6],'L'
	mov byte [es:8],'O'
	
	mov bl,0
change_color:
	mov [es:1], bl
	mov [es:3], bl
	mov [es:5], bl
	mov [es:7], bl
	mov [es:9], bl

	inc bl
	mov cx,0xFFFF
delay:
	loop delay
	jmp change_color
times 510-($-$$) db 0
dw 0xaa55
