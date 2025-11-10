; Comentario fuera del entry point

global main
extern printf

section .data
	fmt db "%s%c", 0
	code db "; Comentario fuera del entry point%c%cglobal main%cextern printf%c%csection .data%c%cfmt db %c%%s%%c%c, 0%c%ccode db %c%s%c, 0%c%csection .text%c%c; Comentario dentro de una funcion%cprint_code:%c%cpush rbp%c%cmov rbp, rsp%c%cmov rdi, fmt%c%cmov rsi, code%c%cmov rdx, 10%c%cxor rax, rax%c%ccall printf%c%cmov rdi, fmt%c%cmov rsi, code%c%cmov rdx, 0%c%cxor rax, rax%c%ccall printf%c%cpop rbp%c%cret%c%cmain:%c%cpush rbp%c%cmov rbp, rsp%c%ccall print_code%c%cxor rax, rax%c%cpop rbp%c%cret%c", 0

section .text
; Comentario dentro de una funcion
print_code:
	push rbp
	mov rbp, rsp
	mov rdi, fmt
	mov rsi, code
	mov rdx, 10
	xor rax, rax
	call printf
	mov rdi, fmt
	mov rsi, code
	mov rdx, 0
	xor rax, rax
	call printf
	pop rbp
	ret

main:
	push rbp
	mov rbp, rsp
	call print_code
	xor rax, rax
	pop rbp
	ret