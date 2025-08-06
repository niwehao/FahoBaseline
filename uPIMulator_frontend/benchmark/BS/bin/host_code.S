	.file	"app.c"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.ascii	"\nU"
	.string	"sage:  ./program [options]\n\nGeneral options:\n    -h        help\n    -w <W>    # of untimed warmup iterations (default=1)\n    -e <E>    # of timed repetition iterations (default=3)\n\nBenchmark-specific options:\n    -i <I>    problem size (default=2 queries)\n"
	.text
	.p2align 4
	.globl	usage
	.type	usage, @function
usage:
.LFB37:
	.cfi_startproc
	endbr64
	movq	stderr(%rip), %rdi
	leaq	.LC0(%rip), %rdx
	movl	$1, %esi
	xorl	%eax, %eax
	jmp	__fprintf_chk@PLT
	.cfi_endproc
.LFE37:
	.size	usage, .-usage
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"\nUnrecognized option!\n"
.LC2:
	.string	"h:i:w:e:"
	.text
	.p2align 4
	.globl	input_params
	.type	input_params, @function
input_params:
.LFB38:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$2, %r15d
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	$3, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	$1, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC2(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%edi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
.L4:
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	call	getopt@PLT
	testl	%eax, %eax
	js	.L15
	cmpl	$105, %eax
	je	.L5
	jg	.L6
	cmpl	$101, %eax
	je	.L7
	cmpl	$104, %eax
	jne	.L9
.L14:
	movq	stderr(%rip), %rdi
	leaq	.LC0(%rip), %rdx
	movl	$1, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	xorl	%edi, %edi
	call	exit@PLT
	.p2align 4,,10
	.p2align 3
.L6:
	cmpl	$119, %eax
	jne	.L9
	movq	optarg(%rip), %rdi
	movl	$10, %edx
	xorl	%esi, %esi
	call	strtol@PLT
	movl	%eax, %r13d
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L5:
	movq	optarg(%rip), %rdi
	movl	$10, %edx
	xorl	%esi, %esi
	call	strtol@PLT
	movq	%rax, %r15
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L7:
	movq	optarg(%rip), %rdi
	movl	$10, %edx
	xorl	%esi, %esi
	call	strtol@PLT
	movl	%eax, %r14d
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L9:
	movq	stderr(%rip), %rdi
	leaq	.LC1(%rip), %rdx
	movl	$1, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L15:
	addq	$8, %rsp
	.cfi_def_cfa_offset 56
	salq	$32, %r14
	movl	%r13d, %edx
	movq	%r15, %rax
	popq	%rbx
	.cfi_def_cfa_offset 48
	orq	%r14, %rdx
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE38:
	.size	input_params, .-input_params
	.p2align 4
	.globl	start
	.type	start, @function
start:
.LFB39:
	.cfi_startproc
	endbr64
	movslq	%esi, %rsi
	testl	%edx, %edx
	jne	.L17
	movq	$0x000000000, 128(%rdi,%rsi,8)
.L17:
	salq	$4, %rsi
	addq	%rsi, %rdi
	xorl	%esi, %esi
	jmp	gettimeofday@PLT
	.cfi_endproc
.LFE39:
	.size	start, .-start
	.p2align 4
	.globl	stop
	.type	stop, @function
stop:
.LFB40:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movslq	%esi, %rbp
	xorl	%esi, %esi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	leaq	4(%rbp), %rdi
	salq	$4, %rdi
	addq	%rbx, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	gettimeofday@PLT
	leaq	(%rbx,%rbp,8), %rdx
	salq	$4, %rbp
	pxor	%xmm0, %xmm0
	leaq	(%rbx,%rbp), %rdi
	pxor	%xmm1, %xmm1
	movq	64(%rdi), %rax
	subq	(%rdi), %rax
	cvtsi2sdq	%rax, %xmm0
	movq	72(%rdi), %rax
	mulsd	.LC4(%rip), %xmm0
	subq	8(%rdi), %rax
	cvtsi2sdq	%rax, %xmm1
	addsd	%xmm1, %xmm0
	addsd	128(%rdx), %xmm0
	movsd	%xmm0, 128(%rdx)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE40:
	.size	stop, .-stop
	.section	.rodata.str1.1
.LC5:
	.string	"%f\t"
	.text
	.p2align 4
	.globl	print
	.type	print, @function
print:
.LFB41:
	.cfi_startproc
	endbr64
	imull	$1000, %edx, %edx
	pxor	%xmm1, %xmm1
	movslq	%esi, %rsi
	movl	$1, %eax
	movsd	128(%rdi,%rsi,8), %xmm0
	leaq	.LC5(%rip), %rsi
	movl	$1, %edi
	cvtsi2sdl	%edx, %xmm1
	divsd	%xmm1, %xmm0
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE41:
	.size	print, .-print
	.p2align 4
	.globl	create_test_file
	.type	create_test_file, @function
create_test_file:
.LFB42:
	.cfi_startproc
	endbr64
	movq	$1, (%rdi)
	cmpq	$1, %rdx
	jbe	.L23
	leaq	-8(%rdi), %r8
	movl	$2, %eax
	.p2align 4,,10
	.p2align 3
.L24:
	movq	%rax, %rdi
	movq	%rax, (%r8,%rax,8)
	addq	$1, %rax
	cmpq	%rdi, %rdx
	jne	.L24
.L23:
	testq	%rcx, %rcx
	je	.L22
	leaq	-1(%rcx), %rax
	cmpq	$2, %rax
	jbe	.L29
	movq	%rcx, %rdx
	movdqa	.LC6(%rip), %xmm0
	movdqa	.LC7(%rip), %xmm2
	movq	%rsi, %rax
	shrq	%rdx
	salq	$4, %rdx
	addq	%rsi, %rdx
	.p2align 4,,10
	.p2align 3
.L27:
	movdqa	%xmm0, %xmm1
	addq	$16, %rax
	paddq	%xmm2, %xmm0
	movups	%xmm1, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L27
	movq	%rcx, %rax
	andq	$-2, %rax
	testb	$1, %cl
	je	.L35
.L26:
	leaq	1(%rax), %rdx
	movq	%rax, (%rsi,%rax,8)
	cmpq	%rdx, %rcx
	jbe	.L22
	addq	$2, %rax
	movq	%rdx, (%rsi,%rdx,8)
	cmpq	%rax, %rcx
	jbe	.L22
	movq	%rax, (%rsi,%rax,8)
.L22:
	ret
	.p2align 4,,10
	.p2align 3
.L35:
	ret
.L29:
	xorl	%eax, %eax
	jmp	.L26
	.cfi_endproc
.LFE42:
	.size	create_test_file, .-create_test_file
	.p2align 4
	.globl	binarySearch
	.type	binarySearch, @function
binarySearch:
.LFB43:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	$-1, %rax
	movq	%rcx, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	testq	%rcx, %rcx
	je	.L36
	movq	%rsi, %rbx
	xorl	%ecx, %ecx
	movq	%rdx, %rsi
	movq	$-1, %rdx
	.p2align 4,,10
	.p2align 3
.L37:
	testq	%rsi, %rsi
	js	.L43
	movq	(%rbx,%rcx,8), %rax
	movq	%rsi, %r10
	xorl	%r9d, %r9d
	jmp	.L41
	.p2align 4,,10
	.p2align 3
.L51:
	jle	.L45
	leaq	1(%r8), %r9
	cmpq	%r9, %r10
	jl	.L43
.L41:
	movq	%r10, %r8
	subq	%r9, %r8
	sarq	%r8
	addq	%r9, %r8
	movq	%r8, %r11
	cmpq	(%rdi,%r8,8), %rax
	jne	.L51
	leaq	-1(%r8), %r10
	movq	%r11, %rdx
.L52:
	cmpq	%r9, %r10
	jge	.L41
.L43:
	addq	$1, %rcx
	cmpq	%rcx, %rbp
	jne	.L37
	movq	%rdx, %rax
.L36:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L45:
	.cfi_restore_state
	movq	%rdx, %r11
	leaq	-1(%r8), %r10
	movq	%r11, %rdx
	jmp	.L52
	.cfi_endproc
.LFE43:
	.size	binarySearch, .-binarySearch
	.section	.rodata.str1.1
.LC8:
	.string	"host/app.c"
.LC9:
	.string	"%s:%d(%s): DPU Error (%s)\n"
.LC10:
	.string	"./bin/bs_dpu"
	.section	.rodata.str1.8
	.align 8
.LC11:
	.string	"num_querys % (nr_of_dpus * NR_TASKLETS) == 0 && \"Input dimension\""
	.section	.rodata.str1.1
.LC12:
	.string	"DPU_INPUT_ARGUMENTS"
.LC13:
	.string	"__sys_used_mram_end"
.LC14:
	.string	"DPU_RESULTS"
.LC15:
	.string	"CPU Version Time (ms): "
.LC16:
	.string	"CPU-DPU Time (ms): "
.LC17:
	.string	"DPU Kernel Time (ms): "
.LC18:
	.string	"DPU-CPU Time (ms): "
	.section	.rodata.str1.8
	.align 8
.LC19:
	.string	"[\033[32mOK\033[0m] results are equal\n"
	.align 8
.LC20:
	.string	"[\033[31mERROR\033[0m] results differ!\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB44:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$472, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	call	input_params
	xorl	%esi, %esi
	movl	$1, %edi
	movq	%rax, %r13
	movq	%rdx, %rax
	movl	%edx, -452(%rbp)
	movq	%rdx, %r15
	shrq	$32, %rax
	movq	%rax, -512(%rbp)
	leaq	-416(%rbp), %rax
	movq	%rax, %rdx
	movq	%rax, -448(%rbp)
	call	dpu_alloc@PLT
	testl	%eax, %eax
	jne	.L151
	subq	$8, %rsp
	pushq	-400(%rbp)
	leaq	.LC10(%rip), %rdi
	xorl	%esi, %esi
	pushq	-408(%rbp)
	pushq	-416(%rbp)
	call	dpu_load@PLT
	addq	$32, %rsp
	movl	%eax, %edi
	testl	%eax, %eax
	jne	.L152
	subq	$8, %rsp
	pushq	-400(%rbp)
	leaq	-420(%rbp), %rdi
	pushq	-408(%rbp)
	pushq	-416(%rbp)
	call	dpu_get_nr_dpus@PLT
	addq	$32, %rsp
	movl	%eax, %edi
	testl	%eax, %eax
	jne	.L153
	movl	-420(%rbp), %ecx
	movq	%r13, %rax
	xorl	%edx, %edx
	movq	%r13, %rbx
	sall	$4, %ecx
	divq	%rcx
	testq	%rdx, %rdx
	jne	.L154
.L57:
	movl	$16388608, %edi
	leaq	0(,%rbx,8), %r14
	call	malloc@PLT
	movq	%r14, %rdi
	movq	%rax, %r13
	call	malloc@PLT
	movq	$1, 0(%r13)
	leaq	-8(%r13), %rdx
	movq	%rax, -488(%rbp)
	movl	$2, %eax
.L58:
	movq	%rax, (%rdx,%rax,8)
	addq	$1, %rax
	cmpq	$2048577, %rax
	jne	.L58
	testq	%rbx, %rbx
	je	.L59
	leaq	-1(%rbx), %rax
	cmpq	$2, %rax
	jbe	.L110
	movq	%rbx, %rax
	movq	-488(%rbp), %rsi
	movdqa	.LC6(%rip), %xmm0
	shrq	%rax
	movdqa	.LC7(%rip), %xmm1
	salq	$4, %rax
	movq	%rsi, %rdx
	addq	%rsi, %rax
.L61:
	movdqa	%xmm0, %xmm2
	addq	$16, %rdx
	paddq	%xmm1, %xmm0
	movups	%xmm2, -16(%rdx)
	cmpq	%rax, %rdx
	jne	.L61
	movq	%rbx, %rax
	andq	$-2, %rax
	testb	$1, %bl
	je	.L62
.L60:
	movq	-488(%rbp), %rcx
	leaq	1(%rax), %rdx
	movq	%rax, (%rcx,%rax,8)
	cmpq	%rdx, %rbx
	jbe	.L62
	addq	$2, %rax
	movq	%rdx, (%rcx,%rdx,8)
	cmpq	%rax, %rbx
	jbe	.L62
	movq	%rax, (%rcx,%rax,8)
.L62:
	leaq	-224(%rbp), %r12
	xorl	%esi, %esi
	movq	$0x000000000, -96(%rbp)
	movq	%r12, %rdi
	call	gettimeofday@PLT
	movq	-488(%rbp), %rax
	movq	$-1, %r9
	movq	%rax, %rdi
	addq	%rax, %r14
.L67:
	movq	(%rdi), %r8
	xorl	%edx, %edx
	movl	$2048575, %ecx
	jmp	.L66
	.p2align 4,,10
	.p2align 3
.L63:
	jge	.L111
	leaq	1(%rax), %rdx
	cmpq	%rcx, %rdx
	jg	.L155
.L66:
	movq	%rcx, %rax
	subq	%rdx, %rax
	sarq	%rax
	addq	%rdx, %rax
	movq	%rax, %rsi
	cmpq	%r8, 0(%r13,%rax,8)
	jne	.L63
	leaq	-1(%rax), %rcx
	movq	%rsi, %r9
.L170:
	cmpq	%rcx, %rdx
	jle	.L66
.L155:
	addq	$8, %rdi
	cmpq	%r14, %rdi
	jne	.L67
	movq	%r9, -496(%rbp)
.L108:
	xorl	%esi, %esi
	movq	%r12, %rdi
	call	stop
	movl	-420(%rbp), %ecx
	xorl	%edx, %edx
	movq	%rbx, %rax
	movq	$2048576, -352(%rbp)
	divq	%rcx
	movl	$0, -336(%rbp)
	movl	%r15d, %ecx
	addl	-512(%rbp), %ecx
	movl	%ecx, -456(%rbp)
	movq	%rax, -344(%rbp)
	je	.L112
	salq	$3, %rax
	leaq	-320(%rbp), %rbx
	movl	$0, -440(%rbp)
	leaq	-352(%rbp), %r14
	movq	%rax, -472(%rbp)
	leaq	-208(%rbp), %rax
	movq	$-1, -464(%rbp)
	movq	%rax, -504(%rbp)
.L104:
	movl	-440(%rbp), %ecx
	cmpl	%ecx, -452(%rbp)
	ja	.L69
	jne	.L70
	movq	$0x000000000, -88(%rbp)
.L70:
	movq	-504(%rbp), %rdi
	xorl	%esi, %esi
	call	gettimeofday@PLT
.L69:
	movq	-448(%rbp), %rsi
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_from@PLT
	movdqa	-256(%rbp), %xmm7
	movq	-240(%rbp), %rax
	cmpb	$0, -264(%rbp)
	movq	%rax, -368(%rbp)
	movaps	%xmm7, -384(%rbp)
	je	.L75
	.p2align 4,,10
	.p2align 3
.L71:
	subq	$8, %rsp
	pushq	-368(%rbp)
	movq	%r14, %rdi
	pushq	-376(%rbp)
	pushq	-384(%rbp)
	call	dpu_prepare_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L156
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_next@PLT
	movdqa	-256(%rbp), %xmm3
	movq	-240(%rbp), %rax
	cmpb	$0, -264(%rbp)
	movq	%rax, -368(%rbp)
	movaps	%xmm3, -384(%rbp)
	jne	.L71
.L75:
	subq	$8, %rsp
	pushq	-400(%rbp)
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	pushq	-408(%rbp)
	movl	$24, %ecx
	leaq	.LC12(%rip), %rsi
	xorl	%edi, %edi
	pushq	-416(%rbp)
	call	dpu_push_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L157
	movq	-448(%rbp), %rsi
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_from@PLT
	movdqa	-256(%rbp), %xmm2
	movq	-240(%rbp), %rax
	cmpb	$0, -264(%rbp)
	movq	%rax, -368(%rbp)
	movaps	%xmm2, -384(%rbp)
	je	.L80
	.p2align 4,,10
	.p2align 3
.L76:
	subq	$8, %rsp
	pushq	-368(%rbp)
	movq	%r13, %rdi
	pushq	-376(%rbp)
	pushq	-384(%rbp)
	call	dpu_prepare_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L158
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_next@PLT
	movdqa	-256(%rbp), %xmm4
	movq	-240(%rbp), %rax
	cmpb	$0, -264(%rbp)
	movq	%rax, -368(%rbp)
	movaps	%xmm4, -384(%rbp)
	jne	.L76
.L80:
	subq	$8, %rsp
	pushq	-400(%rbp)
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	pushq	-408(%rbp)
	movl	$16388608, %ecx
	leaq	.LC13(%rip), %rsi
	xorl	%edi, %edi
	pushq	-416(%rbp)
	call	dpu_push_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L159
	movq	-448(%rbp), %rsi
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_from@PLT
	movdqa	-256(%rbp), %xmm1
	movq	-240(%rbp), %rdx
	cmpb	$0, -264(%rbp)
	movl	-272(%rbp), %eax
	movq	%rdx, -368(%rbp)
	movaps	%xmm1, -384(%rbp)
	je	.L85
	movq	-472(%rbp), %r12
	movq	-488(%rbp), %r15
	.p2align 4,,10
	.p2align 3
.L81:
	imulq	%r12, %rax
	subq	$8, %rsp
	pushq	-368(%rbp)
	pushq	-376(%rbp)
	pushq	-384(%rbp)
	leaq	(%r15,%rax), %rdi
	call	dpu_prepare_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L160
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_next@PLT
	movdqa	-256(%rbp), %xmm5
	movq	-240(%rbp), %rdx
	cmpb	$0, -264(%rbp)
	movl	-272(%rbp), %eax
	movq	%rdx, -368(%rbp)
	movaps	%xmm5, -384(%rbp)
	jne	.L81
.L85:
	subq	$8, %rsp
	pushq	-400(%rbp)
	xorl	%r8d, %r8d
	xorl	%edi, %edi
	pushq	-408(%rbp)
	movl	$16388608, %edx
	leaq	.LC13(%rip), %rsi
	pushq	-416(%rbp)
	movq	-472(%rbp), %rcx
	call	dpu_push_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L161
	movl	-440(%rbp), %esi
	cmpl	%esi, -452(%rbp)
	jbe	.L162
	subq	$8, %rsp
	pushq	-400(%rbp)
	movl	$1, %edi
	pushq	-408(%rbp)
	pushq	-416(%rbp)
	call	dpu_launch@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L88
.L90:
	movl	-420(%rbp), %eax
	movq	%rsp, %rcx
	movq	%rsp, -480(%rbp)
	leaq	15(,%rax,8), %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rdx
	andq	$-4096, %rdx
	subq	%rdx, %rcx
	movq	%rcx, %rdx
	cmpq	%rdx, %rsp
	je	.L93
.L163:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rdx, %rsp
	jne	.L163
.L93:
	andl	$4095, %eax
	subq	%rax, %rsp
	testq	%rax, %rax
	je	.L94
	orq	$0, -8(%rsp,%rax)
.L94:
	movq	-448(%rbp), %rsi
	movq	%rbx, %rdi
	movq	%rsp, %r12
	call	dpu_set_dpu_iterator_from@PLT
	movdqa	-256(%rbp), %xmm2
	movq	-240(%rbp), %rax
	cmpb	$0, -264(%rbp)
	movl	-272(%rbp), %r15d
	movq	%rax, -368(%rbp)
	movaps	%xmm2, -384(%rbp)
	je	.L99
	.p2align 4,,10
	.p2align 3
.L95:
	movl	$128, %edi
	call	malloc@PLT
	subq	$8, %rsp
	movq	%rax, (%r12,%r15,8)
	movq	%rax, %rdi
	pushq	-368(%rbp)
	pushq	-376(%rbp)
	pushq	-384(%rbp)
	call	dpu_prepare_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L164
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_next@PLT
	movdqa	-256(%rbp), %xmm6
	movq	-240(%rbp), %rax
	cmpb	$0, -264(%rbp)
	movl	-272(%rbp), %r15d
	movq	%rax, -368(%rbp)
	movaps	%xmm6, -384(%rbp)
	jne	.L95
.L99:
	subq	$8, %rsp
	pushq	-400(%rbp)
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	pushq	-408(%rbp)
	movl	$128, %ecx
	movl	$1, %edi
	leaq	.LC14(%rip), %rsi
	pushq	-416(%rbp)
	call	dpu_push_xfer@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L165
	movq	-448(%rbp), %rsi
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_from@PLT
	cmpb	$0, -264(%rbp)
	movl	-272(%rbp), %eax
	je	.L100
	movq	-464(%rbp), %r15
	.p2align 4,,10
	.p2align 3
.L101:
	movq	(%r12,%rax,8), %rdi
	movq	16(%rdi), %rdx
	movq	8(%rdi), %rax
	cmpq	%rax, (%rdi)
	cmovge	(%rdi), %rax
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	24(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	32(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	40(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	48(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	56(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	64(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	72(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	80(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	88(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	96(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	104(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	112(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	movq	120(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	cmpq	%rax, %r15
	cmovl	%rax, %r15
	call	free@PLT
	movq	%rbx, %rdi
	call	dpu_set_dpu_iterator_next@PLT
	cmpb	$0, -264(%rbp)
	movl	-272(%rbp), %eax
	jne	.L101
	movq	%r15, -464(%rbp)
.L100:
	movl	-440(%rbp), %ecx
	cmpl	%ecx, -452(%rbp)
	jbe	.L166
.L102:
	addl	$1, -440(%rbp)
	movq	-480(%rbp), %rsp
	movl	-440(%rbp), %eax
	cmpl	-456(%rbp), %eax
	jne	.L104
.L68:
	leaq	.LC15(%rip), %rsi
	movl	$1, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	pxor	%xmm7, %xmm7
	movsd	-96(%rbp), %xmm0
	imull	$1000, -512(%rbp), %eax
	leaq	.LC5(%rip), %rsi
	movl	$1, %edi
	cvtsi2sdl	%eax, %xmm7
	movl	$1, %eax
	divsd	%xmm7, %xmm0
	movsd	%xmm7, -440(%rbp)
	call	__printf_chk@PLT
	leaq	.LC16(%rip), %rsi
	movl	$1, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$1, %edi
	movl	$1, %eax
	leaq	.LC5(%rip), %rsi
	movsd	-88(%rbp), %xmm0
	divsd	-440(%rbp), %xmm0
	call	__printf_chk@PLT
	leaq	.LC17(%rip), %rsi
	movl	$1, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$1, %edi
	movl	$1, %eax
	leaq	.LC5(%rip), %rsi
	movsd	-80(%rbp), %xmm0
	divsd	-440(%rbp), %xmm0
	call	__printf_chk@PLT
	leaq	.LC18(%rip), %rsi
	movl	$1, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$1, %edi
	movl	$1, %eax
	leaq	.LC5(%rip), %rsi
	movsd	-72(%rbp), %xmm0
	divsd	-440(%rbp), %xmm0
	call	__printf_chk@PLT
	movq	-496(%rbp), %rcx
	cmpq	%rcx, -464(%rbp)
	je	.L167
	leaq	.LC20(%rip), %rsi
	movl	$1, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L106:
	movq	%r13, %rdi
	call	free@PLT
	pushq	%rcx
	pushq	-400(%rbp)
	pushq	-408(%rbp)
	pushq	-416(%rbp)
	call	dpu_free@PLT
	addq	$32, %rsp
	movl	%eax, %edi
	testl	%eax, %eax
	jne	.L168
	xorl	%eax, %eax
	movq	-496(%rbp), %rsi
	cmpq	%rsi, -464(%rbp)
	setne	%al
	movq	-56(%rbp), %rcx
	xorq	%fs:40, %rcx
	jne	.L169
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L111:
	.cfi_restore_state
	movq	%r9, %rsi
	leaq	-1(%rax), %rcx
	movq	%rsi, %r9
	jmp	.L170
.L162:
	xorl	%esi, %esi
	leaq	-144(%rbp), %rdi
	call	gettimeofday@PLT
	movq	-144(%rbp), %rax
	pxor	%xmm0, %xmm0
	subq	-208(%rbp), %rax
	cvtsi2sdq	%rax, %xmm0
	pxor	%xmm1, %xmm1
	movq	-136(%rbp), %rax
	subq	-200(%rbp), %rax
	mulsd	.LC4(%rip), %xmm0
	cvtsi2sdq	%rax, %xmm1
	movl	-440(%rbp), %esi
	addsd	%xmm1, %xmm0
	addsd	-88(%rbp), %xmm0
	movsd	%xmm0, -88(%rbp)
	cmpl	%esi, -452(%rbp)
	jne	.L87
	movq	$0x000000000, -80(%rbp)
.L87:
	leaq	-192(%rbp), %rdi
	xorl	%esi, %esi
	call	gettimeofday@PLT
	subq	$8, %rsp
	pushq	-400(%rbp)
	movl	$1, %edi
	pushq	-408(%rbp)
	pushq	-416(%rbp)
	call	dpu_launch@PLT
	addq	$32, %rsp
	testl	%eax, %eax
	jne	.L88
	xorl	%esi, %esi
	leaq	-128(%rbp), %rdi
	call	gettimeofday@PLT
	movq	-128(%rbp), %rax
	pxor	%xmm0, %xmm0
	subq	-192(%rbp), %rax
	cvtsi2sdq	%rax, %xmm0
	pxor	%xmm1, %xmm1
	movq	-120(%rbp), %rax
	subq	-184(%rbp), %rax
	mulsd	.LC4(%rip), %xmm0
	cvtsi2sdq	%rax, %xmm1
	movl	-440(%rbp), %esi
	addsd	%xmm1, %xmm0
	addsd	-80(%rbp), %xmm0
	movsd	%xmm0, -80(%rbp)
	cmpl	%esi, -452(%rbp)
	jne	.L91
	movq	$0x000000000, -72(%rbp)
.L91:
	leaq	-176(%rbp), %rdi
	xorl	%esi, %esi
	call	gettimeofday@PLT
	jmp	.L90
.L166:
	leaq	-112(%rbp), %rdi
	xorl	%esi, %esi
	call	gettimeofday@PLT
	movq	-112(%rbp), %rax
	pxor	%xmm0, %xmm0
	subq	-176(%rbp), %rax
	cvtsi2sdq	%rax, %xmm0
	pxor	%xmm1, %xmm1
	movq	-104(%rbp), %rax
	subq	-168(%rbp), %rax
	mulsd	.LC4(%rip), %xmm0
	cvtsi2sdq	%rax, %xmm1
	addsd	%xmm1, %xmm0
	addsd	-72(%rbp), %xmm0
	movsd	%xmm0, -72(%rbp)
	jmp	.L102
.L154:
	leaq	(%rcx,%r13), %rbx
	subq	%rdx, %rbx
	xorl	%edx, %edx
	movq	%rbx, %rax
	divq	%rcx
	testq	%rdx, %rdx
	je	.L57
	leaq	__PRETTY_FUNCTION__.3640(%rip), %rcx
	movl	$96, %edx
	leaq	.LC8(%rip), %rsi
	leaq	.LC11(%rip), %rdi
	call	__assert_fail@PLT
.L167:
	leaq	.LC19(%rip), %rsi
	movl	$1, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L106
.L156:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	pushq	%r14
	leaq	__func__.3637(%rip), %r9
	pushq	%rax
	movl	$122, %r8d
.L150:
	leaq	.LC8(%rip), %rcx
	leaq	.LC9(%rip), %rdx
	movl	$1, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movl	$1, %edi
	call	exit@PLT
.L158:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	pushq	%r12
	leaq	__func__.3637(%rip), %r9
	pushq	%rax
	movl	$131, %r8d
	jmp	.L150
.L160:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	leaq	__func__.3637(%rip), %r9
	movl	$140, %r8d
	pushq	%r11
	pushq	%rax
	jmp	.L150
.L110:
	xorl	%eax, %eax
	jmp	.L60
.L59:
	leaq	-224(%rbp), %r12
	xorl	%esi, %esi
	movq	$0x000000000, -96(%rbp)
	movq	%r12, %rdi
	call	gettimeofday@PLT
	movq	$-1, -496(%rbp)
	jmp	.L108
.L164:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	leaq	__func__.3637(%rip), %r9
	pushq	%r8
	movl	$186, %r8d
	pushq	%rax
	jmp	.L150
.L169:
	call	__stack_chk_fail@PLT
.L152:
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	leaq	__func__.3637(%rip), %r9
	movl	$84, %r8d
	pushq	%rdx
	pushq	%rax
	jmp	.L150
.L157:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	pushq	%r13
	leaq	__func__.3637(%rip), %r9
	pushq	%rax
	movl	$125, %r8d
	jmp	.L150
.L112:
	movq	$-1, -464(%rbp)
	jmp	.L68
.L165:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	leaq	__func__.3637(%rip), %r9
	movl	$189, %r8d
	pushq	%rsi
	pushq	%rax
	jmp	.L150
.L151:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	leaq	__func__.3637(%rip), %r9
	movl	$83, %r8d
	pushq	%rcx
	pushq	%rax
	jmp	.L150
.L159:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	pushq	%rbx
	leaq	__func__.3637(%rip), %r9
	pushq	%rax
	movl	$134, %r8d
	jmp	.L150
.L88:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	movl	$157, %r8d
	pushq	%r9
	leaq	__func__.3637(%rip), %r9
	pushq	%rax
	jmp	.L150
.L153:
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	pushq	%r15
	leaq	__func__.3637(%rip), %r9
	pushq	%rax
	movl	$85, %r8d
	jmp	.L150
.L161:
	movl	%eax, %edi
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	leaq	__func__.3637(%rip), %r9
	movl	$143, %r8d
	pushq	%r10
	pushq	%rax
	jmp	.L150
.L168:
	call	dpu_error_to_string@PLT
	movq	stderr(%rip), %rdi
	leaq	__func__.3637(%rip), %r9
	movl	$229, %r8d
	pushq	%rdx
	pushq	%rax
	jmp	.L150
	.cfi_endproc
.LFE44:
	.size	main, .-main
	.section	.rodata
	.type	__PRETTY_FUNCTION__.3640, @object
	.size	__PRETTY_FUNCTION__.3640, 5
__PRETTY_FUNCTION__.3640:
	.string	"main"
	.type	__func__.3637, @object
	.size	__func__.3637, 5
__func__.3637:
	.string	"main"
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	0
	.long	1093567616
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.quad	0
	.quad	1
	.align 16
.LC7:
	.quad	2
	.quad	2
	.ident	"GCC: (Ubuntu 9.4.0-1ubuntu1~20.04.2) 9.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	 1f - 0f
	.long	 4f - 1f
	.long	 5
0:
	.string	 "GNU"
1:
	.align 8
	.long	 0xc0000002
	.long	 3f - 2f
2:
	.long	 0x3
3:
	.align 8
4:
