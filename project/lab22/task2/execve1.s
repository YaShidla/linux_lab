	.file	"execve1.c"
	.text
	.section	.rodata
.LC0:
	.string	"uname"
.LC1:
	.string	"-a"
.LC2:
	.string	"/bin/uname"
.LC3:
	.string	"Error\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	leaq	.LC0(%rip), %rax
	movq	%rax, -32(%rbp)
	leaq	.LC1(%rip), %rax
	movq	%rax, -24(%rbp)
	movq	$0, -16(%rbp)
	movq	environ(%rip), %rdx
	leaq	-32(%rbp), %rax
	leaq	.LC2(%rip), %rcx
	movq	%rax, %rsi
	movq	%rcx, %rdi
	call	execve@PLT
	movq	stderr(%rip), %rax
	leaq	.LC3(%rip), %rdi
	movq	%rax, %rcx
	movl	$6, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movl	$0, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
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
