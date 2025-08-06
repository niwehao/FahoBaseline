	$text,
	$file,	"barrier.c"
	$section,	%text, barrier_wait,"ax",@progbits
	$globl,	barrier_wait                    //  -  -  Begin function barrier_wait
	$type,	barrier_wait,@function
barrier_wait:                           // @barrier_wait
barrier..Lfunc_begin0:
// %bb.0:
	$lbs , r1, r0, 3
	// inline asm
barrier..Ltmp0:
	$acquire , r1, 0, nz, barrier..Ltmp0 + 0
	// inline asm
	$lbu , r3, r0, 1
	$lbu , r2, r0, 0
	$jeq , r3, 1, barrier..LBB0_1
// %bb.6:
	$move , r4, id
	$jeq , r2, 255, barrier..LBB0_7
// %bb.8:
	$lbs , r5, r2, __sys_wq_table
	$sb , r4, __sys_wq_table, r5
	$sb , r2, __sys_wq_table, r4
barrier..LBB0_9:
	$sb , r0, 0, r4
	$add , r2, r3,  - 1
	$sb , r0, 1, r2
	// inline asm
barrier..Ltmp1:
	$release , r1, 0, nz, barrier..Ltmp1 + 1
	// inline asm
	// inline asm
	$stop , false, 0x0
	// inline asm
	$jump , r23
barrier..LBB0_1:
	$jeq , r2, 255, barrier..LBB0_5
// %bb.2:
	$lbu , r3, r2, __sys_wq_table
	$jeq , r3, r2, barrier..LBB0_4
barrier..LBB0_3:                                // =>This Inner Loop Header: Depth=1
	// inline asm
barrier..Ltmp2:
	$resume , r3, 0, nz, barrier..Ltmp2 + 0
	// inline asm
	$and , r3, r3, 255
	$lbu , r3, r3, __sys_wq_table
	$jneq , r3, r2, barrier..LBB0_3
barrier..LBB0_4:
	// inline asm
barrier..Ltmp3:
	$resume , r2, 0, nz, barrier..Ltmp3 + 0
	// inline asm
	$sb , r0, 0, 255
	$lbs , r2, r0, 2
	$sb , r0, 1, r2
barrier..LBB0_5:
	// inline asm
barrier..Ltmp4:
	$release , r1, 0, nz, barrier..Ltmp4 + 1
	// inline asm
	$jump , r23
barrier..LBB0_7:
	$sb , r4, __sys_wq_table, r4
	$jump , barrier..LBB0_9
barrier..Lfunc_end0:
	$size,	barrier_wait, barrier..Lfunc_end0 - barrier_wait
	$section,	%stack_sizes,"o",@progbits,%text, barrier_wait
	$long,	barrier..Lfunc_begin0
	$byte,	0
	$section,	%text, barrier_wait,"ax",@progbits
                                        //  -  -  End function
	$addrsig,
	$text,
	$file,	"task.c"
$section,	%text, fault_notif,"ax",@progbits
	$globl,	fault_notif                         //  -  -  Begin function syscall
	$type,	fault_notif,@function
fault_notif:                                // @syscall
// %bb.0:
	$fault , 1
$section,	%text, print_debug,"ax",@progbits
	$globl,	print_debug                         //  -  -  Begin function syscall
	$type,	print_debug,@function
print_debug:                                // @syscall
// %bb.0:
	$add , r1, r1, 8
	$time_cfg , r0,r1
	$jump , r23
                                        // Start of file scope inline assembly
	$section,	%data, my_barrier,"aw",@progbits
	$type,	my_barrier,@object
	$globl,	my_barrier
	$p2align,	2
my_barrier:
	$byte,	255
	$byte,	16
	$byte,	16
	$byte,	__atomic_bit_barrier_my_barrier
	$size,	my_barrier, 4
	$text,

                                        // End of file scope inline assembly
	$file,	1 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/VA" "dpu/task.c"
	$file,	2 "/usr/bin/../share/upmem/include/stdlib" "stdint.h"
	$file,	3 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/VA" "dpu/../support/common.h"
	$section,	%text, vector_addition,"ax",@progbits
	$globl,	vector_addition                 //  -  -  Begin function vector_addition
	$type,	vector_addition,@function
vector_addition:                        // @vector_addition
.Lfunc_begin0:
	$loc,	1 19 0                          // dpu/task.c:19:0
	$cfi_sections, %debug_frame
	$cfi_startproc,
// %bb.0:
	//DEBUG_VALUE: vector_addition:bufferB < -  $r0
	//DEBUG_VALUE: vector_addition:bufferB < -  $r0
	//DEBUG_VALUE: vector_addition:bufferA < -  $r1
	//DEBUG_VALUE: vector_addition:bufferA < -  $r1
	//DEBUG_VALUE: vector_addition:l_size < -  $r2
	//DEBUG_VALUE: vector_addition:l_size < -  $r2
	$cfi_def_cfa_offset, 0
	//DEBUG_VALUE: i < -  0
	$loc,	1 20 5 prologue_end             // dpu/task.c:20:5
	$jeq , r2, 0, .LBB0_2
.Ltmp0:
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: i < -  undef
	$loc,	1 22 23                         // dpu/task.c:22:23
	$lw , r3, r1, 0
	$loc,	1 22 20 is_stmt 0               // dpu/task.c:22:20
	$lw , r4, r0, 0
	$add , r3, r4, r3
	$sw , r0, 0, r3
.Ltmp1:
	//DEBUG_VALUE: i < -  [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	$loc,	1 20 32 is_stmt 1               // dpu/task.c:20:32
	$add , r0, r0, 4
	$add , r1, r1, 4
	$add , r2, r2,  - 1, nz, .LBB0_1
.Ltmp2:
.LBB0_2:
	$loc,	1 24 1                          // dpu/task.c:24:1
	$jump , r23
.Ltmp3:
.Lfunc_end0:
	$size,	vector_addition, .Lfunc_end0 - vector_addition
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, vector_addition
	$long,	.Lfunc_begin0
	$byte,	0
	$section,	%text, vector_addition,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main_kernel1,"ax",@progbits
	$globl,	main_kernel1                    //  -  -  Begin function main_kernel1
	$type,	main_kernel1,@function
main_kernel1:                           // @main_kernel1
.Lfunc_begin1:
	$loc,	1 41 0                          // dpu/task.c:41:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 64
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 56, d22
	$add , r22, r22, 64
	$cfi_offset, 15,  - 40
	$cfi_offset, 14,  - 36
.Ltmp4:
	$sd , r22,  - 40, d14
	$cfi_offset, 17,  - 48
	$cfi_offset, 16,  - 44
	$sd , r22,  - 48, d16
	$cfi_offset, 19,  - 56
	$cfi_offset, 18,  - 52
	$sd , r22,  - 56, d18
	$cfi_offset, 21,  - 64
	$cfi_offset, 20,  - 60
	$sd , r22,  - 64, d20
	$file,	4 "/usr/bin/../share/upmem/include/syslib" "defs.h"
	$loc,	4 35 12 prologue_end            // /usr/bin/../share/upmem/include/syslib/defs.h:35:12
	$move , r14, id
.Ltmp5:
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$loc,	4 0 12 is_stmt 0                // /usr/bin/../share/upmem/include/syslib/defs.h:0:12
	$move , r16, 1024
.Ltmp6:
	$loc,	1 46 23 is_stmt 1               // dpu/task.c:46:23
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp7:
	$sw , r22,  - 32, r0
.Ltmp8:
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	$loc,	1 47 23                         // dpu/task.c:47:23
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp9:
	$sw , r22,  - 20, r0
.Ltmp10:
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 48 9                          // dpu/task.c:48:9
	$jneq , r14, 0, .LBB1_2
.Ltmp11:
// %bb.1:
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$loc,	1 51 9                          // dpu/task.c:51:9
	$call , r23, mem_reset
.Ltmp12:
.LBB1_2:
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$loc,	1 54 5                          // dpu/task.c:54:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp13:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 3
	$loc,	1 55 5 is_stmt 1                // dpu/task.c:55:5
	$move , r0, r14
	$call , r23, print_debug
.Ltmp14:
	$loc,	1 56 57                         // dpu/task.c:56:57
	$lw , r2, zero, DPU_INPUT_ARGUMENTS
.Ltmp15:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  undef
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r2
	$loc,	1 60 40                         // dpu/task.c:60:40
	$lsl , r20, r14, 10
.Ltmp16:
	//DEBUG_VALUE: main_kernel1:mram_base_addr_A < -  undef
	//DEBUG_VALUE: byte_index < -  $r20
	//DEBUG_VALUE: main_kernel1:mram_base_addr_B < -  undef
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r20
	$loc,	1 67 5                          // dpu/task.c:67:5
	$jleu , r2, r20, .LBB1_7
.Ltmp17:
// %bb.3:
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r20
	//DEBUG_VALUE: byte_index < -  $r20
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r2
	$loc,	1 0 0 is_stmt 0                 // dpu/task.c:0:0
	$move , r0, DPU_INPUT_ARGUMENTS
	$lw , r0, r0, 4
.Ltmp18:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  $r0
	$move , r1, __sys_used_mram_end
	$add , r0, r1, r0
.Ltmp19:
	//DEBUG_VALUE: main_kernel1:mram_base_addr_B < -  $r0
	$sw , r22,  - 16, r0
.Ltmp20:
	//DEBUG_VALUE: main_kernel1:mram_base_addr_B < -  [DW_OP_constu 16, DW_OP_minus] [$r22 + 0]
	$loc,	1 67 5                          // dpu/task.c:67:5
	$add , r21, r20, 1024
	$move , r0, 0
	$lsl_sub , r15, r0, r14, 10
	$sw , r22,  - 12, r2
	$move , r18, 6, true, .LBB1_4
.Ltmp21:
.LBB1_6:                                //   in Loop: Header=BB1_4 Depth=1
	//DEBUG_VALUE: main_kernel1:mram_base_addr_B < -  [DW_OP_constu 16, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r20
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$loc,	1 71 45 is_stmt 1               // dpu/task.c:71:45
	$add , r17, r0, r15
.Ltmp22:
	//DEBUG_VALUE: l_size_bytes < -  undef
	$sw , r22,  - 28, r17
	$move , r16, 5
	$loc,	1 72 9                          // dpu/task.c:72:9
	$move , r0, r14
	$move , r1, r16
	$sw , r22,  - 24, r16
	$call , r23, print_debug
.Ltmp23:
	$loc,	1 75 62                         // dpu/task.c:75:62
	$move , r0, __sys_used_mram_end
	$add , r0, r20, r0
	$move , r1,  - 1
.Ltmp24:
	//DEBUG_VALUE: mram_write:nb_of_bytes < -  undef
	//DEBUG_VALUE: mram_write:to < -  undef
	//DEBUG_VALUE: mram_read:from < -  $r0
	$file,	5 "/usr/bin/../share/upmem/include/syslib" "mram.h"
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$lsr_add , r19, r1, r17, 3
.Ltmp25:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  undef
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	$loc,	5 0 24 is_stmt 0                // /usr/bin/../share/upmem/include/syslib/mram.h:0:24
	$lw , r1, r22,  - 32
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$lsl_add , r1, r1, r19, 24
	$ldma , r1, r0, 0
.Ltmp26:
	$loc,	1 76 9 is_stmt 1                // dpu/task.c:76:9
	$move , r0, r14
.Ltmp27:
	$move , r1, r18
	$call , r23, print_debug
.Ltmp28:
	$loc,	1 77 9                          // dpu/task.c:77:9
	$move , r0, r14
	$move , r1, r16
	$call , r23, print_debug
.Ltmp29:
	$loc,	1 78 19                         // dpu/task.c:78:19
	$lw , r0, r22,  - 16
	$add , r16, r0, r20
	$lw , r17, r22,  - 20
.Ltmp30:
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$lsl_add , r19, r17, r19, 24
.Ltmp31:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  undef
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r16
	$ldma , r19, r16, 0
.Ltmp32:
	$loc,	1 79 9                          // dpu/task.c:79:9
	$move , r0, r14
	$move , r1, r18
	$call , r23, print_debug
.Ltmp33:
	$loc,	1 82 56                         // dpu/task.c:82:56
	$lw , r0, r22,  - 28
	$lsr , r2, r0, 2
	$loc,	1 82 9 is_stmt 0                // dpu/task.c:82:9
	$move , r0, r17
	$lw , r1, r22,  - 32
	$call , r23, vector_addition
.Ltmp34:
	$loc,	1 85 9 is_stmt 1                // dpu/task.c:85:9
	$move , r0, r14
	$lw , r1, r22,  - 24
	$call , r23, print_debug
.Ltmp35:
	//DEBUG_VALUE: mram_write:from < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	5 53 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:53:24
	$sdma , r19, r16, 0
.Ltmp36:
	$loc,	1 87 9                          // dpu/task.c:87:9
	$move , r0, r14
	$move , r1, r18
	$call , r23, print_debug
.Ltmp37:
	$loc,	1 67 96                         // dpu/task.c:67:96
	$add , r20, r20, 16384
.Ltmp38:
	//DEBUG_VALUE: byte_index < -  $r20
	$loc,	1 67 61 is_stmt 0               // dpu/task.c:67:61
	$add , r21, r21, 16384
	$add , r15, r15,  - 16384
	$lw , r2, r22,  - 12
.Ltmp39:
	$loc,	1 67 5                          // dpu/task.c:67:5
	$jleu , r2, r20, .LBB1_7
.Ltmp40:
.LBB1_4:                                // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: main_kernel1:mram_base_addr_B < -  [DW_OP_constu 16, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r20
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	//DEBUG_VALUE: byte_index < -  $r20
	$loc,	1 71 45 is_stmt 1               // dpu/task.c:71:45
	$move , r0, r2
	$jltu , r2, r21, .LBB1_6
.Ltmp41:
// %bb.5:                               //   in Loop: Header=BB1_4 Depth=1
	//DEBUG_VALUE: main_kernel1:mram_base_addr_B < -  [DW_OP_constu 16, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r20
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$move , r0, r21, true, .LBB1_6
.Ltmp42:
.LBB1_7:
	//DEBUG_VALUE: main_kernel1:cache_B < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$loc,	1 0 45 is_stmt 0                // dpu/task.c:0:45
	$move , r1, 4
	$loc,	1 89 5 is_stmt 1                // dpu/task.c:89:5
	$move , r0, r14
	$call , r23, print_debug
.Ltmp43:
	$loc,	1 90 5                          // dpu/task.c:90:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp44:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r0, 0
	$loc,	1 92 5 is_stmt 1                // dpu/task.c:92:5
	$ld , d20, r22,  - 64
	$ld , d18, r22,  - 56
	$ld , d16, r22,  - 48
	$ld , d14, r22,  - 40
.Ltmp45:
	$ld , d22, r22,  - 8
.Ltmp46:
	$jump , r23
.Ltmp47:
.Lfunc_end1:
	$size,	main_kernel1, .Lfunc_end1 - main_kernel1
	$cfi_endproc,
	$file,	6 "/usr/bin/../share/upmem/include/syslib" "sysdef.h"
	$section,	%stack_sizes,"o",@progbits,%text, main_kernel1
	$long,	.Lfunc_begin1
	$byte,	64
	$section,	%text, main_kernel1,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main,"ax",@progbits
	$globl,	main                            //  -  -  Begin function main
	$type,	main,@function
main:                                   // @main
.Lfunc_begin2:
	$loc,	1 34 0                          // dpu/task.c:34:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 8
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 0, d22
	$add , r22, r22, 8
.Ltmp48:
	$loc,	1 36 40 prologue_end            // dpu/task.c:36:40
	$move , r0, DPU_INPUT_ARGUMENTS
	$lw , r0, r0, 8
	$loc,	1 36 12 is_stmt 0               // dpu/task.c:36:12
	$lsl , r0, r0, 2
	$lw , r0, r0, kernels
	$call , r23, r0
.Ltmp49:
	$loc,	1 36 5                          // dpu/task.c:36:5
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp50:
.Lfunc_end2:
	$size,	main, .Lfunc_end2 - main
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, main
	$long,	.Lfunc_begin2
	$byte,	8
	$section,	%text, main,"ax",@progbits
                                        //  -  -  End function
	$type,	kernels,@object                 // @kernels
	$section,	%data, kernels,"aw",@progbits
	$globl,	kernels
	$p2align,	2
kernels:
	$long,	main_kernel1
	$size,	kernels, 4

	$type,	DPU_INPUT_ARGUMENTS,@object     // @DPU_INPUT_ARGUMENTS
	$section,	%dpu_host,"aw",@progbits
	$globl,	DPU_INPUT_ARGUMENTS
	$p2align,	3
DPU_INPUT_ARGUMENTS:
	$zero,	12
	$size,	DPU_INPUT_ARGUMENTS, 12

	$type,	__atomic_bit_barrier_my_barrier,@object // @__atomic_bit_barrier_my_barrier
	$section,	%atomic,"aw",@progbits
	$globl,	__atomic_bit_barrier_my_barrier
__atomic_bit_barrier_my_barrier:
	$byte,	0                               // 0x0
	$size,	__atomic_bit_barrier_my_barrier, 1

	$section,	%debug_loc,"",@progbits
.Ldebug_loc0:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp0 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc1:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp0 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	0
	$long,	0
.Ldebug_loc2:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp0 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	82                              // DW_OP_reg2
	$long,	0
	$long,	0
.Ldebug_loc3:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp0 - .Lfunc_begin0
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc4:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp5 - .Lfunc_begin1
	$long,	.Ltmp45 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc5:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp8 - .Lfunc_begin1
	$long,	.Ltmp46 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	96                              //  - 32
	$long,	0
	$long,	0
.Ldebug_loc6:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp10 - .Lfunc_begin1
	$long,	.Ltmp46 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	108                             //  - 20
	$long,	0
	$long,	0
.Ldebug_loc7:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp18 - .Lfunc_begin1
	$long,	.Ltmp19 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc8:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp15 - .Lfunc_begin1
	$long,	.Ltmp21 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	82                              // DW_OP_reg2
	$long,	0
	$long,	0
.Ldebug_loc9:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp19 - .Lfunc_begin1
	$long,	.Ltmp20 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp20 - .Lfunc_begin1
	$long,	.Ltmp42 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	112                             //  - 16
	$long,	0
	$long,	0
.Ldebug_loc10:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp16 - .Lfunc_begin1
	$long,	.Ltmp21 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	100                             // DW_OP_reg20
	$long,	0
	$long,	0
.Ldebug_loc11:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp25 - .Lfunc_begin1
	$long,	.Ltmp40 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	96                              //  - 32
	$long,	0
	$long,	0
.Ldebug_loc12:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp31 - .Lfunc_begin1
	$long,	.Ltmp40 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	108                             //  - 20
	$long,	0
	$long,	0
.Ldebug_loc13:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp31 - .Lfunc_begin1
	$long,	.Ltmp40 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
	$long,	0
	$long,	0
	$section,	%debug_abbrev,"",@progbits
	$byte,	1                               // Abbreviation Code
	$byte,	17                              // DW_TAG_compile_unit
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	37                              // DW_AT_producer
	$byte,	14                              // DW_FORM_strp
	$byte,	19                              // DW_AT_language
	$byte,	5                               // DW_FORM_data2
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	16                              // DW_AT_stmt_list
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	27                              // DW_AT_comp_dir
	$byte,	14                              // DW_FORM_strp
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	85                              // DW_AT_ranges
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	2                               // Abbreviation Code
	$byte,	52                              // DW_TAG_variable
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	63                              // DW_AT_external
	$byte,	25                              // DW_FORM_flag_present
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	2                               // DW_AT_location
	$byte,	24                              // DW_FORM_exprloc
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	3                               // Abbreviation Code
	$byte,	1                               // DW_TAG_array_type
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	4                               // Abbreviation Code
	$byte,	33                              // DW_TAG_subrange_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	55                              // DW_AT_count
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	5                               // Abbreviation Code
	$byte,	15                              // DW_TAG_pointer_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	6                               // Abbreviation Code
	$byte,	21                              // DW_TAG_subroutine_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	39                              // DW_AT_prototyped
	$byte,	25                              // DW_FORM_flag_present
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	7                               // Abbreviation Code
	$byte,	36                              // DW_TAG_base_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	62                              // DW_AT_encoding
	$byte,	11                              // DW_FORM_data1
	$byte,	11                              // DW_AT_byte_size
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	8                               // Abbreviation Code
	$byte,	36                              // DW_TAG_base_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	11                              // DW_AT_byte_size
	$byte,	11                              // DW_FORM_data1
	$byte,	62                              // DW_AT_encoding
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	9                               // Abbreviation Code
	$byte,	52                              // DW_TAG_variable
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	63                              // DW_AT_external
	$byte,	25                              // DW_FORM_flag_present
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$ascii,	"\210\001"                      // DW_AT_alignment
	$byte,	15                              // DW_FORM_udata
	$byte,	2                               // DW_AT_location
	$byte,	24                              // DW_FORM_exprloc
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	10                              // Abbreviation Code
	$byte,	22                              // DW_TAG_typedef
	$byte,	0                               // DW_CHILDREN_no
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	11                              // Abbreviation Code
	$byte,	19                              // DW_TAG_structure_type
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	11                              // DW_AT_byte_size
	$byte,	11                              // DW_FORM_data1
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	12                              // Abbreviation Code
	$byte,	13                              // DW_TAG_member
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	56                              // DW_AT_data_member_location
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	13                              // Abbreviation Code
	$byte,	4                               // DW_TAG_enumeration_type
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	11                              // DW_AT_byte_size
	$byte,	11                              // DW_FORM_data1
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	14                              // Abbreviation Code
	$byte,	40                              // DW_TAG_enumerator
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	28                              // DW_AT_const_value
	$byte,	15                              // DW_FORM_udata
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	15                              // Abbreviation Code
	$byte,	15                              // DW_TAG_pointer_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	16                              // Abbreviation Code
	$byte,	38                              // DW_TAG_const_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	17                              // Abbreviation Code
	$byte,	46                              // DW_TAG_subprogram
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	18                              // DW_AT_high_pc
	$byte,	6                               // DW_FORM_data4
	$byte,	64                              // DW_AT_frame_base
	$byte,	24                              // DW_FORM_exprloc
	$ascii,	"\227B"                         // DW_AT_GNU_all_call_sites
	$byte,	25                              // DW_FORM_flag_present
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	39                              // DW_AT_prototyped
	$byte,	25                              // DW_FORM_flag_present
	$byte,	63                              // DW_AT_external
	$byte,	25                              // DW_FORM_flag_present
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	18                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	19                              // Abbreviation Code
	$byte,	11                              // DW_TAG_lexical_block
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	18                              // DW_AT_high_pc
	$byte,	6                               // DW_FORM_data4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	20                              // Abbreviation Code
	$byte,	52                              // DW_TAG_variable
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	21                              // Abbreviation Code
	$byte,	46                              // DW_TAG_subprogram
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	32                              // DW_AT_inline
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	22                              // Abbreviation Code
	$byte,	46                              // DW_TAG_subprogram
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	39                              // DW_AT_prototyped
	$byte,	25                              // DW_FORM_flag_present
	$byte,	32                              // DW_AT_inline
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	23                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	24                              // Abbreviation Code
	$byte,	46                              // DW_TAG_subprogram
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	18                              // DW_AT_high_pc
	$byte,	6                               // DW_FORM_data4
	$byte,	64                              // DW_AT_frame_base
	$byte,	24                              // DW_FORM_exprloc
	$ascii,	"\227B"                         // DW_AT_GNU_all_call_sites
	$byte,	25                              // DW_FORM_flag_present
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	39                              // DW_AT_prototyped
	$byte,	25                              // DW_FORM_flag_present
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	63                              // DW_AT_external
	$byte,	25                              // DW_FORM_flag_present
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	25                              // Abbreviation Code
	$byte,	52                              // DW_TAG_variable
	$byte,	0                               // DW_CHILDREN_no
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	26                              // Abbreviation Code
	$byte,	29                              // DW_TAG_inlined_subroutine
	$byte,	0                               // DW_CHILDREN_no
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	18                              // DW_AT_high_pc
	$byte,	6                               // DW_FORM_data4
	$byte,	88                              // DW_AT_call_file
	$byte,	11                              // DW_FORM_data1
	$byte,	89                              // DW_AT_call_line
	$byte,	11                              // DW_FORM_data1
	$byte,	87                              // DW_AT_call_column
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	27                              // Abbreviation Code
	$byte,	11                              // DW_TAG_lexical_block
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	85                              // DW_AT_ranges
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	28                              // Abbreviation Code
	$byte,	52                              // DW_TAG_variable
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	24                              // DW_FORM_exprloc
	$byte,	3                               // DW_AT_name
	$byte,	14                              // DW_FORM_strp
	$byte,	58                              // DW_AT_decl_file
	$byte,	11                              // DW_FORM_data1
	$byte,	59                              // DW_AT_decl_line
	$byte,	11                              // DW_FORM_data1
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	29                              // Abbreviation Code
	$byte,	29                              // DW_TAG_inlined_subroutine
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	18                              // DW_AT_high_pc
	$byte,	6                               // DW_FORM_data4
	$byte,	88                              // DW_AT_call_file
	$byte,	11                              // DW_FORM_data1
	$byte,	89                              // DW_AT_call_line
	$byte,	11                              // DW_FORM_data1
	$byte,	87                              // DW_AT_call_column
	$byte,	11                              // DW_FORM_data1
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	30                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	24                              // DW_FORM_exprloc
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	31                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	32                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	33                              // Abbreviation Code
	$ascii,	"\211\202\001"                  // DW_TAG_GNU_call_site
	$byte,	0                               // DW_CHILDREN_no
	$ascii,	"\223B"                         // DW_AT_GNU_call_site_target
	$byte,	24                              // DW_FORM_exprloc
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	0                               // EOM(3)
	$section,	%debug_info,"",@progbits
.Lcu_begin0:
	$long,	.Ldebug_info_end0 - .Ldebug_info_start0 // Length of Unit
.Ldebug_info_start0:
	$short,	4                               // DWARF version number
	$long,	%debug_abbrev                   // Offset Into Abbrev. Section
	$byte,	4                               // Address Size (in bytes)
	$byte,	1                               // Abbrev [1] 0xb:0x36d DW_TAG_compile_unit
	$long,	.Linfo_string0                  // DW_AT_producer
	$short,	12                              // DW_AT_language
	$long,	.Linfo_string1                  // DW_AT_name
	$long,	.Lline_table_start0             // DW_AT_stmt_list
	$long,	.Linfo_string2                  // DW_AT_comp_dir
	$long,	0                               // DW_AT_low_pc
	$long,	.Ldebug_ranges2                 // DW_AT_ranges
	$byte,	2                               // Abbrev [2] 0x26:0x11 DW_TAG_variable
	$long,	.Linfo_string3                  // DW_AT_name
	$long,	55                              // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	31                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	kernels
	$byte,	3                               // Abbrev [3] 0x37:0xc DW_TAG_array_type
	$long,	67                              // DW_AT_type
	$byte,	4                               // Abbrev [4] 0x3c:0x6 DW_TAG_subrange_type
	$long,	84                              // DW_AT_type
	$byte,	1                               // DW_AT_count
	$byte,	0                               // End Of Children Mark
	$byte,	5                               // Abbrev [5] 0x43:0x5 DW_TAG_pointer_type
	$long,	72                              // DW_AT_type
	$byte,	6                               // Abbrev [6] 0x48:0x5 DW_TAG_subroutine_type
	$long,	77                              // DW_AT_type
                                        // DW_AT_prototyped
	$byte,	7                               // Abbrev [7] 0x4d:0x7 DW_TAG_base_type
	$long,	.Linfo_string4                  // DW_AT_name
	$byte,	5                               // DW_AT_encoding
	$byte,	4                               // DW_AT_byte_size
	$byte,	8                               // Abbrev [8] 0x54:0x7 DW_TAG_base_type
	$long,	.Linfo_string5                  // DW_AT_name
	$byte,	8                               // DW_AT_byte_size
	$byte,	7                               // DW_AT_encoding
	$byte,	9                               // Abbrev [9] 0x5b:0x12 DW_TAG_variable
	$long,	.Linfo_string6                  // DW_AT_name
	$long,	109                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	15                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_alignment
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	DPU_INPUT_ARGUMENTS
	$byte,	10                              // Abbrev [10] 0x6d:0xb DW_TAG_typedef
	$long,	120                             // DW_AT_type
	$long,	.Linfo_string14                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	12                              // DW_AT_decl_line
	$byte,	11                              // Abbrev [11] 0x78:0x29 DW_TAG_structure_type
	$byte,	12                              // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	5                               // DW_AT_decl_line
	$byte,	12                              // Abbrev [12] 0x7c:0xc DW_TAG_member
	$long,	.Linfo_string7                  // DW_AT_name
	$long,	161                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	6                               // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x88:0xc DW_TAG_member
	$long,	.Linfo_string10                 // DW_AT_name
	$long,	161                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	7                               // DW_AT_decl_line
	$byte,	4                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x94:0xc DW_TAG_member
	$long,	.Linfo_string11                 // DW_AT_name
	$long,	179                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	11                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0xa1:0xb DW_TAG_typedef
	$long,	172                             // DW_AT_type
	$long,	.Linfo_string9                  // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0xac:0x7 DW_TAG_base_type
	$long,	.Linfo_string8                  // DW_AT_name
	$byte,	7                               // DW_AT_encoding
	$byte,	4                               // DW_AT_byte_size
	$byte,	13                              // Abbrev [13] 0xb3:0x19 DW_TAG_enumeration_type
	$long,	172                             // DW_AT_type
	$long,	.Linfo_string3                  // DW_AT_name
	$byte,	4                               // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	8                               // DW_AT_decl_line
	$byte,	14                              // Abbrev [14] 0xbf:0x6 DW_TAG_enumerator
	$long,	.Linfo_string12                 // DW_AT_name
	$byte,	0                               // DW_AT_const_value
	$byte,	14                              // Abbrev [14] 0xc5:0x6 DW_TAG_enumerator
	$long,	.Linfo_string13                 // DW_AT_name
	$byte,	1                               // DW_AT_const_value
	$byte,	0                               // End Of Children Mark
	$byte,	2                               // Abbrev [2] 0xcc:0x11 DW_TAG_variable
	$long,	.Linfo_string15                 // DW_AT_name
	$long,	221                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	__atomic_bit_barrier_my_barrier
	$byte,	10                              // Abbrev [10] 0xdd:0xb DW_TAG_typedef
	$long,	232                             // DW_AT_type
	$long,	.Linfo_string17                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	40                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0xe8:0x7 DW_TAG_base_type
	$long,	.Linfo_string16                 // DW_AT_name
	$byte,	8                               // DW_AT_encoding
	$byte,	1                               // DW_AT_byte_size
	$byte,	5                               // Abbrev [5] 0xef:0x5 DW_TAG_pointer_type
	$long,	244                             // DW_AT_type
	$byte,	10                              // Abbrev [10] 0xf4:0xb DW_TAG_typedef
	$long,	77                              // DW_AT_type
	$long,	.Linfo_string18                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	29                              // DW_AT_decl_line
	$byte,	15                              // Abbrev [15] 0xff:0x1 DW_TAG_pointer_type
	$byte,	5                               // Abbrev [5] 0x100:0x5 DW_TAG_pointer_type
	$long,	261                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x105:0x1 DW_TAG_const_type
	$byte,	17                              // Abbrev [17] 0x106:0x58 DW_TAG_subprogram
	$long,	.Lfunc_begin0                   // DW_AT_low_pc
	$long,	.Lfunc_end0 - .Lfunc_begin0       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string26                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
                                        // DW_AT_prototyped
                                        // DW_AT_external
	$byte,	18                              // Abbrev [18] 0x117:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc0                    // DW_AT_location
	$long,	.Linfo_string29                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$long,	239                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x126:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc1                    // DW_AT_location
	$long,	.Linfo_string30                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$long,	239                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x135:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc2                    // DW_AT_location
	$long,	.Linfo_string31                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x144:0x19 DW_TAG_lexical_block
	$long,	.Lfunc_begin0                   // DW_AT_low_pc
	$long,	.Ltmp2 - .Lfunc_begin0            // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x14d:0xf DW_TAG_variable
	$long,	.Ldebug_loc3                    // DW_AT_location
	$long,	.Linfo_string32                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	20                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	21                              // Abbrev [21] 0x15e:0xc DW_TAG_subprogram
	$long,	.Linfo_string19                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	362                             // DW_AT_type
	$byte,	1                               // DW_AT_inline
	$byte,	10                              // Abbrev [10] 0x16a:0xb DW_TAG_typedef
	$long,	172                             // DW_AT_type
	$long,	.Linfo_string20                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	22                              // Abbrev [22] 0x175:0x2a DW_TAG_subprogram
	$long,	.Linfo_string21                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	23                              // Abbrev [23] 0x17d:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string22                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	256                             // DW_AT_type
	$byte,	23                              // Abbrev [23] 0x188:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string23                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	255                             // DW_AT_type
	$byte,	23                              // Abbrev [23] 0x193:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string24                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	22                              // Abbrev [22] 0x19f:0x2a DW_TAG_subprogram
	$long,	.Linfo_string25                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	23                              // Abbrev [23] 0x1a7:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string22                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	256                             // DW_AT_type
	$byte,	23                              // Abbrev [23] 0x1b2:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string23                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	255                             // DW_AT_type
	$byte,	23                              // Abbrev [23] 0x1bd:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string24                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	24                              // Abbrev [24] 0x1c9:0x191 DW_TAG_subprogram
	$long,	.Lfunc_begin1                   // DW_AT_low_pc
	$long,	.Lfunc_end1 - .Lfunc_begin1       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string27                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	40                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	20                              // Abbrev [20] 0x1de:0xf DW_TAG_variable
	$long,	.Ldebug_loc4                    // DW_AT_location
	$long,	.Linfo_string33                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	42                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x1ed:0xf DW_TAG_variable
	$long,	.Ldebug_loc5                    // DW_AT_location
	$long,	.Linfo_string34                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	46                              // DW_AT_decl_line
	$long,	239                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x1fc:0xf DW_TAG_variable
	$long,	.Ldebug_loc6                    // DW_AT_location
	$long,	.Linfo_string35                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	47                              // DW_AT_decl_line
	$long,	239                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x20b:0xf DW_TAG_variable
	$long,	.Ldebug_loc7                    // DW_AT_location
	$long,	.Linfo_string36                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	57                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x21a:0xf DW_TAG_variable
	$long,	.Ldebug_loc8                    // DW_AT_location
	$long,	.Linfo_string37                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	56                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	25                              // Abbrev [25] 0x229:0xb DW_TAG_variable
	$long,	.Linfo_string38                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	61                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x234:0xf DW_TAG_variable
	$long,	.Ldebug_loc9                    // DW_AT_location
	$long,	.Linfo_string40                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	62                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x243:0xf DW_TAG_variable
	$long,	.Ldebug_loc10                   // DW_AT_location
	$long,	.Linfo_string41                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	60                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	26                              // Abbrev [26] 0x252:0x10 DW_TAG_inlined_subroutine
	$long,	350                             // DW_AT_abstract_origin
	$long,	.Ltmp4                          // DW_AT_low_pc
	$long,	.Ltmp6 - .Ltmp4                   // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	42                              // DW_AT_call_line
	$byte,	31                              // DW_AT_call_column
	$byte,	27                              // Abbrev [27] 0x262:0x95 DW_TAG_lexical_block
	$long,	.Ldebug_ranges1                 // DW_AT_ranges
	$byte,	28                              // Abbrev [28] 0x267:0xd DW_TAG_variable
	$byte,	1                               // DW_AT_location
	$byte,	100
	$long,	.Linfo_string39                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	67                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	27                              // Abbrev [27] 0x274:0x82 DW_TAG_lexical_block
	$long,	.Ldebug_ranges0                 // DW_AT_ranges
	$byte,	25                              // Abbrev [25] 0x279:0xb DW_TAG_variable
	$long,	.Linfo_string42                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	71                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	29                              // Abbrev [29] 0x284:0x26 DW_TAG_inlined_subroutine
	$long,	373                             // DW_AT_abstract_origin
	$long,	.Ltmp24                         // DW_AT_low_pc
	$long,	.Ltmp26 - .Ltmp24                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	75                              // DW_AT_call_line
	$byte,	9                               // DW_AT_call_column
	$byte,	30                              // Abbrev [30] 0x294:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	80
	$long,	381                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x29b:0x9 DW_TAG_formal_parameter
	$long,	.Ldebug_loc11                   // DW_AT_location
	$long,	392                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x2a4:0x5 DW_TAG_formal_parameter
	$long,	403                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	29                              // Abbrev [29] 0x2aa:0x28 DW_TAG_inlined_subroutine
	$long,	373                             // DW_AT_abstract_origin
	$long,	.Ltmp30                         // DW_AT_low_pc
	$long,	.Ltmp32 - .Ltmp30                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	78                              // DW_AT_call_line
	$byte,	9                               // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x2ba:0x9 DW_TAG_formal_parameter
	$long,	.Ldebug_loc13                   // DW_AT_location
	$long,	381                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x2c3:0x9 DW_TAG_formal_parameter
	$long,	.Ldebug_loc12                   // DW_AT_location
	$long,	392                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x2cc:0x5 DW_TAG_formal_parameter
	$long,	403                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	29                              // Abbrev [29] 0x2d2:0x23 DW_TAG_inlined_subroutine
	$long,	415                             // DW_AT_abstract_origin
	$long,	.Ltmp35                         // DW_AT_low_pc
	$long,	.Ltmp36 - .Ltmp35                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	86                              // DW_AT_call_line
	$byte,	9                               // DW_AT_call_column
	$byte,	30                              // Abbrev [30] 0x2e2:0x8 DW_TAG_formal_parameter
	$byte,	2                               // DW_AT_location
	$byte,	145
	$byte,	108
	$long,	423                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x2ea:0x5 DW_TAG_formal_parameter
	$long,	434                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x2ef:0x5 DW_TAG_formal_parameter
	$long,	445                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	33                              // Abbrev [33] 0x2f7:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp7                          // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x2fe:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp9                          // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x305:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp12                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x30c:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp13                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x313:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp14                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x31a:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp23                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x321:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp28                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x328:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp29                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x32f:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp33                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x336:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp34                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x33d:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp35                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x344:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp37                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x34b:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp43                         // DW_AT_low_pc
	$byte,	33                              // Abbrev [33] 0x352:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp44                         // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	24                              // Abbrev [24] 0x35a:0x1d DW_TAG_subprogram
	$long,	.Lfunc_begin2                   // DW_AT_low_pc
	$long,	.Lfunc_end2 - .Lfunc_begin2       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string28                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	33                              // Abbrev [33] 0x36f:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp49                         // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
.Ldebug_info_end0:
	$section,	%debug_ranges,"",@progbits
.Ldebug_ranges0:
	$long,	.Ltmp21
	$long,	.Ltmp37
	$long,	.Ltmp40
	$long,	.Ltmp42
	$long,	0
	$long,	0
.Ldebug_ranges1:
	$long,	.Ltmp16
	$long,	.Ltmp17
	$long,	.Ltmp19
	$long,	.Ltmp42
	$long,	0
	$long,	0
.Ldebug_ranges2:
	$long,	.Lfunc_begin0
	$long,	.Lfunc_end0
	$long,	.Lfunc_begin1
	$long,	.Lfunc_end1
	$long,	.Lfunc_begin2
	$long,	.Lfunc_end2
	$long,	0
	$long,	0
	$section,	%debug_str,"MS",@progbits,1
.Linfo_string0:
	$asciz,	"clang version 12.0.0 (https://github.com/upmem/llvm - project.git d36425841d9a4d1420b7aa155675f6ae8bcf9f08)" // string offset=0
.Linfo_string1:
	$asciz,	"dpu/task.c"                    // string offset=106
.Linfo_string2:
	$asciz,	"/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/VA" // string offset=117
.Linfo_string3:
	$asciz,	"kernels"                       // string offset=186
.Linfo_string4:
	$asciz,	"int"                           // string offset=194
.Linfo_string5:
	$asciz,	"__ARRAY_SIZE_TYPE__"           // string offset=198
.Linfo_string6:
	$asciz,	"DPU_INPUT_ARGUMENTS"           // string offset=218
.Linfo_string7:
	$asciz,	"size"                          // string offset=238
.Linfo_string8:
	$asciz,	"unsigned int"                  // string offset=243
.Linfo_string9:
	$asciz,	"uint32_t"                      // string offset=256
.Linfo_string10:
	$asciz,	"transfer_size"                 // string offset=265
.Linfo_string11:
	$asciz,	"kernel"                        // string offset=279
.Linfo_string12:
	$asciz,	"kernel1"                       // string offset=286
.Linfo_string13:
	$asciz,	"nr_kernels"                    // string offset=294
.Linfo_string14:
	$asciz,	"dpu_arguments_t"               // string offset=305
.Linfo_string15:
	$asciz,	"__atomic_bit_barrier_my_barrier" // string offset=321
.Linfo_string16:
	$asciz,	"unsigned char"                 // string offset=353
.Linfo_string17:
	$asciz,	"uint8_t"                       // string offset=367
.Linfo_string18:
	$asciz,	"int32_t"                       // string offset=375
.Linfo_string19:
	$asciz,	"me"                            // string offset=383
.Linfo_string20:
	$asciz,	"sysname_t"                     // string offset=386
.Linfo_string21:
	$asciz,	"mram_read"                     // string offset=396
.Linfo_string22:
	$asciz,	"from"                          // string offset=406
.Linfo_string23:
	$asciz,	"to"                            // string offset=411
.Linfo_string24:
	$asciz,	"nb_of_bytes"                   // string offset=414
.Linfo_string25:
	$asciz,	"mram_write"                    // string offset=426
.Linfo_string26:
	$asciz,	"vector_addition"               // string offset=437
.Linfo_string27:
	$asciz,	"main_kernel1"                  // string offset=453
.Linfo_string28:
	$asciz,	"main"                          // string offset=466
.Linfo_string29:
	$asciz,	"bufferB"                       // string offset=471
.Linfo_string30:
	$asciz,	"bufferA"                       // string offset=479
.Linfo_string31:
	$asciz,	"l_size"                        // string offset=487
.Linfo_string32:
	$asciz,	"i"                             // string offset=494
.Linfo_string33:
	$asciz,	"tasklet_id"                    // string offset=496
.Linfo_string34:
	$asciz,	"cache_A"                       // string offset=507
.Linfo_string35:
	$asciz,	"cache_B"                       // string offset=515
.Linfo_string36:
	$asciz,	"input_size_dpu_bytes_transfer" // string offset=523
.Linfo_string37:
	$asciz,	"input_size_dpu_bytes"          // string offset=553
.Linfo_string38:
	$asciz,	"mram_base_addr_A"              // string offset=574
.Linfo_string39:
	$asciz,	"byte_index"                    // string offset=591
.Linfo_string40:
	$asciz,	"mram_base_addr_B"              // string offset=602
.Linfo_string41:
	$asciz,	"base_tasklet"                  // string offset=619
.Linfo_string42:
	$asciz,	"l_size_bytes"                  // string offset=632
	$addrsig,
	$addrsig_sym, main_kernel1
	$addrsig_sym, DPU_INPUT_ARGUMENTS
	$addrsig_sym, my_barrier
	$addrsig_sym, __sys_used_mram_end
	$section,	%debug_line,"",@progbits
.Lline_table_start0:
	$text,
	$file,	"memset.c"
	$section,	%text, __memset_wram_4align,"ax",@progbits
	$globl,	__memset_wram_4align            //  -  -  Begin function __memset_wram_4align
	$type,	__memset_wram_4align,@function
__memset_wram_4align:                   // @__memset_wram_4align
memset..Lfunc_begin0:
// %bb.0:
	$lsr , r2, r2, 2, z, memset..LBB0_3
// %bb.1:
	$and , r3, r1, 255
	$lsl_add , r1, r3, r1, 24
	$lsl_add , r1, r1, r3, 8
	$lsl_add , r1, r1, r3, 16
	$move , r3, r0
memset..LBB0_2:                                // =>This Inner Loop Header: Depth=1
	$sw , r3, 0, r1
	$add , r3, r3, 4
	$add , r2, r2,  - 1, nz, memset..LBB0_2
memset..LBB0_3:
	$jump , r23
memset..Lfunc_end0:
	$size,	__memset_wram_4align, memset..Lfunc_end0 - __memset_wram_4align
	$section,	%stack_sizes,"o",@progbits,%text, __memset_wram_4align
	$long,	memset..Lfunc_begin0
	$byte,	0
	$section,	%text, __memset_wram_4align,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, memset,"ax",@progbits
	$globl,	memset                          //  -  -  Begin function memset
	$type,	memset,@function
memset:                                 // @memset
memset..Lfunc_begin1:
// %bb.0:
	$and , r3, r0, 3, z, memset..LBB1_1
// %bb.2:
	$sub , r4, 4, r3
	$move , r3, r2
	$jgtu , r4, r2, memset..LBB1_4
// %bb.3:
	$move , r3, r4
memset..LBB1_4:
	$jeq , r3, 0, memset..LBB1_7
// %bb.5:
	$move , r4, r0
	$move , r5, r3
memset..LBB1_6:                                // =>This Inner Loop Header: Depth=1
	$sb , r4, 0, r1
	$add , r4, r4, 1
	$add , r5, r5,  - 1, nz, memset..LBB1_6
memset..LBB1_7:
	$sub , r2, r2, r3
	$add , r3, r0, r3
	$jgeu , r2, 4, memset..LBB1_9
memset..LBB1_12:
	$jeq , r2, 0, memset..LBB1_14
memset..LBB1_13:                               // =>This Inner Loop Header: Depth=1
	$sb , r3, 0, r1
	$add , r3, r3, 1
	$add , r2, r2,  - 1, nz, memset..LBB1_13
memset..LBB1_14:
	$jump , r23
memset..LBB1_1:
	$move , r3, r0
	$jltu , r2, 4, memset..LBB1_12
memset..LBB1_9:
	$and , r4, r2,  - 4
	$and , r5, r1, 255
	$lsl_add , r6, r5, r1, 24
	$lsl_add , r6, r6, r5, 8
	$lsl_add , r5, r6, r5, 16
	$lsr , r6, r2, 2
	$move , r7, r3
memset..LBB1_10:                               // =>This Inner Loop Header: Depth=1
	$sw , r7, 0, r5
	$add , r7, r7, 4
	$add , r6, r6,  - 1, nz, memset..LBB1_10
// %bb.11:
	$and , r2, r2, 3
	$add , r3, r3, r4
	$jneq , r2, 0, memset..LBB1_13
	$jump , memset..LBB1_14
memset..Lfunc_end1:
	$size,	memset, memset..Lfunc_end1 - memset
	$section,	%stack_sizes,"o",@progbits,%text, memset
	$long,	memset..Lfunc_begin1
	$byte,	0
	$section,	%text, memset,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, __memset_mram_8align,"ax",@progbits
	$globl,	__memset_mram_8align            //  -  -  Begin function __memset_mram_8align
	$type,	__memset_mram_8align,@function
__memset_mram_8align:                   // @__memset_mram_8align
memset..Lfunc_begin2:
// %bb.0:
	$and , r3, r1, 255
	$lsl_add , r1, r3, r1, 24
	$lsl_add , r1, r1, r3, 8
	$lsl_add , r1, r1, r3, 16
	$sw , r22, 0, r1
	$sw , r22, 4, r1
	$jeq , r2, 0, memset..LBB2_3
// %bb.1:
	$move , r1, 0
memset..LBB2_2:                                // =>This Inner Loop Header: Depth=1
	$add , r3, r0, r1
	$add , r4, r22, 0
	$add , r1, r1, 8
	$sdma , r4, r3, 0
	$jltu , r1, r2, memset..LBB2_2
memset..LBB2_3:
	$jump , r23
memset..Lfunc_end2:
	$size,	__memset_mram_8align, memset..Lfunc_end2 - __memset_mram_8align
	$section,	%stack_sizes,"o",@progbits,%text, __memset_mram_8align
	$long,	memset..Lfunc_begin2
	$byte,	8
	$section,	%text, __memset_mram_8align,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, __memset_mram,"ax",@progbits
	$globl,	__memset_mram                   //  -  -  Begin function __memset_mram
	$type,	__memset_mram,@function
__memset_mram:                          // @__memset_mram
memset..Lfunc_begin3:
// %bb.0:
	$and , r3, r0,  - 8
	$and , r6, r0, 7, z, memset..LBB3_7
// %bb.1:
	$sub , r5, 8, r6
	$move , r4, r2
	$jgtu , r5, r2, memset..LBB3_3
// %bb.2:
	$move , r4, r5
memset..LBB3_3:
	$add , r5, r22, 8
	$ldma , r5, r3, 0
	$jeq , r4, 0, memset..LBB3_6
// %bb.4:
	$or , r6, r5, r6
	$move , r7, r4
memset..LBB3_5:                                // =>This Inner Loop Header: Depth=1
	$sb , r6, 0, r1
	$add , r6, r6, 1
	$add , r7, r7,  - 1, nz, memset..LBB3_5
memset..LBB3_6:
	$sdma , r5, r3, 0
	$sub , r2, r2, r4
	$add , r3, r3, 8
memset..LBB3_7:
	$jltu , r2, 8, memset..LBB3_12
// %bb.8:
	$and , r4, r1, 255
	$lsl_add , r5, r4, r1, 24
	$lsl_add , r5, r5, r4, 8
	$lsl_add , r4, r5, r4, 16
	$sw , r22, 0, r4
	$sw , r22, 4, r4
	$and , r4, r2,  - 8, z, memset..LBB3_11
// %bb.9:
	$move , r5, 0
memset..LBB3_10:                               // =>This Inner Loop Header: Depth=1
	$add , r6, r3, r5
	$add , r7, r22, 0
	$add , r5, r5, 8
	$sdma , r7, r6, 0
	$jltu , r5, r4, memset..LBB3_10
memset..LBB3_11:
	$and , r2, r2, 7
	$add , r3, r3, r4
memset..LBB3_12:
	$jeq , r2, 0, memset..LBB3_16
// %bb.13:
	$add , r4, r22, 8
	$ldma , r4, r3, 0
memset..LBB3_14:                               // =>This Inner Loop Header: Depth=1
	$sb , r4, 0, r1
	$add , r4, r4, 1
	$add , r2, r2,  - 1, nz, memset..LBB3_14
// %bb.15:
	$add , r1, r22, 8
	$sdma , r1, r3, 0
memset..LBB3_16:
	$jump , r23
memset..Lfunc_end3:
	$size,	__memset_mram, memset..Lfunc_end3 - __memset_mram
	$section,	%stack_sizes,"o",@progbits,%text, __memset_mram
	$long,	memset..Lfunc_begin3
	$byte,	16
	$section,	%text, __memset_mram,"ax",@progbits
                                        //  -  -  End function
	$addrsig,
	$addrsig_sym, __memset_wram_4align
	$addrsig_sym, __memset_mram_8align
	$addrsig_sym, __memset_mram
	$text,
	$file,	"crt0.c"
	$section,	%text, __bootstrap,"ax",@progbits
	$globl,	__bootstrap                     //  -  -  Begin function __bootstrap
	$type,	__bootstrap,@function
__bootstrap:                            // @__bootstrap
crt0..Lfunc_begin0:
// %bb.0:
	// inline asm
	$jnz , id, crt0.__sys_start_thread

	$sd , zero, __stdout_buffer_state, 0
	$move , r23, __atomic_end_addr
crt0.__sys_atomic_bit_clear:
	$jeq , r23, __atomic_used_addr, crt0.__sys_start_thread
crt0..Ltmp0:
	$release , r23, 0, nz, crt0..Ltmp0 + 1
	$add , r23, r23,  - 1, true, crt0.__sys_atomic_bit_clear
crt0.__sys_start_thread:
crt0..Ltmp1:
	$jeq , id, NR_TASKLETS - 1, crt0..Ltmp1 + 2
	$boot , id, 1
	$ld , d22, id8, __sys_thread_stack_table_ptr
	$call , r23, main
	$globl,	__sys_end
__sys_end:

	$stop , true, __sys_end
	// inline asm
crt0..Lfunc_end0:
	$size,	__bootstrap, crt0..Lfunc_end0 - __bootstrap
	$section,	%stack_sizes,"o",@progbits,%text, __bootstrap
	$long,	crt0..Lfunc_begin0
	$byte,	0
	$section,	%text, __bootstrap,"ax",@progbits
                                        //  -  -  End function
	$type,	__sys_null_pointer,@object      // @__sys_null_pointer
	$section,	%data, __sys_zero,"aw",@progbits
	$globl,	__sys_null_pointer
	$p2align,	3
__sys_null_pointer:
	$quad,	0                               // 0x0
	$size,	__sys_null_pointer, 8

	$type,	__sys_thread_stack_table_ptr,@object // @__sys_thread_stack_table_ptr
	$section,	%data, __sys_keep,"aw",@progbits
	$globl,	__sys_thread_stack_table_ptr
	$p2align,	3
__sys_thread_stack_table_ptr:
	$long,	STACK_SIZE_TASKLET_0
	$long,	__sys_stack_thread_0
	$long,	STACK_SIZE_TASKLET_1
	$long,	__sys_stack_thread_1
	$long,	STACK_SIZE_TASKLET_2
	$long,	__sys_stack_thread_2
	$long,	STACK_SIZE_TASKLET_3
	$long,	__sys_stack_thread_3
	$long,	STACK_SIZE_TASKLET_4
	$long,	__sys_stack_thread_4
	$long,	STACK_SIZE_TASKLET_5
	$long,	__sys_stack_thread_5
	$long,	STACK_SIZE_TASKLET_6
	$long,	__sys_stack_thread_6
	$long,	STACK_SIZE_TASKLET_7
	$long,	__sys_stack_thread_7
	$long,	STACK_SIZE_TASKLET_8
	$long,	__sys_stack_thread_8
	$long,	STACK_SIZE_TASKLET_9
	$long,	__sys_stack_thread_9
	$long,	STACK_SIZE_TASKLET_10
	$long,	__sys_stack_thread_10
	$long,	STACK_SIZE_TASKLET_11
	$long,	__sys_stack_thread_11
	$long,	STACK_SIZE_TASKLET_12
	$long,	__sys_stack_thread_12
	$long,	STACK_SIZE_TASKLET_13
	$long,	__sys_stack_thread_13
	$long,	STACK_SIZE_TASKLET_14
	$long,	__sys_stack_thread_14
	$long,	STACK_SIZE_TASKLET_15
	$long,	__sys_stack_thread_15
	$long,	STACK_SIZE_TASKLET_16
	$long,	__sys_stack_thread_16
	$long,	STACK_SIZE_TASKLET_17
	$long,	__sys_stack_thread_17
	$long,	STACK_SIZE_TASKLET_18
	$long,	__sys_stack_thread_18
	$long,	STACK_SIZE_TASKLET_19
	$long,	__sys_stack_thread_19
	$long,	STACK_SIZE_TASKLET_20
	$long,	__sys_stack_thread_20
	$long,	STACK_SIZE_TASKLET_21
	$long,	__sys_stack_thread_21
	$long,	STACK_SIZE_TASKLET_22
	$long,	__sys_stack_thread_22
	$long,	STACK_SIZE_TASKLET_23
	$long,	__sys_stack_thread_23
	$size,	__sys_thread_stack_table_ptr, 192

	$type,	__sys_used_mram_end,@object     // @__sys_used_mram_end
	$section,	%mram, noinit,"aw",@progbits
	$globl,	__sys_used_mram_end
	$p2align,	3
__sys_used_mram_end:
	$size,	__sys_used_mram_end, 0

	$type,	thread_profiling,@object        // @thread_profiling
	$section,	%data, immediate_memory.thread_profiling,"aw",@progbits
	$globl,	thread_profiling
	$p2align,	2
thread_profiling:
	$zero,	96
	$size,	thread_profiling, 96

	$type,	perfcounter_end_value,@object   // @perfcounter_end_value
	$section,	%bss, perfcounter_end_value,"aw",@nobits
	$globl,	perfcounter_end_value
	$p2align,	2
perfcounter_end_value:
	$long,	0                               // 0x0
	$size,	perfcounter_end_value, 4

	$type,	CLOCKS_PER_SEC,@object          // @CLOCKS_PER_SEC
	$section,	%dpu_host,"a",@progbits
	$globl,	CLOCKS_PER_SEC
	$p2align,	3
CLOCKS_PER_SEC:
	$long,	0                               // 0x0
	$size,	CLOCKS_PER_SEC, 4

	$type,	error_storage,@object           // @error_storage
	$globl,	error_storage
	$p2align,	3
error_storage:
	$long,	0                               // 0x0
	$size,	error_storage, 4

	$addrsig,
	$addrsig_sym, __bootstrap
	$addrsig_sym, __sys_null_pointer
	$addrsig_sym, STACK_SIZE_TASKLET_0
	$addrsig_sym, __sys_stack_thread_0
	$addrsig_sym, STACK_SIZE_TASKLET_1
	$addrsig_sym, __sys_stack_thread_1
	$addrsig_sym, STACK_SIZE_TASKLET_2
	$addrsig_sym, __sys_stack_thread_2
	$addrsig_sym, STACK_SIZE_TASKLET_3
	$addrsig_sym, __sys_stack_thread_3
	$addrsig_sym, STACK_SIZE_TASKLET_4
	$addrsig_sym, __sys_stack_thread_4
	$addrsig_sym, STACK_SIZE_TASKLET_5
	$addrsig_sym, __sys_stack_thread_5
	$addrsig_sym, STACK_SIZE_TASKLET_6
	$addrsig_sym, __sys_stack_thread_6
	$addrsig_sym, STACK_SIZE_TASKLET_7
	$addrsig_sym, __sys_stack_thread_7
	$addrsig_sym, STACK_SIZE_TASKLET_8
	$addrsig_sym, __sys_stack_thread_8
	$addrsig_sym, STACK_SIZE_TASKLET_9
	$addrsig_sym, __sys_stack_thread_9
	$addrsig_sym, STACK_SIZE_TASKLET_10
	$addrsig_sym, __sys_stack_thread_10
	$addrsig_sym, STACK_SIZE_TASKLET_11
	$addrsig_sym, __sys_stack_thread_11
	$addrsig_sym, STACK_SIZE_TASKLET_12
	$addrsig_sym, __sys_stack_thread_12
	$addrsig_sym, STACK_SIZE_TASKLET_13
	$addrsig_sym, __sys_stack_thread_13
	$addrsig_sym, STACK_SIZE_TASKLET_14
	$addrsig_sym, __sys_stack_thread_14
	$addrsig_sym, STACK_SIZE_TASKLET_15
	$addrsig_sym, __sys_stack_thread_15
	$addrsig_sym, STACK_SIZE_TASKLET_16
	$addrsig_sym, __sys_stack_thread_16
	$addrsig_sym, STACK_SIZE_TASKLET_17
	$addrsig_sym, __sys_stack_thread_17
	$addrsig_sym, STACK_SIZE_TASKLET_18
	$addrsig_sym, __sys_stack_thread_18
	$addrsig_sym, STACK_SIZE_TASKLET_19
	$addrsig_sym, __sys_stack_thread_19
	$addrsig_sym, STACK_SIZE_TASKLET_20
	$addrsig_sym, __sys_stack_thread_20
	$addrsig_sym, STACK_SIZE_TASKLET_21
	$addrsig_sym, __sys_stack_thread_21
	$addrsig_sym, STACK_SIZE_TASKLET_22
	$addrsig_sym, __sys_stack_thread_22
	$addrsig_sym, STACK_SIZE_TASKLET_23
	$addrsig_sym, __sys_stack_thread_23
	$addrsig_sym, __sys_thread_stack_table_ptr
	$addrsig_sym, __sys_used_mram_end
	$addrsig_sym, thread_profiling
	$addrsig_sym, CLOCKS_PER_SEC
	$addrsig_sym, error_storage
	$text,
	$file,	"alloc.c"
	$section,	%text, mem_alloc_nolock,"ax",@progbits
	$globl,	mem_alloc_nolock                //  -  -  Begin function mem_alloc_nolock
	$type,	mem_alloc_nolock,@function
mem_alloc_nolock:                       // @mem_alloc_nolock
alloc..Lfunc_begin0:
// %bb.0:
	$lw , r1, zero, __sys_heap_pointer
	$jeq , r0, 0, alloc..LBB0_2
// %bb.1:
	$add , r1, r1, 7
	$and , r1, r1,  - 8
	// inline asm
alloc..Ltmp0:
	$add , r0, r1, r0, nc, alloc..Ltmp0 + 2
	$fault , 1
	$lbu , r2, r0,  - 1

	// inline asm
	$sw , zero, __sys_heap_pointer, r0
alloc..LBB0_2:
	$move , r0, r1
	$jump , r23
alloc..Lfunc_end0:
	$size,	mem_alloc_nolock, alloc..Lfunc_end0 - mem_alloc_nolock
	$section,	%stack_sizes,"o",@progbits,%text, mem_alloc_nolock
	$long,	alloc..Lfunc_begin0
	$byte,	0
	$section,	%text, mem_alloc_nolock,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, mem_alloc,"ax",@progbits
	$globl,	mem_alloc                       //  -  -  Begin function mem_alloc
	$type,	mem_alloc,@function
mem_alloc:                              // @mem_alloc
alloc..Lfunc_begin1:
// %bb.0:
	$sd , r22, 0, d22
	$add , r22, r22, 8
	// inline asm
alloc..Ltmp1:
	$acquire , zero, __atomic_bit___heap_pointer, nz, alloc..Ltmp1
	// inline asm
	$call , r23, mem_alloc_nolock
	// inline asm
alloc..Ltmp2:
	$release , zero, __atomic_bit___heap_pointer, nz, alloc..Ltmp2 + 1
	// inline asm
	$ld , d22, r22,  - 8
	$jump , r23
alloc..Lfunc_end1:
	$size,	mem_alloc, alloc..Lfunc_end1 - mem_alloc
	$section,	%stack_sizes,"o",@progbits,%text, mem_alloc
	$long,	alloc..Lfunc_begin1
	$byte,	8
	$section,	%text, mem_alloc,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, mem_reset,"ax",@progbits
	$globl,	mem_reset                       //  -  -  Begin function mem_reset
	$type,	mem_reset,@function
mem_reset:                              // @mem_reset
alloc..Lfunc_begin2:
// %bb.0:
	// inline asm
alloc..Ltmp3:
	$acquire , zero, __atomic_bit___heap_pointer, nz, alloc..Ltmp3
	// inline asm
	$move , r0, __sys_heap_pointer_reset
	$sw , zero, __sys_heap_pointer, r0
	// inline asm
alloc..Ltmp4:
	$release , zero, __atomic_bit___heap_pointer, nz, alloc..Ltmp4 + 1
	// inline asm
	$jump , r23
alloc..Lfunc_end2:
	$size,	mem_reset, alloc..Lfunc_end2 - mem_reset
	$section,	%stack_sizes,"o",@progbits,%text, mem_reset
	$long,	alloc..Lfunc_begin2
	$byte,	0
	$section,	%text, mem_reset,"ax",@progbits
                                        //  -  -  End function
	$type,	__sys_heap_pointer,@object      // @__sys_heap_pointer
	$section,	%data, __sys_heap_pointer,"aw",@progbits
	$globl,	__sys_heap_pointer
	$p2align,	2
__sys_heap_pointer:
	$long,	__sys_heap_pointer_reset
	$size,	__sys_heap_pointer, 4

	$type,	__atomic_bit___heap_pointer,@object // @__atomic_bit___heap_pointer
	$section,	%atomic,"aw",@progbits
	$globl,	__atomic_bit___heap_pointer
__atomic_bit___heap_pointer:
	$byte,	0                               // 0x0
	$size,	__atomic_bit___heap_pointer, 1

	$addrsig,
	$addrsig_sym, __sys_heap_pointer_reset
	$addrsig_sym, __sys_heap_pointer
	$addrsig_sym, __atomic_bit___heap_pointer
	$text,
	$file,	"stdio.c"
	$section,	%text, printf,"ax",@progbits
	$globl,	printf                          //  -  -  Begin function printf
	$type,	printf,@function
printf:                                 // @printf
stdio..Lfunc_begin0:
// %bb.0:
	$sd , r22, 40, d22
	$add , r22, r22, 48
	$sd , r22,  - 32, d14
	$sd , r22,  - 40, d16
	$sd , r22,  - 48, d18
	$move , r14, r0
	$call , r23, stdio.__open_print_sequence
	$sub , r0, r22, 56, false
	$sw , r22,  - 24, r0
	$move , r0, 1
	$move , r15, r14, true, stdio..LBB0_1
stdio..LBB0_19:                               //   in Loop: Header=BB0_1 Depth=1
	$add , r15, r15, 1
	$move , r0, r16
stdio..LBB0_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_9 Depth 2
	$lbu , r1, r15, 0
	$jeq , r1, 37, stdio..LBB0_6
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	$jneq , r1, 0, stdio..LBB0_3
	$jump , stdio..LBB0_20
stdio..LBB0_6:                                //   in Loop: Header=BB0_1 Depth=1
	$lbu , r1, r15, 1
	$add , r15, r15, 1
	$jeq , r1, 37, stdio..LBB0_3
// %bb.7:                               //   in Loop: Header=BB0_1 Depth=1
	$jeq , r1, 0, stdio..LBB0_20
// %bb.8:                               //   in Loop: Header=BB0_1 Depth=1
	$move , r0, 37
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$jump , stdio..LBB0_9
stdio..LBB0_18:                               //   in Loop: Header=BB0_9 Depth=2
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lbu , r0, r15, 0
	$and , r0, r0, 223
	$add , r0, r0,  - 65
	$and , r0, r0, 255
	$jltu , r0, 26, stdio..LBB0_19
stdio..LBB0_17:                               //   in Loop: Header=BB0_9 Depth=2
	$add , r15, r15, 1
stdio..LBB0_9:                                //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	$lbu , r0, r15, 0
	$move , r16, 1
	$jles , r0, 107, stdio..LBB0_10
// %bb.14:                              //   in Loop: Header=BB0_9 Depth=2
	$jeq , r0, 122, stdio..LBB0_17
// %bb.15:                              //   in Loop: Header=BB0_9 Depth=2
	$jneq , r0, 108, stdio..LBB0_18
// %bb.16:                              //   in Loop: Header=BB0_9 Depth=2
	$move , r0, 108
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$jump , stdio..LBB0_17
stdio..LBB0_10:                               //   in Loop: Header=BB0_9 Depth=2
	$jeq , r0, 76, stdio..LBB0_17
// %bb.11:                              //   in Loop: Header=BB0_9 Depth=2
	$jeq , r0, 0, stdio..LBB0_19
// %bb.12:                              //   in Loop: Header=BB0_9 Depth=2
	$jneq , r0, 105, stdio..LBB0_18
// %bb.13:                              //   in Loop: Header=BB0_1 Depth=1
	$move , r0, 100
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$jump , stdio..LBB0_19
stdio..LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	$move , r16, 0
	$and , r0, r0, 1, z, stdio..LBB0_19
// %bb.4:                               //   in Loop: Header=BB0_1 Depth=1
	$move , r0, 37
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$move , r0, 115
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$jump , stdio..LBB0_19
stdio..LBB0_20:
	$move , r15, 0
	$move , r0, r15
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$add , r0, r22,  - 16
	$or , r16, r0, 1, true, stdio..LBB0_21
stdio..LBB0_22:                               //   in Loop: Header=BB0_21 Depth=1
	$jeq , r0, 0, stdio..LBB0_52
stdio..LBB0_23:                               //   in Loop: Header=BB0_21 Depth=1
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$move , r15, 1
	$add , r14, r14, 1
stdio..LBB0_21:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_30 Depth 2
                                        //     Child Loop BB0_41 Depth 2
                                        //     Child Loop BB0_50 Depth 2
	$lbu , r0, r14, 0
	$jneq , r0, 37, stdio..LBB0_22
// %bb.24:                              //   in Loop: Header=BB0_21 Depth=1
	$lbu , r1, r14, 1
	$add , r14, r14, 1
	$jeq , r1, 37, stdio..LBB0_23
// %bb.25:                              //   in Loop: Header=BB0_21 Depth=1
	$jeq , r1, 0, stdio..LBB0_52
// %bb.26:                              //   in Loop: Header=BB0_21 Depth=1
	$and , r0, r15, 1, z, stdio..LBB0_28
// %bb.27:                              //   in Loop: Header=BB0_21 Depth=1
	$move , r0, 0
	$call , r23, stdio.__write_byte_and_flush_if_needed
stdio..LBB0_28:                               //   in Loop: Header=BB0_21 Depth=1
	$move , r0, 0
	$lbu , r1, r14, 0
	$jgts , r1, 121, stdio..LBB0_35
	$jump , stdio..LBB0_30
stdio..LBB0_36:                               //   in Loop: Header=BB0_21 Depth=1
	$and , r2, r1, 223
	$add , r2, r2,  - 65
	$and , r2, r2, 255
	$jleu , r2, 25, stdio..LBB0_37
stdio..LBB0_34:                               //   in Loop: Header=BB0_21 Depth=1
	$add , r14, r14, 1
	$lbu , r1, r14, 0
	$jles , r1, 121, stdio..LBB0_30
stdio..LBB0_35:                               //   in Loop: Header=BB0_21 Depth=1
	$jeq , r1, 122, stdio..LBB0_34
	$jump , stdio..LBB0_36
stdio..LBB0_30:                               //   Parent Loop BB0_21 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	$jeq , r1, 0, stdio..LBB0_46
// %bb.31:                              //   in Loop: Header=BB0_30 Depth=2
	$jeq , r1, 76, stdio..LBB0_33
// %bb.32:                              //   in Loop: Header=BB0_30 Depth=2
	$jneq , r1, 108, stdio..LBB0_36
stdio..LBB0_33:                               //   in Loop: Header=BB0_30 Depth=2
	$add , r14, r14, 1
	$move , r0, 1
	$lbu , r1, r14, 0
	$jgts , r1, 121, stdio..LBB0_35
	$jump , stdio..LBB0_30
stdio..LBB0_37:                               //   in Loop: Header=BB0_21 Depth=1
	$add , r1, r1,  - 69
	$jgtu , r1, 46, stdio..LBB0_46
// %bb.38:                              //   in Loop: Header=BB0_21 Depth=1
	$lsl , r1, r1, 2
	$lw , r1, r1, stdio..LJTI0_0
	$jump , r1
stdio..LBB0_45:                               //   in Loop: Header=BB0_21 Depth=1
	// inline asm
	$nop ,
	// inline asm
	$lw , r0, r22,  - 24
	$add , r0, r0,  - 8
	$and , r0, r0,  - 8
	$sw , r22,  - 24, r0
	$ld , d18, r0, 0
	$and , r0, r19, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lsr , r0, r19, 8
	$and , r0, r0, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lsr , r0, r19, 16
	$and , r0, r0, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lsr , r0, r19, 24
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$and , r0, r18, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lsr .u, d0, r18, 8
	$and , r0, r1, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lsr .u, d0, r18, 16
	$and , r0, r1, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lsr .u, d0, r18, 24
	$move , r0, r1
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$jump , stdio..LBB0_51
stdio..LBB0_46:                               //   in Loop: Header=BB0_21 Depth=1
	$and , r0, r0, 1, z, stdio..LBB0_48
// %bb.47:                              //   in Loop: Header=BB0_21 Depth=1
	$lw , r0, r22,  - 24
	$add , r0, r0,  - 8
	$and , r0, r0,  - 8
	$sw , r22,  - 24, r0
	$ld , d0, r0, 0
	$move , r15, 8, true, stdio..LBB0_49
stdio..LBB0_48:                               //   in Loop: Header=BB0_21 Depth=1
	$lw , r0, r22,  - 24
	$add , r1, r0,  - 4
	$sw , r22,  - 24, r1
	$lw .s, d0, r0,  - 4
	$move , r15, 4
stdio..LBB0_49:                               //   in Loop: Header=BB0_21 Depth=1
	$sd , r22,  - 16, d0
	$and , r0, r1, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$add , r15, r15,  - 1
	$move , r17, r16
stdio..LBB0_50:                               //   Parent Loop BB0_21 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	$lbu , r0, r17, 0
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$add , r17, r17, 1
	$add , r15, r15,  - 1, nz, stdio..LBB0_50
stdio..LBB0_51:                               //   in Loop: Header=BB0_21 Depth=1
	$move , r15, 0
	$add , r14, r14, 1, true, stdio..LBB0_21
stdio..LBB0_43:                               //   in Loop: Header=BB0_21 Depth=1
	$lw , r0, r22,  - 24
	$add , r1, r0,  - 4
	$sw , r22,  - 24, r1
	$lbu , r0, r0,  - 4
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$jump , stdio..LBB0_51
stdio..LBB0_39:                               //   in Loop: Header=BB0_21 Depth=1
	$lw , r0, r22,  - 24
	$add , r1, r0,  - 4
	$sw , r22,  - 24, r1
	$lw , r1, r0,  - 4
	$lbu , r0, r1, 0
	$jeq , r0, 0, stdio..LBB0_42
// %bb.40:                              //   in Loop: Header=BB0_21 Depth=1
	$add , r15, r1, 1
stdio..LBB0_41:                               //   Parent Loop BB0_21 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	$and , r0, r0, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lbu , r0, r15, 0
	$add , r15, r15, 1
	$jneq , r0, 0, stdio..LBB0_41
stdio..LBB0_42:                               //   in Loop: Header=BB0_21 Depth=1
	$move , r15, 0
	$move , r0, r15
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$add , r14, r14, 1, true, stdio..LBB0_21
stdio..LBB0_52:
	$and , r0, r15, 1, z, stdio..LBB0_54
// %bb.53:
	$move , r0, 0
	$call , r23, stdio.__write_byte_and_flush_if_needed
stdio..LBB0_54:
	$call , r23, stdio.__finalized_print_sequence
	$call , r23, stdio.__close_print_sequence
	$ld , d18, r22,  - 48
	$ld , d16, r22,  - 40
	$ld , d14, r22,  - 32
	$ld , d22, r22,  - 8
	$jump , r23
stdio..Lfunc_end0:
	$size,	printf, stdio..Lfunc_end0 - printf
	$section,	%rodata, printf,"a",@progbits
	$p2align,	2
stdio..LJTI0_0:
	$long,	stdio..LBB0_45
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_45
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_43
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_45
	$long,	stdio..LBB0_45
	$long,	stdio..LBB0_45
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_46
	$long,	stdio..LBB0_39
	$section,	%stack_sizes,"o",@progbits,%rodata, printf
	$long,	stdio..Lfunc_begin0
	$byte,	48
	$section,	%rodata, printf,"a",@progbits
                                        //  -  -  End function
	$section,	%text, stdio.__write_byte_and_flush_if_needed,"ax",@progbits
	$type,	stdio.__write_byte_and_flush_if_needed,@function //  -  -  Begin function stdio.__write_byte_and_flush_if_needed
stdio.__write_byte_and_flush_if_needed:       // @stdio.__write_byte_and_flush_if_needed
stdio..Lfunc_begin1:
// %bb.0:
	$sd , r22, 0, d22
	$add , r22, r22, 8
	$lw , r1, zero, stdio.__stdout_cache_write_index
	$sb , r1, stdio.__stdout_cache_buffer, r0
	$add , r0, r1, 1
	$sw , zero, stdio.__stdout_cache_write_index, r0
	$jneq , r0, 8, stdio..LBB1_2
// %bb.1:
	$call , r23, stdio.__transfer_cache_to_mram
	$move , r0, stdio.__stdout_cache_write_index
	$sw , r0, 0, 0
stdio..LBB1_2:
	$ld , d22, r22,  - 8
	$jump , r23
stdio..Lfunc_end1:
	$size,	stdio.__write_byte_and_flush_if_needed, stdio..Lfunc_end1 - stdio.__write_byte_and_flush_if_needed
	$section,	%stack_sizes,"o",@progbits,%text, stdio.__write_byte_and_flush_if_needed
	$long,	stdio..Lfunc_begin1
	$byte,	8
	$section,	%text, stdio.__write_byte_and_flush_if_needed,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, puts,"ax",@progbits
	$globl,	puts                            //  -  -  Begin function puts
	$type,	puts,@function
puts:                                   // @puts
stdio..Lfunc_begin2:
// %bb.0:
	$sd , r22, 8, d22
	$add , r22, r22, 16
	$sd , r22,  - 16, d14
	$move , r14, r0
	$call , r23, stdio.__open_print_sequence
	$move , r0, 37
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$move , r0, 115
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$move , r0, 0
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lbu , r0, r14, 0
	$jeq , r0, 0, stdio..LBB2_3
// %bb.1:
	$add , r14, r14, 1
stdio..LBB2_2:                                // =>This Inner Loop Header: Depth=1
	$and , r0, r0, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$lbu , r0, r14, 0
	$add , r14, r14, 1
	$jneq , r0, 0, stdio..LBB2_2
stdio..LBB2_3:
	$move , r0, 10
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$move , r0, 0
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$call , r23, stdio.__finalized_print_sequence
	$call , r23, stdio.__close_print_sequence
	$ld , d14, r22,  - 16
	$ld , d22, r22,  - 8
	$jump , r23
stdio..Lfunc_end2:
	$size,	puts, stdio..Lfunc_end2 - puts
	$section,	%stack_sizes,"o",@progbits,%text, puts
	$long,	stdio..Lfunc_begin2
	$byte,	16
	$section,	%text, puts,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, putchar,"ax",@progbits
	$globl,	putchar                         //  -  -  Begin function putchar
	$type,	putchar,@function
putchar:                                // @putchar
stdio..Lfunc_begin3:
// %bb.0:
	$sd , r22, 8, d22
	$add , r22, r22, 16
	$sd , r22,  - 16, d14
	$move , r14, r0
	$call , r23, stdio.__open_print_sequence
	$move , r0, 37
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$move , r0, 99
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$move , r0, 0
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$and , r0, r14, 255
	$call , r23, stdio.__write_byte_and_flush_if_needed
	$call , r23, stdio.__finalized_print_sequence
	$call , r23, stdio.__close_print_sequence
	$ld , d14, r22,  - 16
	$ld , d22, r22,  - 8
	$jump , r23
stdio..Lfunc_end3:
	$size,	putchar, stdio..Lfunc_end3 - putchar
	$section,	%stack_sizes,"o",@progbits,%text, putchar
	$long,	stdio..Lfunc_begin3
	$byte,	16
	$section,	%text, putchar,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, stdio.__open_print_sequence,"ax",@progbits
	$type,	stdio.__open_print_sequence,@function //  -  -  Begin function stdio.__open_print_sequence
stdio.__open_print_sequence:                  // @stdio.__open_print_sequence
stdio..Lfunc_begin4:
// %bb.0:
	// inline asm
stdio..Ltmp0:
	$acquire , zero, __atomic_bit___stdout_buffer_lock, nz, stdio..Ltmp0
	// inline asm
	$move , r0, stdio.__stdout_cache_write_index
	$lw , r1, zero, __stdout_buffer_state
	$sw , r0, 0, 0
	$move , r0, stdio.__stdout_nr_of_wrapping
	$sw , r0, 0, 0
	$sw , zero, stdio.__stdout_buffer_write_pointer_initial, r1
	$jump , r23
stdio..Lfunc_end4:
	$size,	stdio.__open_print_sequence, stdio..Lfunc_end4 - stdio.__open_print_sequence
	$section,	%stack_sizes,"o",@progbits,%text, stdio.__open_print_sequence
	$long,	stdio..Lfunc_begin4
	$byte,	0
	$section,	%text, stdio.__open_print_sequence,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, stdio.__transfer_cache_to_mram,"ax",@progbits
	$type,	stdio.__transfer_cache_to_mram,@function //  -  -  Begin function stdio.__transfer_cache_to_mram
stdio.__transfer_cache_to_mram:               // @stdio.__transfer_cache_to_mram
stdio..Lfunc_begin5:
// %bb.0:
	$lw , r0, zero, __stdout_buffer_state
	$lw , r1, zero, stdio.__stdout_buffer_size
	$add , r2, r0, 8
	$sw , zero, __stdout_buffer_state, r2
	$jltu , r2, r1, stdio..LBB5_2
// %bb.1:
	$lw , r1, zero, stdio.__stdout_nr_of_wrapping
	$move , r3, 0
	$move , r2, 1
	$sd , zero, __stdout_buffer_state, d2
	$add , r1, r1, 1
	$sw , zero, stdio.__stdout_nr_of_wrapping, r1
stdio..LBB5_2:
	$move , r1, stdio.__stdout_buffer
	$add , r0, r0, r1
	$move , r1, stdio.__stdout_cache_buffer
	$sdma , r1, r0, 0
	$jump , r23
stdio..Lfunc_end5:
	$size,	stdio.__transfer_cache_to_mram, stdio..Lfunc_end5 - stdio.__transfer_cache_to_mram
	$section,	%stack_sizes,"o",@progbits,%text, stdio.__transfer_cache_to_mram
	$long,	stdio..Lfunc_begin5
	$byte,	0
	$section,	%text, stdio.__transfer_cache_to_mram,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, stdio.__finalized_print_sequence,"ax",@progbits
	$type,	stdio.__finalized_print_sequence,@function //  -  -  Begin function stdio.__finalized_print_sequence
stdio.__finalized_print_sequence:             // @stdio.__finalized_print_sequence
stdio..Lfunc_begin6:
// %bb.0:
	$sd , r22, 0, d22
	$add , r22, r22, 8
	$lw , r1, zero, stdio.__stdout_cache_write_index
	$move , r0, stdio.__stdout_cache_buffer
	$add , r0, r0, r1
	$sub , r2, 8, r1
	$move , r1, 0
	$call , r23, memset
	$call , r23, stdio.__transfer_cache_to_mram
	$lw , r0, zero, stdio.__stdout_nr_of_wrapping
	$jgtu , r0, 1, stdio..LBB6_3
// %bb.1:
	$jneq , r0, 1, stdio..LBB6_4
// %bb.2:
	$lw , r0, zero, __stdout_buffer_state
	$lw , r1, zero, stdio.__stdout_buffer_write_pointer_initial
	$jleu , r0, r1, stdio..LBB6_4
stdio..LBB6_3:
	// inline asm
	$fault , 5
	// inline asm
stdio..LBB6_4:
	$ld , d22, r22,  - 8
	$jump , r23
stdio..Lfunc_end6:
	$size,	stdio.__finalized_print_sequence, stdio..Lfunc_end6 - stdio.__finalized_print_sequence
	$section,	%stack_sizes,"o",@progbits,%text, stdio.__finalized_print_sequence
	$long,	stdio..Lfunc_begin6
	$byte,	8
	$section,	%text, stdio.__finalized_print_sequence,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, stdio.__close_print_sequence,"ax",@progbits
	$type,	stdio.__close_print_sequence,@function //  -  -  Begin function stdio.__close_print_sequence
stdio.__close_print_sequence:                 // @stdio.__close_print_sequence
stdio..Lfunc_begin7:
// %bb.0:
	// inline asm
stdio..Ltmp1:
	$release , zero, __atomic_bit___stdout_buffer_lock, nz, stdio..Ltmp1 + 1
	// inline asm
	$jump , r23
stdio..Lfunc_end7:
	$size,	stdio.__close_print_sequence, stdio..Lfunc_end7 - stdio.__close_print_sequence
	$section,	%stack_sizes,"o",@progbits,%text, stdio.__close_print_sequence
	$long,	stdio..Lfunc_begin7
	$byte,	0
	$section,	%text, stdio.__close_print_sequence,"ax",@progbits
                                        //  -  -  End function
	$type,	stdio.__stdout_buffer_size,@object    // @stdio.__stdout_buffer_size
	$section,	%data, stdio.__stdout_buffer_size,"aw",@progbits
	$weak,	stdio.__stdout_buffer_size
	$p2align,	2
stdio.__stdout_buffer_size:
	$long,	1048576                         // 0x100000
	$size,	stdio.__stdout_buffer_size, 4

	$type,	stdio.__stdout_buffer,@object         // @stdio.__stdout_buffer
	$section,	%mram, noinit,"aw",@progbits
	$weak,	stdio.__stdout_buffer
	$p2align,	3
stdio.__stdout_buffer:
	$zero,	1048576
	$size,	stdio.__stdout_buffer, 1048576

	$type,	__stdout_buffer_state,@object   // @__stdout_buffer_state
	$section,	%data, immediate_memory.__stdout_buffer_state,"aw",@progbits
	$globl,	__stdout_buffer_state
	$p2align,	3
__stdout_buffer_state:
	$zero,	8
	$size,	__stdout_buffer_state, 8

	$type,	__atomic_bit___stdout_buffer_lock,@object // @__atomic_bit___stdout_buffer_lock
	$section,	%atomic,"aw",@progbits
	$globl,	__atomic_bit___stdout_buffer_lock
__atomic_bit___stdout_buffer_lock:
	$byte,	0                               // 0x0
	$size,	__atomic_bit___stdout_buffer_lock, 1

	$type,	stdio.__stdout_cache_write_index,@object // @stdio.__stdout_cache_write_index
	$section,	%bss, stdio.__stdout_cache_write_index,"aw",@nobits
	$p2align,	2
stdio.__stdout_cache_write_index:
	$long,	0                               // 0x0
	$size,	stdio.__stdout_cache_write_index, 4

	$type,	stdio.__stdout_nr_of_wrapping,@object // @stdio.__stdout_nr_of_wrapping
	$section,	%bss, stdio.__stdout_nr_of_wrapping,"aw",@nobits
	$p2align,	2
stdio.__stdout_nr_of_wrapping:
	$long,	0                               // 0x0
	$size,	stdio.__stdout_nr_of_wrapping, 4

	$type,	stdio.__stdout_buffer_write_pointer_initial,@object // @stdio.__stdout_buffer_write_pointer_initial
	$section,	%bss, stdio.__stdout_buffer_write_pointer_initial,"aw",@nobits
	$p2align,	2
stdio.__stdout_buffer_write_pointer_initial:
	$long,	0                               // 0x0
	$size,	stdio.__stdout_buffer_write_pointer_initial, 4

	$type,	stdio.__stdout_cache_buffer,@object   // @stdio.__stdout_cache_buffer
	$section,	%bss, stdio.__stdout_cache_buffer,"aw",@nobits
	$p2align,	3
stdio.__stdout_cache_buffer:
	$zero,	8
	$size,	stdio.__stdout_cache_buffer, 8

	$addrsig,
	$addrsig_sym, stdio.__stdout_buffer
	$addrsig_sym, __stdout_buffer_state
	$addrsig_sym, __atomic_bit___stdout_buffer_lock
	$addrsig_sym, stdio.__stdout_cache_buffer
	$text,
	$file,	"waitqueue.c"
	$type,	__sys_wq_table,@object          // @__sys_wq_table
	$section,	%data, __sys_wq_table,"aw",@progbits
	$globl,	__sys_wq_table
__sys_wq_table:
	$zero,	24,255
	$size,	__sys_wq_table, 24

	$addrsig,
	$addrsig_sym, __sys_wq_table
