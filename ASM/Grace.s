; Grace se replica en Grace_kid.s

%define FILENAME "Grace_kid.s"
%define CODE "; Grace se replica en Grace_kid.s%c%c%%define FILENAME %cGrace_kid.s%c%c%%define CODE %c%s%c%c%%define MAIN global main%cextern fopen%cextern fprintf%cextern fclose%csection .data%c%cfilename db FILENAME, 0%c%cmode db %cw%c, 0%c%cfmt db CODE, 0%csection .text%cmain:%c%cpush rbp%c%cmov rbp, rsp%c%csub rsp, 16%c%cmov rdi, filename%c%cmov rsi, mode%c%ccall fopen%c%cmov [rbp-8], rax%c%cmov rdi, rax%c%cmov rsi, fmt%c%cmov rdx, 10%c%cmov rcx, 10%c%cmov r8, 34%c%cmov r9, 34%c%cpush 0%c%cpush 10%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush fmt%c%cxor rax, rax%c%ccall fprintf%c%cadd rsp, 736%c%cmov rdi, [rbp-8]%c%ccall fclose%c%cxor rax, rax%c%cadd rsp, 16%c%cpop rbp%c%cret%c%%MAIN"
%define MAIN global main
extern fopen
extern fprintf
extern fclose
section .data
	filename db FILENAME, 0
	mode db "w", 0
	fmt db CODE, 0
section .text
main:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rdi, filename
	mov rsi, mode
	call fopen
	mov [rbp-8], rax
	mov rdi, rax
	mov rsi, fmt
	mov rdx, 10
	mov rcx, 10
	mov r8, 34
	mov r9, 34
	push 0
	push 10
	push 10
	push 34
	push 34
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 34
	push 34
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push 10
	push fmt
	xor rax, rax
	call fprintf
	add rsp, 736
	mov rdi, [rbp-8]
	call fclose
	xor rax, rax
	add rsp, 16
	pop rbp
	ret