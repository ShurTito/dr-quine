
global main
extern fopen
extern fprintf
extern fclose
extern sprintf
extern system
extern strcmp

section .data
	i dd 5
	filename times 20 db 0
	compile times 100 db 0
	execute times 100 db 0
	thisfile db __FILE__, 0
	sully_c db "Sully.s", 0
	mode_w db "w", 0
	fmt_file db "Sully_%d.s", 0
	fmt_compile db "nasm -f elf64 Sully_%d.s -o Sully_%d.o && gcc Sully_%d.o -o Sully_%d", 0
	fmt_exec db "./Sully_%d", 0
	code db "global main%cextern fopen%cextern fprintf%cextern fclose%cextern sprintf%cextern system%cextern strcmp%c%csection .data%c%ci dd %d%c%cfilename times 20 db 0%c%ccompile times 100 db 0%c%cexecute times 100 db 0%c%cthisfile db __FILE__, 0%c%csully_c db %cSully.s%c, 0%c%cmode_w db %cw%c, 0%c%cfmt_file db %cSully_%%d.s%c, 0%c%cfmt_compile db %cnasm -f elf64 Sully_%%d.s -o Sully_%%d.o && gcc Sully_%%d.o -o Sully_%%d%c, 0%c%cfmt_exec db %c./Sully_%%d%c, 0%c%ccode db %c%s%c, 0%c%csection .text%cmain:%c%cpush rbp%c%cmov rbp, rsp%c%csub rsp, 32%c%cmov eax, [i]%c%cmov [rbp-4], eax%c%ccmp dword [rbp-4], 0%c%cjl .end%c%cmov rdi, thisfile%c%cmov rsi, sully_c%c%ccall strcmp%c%ctest eax, eax%c%cjne .skip_dec%c%cdec dword [rbp-4]%c.skip_dec:%c%cmov edi, filename%c%cmov esi, fmt_file%c%cmov edx, [rbp-4]%c%cxor rax, rax%c%ccall sprintf%c%cmov rdi, filename%c%cmov rsi, mode_w%c%ccall fopen%c%cmov [rbp-16], rax%c%cmov rdi, rax%c%cmov rsi, code%c%cmov edx, [rbp-4]%c%csub edx, 1%c%cpush code%c%cpush 34%c%cpush 0%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 34%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 34%c%cpush 34%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cpush 10%c%cmov rcx, rdx%c%cmov rdx, 10%c%cmov r8, 10%c%cmov r9, 10%c%cxor rax, rax%c%ccall fprintf%c%cadd rsp, 608%c%cmov rdi, [rbp-16]%c%ccall fclose%c%cmov edi, compile%c%cmov esi, fmt_compile%c%cmov edx, [rbp-4]%c%cmov ecx, [rbp-4]%c%cmov r8d, [rbp-4]%c%cmov r9d, [rbp-4]%c%cxor rax, rax%c%ccall sprintf%c%cmov rdi, compile%c%ccall system%c%cmov edi, execute%c%cmov esi, fmt_exec%c%cmov edx, [rbp-4]%c%cxor rax, rax%c%ccall sprintf%c%cmov rdi, execute%c%ccall system%c.end:%c%cxor rax, rax%c%cadd rsp, 32%c%cpop rbp%c%cret%c", 0

section .text
main:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov eax, [i]
	mov [rbp-4], eax
	cmp dword [rbp-4], 0
	jl .end
	mov rdi, thisfile
	mov rsi, sully_c
	call strcmp
	test eax, eax
	jne .skip_dec
	dec dword [rbp-4]
.skip_dec:
	mov edi, filename
	mov esi, fmt_file
	mov edx, [rbp-4]
	xor rax, rax
	call sprintf
	mov rdi, filename
	mov rsi, mode_w
	call fopen
	mov [rbp-16], rax
	mov rdi, rax
	mov rsi, code
	mov edx, [rbp-4]
	sub edx, 1
	push code
	push 34
	push 0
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
	push 34
	push 10
	push 34
	push 34
	push 10
	push 34
	push 34
	push 10
	push 34
	push 34
	push 10
	push 34
	push 34
	push 10
	push 34
	push 34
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
	mov rcx, rdx
	mov rdx, 10
	mov r8, 10
	mov r9, 10
	xor rax, rax
	call fprintf
	add rsp, 608
	mov rdi, [rbp-16]
	call fclose
	mov edi, compile
	mov esi, fmt_compile
	mov edx, [rbp-4]
	mov ecx, [rbp-4]
	mov r8d, [rbp-4]
	mov r9d, [rbp-4]
	xor rax, rax
	call sprintf
	mov rdi, compile
	call system
	mov edi, execute
	mov esi, fmt_exec
	mov edx, [rbp-4]
	xor rax, rax
	call sprintf
	mov rdi, execute
	call system
.end:
	xor rax, rax
	add rsp, 32
	pop rbp
	ret