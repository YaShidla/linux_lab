	.file	"launch.c"
	.text
	.section	.rodata
.LC0:
	.string	"firefox"
.LC1:
	.string	"https://www.bsuir.by"
.LC2:
	.string	"gnome-text-editor"
	.align 8
.LC3:
	.string	"/home/beablodd/Desktop/lab22/task2/notes.txt"
.LC4:
	.string	"nautilus"
.LC5:
	.string	"/home/beablodd/Desktop/lab22"
.LC6:
	.string	"/usr/bin/firefox"
.LC7:
	.string	"firefox execve error\n"
	.align 8
.LC8:
	.string	"firefox         started, PID=%d\n"
.LC9:
	.string	"/usr/bin/gnome-text-editor"
.LC10:
	.string	"editor execve error\n"
	.align 8
.LC11:
	.string	"text editor     started, PID=%d\n"
.LC12:
	.string	"/usr/bin/nautilus"
.LC13:
	.string	"nautilus execve error\n"
	.align 8
.LC14:
	.string	"file manager    started, PID=%d\n"
	.align 8
.LC15:
	.string	"parent PID=%d finished, children keep working\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$112, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	leaq	.LC0(%rip), %rax
	movq	%rax, -96(%rbp)
	leaq	.LC1(%rip), %rax
	movq	%rax, -88(%rbp)
	movq	$0, -80(%rbp)
	leaq	.LC2(%rip), %rax
	movq	%rax, -64(%rbp)
	leaq	.LC3(%rip), %rax
	movq	%rax, -56(%rbp)
	movq	$0, -48(%rbp)
	leaq	.LC4(%rip), %rax
	movq	%rax, -32(%rbp)
	leaq	.LC5(%rip), %rax
	movq	%rax, -24(%rbp)
	movq	$0, -16(%rbp)
	call	fork@PLT
	movl	%eax, -100(%rbp)
	cmpl	$0, -100(%rbp)
	jne	.L2
	movq	environ(%rip), %rdx
	leaq	-96(%rbp), %rax
	leaq	.LC6(%rip), %rcx
	movq	%rax, %rsi
	movq	%rcx, %rdi
	call	execve@PLT
	movq	stderr(%rip), %rax
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rcx
	movl	$21, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movl	$1, %eax
	jmp	.L6
.L2:
	movl	-100(%rbp), %eax
	leaq	.LC8(%rip), %rdx
	movl	%eax, %esi
	movq	%rdx, %rdi
	movl	$0, %eax
	call	printf@PLT
	call	fork@PLT
	movl	%eax, -100(%rbp)
	cmpl	$0, -100(%rbp)
	jne	.L4
	movq	environ(%rip), %rdx
	leaq	-64(%rbp), %rax
	leaq	.LC9(%rip), %rcx
	movq	%rax, %rsi
	movq	%rcx, %rdi
	call	execve@PLT
	movq	stderr(%rip), %rax
	leaq	.LC10(%rip), %rdi
	movq	%rax, %rcx
	movl	$20, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movl	$1, %eax
	jmp	.L6
.L4:
	movl	-100(%rbp), %eax
	leaq	.LC11(%rip), %rdx
	movl	%eax, %esi
	movq	%rdx, %rdi
	movl	$0, %eax
	call	printf@PLT
	call	fork@PLT
	movl	%eax, -100(%rbp)
	cmpl	$0, -100(%rbp)
	jne	.L5
	movq	environ(%rip), %rdx
	leaq	-32(%rbp), %rax
	leaq	.LC12(%rip), %rcx
	movq	%rax, %rsi
	movq	%rcx, %rdi
	call	execve@PLT
	movq	stderr(%rip), %rax
	leaq	.LC13(%rip), %rdi
	movq	%rax, %rcx
	movl	$22, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movl	$1, %eax
	jmp	.L6
.L5:
	movl	-100(%rbp), %eax
	leaq	.LC14(%rip), %rdx
	movl	%eax, %esi
	movq	%rdx, %rdi
	movl	$0, %eax
	call	printf@PLT
	call	getpid@PLT
	movl	%eax, %edx
	leaq	.LC15(%rip), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
.L6:
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L7
	call	__stack_chk_fail@PLT
.L7:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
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
