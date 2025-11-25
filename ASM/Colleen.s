; Comentario fuera del entry point

global main
extern dprintf

section .data
	s db "; Comentario fuera del entry point%1$c%1$cglobal main%1$cextern dprintf%1$c%1$csection .data%1$c%2$cs db %3$c%4$s%3$c, 0%1$c%1$csection .text%1$c; Comentario dentro de una funcion%1$cft:%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$cmov edi, 1%1$c%2$cmov rsi, s%1$c%2$cmov edx, 10%1$c%2$cmov ecx, 9%1$c%2$cmov r8d, 34%1$c%2$cmov r9, s%1$c%2$cxor rax, rax%1$c%2$ccall dprintf%1$c%2$cpop rbp%1$c%2$cret%1$c%1$cmain:%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$ccall ft%1$c%2$cxor rax, rax%1$c%2$cpop rbp%1$c%2$cret%1$c%1$csection .note.GNU-stack noalloc noexec nowrite progbits", 0

section .text
; Comentario dentro de una funcion
ft:
	push rbp
	mov rbp, rsp
	mov edi, 1
	mov rsi, s
	mov edx, 10
	mov ecx, 9
	mov r8d, 34
	mov r9, s
	xor rax, rax
	call dprintf
	pop rbp
	ret

main:
	push rbp
	mov rbp, rsp
	call ft
	xor rax, rax
	pop rbp
	ret

section .note.GNU-stack noalloc noexec nowrite progbits