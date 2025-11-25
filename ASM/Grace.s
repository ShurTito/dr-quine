; Grace se replica en Grace_kid.s

%define FILENAME "Grace_kid.s"
%define CODE "; Grace se replica en Grace_kid.s%1$c%1$c%%define FILENAME %3$cGrace_kid.s%3$c%1$c%%define CODE %3$c%4$s%3$c%1$c%%define MAIN %1$c%1$cglobal main%1$cextern fopen%1$cextern fprintf%1$cextern fclose%1$c%1$csection .data%1$c%2$cfilename db FILENAME, 0%1$c%2$cmode db %3$cw%3$c, 0%1$c%2$cs db CODE, 0%1$c%1$csection .text%1$cmain:%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$csub rsp, 16%1$c%2$cmov rdi, filename%1$c%2$cmov rsi, mode%1$c%2$ccall fopen%1$c%2$cmov [rbp-8], rax%1$c%2$cmov rdi, rax%1$c%2$cmov rsi, s%1$c%2$cmov edx, 10%1$c%2$cmov ecx, 9%1$c%2$cmov r8d, 34%1$c%2$cmov r9, s%1$c%2$cxor rax, rax%1$c%2$ccall fprintf%1$c%2$cmov rdi, [rbp-8]%1$c%2$ccall fclose%1$c%2$cxor rax, rax%1$c%2$cadd rsp, 16%1$c%2$cpop rbp%1$c%2$cret%1$c%1$csection .note.GNU-stack noalloc noexec nowrite progbits"
%define MAIN 

global main
extern fopen
extern fprintf
extern fclose

section .data
	filename db FILENAME, 0
	mode db "w", 0
	s db CODE, 0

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
	mov rsi, s
	mov edx, 10
	mov ecx, 9
	mov r8d, 34
	mov r9, s
	xor rax, rax
	call fprintf
	mov rdi, [rbp-8]
	call fclose
	xor rax, rax
	add rsp, 16
	pop rbp
	ret

section .note.GNU-stack noalloc noexec nowrite progbits