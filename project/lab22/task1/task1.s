	.file	"task1.c"
	.text
	.section	.rodata
.LC0:
	.string	"w"
.LC1:
	.string	"exchange.txt"
.LC2:
	.string	"fopen"
	.align 8
.LC3:
	.string	"Message %d from writer PID=%d\n"
	.align 8
.LC4:
	.string	"[writer PID=%d] wrote 3 messages to %s\n"
	.text
	.type	writer, @function
writer:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	leaq	.LC0(%rip), %rdx
	leaq	.LC1(%rip), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, -8(%rbp)
	cmpq	$0, -8(%rbp)
	jne	.L2
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	call	perror@PLT
	movl	$1, %edi
	call	_exit@PLT
.L2:
	movl	$1, -12(%rbp)
	jmp	.L3
.L4:
	call	getpid@PLT
	movl	%eax, %ecx
	movl	-12(%rbp), %edx
	leaq	.LC3(%rip), %rsi
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	fprintf@PLT
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	movl	$1, %edi
	call	sleep@PLT
	addl	$1, -12(%rbp)
.L3:
	cmpl	$3, -12(%rbp)
	jle	.L4
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	fclose@PLT
	call	getpid@PLT
	movl	%eax, %ecx
	leaq	.LC1(%rip), %rdx
	leaq	.LC4(%rip), %rax
	movl	%ecx, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	movl	$0, %edi
	call	_exit@PLT
	.cfi_endproc
.LFE6:
	.size	writer, .-writer
	.section	.rodata
.LC5:
	.string	"r"
	.align 8
.LC6:
	.string	"[reader PID=%d] file content:\n"
	.text
	.type	reader, @function
reader:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$288, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$4, %edi
	call	sleep@PLT
	leaq	.LC5(%rip), %rdx
	leaq	.LC1(%rip), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, -280(%rbp)
	cmpq	$0, -280(%rbp)
	jne	.L6
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	call	perror@PLT
	movl	$1, %edi
	call	_exit@PLT
.L6:
	call	getpid@PLT
	movl	%eax, %edx
	leaq	.LC6(%rip), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	jmp	.L7
.L8:
	movq	stdout(%rip), %rdx
	leaq	-272(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
.L7:
	movq	-280(%rbp), %rdx
	leaq	-272(%rbp), %rax
	movl	$256, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L8
	movq	-280(%rbp), %rax
	movq	%rax, %rdi
	call	fclose@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	movl	$0, %edi
	call	_exit@PLT
	.cfi_endproc
.LFE7:
	.size	reader, .-reader
	.section	.rodata
.LC7:
	.string	"fork"
	.align 8
.LC8:
	.string	"[child PID=%d] parent has finished, running ps:\n"
.LC9:
	.string	"%d,1,%d"
.LC10:
	.string	"-p"
.LC11:
	.string	"pid,ppid,stat,comm"
.LC12:
	.string	"-o"
.LC13:
	.string	"ps"
.LC14:
	.string	"execlp"
.LC15:
	.string	"[child %d PID=%d] finished\n"
	.align 8
.LC16:
	.string	"[parent PID=%d] five seconds elapsed, parent exits\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$104, %rsp
	.cfi_offset 3, -24
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	movl	$0, -104(%rbp)
	jmp	.L11
.L18:
	call	fork@PLT
	movl	%eax, -100(%rbp)
	cmpl	$0, -100(%rbp)
	jns	.L12
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	call	perror@PLT
	movl	$1, %eax
	jmp	.L13
.L12:
	cmpl	$0, -100(%rbp)
	jne	.L14
	cmpl	$0, -104(%rbp)
	jne	.L15
	call	writer
.L15:
	cmpl	$1, -104(%rbp)
	jne	.L16
	call	reader
.L16:
	cmpl	$2, -104(%rbp)
	jne	.L17
	movl	$6, %edi
	call	sleep@PLT
	call	getpid@PLT
	movl	%eax, %edx
	leaq	.LC8(%rip), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	call	getppid@PLT
	movl	%eax, %ebx
	call	getpid@PLT
	movl	%eax, %ecx
	leaq	.LC9(%rip), %rdx
	leaq	-96(%rbp), %rax
	movl	%ebx, %r8d
	movl	$64, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	snprintf@PLT
	leaq	-96(%rbp), %rdi
	leaq	.LC10(%rip), %r8
	leaq	.LC11(%rip), %rcx
	leaq	.LC12(%rip), %rdx
	leaq	.LC13(%rip), %rsi
	leaq	.LC13(%rip), %rax
	subq	$8, %rsp
	pushq	$0
	movq	%rdi, %r9
	movq	%rax, %rdi
	movl	$0, %eax
	call	execlp@PLT
	addq	$16, %rsp
	leaq	.LC14(%rip), %rax
	movq	%rax, %rdi
	call	perror@PLT
	movl	$1, %edi
	call	_exit@PLT
.L17:
	movl	$1, %edi
	call	sleep@PLT
	call	getpid@PLT
	movl	%eax, %edx
	movl	-104(%rbp), %eax
	leaq	.LC15(%rip), %rcx
	movl	%eax, %esi
	movq	%rcx, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdout(%rip), %rax
	movq	%rax, %rdi
	call	fflush@PLT
	movl	$0, %edi
	call	_exit@PLT
.L14:
	addl	$1, -104(%rbp)
.L11:
	cmpl	$4, -104(%rbp)
	jle	.L18
	movl	$5, %edi
	call	sleep@PLT
	call	getpid@PLT
	movl	%eax, %edx
	leaq	.LC16(%rip), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
.L13:
	movq	-24(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L19
	call	__stack_chk_fail@PLT
.L19:
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
