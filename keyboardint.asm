[bits 16]
[org 0x7C00]

start:
	xor ax,ax
	mov ds,ax
	mov ax,0xB800
	mov es,ax
	mov cx,2000
	mov di,0
	mov bl,0x20
	mov al,0x0
clear_screen:
	cmp cx,0
	je set_key_space
	dec cx
	mov byte[es:di],bl
	inc di
	mov byte[es:di],al
	inc di
	jmp clear_screen
set_key_space:
	mov cx,2000
	xor di,di
keyboard_loop:
	mov ah,0x0
	int 0x16
	cmp al,0x0D
	je continue
	cmp al,0x08
	je backspace
	jmp input_key
continue:
	hlt
 	jmp continue
backspace:
	test di,di
	jz keyboard_loop
	dec di
	mov byte[es:di],0x0
	dec di
	mov byte[es:di],0x20
	jmp keyboard_loop
input_key:
	test cx,cx
	jz keyboard_loop
	mov byte[es:di],al
	mov byte[es:di+1],0x0E
	add di,0x02
	dec cx
	jmp keyboard_loop
times 510-($-$$) db 0
dw 0xaa55 

