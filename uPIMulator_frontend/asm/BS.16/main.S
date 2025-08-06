	.text
	.file	"task.c"
.section	.text.fault_notif,"ax",@progbits
	.globl	fault_notif                         // -- Begin function syscall
	.type	fault_notif,@function
fault_notif:                                // @syscall
// %bb.0:
	fault 1
.section	.text.print_debug,"ax",@progbits
	.globl	print_debug                         // -- Begin function syscall
	.type	print_debug,@function
print_debug:                                // @syscall
// %bb.0:
	add r1, r1, 8
	time_cfg r0,r1
	jump r23
                                        // Start of file scope inline assembly
	.section	.data.my_barrier,"aw",@progbits
	.type	my_barrier,@object
	.globl	my_barrier
	.p2align	2
my_barrier:
	.byte	255
	.byte	16
	.byte	16
	.byte	__atomic_bit_barrier_my_barrier
	.size	my_barrier, 4
	.text

                                        // End of file scope inline assembly
	.file	1 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/BS" "dpu/task.c"
	.file	2 "/usr/bin/../share/upmem/include/stdlib" "stdint.h"
	.file	3 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/BS" "support/common.h"
	.section	.text.search,"ax",@progbits
	.globl	search                          // -- Begin function search
	.type	search,@function
search:                                 // @search
.Lfunc_begin0:
	.loc	1 21 0                          // dpu/task.c:21:0
	.cfi_sections .debug_frame
	.cfi_startproc
// %bb.0:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	.cfi_def_cfa_offset 0
	//DEBUG_VALUE: search:found <- -2
	.loc	1 23 12 prologue_end            // dpu/task.c:23:12
	lw r6, r0, 0
	//DEBUG_VALUE: search:searching_for <- $d2
	move.s d4, -2
.Ltmp0:
	.loc	1 23 7 is_stmt 0                // dpu/task.c:23:7
	jgts r6, r3, .LBB0_3
.Ltmp1:
// %bb.1:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: search:found <- -2
	.loc	1 0 7                           // dpu/task.c:0:7
	move r1, 0
.Ltmp2:
	//DEBUG_VALUE: i <- 0
	.loc	1 28 11 is_stmt 1               // dpu/task.c:28:11
	jeq r6, r3, .LBB0_2
.Ltmp3:
// %bb.4:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 0
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 1
	.loc	1 28 16 is_stmt 0               // dpu/task.c:28:16
	lw r4, r0, 8
	move r1, 1
.Ltmp4:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp5:
// %bb.5:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 1
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 2
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 16
	move r1, 2
.Ltmp6:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp7:
// %bb.6:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 2
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 3
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 24
	move r1, 3
.Ltmp8:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp9:
// %bb.7:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 3
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 4
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 32
	move r1, 4
.Ltmp10:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp11:
// %bb.8:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 4
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 5
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 40
	move r1, 5
.Ltmp12:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp13:
// %bb.9:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 5
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 6
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 48
	move r1, 6
.Ltmp14:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp15:
// %bb.10:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 6
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 7
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 56
	move r1, 7
.Ltmp16:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp17:
// %bb.11:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 7
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 8
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 64
	move r1, 8
.Ltmp18:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp19:
// %bb.12:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 8
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 9
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 72
	move r1, 9
.Ltmp20:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp21:
// %bb.13:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 9
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 10
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 80
	move r1, 10
.Ltmp22:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp23:
// %bb.14:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 10
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 11
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 88
	move r1, 11
.Ltmp24:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp25:
// %bb.15:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 11
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 12
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 96
	move r1, 12
.Ltmp26:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp27:
// %bb.16:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 12
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 13
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 104
	move r1, 13
.Ltmp28:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp29:
// %bb.17:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 13
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 14
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 112
	move r1, 14
.Ltmp30:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp31:
// %bb.18:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 14
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 15
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 120
	move r1, 15
.Ltmp32:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp33:
// %bb.19:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 15
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 16
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 128
	move r1, 16
.Ltmp34:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp35:
// %bb.20:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 16
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 17
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 136
	move r1, 17
.Ltmp36:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp37:
// %bb.21:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 17
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 18
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 144
	move r1, 18
.Ltmp38:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp39:
// %bb.22:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 18
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 19
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 152
	move r1, 19
.Ltmp40:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp41:
// %bb.23:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 19
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 20
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 160
	move r1, 20
.Ltmp42:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp43:
// %bb.24:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 20
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 21
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 168
	move r1, 21
.Ltmp44:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp45:
// %bb.25:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 21
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 22
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 176
	move r1, 22
.Ltmp46:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp47:
// %bb.26:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 22
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 23
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 184
	move r1, 23
.Ltmp48:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp49:
// %bb.27:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 23
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 24
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 192
	move r1, 24
.Ltmp50:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp51:
// %bb.28:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 24
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 25
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 200
	move r1, 25
.Ltmp52:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp53:
// %bb.29:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 25
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 26
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 208
	move r1, 26
.Ltmp54:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp55:
// %bb.30:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 26
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 27
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 216
	move r1, 27
.Ltmp56:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp57:
// %bb.31:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 27
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 28
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 224
	move r1, 28
.Ltmp58:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp59:
// %bb.32:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 28
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 29
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 232
	move r1, 29
.Ltmp60:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp61:
// %bb.33:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 29
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 30
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r4, r0, 240
	move r1, 30
.Ltmp62:
	.loc	1 28 11                         // dpu/task.c:28:11
	jeq r4, r3, .LBB0_2
.Ltmp63:
// %bb.34:
	//DEBUG_VALUE: search:bufferA <- $r0
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: i <- 30
	//DEBUG_VALUE: search:found <- -2
	//DEBUG_VALUE: i <- 31
	.loc	1 28 16                         // dpu/task.c:28:16
	lw r0, r0, 248
.Ltmp64:
	.loc	1 0 16                          // dpu/task.c:0:16
	move.s d4, -1
	move r1, 31
.Ltmp65:
	.loc	1 28 11                         // dpu/task.c:28:11
	jneq r0, r3, .LBB0_3
.Ltmp66:
.LBB0_2:
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: search:found <- -2
	.loc	1 30 17 is_stmt 1               // dpu/task.c:30:17
	move.u d4, r1
.Ltmp67:
	//DEBUG_VALUE: search:found <- $d4
.LBB0_3:
	//DEBUG_VALUE: search:searching_for <- $d2
	//DEBUG_VALUE: search:found <- $d4
	.loc	1 35 3                          // dpu/task.c:35:3
	movd d0, d4
	jump r23
.Ltmp68:
.Lfunc_end0:
	.size	search, .Lfunc_end0-search
	.cfi_endproc
	.section	.stack_sizes,"o",@progbits,.text.search
	.long	.Lfunc_begin0
	.byte	0
	.section	.text.search,"ax",@progbits
                                        // -- End function
	.section	.text.main_kernel1,"ax",@progbits
	.globl	main_kernel1                    // -- Begin function main_kernel1
	.type	main_kernel1,@function
main_kernel1:                           // @main_kernel1
.Lfunc_begin1:
	.loc	1 52 0                          // dpu/task.c:52:0
	.cfi_startproc
// %bb.0:
	.cfi_def_cfa_offset -64
	.cfi_offset 23, -8
	.cfi_offset 22, -4
	sd r22, 56, d22
	add r22, r22, 64
	.cfi_offset 15, -40
	.cfi_offset 14, -36
.Ltmp69:
	sd r22, -40, d14
	.cfi_offset 17, -48
	.cfi_offset 16, -44
	sd r22, -48, d16
	.cfi_offset 19, -56
	.cfi_offset 18, -52
	sd r22, -56, d18
	.cfi_offset 21, -64
	.cfi_offset 20, -60
	sd r22, -64, d20
.Ltmp70:
	//DEBUG_VALUE: main_kernel1:tasklet_id <- $r14
	.file	4 "/usr/bin/../share/upmem/include/syslib" "defs.h"
	.loc	4 35 12 prologue_end            // /usr/bin/../share/upmem/include/syslib/defs.h:35:12
	move r14, id, nz, .LBB1_2
.Ltmp71:
// %bb.1:
	.loc	1 60 5                          // dpu/task.c:60:5
	call r23, mem_reset
.Ltmp72:
.LBB1_2:
	.loc	1 63 3                          // dpu/task.c:63:3
	move r0, my_barrier
	call r23, barrier_wait
.Ltmp73:
	.loc	1 0 3 is_stmt 0                 // dpu/task.c:0:3
	move r1, 3
	.loc	1 64 3 is_stmt 1                // dpu/task.c:64:3
	move r0, r14
	call r23, print_debug
.Ltmp74:
	.loc	1 67 45                         // dpu/task.c:67:45
	move r20, DPU_INPUT_ARGUMENTS
	lw r16, zero, DPU_INPUT_ARGUMENTS
.Ltmp75:
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- undef
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_aux <- undef
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- undef
	//DEBUG_VALUE: main_kernel1:input_size <- undef
	.loc	1 73 102                        // dpu/task.c:73:102
	ld d18, r20, 8
.Ltmp76:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- undef
	.loc	1 0 102 is_stmt 0               // dpu/task.c:0:102
	move r17, 256
	.loc	1 76 29 is_stmt 1               // dpu/task.c:76:29
	move r0, r17
	call r23, mem_alloc
.Ltmp77:
	move r15, r0
.Ltmp78:
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	.loc	1 77 33                         // dpu/task.c:77:33
	move r0, r17
	call r23, mem_alloc
.Ltmp79:
	sw r22, -24, r0
.Ltmp80:
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	.loc	1 78 33                         // dpu/task.c:78:33
	move r0, r17
	call r23, mem_alloc
.Ltmp81:
	.loc	1 83 61                         // dpu/task.c:83:61
	ld d2, r20, 8
	move.s d4, 16
.Ltmp82:
	sw r22, -20, r0
.Ltmp83:
	//DEBUG_VALUE: targets <- 0
	//DEBUG_VALUE: main_kernel1:result <- undef
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- undef
	.loc	1 83 3 is_stmt 0                // dpu/task.c:83:3
	sub zero, r3, r5
	subc zero, r2, r4, geu, .LBB1_3
.Ltmp84:
.LBB1_19:
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	.loc	1 0 3                           // dpu/task.c:0:3
	move r1, 1
	.loc	1 161 3 is_stmt 1               // dpu/task.c:161:3
	move r0, r14
	call r23, print_debug
.Ltmp85:
	.loc	1 162 3                         // dpu/task.c:162:3
	move r0, my_barrier
	call r23, barrier_wait
.Ltmp86:
	.loc	1 0 3 is_stmt 0                 // dpu/task.c:0:3
	move r1, 2
	.loc	1 163 3 is_stmt 1               // dpu/task.c:163:3
	move r0, r14
	call r23, print_debug
.Ltmp87:
	.loc	1 0 3 is_stmt 0                 // dpu/task.c:0:3
	move r1, 4
	.loc	1 164 3 is_stmt 1               // dpu/task.c:164:3
	move r0, r14
	call r23, print_debug
.Ltmp88:
	.loc	1 0 3 is_stmt 0                 // dpu/task.c:0:3
	move r0, 0
	.loc	1 165 3 is_stmt 1               // dpu/task.c:165:3
	ld d20, r22, -64
	ld d18, r22, -56
	ld d16, r22, -48
	ld d14, r22, -40
.Ltmp89:
	ld d22, r22, -8
.Ltmp90:
	jump r23
.LBB1_3:
.Ltmp91:
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	.loc	1 0 0 is_stmt 0                 // dpu/task.c:0:0
	lsl r17, r16, 3
	move r20, __sys_used_mram_end
.Ltmp92:
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_aux <- $r20
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r20
	lsl_add r16, r20, r16, 3
.Ltmp93:
	//DEBUG_VALUE: main_kernel1:result <- undef
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r16
	.loc	1 73 116 is_stmt 1              // dpu/task.c:73:116
	lsrx r0, r18, 4
	lsr_add r3, r0, r19, 4
	lsr r2, r18, 4
	.loc	1 73 44 is_stmt 0               // dpu/task.c:73:44
	move r0, r14
	move r1, r3
	call r23, __mulsi3
.Ltmp94:
	sw r22, -16, r16
.Ltmp95:
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- [DW_OP_constu 16, DW_OP_minus] [$r22+0]
	lsl_add r19, r16, r0, 3
.Ltmp96:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	.loc	1 0 44                          // dpu/task.c:0:44
	add r0, r20, r17
	add r0, r0, -2048
	sw r22, -12, r0
	add r0, r20, r20
	add r0, r17, r0
	lsr r17, r0, 1
	move r16, 0, true, .LBB1_4
.Ltmp97:
.LBB1_16:                               //   in Loop: Header=BB1_4 Depth=1
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: end <- 1
	//DEBUG_VALUE: mram_read:from <- $r0
	//DEBUG_VALUE: mram_read:to <- $r15
	//DEBUG_VALUE: mram_read:nb_of_bytes <- 256
	.file	5 "/usr/bin/../share/upmem/include/syslib" "mram.h"
	.loc	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	ldma r15, r0, 31
.Ltmp98:
	.loc	1 152 33                        // dpu/task.c:152:33
	ld d2, r22, -32
.Ltmp99:
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	.loc	1 152 17 is_stmt 0              // dpu/task.c:152:17
	move r0, r15
.Ltmp100:
	call r23, search
.Ltmp101:
	//DEBUG_VALUE: main_kernel1:found <- $d0
	.loc	1 154 13 is_stmt 1              // dpu/task.c:154:13
	jlts r1, 0, .LBB1_18
.Ltmp102:
.LBB1_6:                                //   in Loop: Header=BB1_4 Depth=1
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	//DEBUG_VALUE: main_kernel1:found <- $d0
	.loc	1 0 0 is_stmt 0                 // dpu/task.c:0:0
	move r2, __sys_used_mram_end
.Ltmp103:
	sub r2, r21, r2
	lsr r2, r2, 3
	move.u d2, r2
	add r1, r1, r3
.Ltmp104:
	addc r0, r0, r2
	lsl r2, r14, 3
	sd r2, DPU_RESULTS, d0
.Ltmp105:
.LBB1_18:                               //   in Loop: Header=BB1_4 Depth=1
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	.loc	1 83 61 is_stmt 1               // dpu/task.c:83:61
	move r0, DPU_INPUT_ARGUMENTS
	ld d0, r0, 8
	.loc	1 83 98 is_stmt 0               // dpu/task.c:83:98
	add r16, r16, 1
.Ltmp106:
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	.loc	1 83 30                         // dpu/task.c:83:30
	move.u d2, r16
	.loc	1 83 75                         // dpu/task.c:83:75
	lsrx r4, r0, 4
	lsr_add r5, r4, r1, 4
	lsr r4, r0, 4
.Ltmp107:
	.loc	1 83 3                          // dpu/task.c:83:3
	sub zero, r5, r3
	subc zero, r4, r2, xleu, .LBB1_19
.Ltmp108:
.LBB1_4:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_5 Depth 2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:found <- -1
	.loc	1 0 3                           // dpu/task.c:0:3
	add r0, r22, -32
.Ltmp109:
	//DEBUG_VALUE: mram_read:nb_of_bytes <- 8
	//DEBUG_VALUE: main_kernel1:searching_for <- [DW_OP_constu 32, DW_OP_minus, DW_OP_deref] $r22
	//DEBUG_VALUE: mram_read:from <- $r19
	//DEBUG_VALUE: targets <- $r16
	.loc	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	ldma r0, r19, 0
.Ltmp110:
	.loc	1 88 35                         // dpu/task.c:88:35
	add r19, r19, 8
.Ltmp111:
	//DEBUG_VALUE: mram_read:nb_of_bytes <- 256
	//DEBUG_VALUE: mram_read:to <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: mram_read:to <- [DW_OP_constu 32, DW_OP_minus, DW_OP_stack_value] $r22
	//DEBUG_VALUE: end <- 0
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- [DW_OP_constu 16, DW_OP_minus] [$r22+0]
	.loc	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	move r18, __sys_used_mram_end
.Ltmp112:
	//DEBUG_VALUE: mram_read:from <- $r18
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_aux <- $r18
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	lw r0, r22, -24
.Ltmp113:
	//DEBUG_VALUE: mram_read:to <- $r0
	ldma r0, r18, 31
.Ltmp114:
	//DEBUG_VALUE: mram_read:to <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	.loc	5 35 24 is_stmt 0               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	lw r0, r22, -20
	lw r1, r22, -12
.Ltmp115:
	//DEBUG_VALUE: mram_read:nb_of_bytes <- 256
	//DEBUG_VALUE: mram_read:to <- $r0
	//DEBUG_VALUE: mram_read:from <- $r1
	ldma r0, r1, 31
.Ltmp116:
	//DEBUG_VALUE: current_mram_block_addr_A <- $r17
	//DEBUG_VALUE: mram_read:to <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: mram_read:from <- [DW_OP_constu 12, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: end <- undef
	.loc	5 0 24                          // /usr/bin/../share/upmem/include/syslib/mram.h:0:24
	move r21, r17
	lw r20, r22, -16
.Ltmp117:
.LBB1_5:                                //   Parent Loop BB1_4 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: mram_read:from <- $r21
	//DEBUG_VALUE: mram_read:to <- $r15
	//DEBUG_VALUE: mram_read:nb_of_bytes <- 256
	.loc	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	ldma r15, r21, 31
.Ltmp118:
	.loc	1 110 31 is_stmt 1              // dpu/task.c:110:31
	ld d2, r22, -32
.Ltmp119:
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	.loc	1 110 15 is_stmt 0              // dpu/task.c:110:15
	move r0, r15
	call r23, search
.Ltmp120:
	//DEBUG_VALUE: main_kernel1:found <- $d0
	.loc	1 113 11 is_stmt 1              // dpu/task.c:113:11
	jges r1, 0, .LBB1_6
.Ltmp121:
// %bb.7:                               //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	//DEBUG_VALUE: main_kernel1:found <- $d0
	.loc	1 120 11                        // dpu/task.c:120:11
	jeq r1, -1, .LBB1_10
.Ltmp122:
// %bb.8:                               //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	//DEBUG_VALUE: main_kernel1:found <- $d0
	jneq r1, -2, .LBB1_12
.Ltmp123:
// %bb.9:                               //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	//DEBUG_VALUE: main_kernel1:found <- $d0
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r21
	.loc	1 123 64                        // dpu/task.c:123:64
	add r0, r21, r18
.Ltmp124:
	.loc	1 123 91 is_stmt 0              // dpu/task.c:123:91
	lsr r0, r0, 1
.Ltmp125:
	//DEBUG_VALUE: current_mram_block_addr_A <- $r0
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	.loc	1 0 0                           // dpu/task.c:0:0
	move r20, r21, true, .LBB1_11
.Ltmp126:
.LBB1_10:                               //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	//DEBUG_VALUE: main_kernel1:found <- $d0
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r21
	.loc	1 130 64 is_stmt 1              // dpu/task.c:130:64
	add r0, r21, r20
.Ltmp127:
	.loc	1 130 89 is_stmt 0              // dpu/task.c:130:89
	lsr r0, r0, 1
.Ltmp128:
	//DEBUG_VALUE: current_mram_block_addr_A <- $r0
	.loc	1 0 0                           // dpu/task.c:0:0
	move r18, r21
.Ltmp129:
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
.LBB1_11:                               //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: current_mram_block_addr_A <- $r0
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	move r21, r0
.Ltmp130:
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
.LBB1_12:                               //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	.loc	1 134 37 is_stmt 1              // dpu/task.c:134:37
	move r0, __sys_used_mram_end
	add r0, r0, 256
	move r2, 0
.Ltmp131:
	.loc	1 134 11 is_stmt 0              // dpu/task.c:134:11
	jgeu r21, r0, .LBB1_15
.Ltmp132:
// %bb.13:                              //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: end <- 1
	//DEBUG_VALUE: mram_read:from <- $r21
	//DEBUG_VALUE: mram_read:to <- $r15
	//DEBUG_VALUE: mram_read:nb_of_bytes <- 256
	.loc	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	ldma r15, r21, 31
.Ltmp133:
	.loc	1 138 33                        // dpu/task.c:138:33
	ld d2, r22, -32
.Ltmp134:
	//DEBUG_VALUE: main_kernel1:searching_for <- $d2
	.loc	1 138 17 is_stmt 0              // dpu/task.c:138:17
	move r0, r15
	call r23, search
.Ltmp135:
	//DEBUG_VALUE: main_kernel1:found <- $d0
	.loc	1 0 17                          // dpu/task.c:0:17
	move r2, 1
.Ltmp136:
	.loc	1 140 13 is_stmt 1              // dpu/task.c:140:13
	jlts r1, 0, .LBB1_15
.Ltmp137:
// %bb.14:                              //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:found <- $d0
	//DEBUG_VALUE: end <- 1
	//DEBUG_VALUE: end <- 1
	.loc	1 143 62                        // dpu/task.c:143:62
	move r3, __sys_used_mram_end
	sub r3, r21, r3
	.loc	1 143 91 is_stmt 0              // dpu/task.c:143:91
	lsr r3, r3, 3
	.loc	1 143 35                        // dpu/task.c:143:35
	move.u d4, r3
	.loc	1 143 33                        // dpu/task.c:143:33
	add r1, r1, r5
.Ltmp138:
	addc r0, r0, r4
	.loc	1 143 25                        // dpu/task.c:143:25
	lsl r3, r14, 3
	sd r3, DPU_RESULTS, d0
.Ltmp139:
.LBB1_15:                               //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: end <- undef
	.loc	1 148 62 is_stmt 1              // dpu/task.c:148:62
	add r0, r20, -256
.Ltmp140:
	.loc	1 148 11 is_stmt 0              // dpu/task.c:148:11
	jgtu r21, r0, .LBB1_16
.Ltmp141:
// %bb.17:                              //   in Loop: Header=BB1_5 Depth=2
	//DEBUG_VALUE: main_kernel1:cache_aux_B <- [DW_OP_constu 20, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: main_kernel1:cache_aux_A <- [DW_OP_constu 24, DW_OP_minus] [$r22+0]
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query <- $r19
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: targets <- $r16
	//DEBUG_VALUE: main_kernel1:cache_A <- $r15
	//DEBUG_VALUE: main_kernel1:start_mram_block_addr_A <- $r18
	//DEBUG_VALUE: main_kernel1:end_mram_block_addr_A <- $r20
	//DEBUG_VALUE: end <- undef
	//DEBUG_VALUE: current_mram_block_addr_A <- $r21
	.loc	1 104 5 is_stmt 1               // dpu/task.c:104:5
	jeq r2, 0, .LBB1_5
	jump .LBB1_18
.Ltmp142:
.Lfunc_end1:
	.size	main_kernel1, .Lfunc_end1-main_kernel1
	.cfi_endproc
	.file	6 "/usr/bin/../share/upmem/include/syslib" "sysdef.h"
	.section	.stack_sizes,"o",@progbits,.text.main_kernel1
	.long	.Lfunc_begin1
	.byte	64
	.section	.text.main_kernel1,"ax",@progbits
                                        // -- End function
	.section	.text.main,"ax",@progbits
	.globl	main                            // -- Begin function main
	.type	main,@function
main:                                   // @main
.Lfunc_begin2:
	.loc	1 45 0                          // dpu/task.c:45:0
	.cfi_startproc
// %bb.0:
	.cfi_def_cfa_offset -8
	.cfi_offset 23, -8
	.cfi_offset 22, -4
	sd r22, 0, d22
	add r22, r22, 8
.Ltmp143:
	.loc	1 47 38 prologue_end            // dpu/task.c:47:38
	move r0, DPU_INPUT_ARGUMENTS
	lw r0, r0, 16
	.loc	1 47 10 is_stmt 0               // dpu/task.c:47:10
	lsl r0, r0, 2
	lw r0, r0, kernels
	call r23, r0
.Ltmp144:
	.loc	1 47 3                          // dpu/task.c:47:3
	ld d22, r22, -8
	jump r23
.Ltmp145:
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
	.section	.stack_sizes,"o",@progbits,.text.main
	.long	.Lfunc_begin2
	.byte	8
	.section	.text.main,"ax",@progbits
                                        // -- End function
	.type	kernels,@object                 // @kernels
	.section	.data.kernels,"aw",@progbits
	.globl	kernels
	.p2align	2
kernels:
	.long	main_kernel1
	.size	kernels, 4

	.type	DPU_INPUT_ARGUMENTS,@object     // @DPU_INPUT_ARGUMENTS
	.section	.dpu_host,"aw",@progbits
	.globl	DPU_INPUT_ARGUMENTS
	.p2align	3
DPU_INPUT_ARGUMENTS:
	.zero	24
	.size	DPU_INPUT_ARGUMENTS, 24

	.type	DPU_RESULTS,@object             // @DPU_RESULTS
	.globl	DPU_RESULTS
	.p2align	3
DPU_RESULTS:
	.zero	128
	.size	DPU_RESULTS, 128

	.type	__atomic_bit_barrier_my_barrier,@object // @__atomic_bit_barrier_my_barrier
	.section	.atomic,"aw",@progbits
	.globl	__atomic_bit_barrier_my_barrier
__atomic_bit_barrier_my_barrier:
	.byte	0                               // 0x0
	.size	__atomic_bit_barrier_my_barrier, 1

	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
	.long	-1
	.long	.Lfunc_begin0                   //   base address
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp64-.Lfunc_begin0
	.short	1                               // Loc expr size
	.byte	80                              // DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc1:
	.long	-1
	.long	.Lfunc_begin0                   //   base address
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp67-.Lfunc_begin0
	.short	12                              // Loc expr size
	.byte	16                              // DW_OP_constu
	.byte	254                             // 18446744073709551614
	.byte	255                             // 
	.byte	255                             // 
	.byte	255                             // 
	.byte	255                             // 
	.byte	255                             // 
	.byte	255                             // 
	.byte	255                             // 
	.byte	255                             // 
	.byte	1                               // 
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp67-.Lfunc_begin0
	.long	.Lfunc_end0-.Lfunc_begin0
	.short	6                               // Loc expr size
	.byte	85                              // sub-register DW_OP_reg5
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	84                              // sub-register DW_OP_reg4
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	0
	.long	0
.Ldebug_loc2:
	.long	-1
	.long	.Lfunc_begin0                   //   base address
	.long	.Ltmp2-.Lfunc_begin0
	.long	.Ltmp3-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	48                              // DW_OP_lit0
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp3-.Lfunc_begin0
	.long	.Ltmp5-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	49                              // DW_OP_lit1
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp5-.Lfunc_begin0
	.long	.Ltmp7-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	50                              // DW_OP_lit2
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp9-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	51                              // DW_OP_lit3
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp9-.Lfunc_begin0
	.long	.Ltmp11-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	52                              // DW_OP_lit4
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp11-.Lfunc_begin0
	.long	.Ltmp13-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	53                              // DW_OP_lit5
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp13-.Lfunc_begin0
	.long	.Ltmp15-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	54                              // DW_OP_lit6
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp15-.Lfunc_begin0
	.long	.Ltmp17-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	55                              // DW_OP_lit7
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp17-.Lfunc_begin0
	.long	.Ltmp19-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	56                              // DW_OP_lit8
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp19-.Lfunc_begin0
	.long	.Ltmp21-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	57                              // DW_OP_lit9
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp21-.Lfunc_begin0
	.long	.Ltmp23-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	58                              // DW_OP_lit10
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp23-.Lfunc_begin0
	.long	.Ltmp25-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	59                              // DW_OP_lit11
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp25-.Lfunc_begin0
	.long	.Ltmp27-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	60                              // DW_OP_lit12
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp27-.Lfunc_begin0
	.long	.Ltmp29-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	61                              // DW_OP_lit13
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp29-.Lfunc_begin0
	.long	.Ltmp31-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	62                              // DW_OP_lit14
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp31-.Lfunc_begin0
	.long	.Ltmp33-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	63                              // DW_OP_lit15
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp33-.Lfunc_begin0
	.long	.Ltmp35-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	64                              // DW_OP_lit16
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp35-.Lfunc_begin0
	.long	.Ltmp37-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	65                              // DW_OP_lit17
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp37-.Lfunc_begin0
	.long	.Ltmp39-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	66                              // DW_OP_lit18
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp39-.Lfunc_begin0
	.long	.Ltmp41-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	67                              // DW_OP_lit19
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp41-.Lfunc_begin0
	.long	.Ltmp43-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	68                              // DW_OP_lit20
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp43-.Lfunc_begin0
	.long	.Ltmp45-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	69                              // DW_OP_lit21
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp45-.Lfunc_begin0
	.long	.Ltmp47-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	70                              // DW_OP_lit22
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp47-.Lfunc_begin0
	.long	.Ltmp49-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	71                              // DW_OP_lit23
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp49-.Lfunc_begin0
	.long	.Ltmp51-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	72                              // DW_OP_lit24
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp51-.Lfunc_begin0
	.long	.Ltmp53-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	73                              // DW_OP_lit25
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp53-.Lfunc_begin0
	.long	.Ltmp55-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	74                              // DW_OP_lit26
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp55-.Lfunc_begin0
	.long	.Ltmp57-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	75                              // DW_OP_lit27
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp57-.Lfunc_begin0
	.long	.Ltmp59-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	76                              // DW_OP_lit28
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp59-.Lfunc_begin0
	.long	.Ltmp61-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	77                              // DW_OP_lit29
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp61-.Lfunc_begin0
	.long	.Ltmp63-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	78                              // DW_OP_lit30
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp63-.Lfunc_begin0
	.long	.Ltmp66-.Lfunc_begin0
	.short	2                               // Loc expr size
	.byte	79                              // DW_OP_lit31
	.byte	159                             // DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc3:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp70-.Lfunc_begin1
	.long	.Ltmp71-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	94                              // DW_OP_reg14
	.long	0
	.long	0
.Ldebug_loc4:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp93-.Lfunc_begin1
	.long	.Ltmp95-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	96                              // DW_OP_reg16
	.long	.Ltmp95-.Lfunc_begin1
	.long	.Ltmp97-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	112                             // -16
	.long	.Ltmp97-.Lfunc_begin1
	.long	.Ltmp108-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	100                             // DW_OP_reg20
	.long	.Ltmp111-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	112                             // -16
	.long	.Ltmp117-.Lfunc_begin1
	.long	.Ltmp123-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	100                             // DW_OP_reg20
	.long	.Ltmp123-.Lfunc_begin1
	.long	.Ltmp125-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	101                             // DW_OP_reg21
	.long	.Ltmp125-.Lfunc_begin1
	.long	.Ltmp129-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	100                             // DW_OP_reg20
	.long	.Ltmp130-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	100                             // DW_OP_reg20
	.long	0
	.long	0
.Ldebug_loc5:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp92-.Lfunc_begin1
	.long	.Ltmp97-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	100                             // DW_OP_reg20
	.long	.Ltmp112-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	98                              // DW_OP_reg18
	.long	0
	.long	0
.Ldebug_loc6:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp92-.Lfunc_begin1
	.long	.Ltmp97-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	100                             // DW_OP_reg20
	.long	.Ltmp97-.Lfunc_begin1
	.long	.Ltmp108-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	98                              // DW_OP_reg18
	.long	.Ltmp112-.Lfunc_begin1
	.long	.Ltmp126-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	98                              // DW_OP_reg18
	.long	.Ltmp126-.Lfunc_begin1
	.long	.Ltmp129-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	101                             // DW_OP_reg21
	.long	.Ltmp129-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	98                              // DW_OP_reg18
	.long	0
	.long	0
.Ldebug_loc7:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp96-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	99                              // DW_OP_reg19
	.long	0
	.long	0
.Ldebug_loc8:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp78-.Lfunc_begin1
	.long	.Ltmp89-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	95                              // DW_OP_reg15
	.long	.Ltmp91-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	95                              // DW_OP_reg15
	.long	0
	.long	0
.Ldebug_loc9:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp80-.Lfunc_begin1
	.long	.Ltmp90-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	104                             // -24
	.long	.Ltmp91-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	104                             // -24
	.long	0
	.long	0
.Ldebug_loc10:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp83-.Lfunc_begin1
	.long	.Ltmp84-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	48                              // DW_OP_lit0
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp97-.Lfunc_begin1
	.long	.Ltmp108-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	96                              // DW_OP_reg16
	.long	.Ltmp109-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	96                              // DW_OP_reg16
	.long	0
	.long	0
.Ldebug_loc11:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp83-.Lfunc_begin1
	.long	.Ltmp90-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	108                             // -20
	.long	.Ltmp91-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	108                             // -20
	.long	0
	.long	0
.Ldebug_loc12:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp97-.Lfunc_begin1
	.long	.Ltmp105-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	101                             // DW_OP_reg21
	.long	.Ltmp116-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	97                              // DW_OP_reg17
	.long	.Ltmp117-.Lfunc_begin1
	.long	.Ltmp125-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	101                             // DW_OP_reg21
	.long	.Ltmp125-.Lfunc_begin1
	.long	.Ltmp126-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	80                              // DW_OP_reg0
	.long	.Ltmp126-.Lfunc_begin1
	.long	.Ltmp128-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	101                             // DW_OP_reg21
	.long	.Ltmp128-.Lfunc_begin1
	.long	.Ltmp130-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	80                              // DW_OP_reg0
	.long	.Ltmp130-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	101                             // DW_OP_reg21
	.long	0
	.long	0
.Ldebug_loc13:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp97-.Lfunc_begin1
	.long	.Ltmp102-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	49                              // DW_OP_lit1
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp111-.Lfunc_begin1
	.long	.Ltmp116-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	48                              // DW_OP_lit0
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp132-.Lfunc_begin1
	.long	.Ltmp139-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	49                              // DW_OP_lit1
	.byte	159                             // DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc14:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp99-.Lfunc_begin1
	.long	.Ltmp103-.Lfunc_begin1
	.short	6                               // Loc expr size
	.byte	83                              // sub-register DW_OP_reg3
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	82                              // sub-register DW_OP_reg2
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	.Ltmp109-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	96                              // -32
	.long	.Ltmp119-.Lfunc_begin1
	.long	.Ltmp131-.Lfunc_begin1
	.short	6                               // Loc expr size
	.byte	83                              // sub-register DW_OP_reg3
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	82                              // sub-register DW_OP_reg2
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	.Ltmp134-.Lfunc_begin1
	.long	.Ltmp136-.Lfunc_begin1
	.short	6                               // Loc expr size
	.byte	83                              // sub-register DW_OP_reg3
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	82                              // sub-register DW_OP_reg2
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	0
	.long	0
.Ldebug_loc15:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp101-.Lfunc_begin1
	.long	.Ltmp104-.Lfunc_begin1
	.short	6                               // Loc expr size
	.byte	81                              // sub-register DW_OP_reg1
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	80                              // sub-register DW_OP_reg0
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	.Ltmp108-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	3                               // Loc expr size
	.byte	48                              // DW_OP_lit0
	.byte	32                              // DW_OP_not
	.byte	159                             // DW_OP_stack_value
	.long	.Ltmp120-.Lfunc_begin1
	.long	.Ltmp124-.Lfunc_begin1
	.short	6                               // Loc expr size
	.byte	81                              // sub-register DW_OP_reg1
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	80                              // sub-register DW_OP_reg0
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	.Ltmp126-.Lfunc_begin1
	.long	.Ltmp127-.Lfunc_begin1
	.short	6                               // Loc expr size
	.byte	81                              // sub-register DW_OP_reg1
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	80                              // sub-register DW_OP_reg0
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	.Ltmp135-.Lfunc_begin1
	.long	.Ltmp138-.Lfunc_begin1
	.short	6                               // Loc expr size
	.byte	81                              // sub-register DW_OP_reg1
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.byte	80                              // sub-register DW_OP_reg0
	.byte	147                             // DW_OP_piece
	.byte	4                               // 4
	.long	0
	.long	0
.Ldebug_loc16:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp111-.Lfunc_begin1
	.long	.Ltmp113-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	104                             // -24
	.long	.Ltmp113-.Lfunc_begin1
	.long	.Ltmp114-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	80                              // DW_OP_reg0
	.long	.Ltmp114-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	104                             // -24
	.long	0
	.long	0
.Ldebug_loc17:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp112-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	98                              // DW_OP_reg18
	.long	0
	.long	0
.Ldebug_loc18:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp115-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	4                               // Loc expr size
	.byte	16                              // DW_OP_constu
	.byte	128                             // 256
	.byte	2                               // 
	.byte	159                             // DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc19:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp115-.Lfunc_begin1
	.long	.Ltmp116-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	80                              // DW_OP_reg0
	.long	.Ltmp116-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	108                             // -20
	.long	0
	.long	0
.Ldebug_loc20:
	.long	-1
	.long	.Lfunc_begin1                   //   base address
	.long	.Ltmp115-.Lfunc_begin1
	.long	.Ltmp116-.Lfunc_begin1
	.short	1                               // Loc expr size
	.byte	81                              // DW_OP_reg1
	.long	.Ltmp116-.Lfunc_begin1
	.long	.Ltmp117-.Lfunc_begin1
	.short	2                               // Loc expr size
	.byte	134                             // DW_OP_breg22
	.byte	116                             // -12
	.long	0
	.long	0
	.section	.debug_abbrev,"",@progbits
	.byte	1                               // Abbreviation Code
	.byte	17                              // DW_TAG_compile_unit
	.byte	1                               // DW_CHILDREN_yes
	.byte	37                              // DW_AT_producer
	.byte	14                              // DW_FORM_strp
	.byte	19                              // DW_AT_language
	.byte	5                               // DW_FORM_data2
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	16                              // DW_AT_stmt_list
	.byte	23                              // DW_FORM_sec_offset
	.byte	27                              // DW_AT_comp_dir
	.byte	14                              // DW_FORM_strp
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	85                              // DW_AT_ranges
	.byte	23                              // DW_FORM_sec_offset
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	2                               // Abbreviation Code
	.byte	52                              // DW_TAG_variable
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	63                              // DW_AT_external
	.byte	25                              // DW_FORM_flag_present
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	2                               // DW_AT_location
	.byte	24                              // DW_FORM_exprloc
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	3                               // Abbreviation Code
	.byte	1                               // DW_TAG_array_type
	.byte	1                               // DW_CHILDREN_yes
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	4                               // Abbreviation Code
	.byte	33                              // DW_TAG_subrange_type
	.byte	0                               // DW_CHILDREN_no
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	55                              // DW_AT_count
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	5                               // Abbreviation Code
	.byte	15                              // DW_TAG_pointer_type
	.byte	0                               // DW_CHILDREN_no
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	6                               // Abbreviation Code
	.byte	21                              // DW_TAG_subroutine_type
	.byte	0                               // DW_CHILDREN_no
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	39                              // DW_AT_prototyped
	.byte	25                              // DW_FORM_flag_present
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	7                               // Abbreviation Code
	.byte	36                              // DW_TAG_base_type
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	62                              // DW_AT_encoding
	.byte	11                              // DW_FORM_data1
	.byte	11                              // DW_AT_byte_size
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	8                               // Abbreviation Code
	.byte	36                              // DW_TAG_base_type
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	11                              // DW_AT_byte_size
	.byte	11                              // DW_FORM_data1
	.byte	62                              // DW_AT_encoding
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	9                               // Abbreviation Code
	.byte	52                              // DW_TAG_variable
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	63                              // DW_AT_external
	.byte	25                              // DW_FORM_flag_present
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.ascii	"\210\001"                      // DW_AT_alignment
	.byte	15                              // DW_FORM_udata
	.byte	2                               // DW_AT_location
	.byte	24                              // DW_FORM_exprloc
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	10                              // Abbreviation Code
	.byte	22                              // DW_TAG_typedef
	.byte	0                               // DW_CHILDREN_no
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	11                              // Abbreviation Code
	.byte	19                              // DW_TAG_structure_type
	.byte	1                               // DW_CHILDREN_yes
	.byte	11                              // DW_AT_byte_size
	.byte	11                              // DW_FORM_data1
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	12                              // Abbreviation Code
	.byte	13                              // DW_TAG_member
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	56                              // DW_AT_data_member_location
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	13                              // Abbreviation Code
	.byte	4                               // DW_TAG_enumeration_type
	.byte	1                               // DW_CHILDREN_yes
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	11                              // DW_AT_byte_size
	.byte	11                              // DW_FORM_data1
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	14                              // Abbreviation Code
	.byte	40                              // DW_TAG_enumerator
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	28                              // DW_AT_const_value
	.byte	15                              // DW_FORM_udata
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	15                              // Abbreviation Code
	.byte	15                              // DW_TAG_pointer_type
	.byte	0                               // DW_CHILDREN_no
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	16                              // Abbreviation Code
	.byte	38                              // DW_TAG_const_type
	.byte	0                               // DW_CHILDREN_no
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	17                              // Abbreviation Code
	.byte	46                              // DW_TAG_subprogram
	.byte	1                               // DW_CHILDREN_yes
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	18                              // DW_AT_high_pc
	.byte	6                               // DW_FORM_data4
	.byte	64                              // DW_AT_frame_base
	.byte	24                              // DW_FORM_exprloc
	.ascii	"\227B"                         // DW_AT_GNU_all_call_sites
	.byte	25                              // DW_FORM_flag_present
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	39                              // DW_AT_prototyped
	.byte	25                              // DW_FORM_flag_present
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	63                              // DW_AT_external
	.byte	25                              // DW_FORM_flag_present
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	18                              // Abbreviation Code
	.byte	5                               // DW_TAG_formal_parameter
	.byte	0                               // DW_CHILDREN_no
	.byte	2                               // DW_AT_location
	.byte	23                              // DW_FORM_sec_offset
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	19                              // Abbreviation Code
	.byte	5                               // DW_TAG_formal_parameter
	.byte	0                               // DW_CHILDREN_no
	.byte	2                               // DW_AT_location
	.byte	24                              // DW_FORM_exprloc
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	20                              // Abbreviation Code
	.byte	52                              // DW_TAG_variable
	.byte	0                               // DW_CHILDREN_no
	.byte	2                               // DW_AT_location
	.byte	23                              // DW_FORM_sec_offset
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	21                              // Abbreviation Code
	.byte	11                              // DW_TAG_lexical_block
	.byte	1                               // DW_CHILDREN_yes
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	18                              // DW_AT_high_pc
	.byte	6                               // DW_FORM_data4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	22                              // Abbreviation Code
	.byte	46                              // DW_TAG_subprogram
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	32                              // DW_AT_inline
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	23                              // Abbreviation Code
	.byte	46                              // DW_TAG_subprogram
	.byte	1                               // DW_CHILDREN_yes
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	39                              // DW_AT_prototyped
	.byte	25                              // DW_FORM_flag_present
	.byte	32                              // DW_AT_inline
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	24                              // Abbreviation Code
	.byte	5                               // DW_TAG_formal_parameter
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	25                              // Abbreviation Code
	.byte	52                              // DW_TAG_variable
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	26                              // Abbreviation Code
	.byte	29                              // DW_TAG_inlined_subroutine
	.byte	0                               // DW_CHILDREN_no
	.byte	49                              // DW_AT_abstract_origin
	.byte	19                              // DW_FORM_ref4
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	18                              // DW_AT_high_pc
	.byte	6                               // DW_FORM_data4
	.byte	88                              // DW_AT_call_file
	.byte	11                              // DW_FORM_data1
	.byte	89                              // DW_AT_call_line
	.byte	11                              // DW_FORM_data1
	.byte	87                              // DW_AT_call_column
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	27                              // Abbreviation Code
	.byte	11                              // DW_TAG_lexical_block
	.byte	1                               // DW_CHILDREN_yes
	.byte	85                              // DW_AT_ranges
	.byte	23                              // DW_FORM_sec_offset
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	28                              // Abbreviation Code
	.byte	29                              // DW_TAG_inlined_subroutine
	.byte	1                               // DW_CHILDREN_yes
	.byte	49                              // DW_AT_abstract_origin
	.byte	19                              // DW_FORM_ref4
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	18                              // DW_AT_high_pc
	.byte	6                               // DW_FORM_data4
	.byte	88                              // DW_AT_call_file
	.byte	11                              // DW_FORM_data1
	.byte	89                              // DW_AT_call_line
	.byte	11                              // DW_FORM_data1
	.byte	87                              // DW_AT_call_column
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	29                              // Abbreviation Code
	.byte	5                               // DW_TAG_formal_parameter
	.byte	0                               // DW_CHILDREN_no
	.byte	2                               // DW_AT_location
	.byte	24                              // DW_FORM_exprloc
	.byte	49                              // DW_AT_abstract_origin
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	30                              // Abbreviation Code
	.byte	5                               // DW_TAG_formal_parameter
	.byte	0                               // DW_CHILDREN_no
	.byte	28                              // DW_AT_const_value
	.byte	15                              // DW_FORM_udata
	.byte	49                              // DW_AT_abstract_origin
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	31                              // Abbreviation Code
	.byte	5                               // DW_TAG_formal_parameter
	.byte	0                               // DW_CHILDREN_no
	.byte	2                               // DW_AT_location
	.byte	23                              // DW_FORM_sec_offset
	.byte	49                              // DW_AT_abstract_origin
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	32                              // Abbreviation Code
	.ascii	"\211\202\001"                  // DW_TAG_GNU_call_site
	.byte	0                               // DW_CHILDREN_no
	.ascii	"\223B"                         // DW_AT_GNU_call_site_target
	.byte	24                              // DW_FORM_exprloc
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	0                               // EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 // Length of Unit
.Ldebug_info_start0:
	.short	4                               // DWARF version number
	.long	.debug_abbrev                   // Offset Into Abbrev. Section
	.byte	4                               // Address Size (in bytes)
	.byte	1                               // Abbrev [1] 0xb:0x46b DW_TAG_compile_unit
	.long	.Linfo_string0                  // DW_AT_producer
	.short	12                              // DW_AT_language
	.long	.Linfo_string1                  // DW_AT_name
	.long	.Lline_table_start0             // DW_AT_stmt_list
	.long	.Linfo_string2                  // DW_AT_comp_dir
	.long	0                               // DW_AT_low_pc
	.long	.Ldebug_ranges2                 // DW_AT_ranges
	.byte	2                               // Abbrev [2] 0x26:0x11 DW_TAG_variable
	.long	.Linfo_string3                  // DW_AT_name
	.long	55                              // DW_AT_type
                                        // DW_AT_external
	.byte	1                               // DW_AT_decl_file
	.byte	42                              // DW_AT_decl_line
	.byte	5                               // DW_AT_location
	.byte	3
	.long	kernels
	.byte	3                               // Abbrev [3] 0x37:0xc DW_TAG_array_type
	.long	67                              // DW_AT_type
	.byte	4                               // Abbrev [4] 0x3c:0x6 DW_TAG_subrange_type
	.long	84                              // DW_AT_type
	.byte	1                               // DW_AT_count
	.byte	0                               // End Of Children Mark
	.byte	5                               // Abbrev [5] 0x43:0x5 DW_TAG_pointer_type
	.long	72                              // DW_AT_type
	.byte	6                               // Abbrev [6] 0x48:0x5 DW_TAG_subroutine_type
	.long	77                              // DW_AT_type
                                        // DW_AT_prototyped
	.byte	7                               // Abbrev [7] 0x4d:0x7 DW_TAG_base_type
	.long	.Linfo_string4                  // DW_AT_name
	.byte	5                               // DW_AT_encoding
	.byte	4                               // DW_AT_byte_size
	.byte	8                               // Abbrev [8] 0x54:0x7 DW_TAG_base_type
	.long	.Linfo_string5                  // DW_AT_name
	.byte	8                               // DW_AT_byte_size
	.byte	7                               // DW_AT_encoding
	.byte	9                               // Abbrev [9] 0x5b:0x12 DW_TAG_variable
	.long	.Linfo_string6                  // DW_AT_name
	.long	109                             // DW_AT_type
                                        // DW_AT_external
	.byte	1                               // DW_AT_decl_file
	.byte	16                              // DW_AT_decl_line
	.byte	8                               // DW_AT_alignment
	.byte	5                               // DW_AT_location
	.byte	3
	.long	DPU_INPUT_ARGUMENTS
	.byte	10                              // Abbrev [10] 0x6d:0xb DW_TAG_typedef
	.long	120                             // DW_AT_type
	.long	.Linfo_string15                 // DW_AT_name
	.byte	3                               // DW_AT_decl_file
	.byte	34                              // DW_AT_decl_line
	.byte	11                              // Abbrev [11] 0x78:0x29 DW_TAG_structure_type
	.byte	24                              // DW_AT_byte_size
	.byte	3                               // DW_AT_decl_file
	.byte	27                              // DW_AT_decl_line
	.byte	12                              // Abbrev [12] 0x7c:0xc DW_TAG_member
	.long	.Linfo_string7                  // DW_AT_name
	.long	161                             // DW_AT_type
	.byte	3                               // DW_AT_decl_file
	.byte	28                              // DW_AT_decl_line
	.byte	0                               // DW_AT_data_member_location
	.byte	12                              // Abbrev [12] 0x88:0xc DW_TAG_member
	.long	.Linfo_string10                 // DW_AT_name
	.long	161                             // DW_AT_type
	.byte	3                               // DW_AT_decl_file
	.byte	29                              // DW_AT_decl_line
	.byte	8                               // DW_AT_data_member_location
	.byte	12                              // Abbrev [12] 0x94:0xc DW_TAG_member
	.long	.Linfo_string11                 // DW_AT_name
	.long	179                             // DW_AT_type
	.byte	3                               // DW_AT_decl_file
	.byte	33                              // DW_AT_decl_line
	.byte	16                              // DW_AT_data_member_location
	.byte	0                               // End Of Children Mark
	.byte	10                              // Abbrev [10] 0xa1:0xb DW_TAG_typedef
	.long	172                             // DW_AT_type
	.long	.Linfo_string9                  // DW_AT_name
	.byte	2                               // DW_AT_decl_file
	.byte	53                              // DW_AT_decl_line
	.byte	7                               // Abbrev [7] 0xac:0x7 DW_TAG_base_type
	.long	.Linfo_string8                  // DW_AT_name
	.byte	7                               // DW_AT_encoding
	.byte	8                               // DW_AT_byte_size
	.byte	13                              // Abbrev [13] 0xb3:0x19 DW_TAG_enumeration_type
	.long	204                             // DW_AT_type
	.long	.Linfo_string3                  // DW_AT_name
	.byte	4                               // DW_AT_byte_size
	.byte	3                               // DW_AT_decl_file
	.byte	30                              // DW_AT_decl_line
	.byte	14                              // Abbrev [14] 0xbf:0x6 DW_TAG_enumerator
	.long	.Linfo_string13                 // DW_AT_name
	.byte	0                               // DW_AT_const_value
	.byte	14                              // Abbrev [14] 0xc5:0x6 DW_TAG_enumerator
	.long	.Linfo_string14                 // DW_AT_name
	.byte	1                               // DW_AT_const_value
	.byte	0                               // End Of Children Mark
	.byte	7                               // Abbrev [7] 0xcc:0x7 DW_TAG_base_type
	.long	.Linfo_string12                 // DW_AT_name
	.byte	7                               // DW_AT_encoding
	.byte	4                               // DW_AT_byte_size
	.byte	9                               // Abbrev [9] 0xd3:0x12 DW_TAG_variable
	.long	.Linfo_string16                 // DW_AT_name
	.long	229                             // DW_AT_type
                                        // DW_AT_external
	.byte	1                               // DW_AT_decl_file
	.byte	17                              // DW_AT_decl_line
	.byte	8                               // DW_AT_alignment
	.byte	5                               // DW_AT_location
	.byte	3
	.long	DPU_RESULTS
	.byte	3                               // Abbrev [3] 0xe5:0xc DW_TAG_array_type
	.long	241                             // DW_AT_type
	.byte	4                               // Abbrev [4] 0xea:0x6 DW_TAG_subrange_type
	.long	84                              // DW_AT_type
	.byte	16                              // DW_AT_count
	.byte	0                               // End Of Children Mark
	.byte	10                              // Abbrev [10] 0xf1:0xb DW_TAG_typedef
	.long	252                             // DW_AT_type
	.long	.Linfo_string20                 // DW_AT_name
	.byte	3                               // DW_AT_decl_file
	.byte	39                              // DW_AT_decl_line
	.byte	11                              // Abbrev [11] 0xfc:0x11 DW_TAG_structure_type
	.byte	8                               // DW_AT_byte_size
	.byte	3                               // DW_AT_decl_file
	.byte	37                              // DW_AT_decl_line
	.byte	12                              // Abbrev [12] 0x100:0xc DW_TAG_member
	.long	.Linfo_string17                 // DW_AT_name
	.long	269                             // DW_AT_type
	.byte	3                               // DW_AT_decl_file
	.byte	38                              // DW_AT_decl_line
	.byte	0                               // DW_AT_data_member_location
	.byte	0                               // End Of Children Mark
	.byte	10                              // Abbrev [10] 0x10d:0xb DW_TAG_typedef
	.long	280                             // DW_AT_type
	.long	.Linfo_string19                 // DW_AT_name
	.byte	2                               // DW_AT_decl_file
	.byte	33                              // DW_AT_decl_line
	.byte	7                               // Abbrev [7] 0x118:0x7 DW_TAG_base_type
	.long	.Linfo_string18                 // DW_AT_name
	.byte	5                               // DW_AT_encoding
	.byte	8                               // DW_AT_byte_size
	.byte	2                               // Abbrev [2] 0x11f:0x11 DW_TAG_variable
	.long	.Linfo_string21                 // DW_AT_name
	.long	304                             // DW_AT_type
                                        // DW_AT_external
	.byte	1                               // DW_AT_decl_file
	.byte	38                              // DW_AT_decl_line
	.byte	5                               // DW_AT_location
	.byte	3
	.long	__atomic_bit_barrier_my_barrier
	.byte	10                              // Abbrev [10] 0x130:0xb DW_TAG_typedef
	.long	315                             // DW_AT_type
	.long	.Linfo_string23                 // DW_AT_name
	.byte	2                               // DW_AT_decl_file
	.byte	40                              // DW_AT_decl_line
	.byte	7                               // Abbrev [7] 0x13b:0x7 DW_TAG_base_type
	.long	.Linfo_string22                 // DW_AT_name
	.byte	8                               // DW_AT_encoding
	.byte	1                               // DW_AT_byte_size
	.byte	10                              // Abbrev [10] 0x142:0xb DW_TAG_typedef
	.long	204                             // DW_AT_type
	.long	.Linfo_string24                 // DW_AT_name
	.byte	2                               // DW_AT_decl_file
	.byte	48                              // DW_AT_decl_line
	.byte	15                              // Abbrev [15] 0x14d:0x1 DW_TAG_pointer_type
	.byte	5                               // Abbrev [5] 0x14e:0x5 DW_TAG_pointer_type
	.long	269                             // DW_AT_type
	.byte	5                               // Abbrev [5] 0x153:0x5 DW_TAG_pointer_type
	.long	344                             // DW_AT_type
	.byte	16                              // Abbrev [16] 0x158:0x1 DW_TAG_const_type
	.byte	17                              // Abbrev [17] 0x159:0x5f DW_TAG_subprogram
	.long	.Lfunc_begin0                   // DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       // DW_AT_high_pc
	.byte	1                               // DW_AT_frame_base
	.byte	102
                                        // DW_AT_GNU_all_call_sites
	.long	.Linfo_string31                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	20                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	.long	269                             // DW_AT_type
                                        // DW_AT_external
	.byte	18                              // Abbrev [18] 0x16e:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc0                    // DW_AT_location
	.long	.Linfo_string34                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	20                              // DW_AT_decl_line
	.long	334                             // DW_AT_type
	.byte	19                              // Abbrev [19] 0x17d:0x12 DW_TAG_formal_parameter
	.byte	6                               // DW_AT_location
	.byte	83
	.byte	147
	.byte	4
	.byte	82
	.byte	147
	.byte	4
	.long	.Linfo_string35                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	20                              // DW_AT_decl_line
	.long	269                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x18f:0xf DW_TAG_variable
	.long	.Ldebug_loc1                    // DW_AT_location
	.long	.Linfo_string17                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	22                              // DW_AT_decl_line
	.long	269                             // DW_AT_type
	.byte	21                              // Abbrev [21] 0x19e:0x19 DW_TAG_lexical_block
	.long	.Ltmp2                          // DW_AT_low_pc
	.long	.Ltmp67-.Ltmp2                  // DW_AT_high_pc
	.byte	20                              // Abbrev [20] 0x1a7:0xf DW_TAG_variable
	.long	.Ldebug_loc2                    // DW_AT_location
	.long	.Linfo_string36                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	26                              // DW_AT_decl_line
	.long	322                             // DW_AT_type
	.byte	0                               // End Of Children Mark
	.byte	0                               // End Of Children Mark
	.byte	22                              // Abbrev [22] 0x1b8:0xc DW_TAG_subprogram
	.long	.Linfo_string25                 // DW_AT_name
	.byte	4                               // DW_AT_decl_file
	.byte	33                              // DW_AT_decl_line
	.long	452                             // DW_AT_type
	.byte	1                               // DW_AT_inline
	.byte	10                              // Abbrev [10] 0x1c4:0xb DW_TAG_typedef
	.long	204                             // DW_AT_type
	.long	.Linfo_string26                 // DW_AT_name
	.byte	6                               // DW_AT_decl_file
	.byte	27                              // DW_AT_decl_line
	.byte	23                              // Abbrev [23] 0x1cf:0x2a DW_TAG_subprogram
	.long	.Linfo_string27                 // DW_AT_name
	.byte	5                               // DW_AT_decl_file
	.byte	33                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	.byte	1                               // DW_AT_inline
	.byte	24                              // Abbrev [24] 0x1d7:0xb DW_TAG_formal_parameter
	.long	.Linfo_string28                 // DW_AT_name
	.byte	5                               // DW_AT_decl_file
	.byte	33                              // DW_AT_decl_line
	.long	339                             // DW_AT_type
	.byte	24                              // Abbrev [24] 0x1e2:0xb DW_TAG_formal_parameter
	.long	.Linfo_string29                 // DW_AT_name
	.byte	5                               // DW_AT_decl_file
	.byte	33                              // DW_AT_decl_line
	.long	333                             // DW_AT_type
	.byte	24                              // Abbrev [24] 0x1ed:0xb DW_TAG_formal_parameter
	.long	.Linfo_string30                 // DW_AT_name
	.byte	5                               // DW_AT_decl_file
	.byte	33                              // DW_AT_decl_line
	.long	204                             // DW_AT_type
	.byte	0                               // End Of Children Mark
	.byte	17                              // Abbrev [17] 0x1f9:0x253 DW_TAG_subprogram
	.long	.Lfunc_begin1                   // DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin1       // DW_AT_high_pc
	.byte	1                               // DW_AT_frame_base
	.byte	102
                                        // DW_AT_GNU_all_call_sites
	.long	.Linfo_string32                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	51                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	.long	77                              // DW_AT_type
                                        // DW_AT_external
	.byte	20                              // Abbrev [20] 0x20e:0xf DW_TAG_variable
	.long	.Ldebug_loc3                    // DW_AT_location
	.long	.Linfo_string37                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	53                              // DW_AT_decl_line
	.long	204                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x21d:0xf DW_TAG_variable
	.long	.Ldebug_loc4                    // DW_AT_location
	.long	.Linfo_string38                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	72                              // DW_AT_decl_line
	.long	322                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x22c:0xf DW_TAG_variable
	.long	.Ldebug_loc5                    // DW_AT_location
	.long	.Linfo_string39                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	71                              // DW_AT_decl_line
	.long	322                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x23b:0xf DW_TAG_variable
	.long	.Ldebug_loc6                    // DW_AT_location
	.long	.Linfo_string40                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	70                              // DW_AT_decl_line
	.long	322                             // DW_AT_type
	.byte	25                              // Abbrev [25] 0x24a:0xb DW_TAG_variable
	.long	.Linfo_string7                  // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	67                              // DW_AT_decl_line
	.long	161                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x255:0xf DW_TAG_variable
	.long	.Ldebug_loc7                    // DW_AT_location
	.long	.Linfo_string41                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	73                              // DW_AT_decl_line
	.long	322                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x264:0xf DW_TAG_variable
	.long	.Ldebug_loc8                    // DW_AT_location
	.long	.Linfo_string42                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	76                              // DW_AT_decl_line
	.long	334                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x273:0xf DW_TAG_variable
	.long	.Ldebug_loc9                    // DW_AT_location
	.long	.Linfo_string43                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	77                              // DW_AT_decl_line
	.long	334                             // DW_AT_type
	.byte	25                              // Abbrev [25] 0x282:0xb DW_TAG_variable
	.long	.Linfo_string45                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	80                              // DW_AT_decl_line
	.long	1129                            // DW_AT_type
	.byte	20                              // Abbrev [20] 0x28d:0xf DW_TAG_variable
	.long	.Ldebug_loc11                   // DW_AT_location
	.long	.Linfo_string46                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	78                              // DW_AT_decl_line
	.long	334                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x29c:0xf DW_TAG_variable
	.long	.Ldebug_loc14                   // DW_AT_location
	.long	.Linfo_string35                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	66                              // DW_AT_decl_line
	.long	269                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x2ab:0xf DW_TAG_variable
	.long	.Ldebug_loc15                   // DW_AT_location
	.long	.Linfo_string17                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	66                              // DW_AT_decl_line
	.long	269                             // DW_AT_type
	.byte	26                              // Abbrev [26] 0x2ba:0x10 DW_TAG_inlined_subroutine
	.long	440                             // DW_AT_abstract_origin
	.long	.Ltmp69                         // DW_AT_low_pc
	.long	.Ltmp71-.Ltmp69                 // DW_AT_high_pc
	.byte	1                               // DW_AT_call_file
	.byte	53                              // DW_AT_call_line
	.byte	29                              // DW_AT_call_column
	.byte	27                              // Abbrev [27] 0x2ca:0x11f DW_TAG_lexical_block
	.long	.Ldebug_ranges1                 // DW_AT_ranges
	.byte	20                              // Abbrev [20] 0x2cf:0xf DW_TAG_variable
	.long	.Ldebug_loc10                   // DW_AT_location
	.long	.Linfo_string44                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	83                              // DW_AT_decl_line
	.long	322                             // DW_AT_type
	.byte	27                              // Abbrev [27] 0x2de:0x10a DW_TAG_lexical_block
	.long	.Ldebug_ranges0                 // DW_AT_ranges
	.byte	20                              // Abbrev [20] 0x2e3:0xf DW_TAG_variable
	.long	.Ldebug_loc12                   // DW_AT_location
	.long	.Linfo_string47                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	97                              // DW_AT_decl_line
	.long	322                             // DW_AT_type
	.byte	20                              // Abbrev [20] 0x2f2:0xf DW_TAG_variable
	.long	.Ldebug_loc13                   // DW_AT_location
	.long	.Linfo_string48                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	90                              // DW_AT_decl_line
	.long	1134                            // DW_AT_type
	.byte	28                              // Abbrev [28] 0x301:0x26 DW_TAG_inlined_subroutine
	.long	463                             // DW_AT_abstract_origin
	.long	.Ltmp97                         // DW_AT_low_pc
	.long	.Ltmp98-.Ltmp97                 // DW_AT_high_pc
	.byte	1                               // DW_AT_call_file
	.byte	151                             // DW_AT_call_line
	.byte	9                               // DW_AT_call_column
	.byte	29                              // Abbrev [29] 0x311:0x7 DW_TAG_formal_parameter
	.byte	1                               // DW_AT_location
	.byte	80
	.long	471                             // DW_AT_abstract_origin
	.byte	29                              // Abbrev [29] 0x318:0x7 DW_TAG_formal_parameter
	.byte	1                               // DW_AT_location
	.byte	95
	.long	482                             // DW_AT_abstract_origin
	.byte	30                              // Abbrev [30] 0x31f:0x7 DW_TAG_formal_parameter
	.ascii	"\200\002"                      // DW_AT_const_value
	.long	493                             // DW_AT_abstract_origin
	.byte	0                               // End Of Children Mark
	.byte	28                              // Abbrev [28] 0x327:0x26 DW_TAG_inlined_subroutine
	.long	463                             // DW_AT_abstract_origin
	.long	.Ltmp117                        // DW_AT_low_pc
	.long	.Ltmp118-.Ltmp117               // DW_AT_high_pc
	.byte	1                               // DW_AT_call_file
	.byte	107                             // DW_AT_call_line
	.byte	7                               // DW_AT_call_column
	.byte	29                              // Abbrev [29] 0x337:0x7 DW_TAG_formal_parameter
	.byte	1                               // DW_AT_location
	.byte	101
	.long	471                             // DW_AT_abstract_origin
	.byte	29                              // Abbrev [29] 0x33e:0x7 DW_TAG_formal_parameter
	.byte	1                               // DW_AT_location
	.byte	95
	.long	482                             // DW_AT_abstract_origin
	.byte	30                              // Abbrev [30] 0x345:0x7 DW_TAG_formal_parameter
	.ascii	"\200\002"                      // DW_AT_const_value
	.long	493                             // DW_AT_abstract_origin
	.byte	0                               // End Of Children Mark
	.byte	28                              // Abbrev [28] 0x34d:0x26 DW_TAG_inlined_subroutine
	.long	463                             // DW_AT_abstract_origin
	.long	.Ltmp132                        // DW_AT_low_pc
	.long	.Ltmp133-.Ltmp132               // DW_AT_high_pc
	.byte	1                               // DW_AT_call_file
	.byte	137                             // DW_AT_call_line
	.byte	9                               // DW_AT_call_column
	.byte	29                              // Abbrev [29] 0x35d:0x7 DW_TAG_formal_parameter
	.byte	1                               // DW_AT_location
	.byte	101
	.long	471                             // DW_AT_abstract_origin
	.byte	29                              // Abbrev [29] 0x364:0x7 DW_TAG_formal_parameter
	.byte	1                               // DW_AT_location
	.byte	95
	.long	482                             // DW_AT_abstract_origin
	.byte	30                              // Abbrev [30] 0x36b:0x7 DW_TAG_formal_parameter
	.ascii	"\200\002"                      // DW_AT_const_value
	.long	493                             // DW_AT_abstract_origin
	.byte	0                               // End Of Children Mark
	.byte	28                              // Abbrev [28] 0x373:0x1e DW_TAG_inlined_subroutine
	.long	463                             // DW_AT_abstract_origin
	.long	.Ltmp109                        // DW_AT_low_pc
	.long	.Ltmp110-.Ltmp109               // DW_AT_high_pc
	.byte	1                               // DW_AT_call_file
	.byte	87                              // DW_AT_call_line
	.byte	5                               // DW_AT_call_column
	.byte	29                              // Abbrev [29] 0x383:0x7 DW_TAG_formal_parameter
	.byte	1                               // DW_AT_location
	.byte	99
	.long	471                             // DW_AT_abstract_origin
	.byte	30                              // Abbrev [30] 0x38a:0x6 DW_TAG_formal_parameter
	.byte	8                               // DW_AT_const_value
	.long	493                             // DW_AT_abstract_origin
	.byte	0                               // End Of Children Mark
	.byte	28                              // Abbrev [28] 0x391:0x2a DW_TAG_inlined_subroutine
	.long	463                             // DW_AT_abstract_origin
	.long	.Ltmp111                        // DW_AT_low_pc
	.long	.Ltmp114-.Ltmp111               // DW_AT_high_pc
	.byte	1                               // DW_AT_call_file
	.byte	100                             // DW_AT_call_line
	.byte	5                               // DW_AT_call_column
	.byte	31                              // Abbrev [31] 0x3a1:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc17                   // DW_AT_location
	.long	471                             // DW_AT_abstract_origin
	.byte	31                              // Abbrev [31] 0x3aa:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc16                   // DW_AT_location
	.long	482                             // DW_AT_abstract_origin
	.byte	30                              // Abbrev [30] 0x3b3:0x7 DW_TAG_formal_parameter
	.ascii	"\200\002"                      // DW_AT_const_value
	.long	493                             // DW_AT_abstract_origin
	.byte	0                               // End Of Children Mark
	.byte	28                              // Abbrev [28] 0x3bb:0x2c DW_TAG_inlined_subroutine
	.long	463                             // DW_AT_abstract_origin
	.long	.Ltmp114                        // DW_AT_low_pc
	.long	.Ltmp117-.Ltmp114               // DW_AT_high_pc
	.byte	1                               // DW_AT_call_file
	.byte	101                             // DW_AT_call_line
	.byte	5                               // DW_AT_call_column
	.byte	31                              // Abbrev [31] 0x3cb:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc20                   // DW_AT_location
	.long	471                             // DW_AT_abstract_origin
	.byte	31                              // Abbrev [31] 0x3d4:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc19                   // DW_AT_location
	.long	482                             // DW_AT_abstract_origin
	.byte	31                              // Abbrev [31] 0x3dd:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc18                   // DW_AT_location
	.long	493                             // DW_AT_abstract_origin
	.byte	0                               // End Of Children Mark
	.byte	0                               // End Of Children Mark
	.byte	0                               // End Of Children Mark
	.byte	32                              // Abbrev [32] 0x3e9:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp72                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x3f0:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp73                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x3f7:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp74                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x3fe:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp77                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x405:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp79                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x40c:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp81                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x413:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp85                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x41a:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp86                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x421:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp87                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x428:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp88                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x42f:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp94                         // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x436:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp101                        // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x43d:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp120                        // DW_AT_low_pc
	.byte	32                              // Abbrev [32] 0x444:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp135                        // DW_AT_low_pc
	.byte	0                               // End Of Children Mark
	.byte	17                              // Abbrev [17] 0x44c:0x1d DW_TAG_subprogram
	.long	.Lfunc_begin2                   // DW_AT_low_pc
	.long	.Lfunc_end2-.Lfunc_begin2       // DW_AT_high_pc
	.byte	1                               // DW_AT_frame_base
	.byte	102
                                        // DW_AT_GNU_all_call_sites
	.long	.Linfo_string33                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	44                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	.long	77                              // DW_AT_type
                                        // DW_AT_external
	.byte	32                              // Abbrev [32] 0x461:0x7 DW_TAG_GNU_call_site
	.byte	1                               // DW_AT_GNU_call_site_target
	.byte	103
	.long	.Ltmp144                        // DW_AT_low_pc
	.byte	0                               // End Of Children Mark
	.byte	5                               // Abbrev [5] 0x469:0x5 DW_TAG_pointer_type
	.long	241                             // DW_AT_type
	.byte	7                               // Abbrev [7] 0x46e:0x7 DW_TAG_base_type
	.long	.Linfo_string49                 // DW_AT_name
	.byte	2                               // DW_AT_encoding
	.byte	1                               // DW_AT_byte_size
	.byte	0                               // End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.long	.Ltmp97
	.long	.Ltmp105
	.long	.Ltmp109
	.long	.Ltmp142
	.long	0
	.long	0
.Ldebug_ranges1:
	.long	.Ltmp81
	.long	.Ltmp82
	.long	.Ltmp83
	.long	.Ltmp84
	.long	.Ltmp97
	.long	.Ltmp142
	.long	0
	.long	0
.Ldebug_ranges2:
	.long	.Lfunc_begin0
	.long	.Lfunc_end0
	.long	.Lfunc_begin1
	.long	.Lfunc_end1
	.long	.Lfunc_begin2
	.long	.Lfunc_end2
	.long	0
	.long	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 12.0.0 (https://github.com/upmem/llvm-project.git d36425841d9a4d1420b7aa155675f6ae8bcf9f08)" // string offset=0
.Linfo_string1:
	.asciz	"dpu/task.c"                    // string offset=106
.Linfo_string2:
	.asciz	"/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/BS" // string offset=117
.Linfo_string3:
	.asciz	"kernels"                       // string offset=186
.Linfo_string4:
	.asciz	"int"                           // string offset=194
.Linfo_string5:
	.asciz	"__ARRAY_SIZE_TYPE__"           // string offset=198
.Linfo_string6:
	.asciz	"DPU_INPUT_ARGUMENTS"           // string offset=218
.Linfo_string7:
	.asciz	"input_size"                    // string offset=238
.Linfo_string8:
	.asciz	"long unsigned int"             // string offset=249
.Linfo_string9:
	.asciz	"uint64_t"                      // string offset=267
.Linfo_string10:
	.asciz	"slice_per_dpu"                 // string offset=276
.Linfo_string11:
	.asciz	"kernel"                        // string offset=290
.Linfo_string12:
	.asciz	"unsigned int"                  // string offset=297
.Linfo_string13:
	.asciz	"kernel1"                       // string offset=310
.Linfo_string14:
	.asciz	"nr_kernels"                    // string offset=318
.Linfo_string15:
	.asciz	"dpu_arguments_t"               // string offset=329
.Linfo_string16:
	.asciz	"DPU_RESULTS"                   // string offset=345
.Linfo_string17:
	.asciz	"found"                         // string offset=357
.Linfo_string18:
	.asciz	"long long int"                 // string offset=363
.Linfo_string19:
	.asciz	"int64_t"                       // string offset=377
.Linfo_string20:
	.asciz	"dpu_results_t"                 // string offset=385
.Linfo_string21:
	.asciz	"__atomic_bit_barrier_my_barrier" // string offset=399
.Linfo_string22:
	.asciz	"unsigned char"                 // string offset=431
.Linfo_string23:
	.asciz	"uint8_t"                       // string offset=445
.Linfo_string24:
	.asciz	"uint32_t"                      // string offset=453
.Linfo_string25:
	.asciz	"me"                            // string offset=462
.Linfo_string26:
	.asciz	"sysname_t"                     // string offset=465
.Linfo_string27:
	.asciz	"mram_read"                     // string offset=475
.Linfo_string28:
	.asciz	"from"                          // string offset=485
.Linfo_string29:
	.asciz	"to"                            // string offset=490
.Linfo_string30:
	.asciz	"nb_of_bytes"                   // string offset=493
.Linfo_string31:
	.asciz	"search"                        // string offset=505
.Linfo_string32:
	.asciz	"main_kernel1"                  // string offset=512
.Linfo_string33:
	.asciz	"main"                          // string offset=525
.Linfo_string34:
	.asciz	"bufferA"                       // string offset=530
.Linfo_string35:
	.asciz	"searching_for"                 // string offset=538
.Linfo_string36:
	.asciz	"i"                             // string offset=552
.Linfo_string37:
	.asciz	"tasklet_id"                    // string offset=554
.Linfo_string38:
	.asciz	"end_mram_block_addr_A"         // string offset=565
.Linfo_string39:
	.asciz	"start_mram_block_addr_aux"     // string offset=587
.Linfo_string40:
	.asciz	"start_mram_block_addr_A"       // string offset=613
.Linfo_string41:
	.asciz	"current_mram_block_addr_query" // string offset=637
.Linfo_string42:
	.asciz	"cache_A"                       // string offset=667
.Linfo_string43:
	.asciz	"cache_aux_A"                   // string offset=675
.Linfo_string44:
	.asciz	"targets"                       // string offset=687
.Linfo_string45:
	.asciz	"result"                        // string offset=695
.Linfo_string46:
	.asciz	"cache_aux_B"                   // string offset=702
.Linfo_string47:
	.asciz	"current_mram_block_addr_A"     // string offset=714
.Linfo_string48:
	.asciz	"end"                           // string offset=740
.Linfo_string49:
	.asciz	"_Bool"                         // string offset=744
	.addrsig
	.addrsig_sym main_kernel1
	.addrsig_sym DPU_INPUT_ARGUMENTS
	.addrsig_sym my_barrier
	.addrsig_sym __sys_used_mram_end
	.addrsig_sym DPU_RESULTS
	.section	.debug_line,"",@progbits
.Lline_table_start0:
