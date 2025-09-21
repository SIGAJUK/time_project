	.file	"p.main.c"
	.text
	.section	.rodata
	.align 4
.LC0:
	.string	"Enter time in format HH MM SS: "
.LC1:
	.string	"%hhu %hhu %hhu"
.LC2:
	.string	"Invalid time format"
	.align 4
.LC3:
	.string	"New time: %02hhu:%02hhu:%02hhu\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	leal	4(%esp), %ecx
	.cfi_def_cfa 1, 0
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	movl	%esp, %ebp
	.cfi_escape 0x10,0x5,0x2,0x75,0
	pushl	%ebx
	pushl	%ecx
	.cfi_escape 0xf,0x3,0x75,0x78,0x6
	.cfi_escape 0x10,0x3,0x2,0x75,0x7c
	subl	$16, %esp
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	subl	$12, %esp
	leal	.LC0@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	leal	-13(%ebp), %eax
	pushl	%eax
	leal	-14(%ebp), %eax
	pushl	%eax
	leal	-15(%ebp), %eax
	pushl	%eax
	leal	.LC1@GOTOFF(%ebx), %eax
	pushl	%eax
	call	__isoc99_scanf@PLT
	addl	$16, %esp
	movzbl	-15(%ebp), %eax
	cmpb	$23, %al
	ja	.L2
	movzbl	-14(%ebp), %eax
	cmpb	$59, %al
	ja	.L2
	movzbl	-13(%ebp), %eax
	cmpb	$59, %al
	jbe	.L3
.L2:
	subl	$12, %esp
	leal	.LC2@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	$1, %eax
	jmp	.L5
.L3:
	subl	$4, %esp
	leal	-13(%ebp), %eax
	pushl	%eax
	leal	-14(%ebp), %eax
	pushl	%eax
	leal	-15(%ebp), %eax
	pushl	%eax
	call	increment_time@PLT
	addl	$16, %esp
	movzbl	-13(%ebp), %eax
	movzbl	%al, %ecx
	movzbl	-14(%ebp), %eax
	movzbl	%al, %edx
	movzbl	-15(%ebp), %eax
	movzbl	%al, %eax
	pushl	%ecx
	pushl	%edx
	pushl	%eax
	leal	.LC3@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	$0, %eax
.L5:
	movl	-12(%ebp), %edx
	subl	%gs:20, %edx
	je	.L6
	call	__stack_chk_fail_local
.L6:
	leal	-8(%ebp), %esp
	popl	%ecx
	.cfi_restore 1
	.cfi_def_cfa 1, 0
	popl	%ebx
	.cfi_restore 3
	popl	%ebp
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.text.__x86.get_pc_thunk.bx,"axG",@progbits,__x86.get_pc_thunk.bx,comdat
	.globl	__x86.get_pc_thunk.bx
	.hidden	__x86.get_pc_thunk.bx
	.type	__x86.get_pc_thunk.bx, @function
__x86.get_pc_thunk.bx:
.LFB1:
	.cfi_startproc
	movl	(%esp), %ebx
	ret
	.cfi_endproc
.LFE1:
	.hidden	__stack_chk_fail_local
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
