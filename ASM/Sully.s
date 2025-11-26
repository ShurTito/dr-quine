global main
extern fopen
extern dprintf
extern fclose
extern sprintf
extern system
extern strcmp
extern fileno

section .data
	i dd 5
	filename times 20 db 0
	compile times 200 db 0
	execute times 100 db 0
	thisfile db __FILE__, 0
	sully_s db "Sully.s", 0
	mode_w db "w", 0
	fmt_file db "Sully_%d.s", 0
	fmt_compile db "nasm -f elf64 Sully_%d.s -o Sully_%d.o && gcc -no-pie Sully_%d.o -o Sully_%d", 0
	fmt_exec db "./Sully_%d", 0
	code db "global main%1$cextern fopen%1$cextern dprintf%1$cextern fclose%1$cextern sprintf%1$cextern system%1$cextern strcmp%1$cextern fileno%1$c%1$csection .data%1$c%2$ci dd %3$d%1$c%2$cfilename times 20 db 0%1$c%2$ccompile times 200 db 0%1$c%2$cexecute times 100 db 0%1$c%2$cthisfile db __FILE__, 0%1$c%2$csully_s db %4$cSully.s%4$c, 0%1$c%2$cmode_w db %4$cw%4$c, 0%1$c%2$cfmt_file db %4$cSully_%%d.s%4$c, 0%1$c%2$cfmt_compile db %4$cnasm -f elf64 Sully_%%d.s -o Sully_%%d.o && gcc -no-pie Sully_%%d.o -o Sully_%%d%4$c, 0%1$c%2$cfmt_exec db %4$c./Sully_%%d%4$c, 0%1$c%2$ccode db %4$c%5$s%4$c, 0%1$c%1$csection .text%1$cmain:%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$csub rsp, 32%1$c%2$cmov eax, [i]%1$c%2$cmov [rbp-4], eax%1$c%2$ccmp dword [rbp-4], 0%1$c%2$cjl .end%1$c%2$cmov rdi, thisfile%1$c%2$cmov rsi, sully_s%1$c%2$ccall strcmp%1$c%2$ctest eax, eax%1$c%2$cje .skip_decrement%1$c%2$cdec dword [rbp-4]%1$c.skip_decrement:%1$c%2$ccmp dword [rbp-4], 0%1$c%2$cjl .end%1$c%2$cmov edi, filename%1$c%2$cmov esi, fmt_file%1$c%2$cmov edx, [rbp-4]%1$c%2$cxor rax, rax%1$c%2$ccall sprintf%1$c%2$cmov rdi, filename%1$c%2$cmov rsi, mode_w%1$c%2$ccall fopen%1$c%2$cmov [rbp-16], rax%1$c%2$cmov rdi, rax%1$c%2$ccall fileno%1$c%2$cmov edi, eax%1$c%2$cmov rsi, code%1$c%2$cmov edx, 10%1$c%2$cmov ecx, 9%1$c%2$cmov r8d, [rbp-4]%1$c%2$cmov r9d, 34%1$c%2$csub rsp, 16%1$c%2$cmov qword [rsp], code%1$c%2$cxor rax, rax%1$c%2$ccall dprintf%1$c%2$cadd rsp, 16%1$c%2$cmov rdi, [rbp-16]%1$c%2$ccall fclose%1$c%2$cmov edi, compile%1$c%2$cmov esi, fmt_compile%1$c%2$cmov edx, [rbp-4]%1$c%2$cmov ecx, [rbp-4]%1$c%2$cmov r8d, [rbp-4]%1$c%2$cmov r9d, [rbp-4]%1$c%2$cxor rax, rax%1$c%2$ccall sprintf%1$c%2$cmov rdi, compile%1$c%2$ccall system%1$c%2$cmov edi, execute%1$c%2$cmov esi, fmt_exec%1$c%2$cmov edx, [rbp-4]%1$c%2$cxor rax, rax%1$c%2$ccall sprintf%1$c%2$cmov rdi, execute%1$c%2$ccall system%1$c.end:%1$c%2$cxor rax, rax%1$c%2$cadd rsp, 32%1$c%2$cpop rbp%1$c%2$cret%1$c%1$csection .note.GNU-stack noalloc noexec nowrite progbits%1$c", 0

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
	mov rsi, sully_s
	call strcmp
	test eax, eax
	je .skip_decrement
	dec dword [rbp-4]
.skip_decrement:
	cmp dword [rbp-4], 0
	jl .end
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
	call fileno
	mov edi, eax
	mov rsi, code
	mov edx, 10
	mov ecx, 9
	mov r8d, [rbp-4]
	mov r9d, 34
	sub rsp, 16
	mov qword [rsp], code
	xor rax, rax
	call dprintf
	add rsp, 16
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

section .note.GNU-stack noalloc noexec nowrite progbits