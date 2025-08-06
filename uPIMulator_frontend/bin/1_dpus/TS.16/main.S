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
	$file,	"mul32.c"
	$section,	%text, __mulsi3,"ax",@progbits
	$globl,	__mulsi3                        //  -  -  Begin function __mulsi3
	$type,	__mulsi3,@function
__mulsi3:                               // @__mulsi3
mul32..Lfunc_begin0:
// %bb.0:
	// inline asm
	$jgtu , r1, r0, mul32.__mulsi3_swap
	$move , r2, r0
	$move , r0, r1, true, mul32.__mulsi3_start
mul32.__mulsi3_swap:
	$move , r2, r1
	$move , r0, r0
mul32.__mulsi3_start:
	$move , r1, zero
	$mul_step , d0, r2, d0, 0, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 1, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 2, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 3, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 4, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 5, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 6, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 7, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 8, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 9, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 10, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 11, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 12, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 13, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 14, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 15, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 16, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 17, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 18, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 19, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 20, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 21, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 22, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 23, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 24, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 25, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 26, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 27, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 28, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 29, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 30, z, mul32.__mulsi3_exit
	$mul_step , d0, r2, d0, 31, z, mul32.__mulsi3_exit
mul32.__mulsi3_exit:
	$move , r0, r1

	// inline asm
	$jump , r23
mul32..Lfunc_end0:
	$size,	__mulsi3, mul32..Lfunc_end0 - __mulsi3
	$section,	%stack_sizes,"o",@progbits,%text, __mulsi3
	$long,	mul32..Lfunc_begin0
	$byte,	0
	$section,	%text, __mulsi3,"ax",@progbits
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
	$file,	1 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/TS" "dpu/task.c"
	$file,	2 "/usr/bin/../share/upmem/include/stdlib" "stdint.h"
	$file,	3 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/TS" "support/common.h"
	$section,	%text, dot_product,"ax",@progbits
	$globl,	dot_product                     //  -  -  Begin function dot_product
	$type,	dot_product,@function
dot_product:                            // @dot_product
.Lfunc_begin0:
	$loc,	1 22 0                          // dpu/task.c:22:0
	$cfi_sections, %debug_frame
	$cfi_startproc,
// %bb.0:
	//DEBUG_VALUE: dot_product:vectorA < -  $r0
	//DEBUG_VALUE: dot_product:vectorA_aux < -  $r1
	//DEBUG_VALUE: dot_product:vectorB < -  $r2
	//DEBUG_VALUE: dot_product:result < -  $r3
	$cfi_def_cfa_offset,  - 48
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 40, d22
	$add , r22, r22, 48
	$cfi_offset, 15,  - 24
	$cfi_offset, 14,  - 20
	$sd , r22,  - 24, d14
	$cfi_offset, 17,  - 32
	$cfi_offset, 16,  - 28
	$sd , r22,  - 32, d16
	$cfi_offset, 19,  - 40
	$cfi_offset, 18,  - 36
	$sd , r22,  - 40, d18
	$cfi_offset, 21,  - 48
	$cfi_offset, 20,  - 44
	$sd , r22,  - 48, d20
	$move , r14, r3
	$move , r15, r2
	$move , r16, r0
	$move , r19, 0
.Ltmp0:
	//DEBUG_VALUE: i < -  0
	//DEBUG_VALUE: dot_product:result < -  $r14
	//DEBUG_VALUE: dot_product:vectorB < -  $r15
	//DEBUG_VALUE: dot_product:vectorA_aux < -  $r1
	//DEBUG_VALUE: dot_product:vectorA < -  $r16
	$loc,	1 24 2 prologue_end             // dpu/task.c:24:2
	$add , r18, r1,  - 256
	$sw , r22,  - 16, r19
	$jump , .LBB0_1
.Ltmp1:
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
	//DEBUG_VALUE: i < -  $r19
	//DEBUG_VALUE: dot_product:vectorB < -  $r15
	//DEBUG_VALUE: dot_product:result < -  $r14
	$add , r18, r18, 4
	$add , r16, r16, 4
.Ltmp2:
	$loc,	1 24 56 is_stmt 0               // dpu/task.c:24:56
	$add , r19, r19, 1
.Ltmp3:
	//DEBUG_VALUE: i < -  $r19
	$loc,	1 24 2                          // dpu/task.c:24:2
	$jeq , r19, 64, .LBB0_6
.Ltmp4:
.LBB0_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_2 Depth 2
	//DEBUG_VALUE: dot_product:vectorB < -  $r15
	//DEBUG_VALUE: dot_product:result < -  $r14
	//DEBUG_VALUE: i < -  $r19
	$loc,	1 0 2                           // dpu/task.c:0:2
	$move , r20, r16
	$move , r21, r18
	$lw , r17, r22,  - 16
	//DEBUG_VALUE: j < -  0
	$jump , .LBB0_2
.Ltmp5:
.LBB0_4:                                //   in Loop: Header=BB0_2 Depth=2
	//DEBUG_VALUE: i < -  $r19
	//DEBUG_VALUE: j < -  $r17
	//DEBUG_VALUE: dot_product:vectorB < -  $r15
	//DEBUG_VALUE: dot_product:result < -  $r14
	$lw , r1, r0, 0
	$lsl_add , r0, r15, r19, 2
	$lw , r0, r0, 0
	$call , r23, __mulsi3
.Ltmp6:
	$lsl_add , r1, r14, r17, 2
	$lw , r2, r1, 0
	$add , r0, r2, r0
	$sw , r1, 0, r0
.Ltmp7:
	$loc,	1 26 26 is_stmt 1               // dpu/task.c:26:26
	$add , r21, r21, 4
	$add , r20, r20, 4
	$loc,	1 26 37 is_stmt 0               // dpu/task.c:26:37
	$add , r17, r17, 1
.Ltmp8:
	//DEBUG_VALUE: j < -  $r17
	$loc,	1 26 3                          // dpu/task.c:26:3
	$jeq , r17, 64, .LBB0_5
.Ltmp9:
.LBB0_2:                                //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	//DEBUG_VALUE: i < -  $r19
	//DEBUG_VALUE: dot_product:vectorB < -  $r15
	//DEBUG_VALUE: dot_product:result < -  $r14
	//DEBUG_VALUE: j < -  $r17
	$loc,	1 28 8 is_stmt 1                // dpu/task.c:28:8
	$move , r0, r21
.Ltmp10:
	$loc,	1 28 16 is_stmt 0               // dpu/task.c:28:16
	$add , r1, r19, r17
	$jgtu , r1, 63, .LBB0_4
.Ltmp11:
// %bb.3:                               //   in Loop: Header=BB0_2 Depth=2
	//DEBUG_VALUE: i < -  $r19
	//DEBUG_VALUE: j < -  $r17
	//DEBUG_VALUE: dot_product:vectorB < -  $r15
	//DEBUG_VALUE: dot_product:result < -  $r14
	$loc,	1 28 8                          // dpu/task.c:28:8
	$move , r0, r20, true, .LBB0_4
.Ltmp12:
.LBB0_6:
	//DEBUG_VALUE: dot_product:vectorB < -  $r15
	//DEBUG_VALUE: dot_product:result < -  $r14
	$loc,	1 38 1 is_stmt 1                // dpu/task.c:38:1
	$ld , d20, r22,  - 48
	$ld , d18, r22,  - 40
	$ld , d16, r22,  - 32
	$ld , d14, r22,  - 24
.Ltmp13:
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp14:
.Lfunc_end0:
	$size,	dot_product, .Lfunc_end0 - dot_product
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, dot_product
	$long,	.Lfunc_begin0
	$byte,	48
	$section,	%text, dot_product,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main_kernel1,"ax",@progbits
	$globl,	main_kernel1                    //  -  -  Begin function main_kernel1
	$type,	main_kernel1,@function
main_kernel1:                           // @main_kernel1
.Lfunc_begin1:
	$loc,	1 54 0                          // dpu/task.c:54:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 112
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 104, d22
	$add , r22, r22, 112
	$cfi_offset, 15,  - 88
	$cfi_offset, 14,  - 84
.Ltmp15:
	$sd , r22,  - 88, d14
	$cfi_offset, 17,  - 96
	$cfi_offset, 16,  - 92
	$sd , r22,  - 96, d16
	$cfi_offset, 19,  - 104
	$cfi_offset, 18,  - 100
	$sd , r22,  - 104, d18
	$cfi_offset, 21,  - 112
	$cfi_offset, 20,  - 108
	$sd , r22,  - 112, d20
.Ltmp16:
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$file,	4 "/usr/bin/../share/upmem/include/syslib" "defs.h"
	$loc,	4 35 12 prologue_end            // /usr/bin/../share/upmem/include/syslib/defs.h:35:12
	$move , r14, id, nz, .LBB1_2
.Ltmp17:
// %bb.1:
	$loc,	1 62 3                          // dpu/task.c:62:3
	$call , r23, mem_reset
.Ltmp18:
.LBB1_2:
	$loc,	1 66 2                          // dpu/task.c:66:2
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp19:
	$loc,	1 0 2 is_stmt 0                 // dpu/task.c:0:2
	$move , r1, 3
	$loc,	1 67 2 is_stmt 1                // dpu/task.c:67:2
	$move , r0, r14
	$call , r23, print_debug
.Ltmp20:
	$loc,	1 70 46                         // dpu/task.c:70:46
	$move , r0, DPU_INPUT_ARGUMENTS
	$lw , r21, r0, 4
.Ltmp21:
	//DEBUG_VALUE: main_kernel1:query_length < -  $r21
	$loc,	1 73 47                         // dpu/task.c:73:47
	$lw , r17, r0, 16
.Ltmp22:
	//DEBUG_VALUE: main_kernel1:slice_per_dpu < -  $r17
	$loc,	1 71 41                         // dpu/task.c:71:41
	$lw , r20, r0, 8
.Ltmp23:
	//DEBUG_VALUE: main_kernel1:query_mean < -  $r20
	$loc,	1 72 40                         // dpu/task.c:72:40
	$lw , r0, r0, 12
.Ltmp24:
	//DEBUG_VALUE: main_kernel1:query_std < -  $r0
	$sw , r22,  - 24, r0
.Ltmp25:
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	$loc,	1 76 53                         // dpu/task.c:76:53
	$lsr , r0, r17, 4
	$sw , r22,  - 28, r14
	$loc,	1 76 36 is_stmt 0               // dpu/task.c:76:36
	$move , r1, r14
	$call , r23, __mulsi3
.Ltmp26:
	$move , r18, r0
.Ltmp27:
	//DEBUG_VALUE: main_kernel1:myStartElem < -  $r18
	$loc,	1 77 35 is_stmt 1               // dpu/task.c:77:35
	$lsr_add , r0, r18, r17, 4
	$loc,	1 77 69 is_stmt 0               // dpu/task.c:77:69
	$add , r0, r0,  - 1
.Ltmp28:
	//DEBUG_VALUE: main_kernel1:myEndElem < -  $r0
	$loc,	1 80 32 is_stmt 1               // dpu/task.c:80:32
	$sub , r19, r17, r21
.Ltmp29:
	$loc,	1 80 6 is_stmt 0                // dpu/task.c:80:6
	$jgtu , r0, r19, .LBB1_4
.Ltmp30:
// %bb.3:
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_length < -  $r21
	//DEBUG_VALUE: main_kernel1:query_mean < -  $r20
	//DEBUG_VALUE: main_kernel1:myStartElem < -  $r18
	//DEBUG_VALUE: main_kernel1:slice_per_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:myEndElem < -  $r0
	$move , r19, r0
.Ltmp31:
.LBB1_4:
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_length < -  $r21
	//DEBUG_VALUE: main_kernel1:query_mean < -  $r20
	//DEBUG_VALUE: main_kernel1:myStartElem < -  $r18
	//DEBUG_VALUE: main_kernel1:slice_per_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:myEndElem < -  $r0
	//DEBUG_VALUE: main_kernel1:myEndElem < -  $r19
	//DEBUG_VALUE: main_kernel1:mem_offset < -  undef
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query < -  undef
	//DEBUG_VALUE: main_kernel1:starting_offset_ts < -  undef
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TS < -  undef
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  undef
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  undef
	$loc,	1 0 6                           // dpu/task.c:0:6
	$move , r16, 256
	$loc,	1 104 29 is_stmt 1              // dpu/task.c:104:29
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp32:
	$sw , r22,  - 56, r0
.Ltmp33:
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	$loc,	1 105 33                        // dpu/task.c:105:33
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp34:
	$sw , r22,  - 52, r0
.Ltmp35:
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	$loc,	1 106 32                        // dpu/task.c:106:32
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp36:
	$sw , r22,  - 20, r0
.Ltmp37:
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 107 33                        // dpu/task.c:107:33
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp38:
	$move , r14, r0
.Ltmp39:
	//DEBUG_VALUE: main_kernel1:cache_TSMean < -  $r14
	$loc,	1 108 34                        // dpu/task.c:108:34
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp40:
	$move , r15, r0
.Ltmp41:
	//DEBUG_VALUE: main_kernel1:cache_TSSigma < -  $r15
	$loc,	1 109 35                        // dpu/task.c:109:35
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp42:
	//DEBUG_VALUE: main_kernel1:min_index < -  0
	//DEBUG_VALUE: main_kernel1:min_distance < -  2147483647
	//DEBUG_VALUE: main_kernel1:result < -  undef
	//DEBUG_VALUE: main_kernel1:cache_dotprods < -  $r0
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  undef
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  undef
	//DEBUG_VALUE: i < -  $r18
	$loc,	1 119 2                         // dpu/task.c:119:2
	$jgeu , r18, r19, .LBB1_5
.Ltmp43:
// %bb.6:
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_length < -  $r21
	//DEBUG_VALUE: main_kernel1:query_mean < -  $r20
	//DEBUG_VALUE: main_kernel1:myEndElem < -  $r19
	//DEBUG_VALUE: i < -  $r18
	//DEBUG_VALUE: main_kernel1:myStartElem < -  $r18
	//DEBUG_VALUE: main_kernel1:slice_per_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:cache_TSSigma < -  $r15
	//DEBUG_VALUE: main_kernel1:cache_TSMean < -  $r14
	//DEBUG_VALUE: main_kernel1:cache_dotprods < -  $r0
	//DEBUG_VALUE: main_kernel1:min_distance < -  2147483647
	//DEBUG_VALUE: main_kernel1:min_index < -  0
	$sw , r22,  - 80, r0
	$sw , r22,  - 68, r15
	$sw , r22,  - 72, r14
	$lw , r0, r22,  - 20
.Ltmp44:
	$loc,	1 0 2 is_stmt 0                 // dpu/task.c:0:2
	$lw , r0, r22,  - 52
	$lw , r0, r22,  - 56
	$sw , r22,  - 12, r19
	$lw , r0, r22,  - 24
	$lsl , r16, r21, 2
	$move , r0, __sys_used_mram_end
.Ltmp45:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query < -  $r0
	$lsl_add , r0, r0, r21, 2
.Ltmp46:
	$move , r1, r18
	$lsl , r18, r1, 2
.Ltmp47:
	$sw , r22,  - 44, r1
	$lsl_add , r0, r0, r1, 2
.Ltmp48:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TS < -  $r0
	//DEBUG_VALUE: main_kernel1:starting_offset_ts < -  $r0
	$add , r1, r17, r21
	$lsl , r2, r1, 2
	$lsl_add , r0, r0, r1, 2
.Ltmp49:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  $r0
	$sw , r22,  - 40, r0
.Ltmp50:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	$loc,	1 100 13 is_stmt 1              // dpu/task.c:100:13
	$add , r0, r0, r2
.Ltmp51:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  $r0
	//DEBUG_VALUE: main_kernel1:mem_offset < -  $r0
	$sw , r22,  - 48, r0
.Ltmp52:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 13 is_stmt 0                // dpu/task.c:0:13
	$lsr , r0, r21, 6
	$sw , r22,  - 32, r0
	$move , r0, r20
	$move , r1, r21
	$call , r23, __mulsi3
.Ltmp53:
	$sw , r22,  - 64, r0
.Ltmp54:
	$loc,	1 119 2 is_stmt 1               // dpu/task.c:119:2
	$add , r20, r18, r16
.Ltmp55:
	$loc,	1 0 2 is_stmt 0                 // dpu/task.c:0:2
	$move , r4, 2147483647
	$move , r3, 0
	$lw , r14, r22,  - 28
.Ltmp56:
	$sw , r22,  - 16, r21
	$jump , .LBB1_7
.Ltmp57:
.LBB1_14:                               //   in Loop: Header=BB1_7 Depth=1
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_index < -  $r1
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r0
	$loc,	1 150 35 is_stmt 1              // dpu/task.c:150:35
	$lw , r2, r22,  - 48
	$add , r2, r2, 256
.Ltmp58:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  $r2
	$sw , r22,  - 48, r2
.Ltmp59:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	$loc,	1 119 50                        // dpu/task.c:119:50
	$add , r18, r18, 64
.Ltmp60:
	//DEBUG_VALUE: i < -  $r18
	//DEBUG_VALUE: main_kernel1:min_index < -  $r1
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r0
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	$loc,	1 119 2 is_stmt 0               // dpu/task.c:119:2
	$add , r20, r20, 256
	$move , r3, r1
	$move , r4, r0
	$sw , r22,  - 44, r18
.Ltmp61:
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	$lw , r2, r22,  - 12
	$lw , r14, r22,  - 28
	$jgeu , r18, r2, .LBB1_15
.Ltmp62:
.LBB1_7:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_9 Depth 2
                                        //     Child Loop BB1_11 Depth 2
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r4
	//DEBUG_VALUE: main_kernel1:min_index < -  $r3
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	$sw , r22,  - 36, r4
.Ltmp63:
	//DEBUG_VALUE: main_kernel1:min_distance < -  [DW_OP_constu 36, DW_OP_minus] [$r22 + 0]
	$sw , r22,  - 60, r20
	$sw , r22,  - 76, r3
.Ltmp64:
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 2                           // dpu/task.c:0:2
	$move , r15, 0
	$move , r2, 256
.Ltmp65:
	//DEBUG_VALUE: d < -  0
	$lw , r17, r22,  - 80
.Ltmp66:
	$loc,	1 122 22 is_stmt 1              // dpu/task.c:122:22
	$move , r0, r17
	$move , r1, r15
	$call , r23, __memset_wram_4align
.Ltmp67:
	//DEBUG_VALUE: d < -  [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TS < -  undef
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query < -  undef
	$loc,	1 0 22 is_stmt 0                // dpu/task.c:0:22
	$move , r18, r14
	$lw , r21, r22,  - 56
	$lw , r14, r22,  - 52
	$lw , r19, r22,  - 20
.Ltmp68:
	$loc,	1 127 3 is_stmt 1               // dpu/task.c:127:3
	$lw , r0, r22,  - 32
.Ltmp69:
	//DEBUG_VALUE: j < -  0
	$jeq , r0, 0, .LBB1_10
.Ltmp70:
// %bb.8:                               //   in Loop: Header=BB1_7 Depth=1
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  [DW_OP_constu 36, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: j < -  0
	$loc,	1 0 3 is_stmt 0                 // dpu/task.c:0:3
	$move , r20, __sys_used_mram_end
.Ltmp71:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TS < -  undef
	$lw , r16, r22,  - 32
.Ltmp72:
.LBB1_9:                                //   Parent Loop BB1_7 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  [DW_OP_constu 36, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query < -  $r20
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TS < -  undef
	//DEBUG_VALUE: j < -  undef
	$loc,	1 129 4 is_stmt 1               // dpu/task.c:129:4
	$lw , r0, r22,  - 60
	$add , r14, r0, r20
	$move , r17, 5
	$move , r0, r18
	$move , r1, r17
	$call , r23, print_debug
.Ltmp73:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  256
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r14
	$file,	5 "/usr/bin/../share/upmem/include/syslib" "mram.h"
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r21, r14, 31
	$move , r21, 6
.Ltmp74:
	$loc,	1 131 4                         // dpu/task.c:131:4
	$move , r0, r18
	$move , r1, r21
	$call , r23, print_debug
.Ltmp75:
	$loc,	1 132 4                         // dpu/task.c:132:4
	$move , r0, r18
	$move , r1, r17
	$call , r23, print_debug
.Ltmp76:
	$loc,	1 133 66                        // dpu/task.c:133:66
	$add , r0, r14, 256
	$lw , r14, r22,  - 52
.Ltmp77:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  256
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r0
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r14, r0, 31
.Ltmp78:
	$loc,	1 134 4                         // dpu/task.c:134:4
	$move , r0, r18
.Ltmp79:
	$move , r1, r21
	$call , r23, print_debug
.Ltmp80:
	$loc,	1 135 4                         // dpu/task.c:135:4
	$move , r0, r18
	$move , r1, r17
	$lw , r17, r22,  - 80
	$call , r23, print_debug
.Ltmp81:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  256
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r20
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r19, r20, 31
.Ltmp82:
	$loc,	1 137 4                         // dpu/task.c:137:4
	$move , r0, r18
	$move , r1, r21
	$lw , r21, r22,  - 56
	$call , r23, print_debug
.Ltmp83:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TS < -  [DW_OP_plus_uconst 256, DW_OP_stack_value] undef
	$loc,	1 140 34                        // dpu/task.c:140:34
	$add , r20, r20, 256
.Ltmp84:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_query < -  $r20
	$loc,	1 141 4                         // dpu/task.c:141:4
	$move , r0, r21
	$move , r1, r14
	$move , r2, r19
	$move , r3, r17
	$call , r23, dot_product
.Ltmp85:
	//DEBUG_VALUE: j < -  [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	$loc,	1 127 26                        // dpu/task.c:127:26
	$add , r16, r16,  - 1, nz, .LBB1_9
.Ltmp86:
.LBB1_10:                               //   in Loop: Header=BB1_7 Depth=1
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  [DW_OP_constu 36, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 26 is_stmt 0                // dpu/task.c:0:26
	$lw , r20, r22,  - 60
	$move , r17, 5
	$loc,	1 143 3 is_stmt 1               // dpu/task.c:143:3
	$move , r0, r18
	$move , r1, r17
	$call , r23, print_debug
.Ltmp87:
	$loc,	1 0 3 is_stmt 0                 // dpu/task.c:0:3
	$lw , r14, r22,  - 72
	$lw , r16, r22,  - 40
.Ltmp88:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  256
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r16
	$loc,	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r14, r16, 31
	$move , r19, 6
.Ltmp89:
	$loc,	1 145 3                         // dpu/task.c:145:3
	$move , r0, r18
	$move , r1, r19
	$call , r23, print_debug
.Ltmp90:
	$loc,	1 146 3                         // dpu/task.c:146:3
	$move , r0, r18
	$move , r1, r17
	$call , r23, print_debug
.Ltmp91:
	$loc,	1 0 3 is_stmt 0                 // dpu/task.c:0:3
	$lw , r17, r22,  - 68
.Ltmp92:
	$loc,	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$lw , r0, r22,  - 48
.Ltmp93:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  256
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r0
	$ldma , r17, r0, 31
.Ltmp94:
	//DEBUG_VALUE: mram_read:from < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	$loc,	1 148 3                         // dpu/task.c:148:3
	$move , r0, r18
	$move , r1, r19
	$call , r23, print_debug
.Ltmp95:
	$loc,	1 149 34                        // dpu/task.c:149:34
	$add , r16, r16, 256
.Ltmp96:
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  [DW_OP_constu 36, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  $r16
	$sw , r22,  - 40, r16
.Ltmp97:
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 34 is_stmt 0                // dpu/task.c:0:34
	$lw , r21, r22,  - 16
	$lw , r16, r22,  - 24
	$lw , r18, r22,  - 44
	$lw , r19, r22,  - 36
	//DEBUG_VALUE: k < -  0
.Ltmp98:
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r19
	$jump , .LBB1_11
.Ltmp99:
.LBB1_13:                               //   in Loop: Header=BB1_11 Depth=2
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r19
	//DEBUG_VALUE: k < -  $r15
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r0
	//DEBUG_VALUE: main_kernel1:min_index < -  $r1
	$sw , r22,  - 76, r1
	$move , r19, r0
.Ltmp100:
	$loc,	1 152 59 is_stmt 1              // dpu/task.c:152:59
	$add , r15, r15, 1
.Ltmp101:
	//DEBUG_VALUE: k < -  $r15
	$loc,	1 0 59 is_stmt 0                // dpu/task.c:0:59
	$lw , r14, r22,  - 72
	$lw , r17, r22,  - 68
.Ltmp102:
	$loc,	1 152 3                         // dpu/task.c:152:3
	$jeq , r15, 64, .LBB1_14
.Ltmp103:
.LBB1_11:                               //   Parent Loop BB1_7 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r19
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: k < -  $r15
	$loc,	1 154 43 is_stmt 1              // dpu/task.c:154:43
	$lw , r0, r22,  - 80
	$lsl_add , r0, r0, r15, 2
	$loc,	1 154 85 is_stmt 0              // dpu/task.c:154:85
	$lsl_add , r1, r14, r15, 2
	$lw , r1, r1, 0
	$loc,	1 154 43                        // dpu/task.c:154:43
	$lw , r14, r0, 0
	$loc,	1 154 101                       // dpu/task.c:154:101
	$lw , r0, r22,  - 64
	$call , r23, __mulsi3
.Ltmp104:
	$loc,	1 154 118                       // dpu/task.c:154:118
	$lsl_add , r1, r17, r15, 2
	$lw , r1, r1, 0
	$loc,	1 154 61                        // dpu/task.c:154:61
	$sub , r17, r14, r0
	$loc,	1 154 135                       // dpu/task.c:154:135
	$move , r0, r1
	$move , r1, r16
	$call , r23, __mulsi3
.Ltmp105:
	$move , r1, r0
	$loc,	1 154 115                       // dpu/task.c:154:115
	$move , r0, r17
	$call , r23, __div32
.Ltmp106:
	$loc,	1 154 40                        // dpu/task.c:154:40
	$sub , r0, r21, r0
	$loc,	1 154 17                        // dpu/task.c:154:17
	$lsl , r0, r0, 1
.Ltmp107:
	//DEBUG_VALUE: main_kernel1:distance < -  $r0
	$loc,	1 156 8 is_stmt 1               // dpu/task.c:156:8
	$add , r1, r18, r15
	$jlts , r0, r19, .LBB1_13
.Ltmp108:
// %bb.12:                              //   in Loop: Header=BB1_11 Depth=2
	//DEBUG_VALUE: main_kernel1:min_index < -  [DW_OP_constu 76, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: i < -  [DW_OP_constu 44, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:mem_offset < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSSigma < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:current_mram_block_addr_TSMean < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:min_distance < -  $r19
	//DEBUG_VALUE: k < -  $r15
	//DEBUG_VALUE: main_kernel1:distance < -  $r0
	$move , r0, r19
.Ltmp109:
	$lw , r1, r22,  - 76
	$jump , .LBB1_13
.Ltmp110:
.LBB1_5:
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_length < -  $r21
	//DEBUG_VALUE: main_kernel1:query_mean < -  $r20
	//DEBUG_VALUE: main_kernel1:myEndElem < -  $r19
	//DEBUG_VALUE: i < -  $r18
	//DEBUG_VALUE: main_kernel1:myStartElem < -  $r18
	//DEBUG_VALUE: main_kernel1:slice_per_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:cache_TSSigma < -  $r15
	//DEBUG_VALUE: main_kernel1:cache_TSMean < -  $r14
	//DEBUG_VALUE: main_kernel1:cache_dotprods < -  $r0
	//DEBUG_VALUE: main_kernel1:min_distance < -  2147483647
	//DEBUG_VALUE: main_kernel1:min_index < -  0
	$loc,	1 0 8 is_stmt 0                 // dpu/task.c:0:8
	$move , r1, 0
	$move , r0, 2147483647
.Ltmp111:
	$lw , r14, r22,  - 28
.Ltmp112:
.LBB1_15:
	//DEBUG_VALUE: main_kernel1:cache_query < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS_aux < -  [DW_OP_constu 52, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:cache_TS < -  [DW_OP_constu 56, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:query_std < -  [DW_OP_constu 24, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:result < -  undef
	$loc,	1 165 10 is_stmt 1              // dpu/task.c:165:10
	$move , r2, DPU_RESULTS
	$lsl_add , r2, r2, r14, 4
	$lsl , r3, r14, 4
	$loc,	1 165 19 is_stmt 0              // dpu/task.c:165:19
	$sw , r3, DPU_RESULTS, r0
	$loc,	1 166 19 is_stmt 1              // dpu/task.c:166:19
	$sw , r2, 4, r1
	$move , r1, 1
	$loc,	1 167 2                         // dpu/task.c:167:2
	$move , r0, r14
	$call , r23, print_debug
.Ltmp113:
	$loc,	1 168 2                         // dpu/task.c:168:2
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp114:
	$loc,	1 0 2 is_stmt 0                 // dpu/task.c:0:2
	$move , r1, 2
	$loc,	1 169 2 is_stmt 1               // dpu/task.c:169:2
	$move , r0, r14
	$call , r23, print_debug
.Ltmp115:
	$loc,	1 0 2 is_stmt 0                 // dpu/task.c:0:2
	$move , r1, 4
	$loc,	1 170 2 is_stmt 1               // dpu/task.c:170:2
	$move , r0, r14
	$call , r23, print_debug
.Ltmp116:
	$loc,	1 0 2 is_stmt 0                 // dpu/task.c:0:2
	$move , r0, 0
	$loc,	1 172 2 is_stmt 1               // dpu/task.c:172:2
	$ld , d20, r22,  - 112
	$ld , d18, r22,  - 104
	$ld , d16, r22,  - 96
	$ld , d14, r22,  - 88
	$ld , d22, r22,  - 8
.Ltmp117:
	$jump , r23
.Ltmp118:
.Lfunc_end1:
	$size,	main_kernel1, .Lfunc_end1 - main_kernel1
	$cfi_endproc,
	$file,	6 "/usr/bin/../share/upmem/include/syslib" "sysdef.h"
	$section,	%stack_sizes,"o",@progbits,%text, main_kernel1
	$long,	.Lfunc_begin1
	$byte,	112
	$section,	%text, main_kernel1,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main,"ax",@progbits
	$globl,	main                            //  -  -  Begin function main
	$type,	main,@function
main:                                   // @main
.Lfunc_begin2:
	$loc,	1 47 0                          // dpu/task.c:47:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 8
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 0, d22
	$add , r22, r22, 8
.Ltmp119:
	$loc,	1 49 37 prologue_end            // dpu/task.c:49:37
	$move , r0, DPU_INPUT_ARGUMENTS
	$lw , r0, r0, 24
	$loc,	1 49 9 is_stmt 0                // dpu/task.c:49:9
	$lsl , r0, r0, 2
	$lw , r0, r0, kernels
	$call , r23, r0
.Ltmp120:
	$loc,	1 49 2                          // dpu/task.c:49:2
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp121:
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
	$zero,	28
	$size,	DPU_INPUT_ARGUMENTS, 28

	$type,	DPU_RESULTS,@object             // @DPU_RESULTS
	$globl,	DPU_RESULTS
	$p2align,	3
DPU_RESULTS:
	$zero,	256
	$size,	DPU_RESULTS, 256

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
	$long,	.Ltmp0 - .Lfunc_begin0
	$long,	.Ltmp1 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
	$long,	0
	$long,	0
.Ldebug_loc1:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp1 - .Lfunc_begin0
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
	$long,	.Ltmp0 - .Lfunc_begin0
	$long,	.Ltmp13 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	0
	$long,	0
.Ldebug_loc3:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp0 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	83                              // DW_OP_reg3
	$long,	.Ltmp0 - .Lfunc_begin0
	$long,	.Ltmp13 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc4:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Ltmp0 - .Lfunc_begin0
	$long,	.Ltmp1 - .Lfunc_begin0
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp1 - .Lfunc_begin0
	$long,	.Ltmp12 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	0
	$long,	0
.Ldebug_loc5:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp16 - .Lfunc_begin1
	$long,	.Ltmp17 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc6:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp21 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	101                             // DW_OP_reg21
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	101                             // DW_OP_reg21
	$long,	0
	$long,	0
.Ldebug_loc7:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp22 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc8:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp23 - .Lfunc_begin1
	$long,	.Ltmp55 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	100                             // DW_OP_reg20
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	100                             // DW_OP_reg20
	$long,	0
	$long,	0
.Ldebug_loc9:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp24 - .Lfunc_begin1
	$long,	.Ltmp25 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp25 - .Lfunc_begin1
	$long,	.Ltmp117 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	104                             //  - 24
	$long,	0
	$long,	0
.Ldebug_loc10:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp27 - .Lfunc_begin1
	$long,	.Ltmp47 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	98                              // DW_OP_reg18
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	98                              // DW_OP_reg18
	$long,	0
	$long,	0
.Ldebug_loc11:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp28 - .Lfunc_begin1
	$long,	.Ltmp31 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp31 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	0
	$long,	0
.Ldebug_loc12:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp51 - .Lfunc_begin1
	$long,	.Ltmp52 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp52 - .Lfunc_begin1
	$long,	.Ltmp110 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	80                              //  - 48
	$long,	0
	$long,	0
.Ldebug_loc13:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp45 - .Lfunc_begin1
	$long,	.Ltmp46 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp72 - .Lfunc_begin1
	$long,	.Ltmp86 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	100                             // DW_OP_reg20
	$long,	0
	$long,	0
.Ldebug_loc14:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp48 - .Lfunc_begin1
	$long,	.Ltmp49 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc15:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp48 - .Lfunc_begin1
	$long,	.Ltmp49 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc16:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp49 - .Lfunc_begin1
	$long,	.Ltmp50 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp50 - .Lfunc_begin1
	$long,	.Ltmp96 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	88                              //  - 40
	$long,	.Ltmp96 - .Lfunc_begin1
	$long,	.Ltmp97 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
	$long,	.Ltmp97 - .Lfunc_begin1
	$long,	.Ltmp110 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	88                              //  - 40
	$long,	0
	$long,	0
.Ldebug_loc17:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp51 - .Lfunc_begin1
	$long,	.Ltmp52 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp52 - .Lfunc_begin1
	$long,	.Ltmp58 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	80                              //  - 48
	$long,	.Ltmp58 - .Lfunc_begin1
	$long,	.Ltmp59 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	82                              // DW_OP_reg2
	$long,	.Ltmp59 - .Lfunc_begin1
	$long,	.Ltmp110 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	80                              //  - 48
	$long,	0
	$long,	0
.Ldebug_loc18:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp33 - .Lfunc_begin1
	$long,	.Ltmp117 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	72                              //  - 56
	$long,	0
	$long,	0
.Ldebug_loc19:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp35 - .Lfunc_begin1
	$long,	.Ltmp117 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	76                              //  - 52
	$long,	0
	$long,	0
.Ldebug_loc20:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp37 - .Lfunc_begin1
	$long,	.Ltmp117 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	108                             //  - 20
	$long,	0
	$long,	0
.Ldebug_loc21:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp39 - .Lfunc_begin1
	$long,	.Ltmp56 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc22:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp41 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	0
	$long,	0
.Ldebug_loc23:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp42 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp57 - .Lfunc_begin1
	$long,	.Ltmp62 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp62 - .Lfunc_begin1
	$long,	.Ltmp64 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	83                              // DW_OP_reg3
	$long,	.Ltmp64 - .Lfunc_begin1
	$long,	.Ltmp99 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	180                             //  - 76
	$byte,	127                             // 
	$long,	.Ltmp99 - .Lfunc_begin1
	$long,	.Ltmp103 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp103 - .Lfunc_begin1
	$long,	.Ltmp110 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	180                             //  - 76
	$byte,	127                             // 
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc24:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp42 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	7                               // Loc expr size
	$byte,	16                              // DW_OP_constu
	$byte,	255                             // 2147483647
	$byte,	255                             // 
	$byte,	255                             // 
	$byte,	255                             // 
	$byte,	7                               // 
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp57 - .Lfunc_begin1
	$long,	.Ltmp62 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp62 - .Lfunc_begin1
	$long,	.Ltmp63 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	84                              // DW_OP_reg4
	$long,	.Ltmp63 - .Lfunc_begin1
	$long,	.Ltmp98 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	92                              //  - 36
	$long,	.Ltmp98 - .Lfunc_begin1
	$long,	.Ltmp99 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	.Ltmp99 - .Lfunc_begin1
	$long,	.Ltmp103 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp103 - .Lfunc_begin1
	$long,	.Ltmp110 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp112 - .Lfunc_begin1
	$short,	7                               // Loc expr size
	$byte,	16                              // DW_OP_constu
	$byte,	255                             // 2147483647
	$byte,	255                             // 
	$byte,	255                             // 
	$byte,	255                             // 
	$byte,	7                               // 
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc25:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp42 - .Lfunc_begin1
	$long,	.Ltmp44 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp110 - .Lfunc_begin1
	$long,	.Ltmp111 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc26:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp42 - .Lfunc_begin1
	$long,	.Ltmp43 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	98                              // DW_OP_reg18
	$long,	.Ltmp57 - .Lfunc_begin1
	$long,	.Ltmp60 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	84                              //  - 44
	$long,	.Ltmp60 - .Lfunc_begin1
	$long,	.Ltmp61 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	98                              // DW_OP_reg18
	$long,	.Ltmp61 - .Lfunc_begin1
	$long,	.Ltmp110 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	84                              //  - 44
	$long,	0
	$long,	0
.Ldebug_loc27:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp65 - .Lfunc_begin1
	$long,	.Ltmp67 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc28:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp69 - .Lfunc_begin1
	$long,	.Ltmp72 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc29:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp93 - .Lfunc_begin1
	$long,	.Ltmp99 - .Lfunc_begin1
	$short,	4                               // Loc expr size
	$byte,	16                              // DW_OP_constu
	$byte,	128                             // 256
	$byte,	2                               // 
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc30:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp93 - .Lfunc_begin1
	$long,	.Ltmp99 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	188                             //  - 68
	$byte,	127                             // 
	$long,	0
	$long,	0
.Ldebug_loc31:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp93 - .Lfunc_begin1
	$long,	.Ltmp94 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp94 - .Lfunc_begin1
	$long,	.Ltmp99 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	80                              //  - 48
	$long,	0
	$long,	0
.Ldebug_loc32:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp107 - .Lfunc_begin1
	$long,	.Ltmp109 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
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
	$byte,	22                              // Abbreviation Code
	$ascii,	"\211\202\001"                  // DW_TAG_GNU_call_site
	$byte,	0                               // DW_CHILDREN_no
	$ascii,	"\223B"                         // DW_AT_GNU_call_site_target
	$byte,	24                              // DW_FORM_exprloc
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	23                              // Abbreviation Code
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
	$byte,	24                              // Abbreviation Code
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
	$byte,	25                              // Abbreviation Code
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
	$byte,	26                              // Abbreviation Code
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
	$byte,	27                              // Abbreviation Code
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
	$byte,	28                              // Abbreviation Code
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
	$byte,	29                              // Abbreviation Code
	$byte,	11                              // DW_TAG_lexical_block
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	85                              // DW_AT_ranges
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	30                              // Abbreviation Code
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
	$byte,	31                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	24                              // DW_FORM_exprloc
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	32                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	28                              // DW_AT_const_value
	$byte,	15                              // DW_FORM_udata
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	33                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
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
	$byte,	1                               // Abbrev [1] 0xb:0x5e6 DW_TAG_compile_unit
	$long,	.Linfo_string0                  // DW_AT_producer
	$short,	12                              // DW_AT_language
	$long,	.Linfo_string1                  // DW_AT_name
	$long,	.Lline_table_start0             // DW_AT_stmt_list
	$long,	.Linfo_string2                  // DW_AT_comp_dir
	$long,	0                               // DW_AT_low_pc
	$long,	.Ldebug_ranges1                 // DW_AT_ranges
	$byte,	2                               // Abbrev [2] 0x26:0x11 DW_TAG_variable
	$long,	.Linfo_string3                  // DW_AT_name
	$long,	55                              // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	44                              // DW_AT_decl_line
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
	$byte,	17                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_alignment
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	DPU_INPUT_ARGUMENTS
	$byte,	10                              // Abbrev [10] 0x6d:0xb DW_TAG_typedef
	$long,	120                             // DW_AT_type
	$long,	.Linfo_string19                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	28                              // DW_AT_decl_line
	$byte,	11                              // Abbrev [11] 0x78:0x59 DW_TAG_structure_type
	$byte,	28                              // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	17                              // DW_AT_decl_line
	$byte,	12                              // Abbrev [12] 0x7c:0xc DW_TAG_member
	$long,	.Linfo_string7                  // DW_AT_name
	$long,	209                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x88:0xc DW_TAG_member
	$long,	.Linfo_string10                 // DW_AT_name
	$long,	209                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	19                              // DW_AT_decl_line
	$byte,	4                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x94:0xc DW_TAG_member
	$long,	.Linfo_string11                 // DW_AT_name
	$long,	227                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	20                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0xa0:0xc DW_TAG_member
	$long,	.Linfo_string13                 // DW_AT_name
	$long,	227                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	21                              // DW_AT_decl_line
	$byte,	12                              // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0xac:0xc DW_TAG_member
	$long,	.Linfo_string14                 // DW_AT_name
	$long,	209                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	22                              // DW_AT_decl_line
	$byte,	16                              // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0xb8:0xc DW_TAG_member
	$long,	.Linfo_string15                 // DW_AT_name
	$long,	227                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	23                              // DW_AT_decl_line
	$byte,	20                              // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0xc4:0xc DW_TAG_member
	$long,	.Linfo_string16                 // DW_AT_name
	$long,	238                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	24                              // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0xd1:0xb DW_TAG_typedef
	$long,	220                             // DW_AT_type
	$long,	.Linfo_string9                  // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0xdc:0x7 DW_TAG_base_type
	$long,	.Linfo_string8                  // DW_AT_name
	$byte,	7                               // DW_AT_encoding
	$byte,	4                               // DW_AT_byte_size
	$byte,	10                              // Abbrev [10] 0xe3:0xb DW_TAG_typedef
	$long,	77                              // DW_AT_type
	$long,	.Linfo_string12                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	29                              // DW_AT_decl_line
	$byte,	13                              // Abbrev [13] 0xee:0x19 DW_TAG_enumeration_type
	$long,	220                             // DW_AT_type
	$long,	.Linfo_string3                  // DW_AT_name
	$byte,	4                               // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	24                              // DW_AT_decl_line
	$byte,	14                              // Abbrev [14] 0xfa:0x6 DW_TAG_enumerator
	$long,	.Linfo_string17                 // DW_AT_name
	$byte,	0                               // DW_AT_const_value
	$byte,	14                              // Abbrev [14] 0x100:0x6 DW_TAG_enumerator
	$long,	.Linfo_string18                 // DW_AT_name
	$byte,	1                               // DW_AT_const_value
	$byte,	0                               // End Of Children Mark
	$byte,	9                               // Abbrev [9] 0x107:0x12 DW_TAG_variable
	$long,	.Linfo_string20                 // DW_AT_name
	$long,	281                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_alignment
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	DPU_RESULTS
	$byte,	3                               // Abbrev [3] 0x119:0xc DW_TAG_array_type
	$long,	293                             // DW_AT_type
	$byte,	4                               // Abbrev [4] 0x11e:0x6 DW_TAG_subrange_type
	$long,	84                              // DW_AT_type
	$byte,	16                              // DW_AT_count
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0x125:0xb DW_TAG_typedef
	$long,	304                             // DW_AT_type
	$long,	.Linfo_string25                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	35                              // DW_AT_decl_line
	$byte,	11                              // Abbrev [11] 0x130:0x35 DW_TAG_structure_type
	$byte,	16                              // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	30                              // DW_AT_decl_line
	$byte,	12                              // Abbrev [12] 0x134:0xc DW_TAG_member
	$long,	.Linfo_string21                 // DW_AT_name
	$long,	227                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	31                              // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x140:0xc DW_TAG_member
	$long,	.Linfo_string22                 // DW_AT_name
	$long,	209                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	32                              // DW_AT_decl_line
	$byte,	4                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x14c:0xc DW_TAG_member
	$long,	.Linfo_string23                 // DW_AT_name
	$long,	227                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x158:0xc DW_TAG_member
	$long,	.Linfo_string24                 // DW_AT_name
	$long,	209                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	34                              // DW_AT_decl_line
	$byte,	12                              // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	2                               // Abbrev [2] 0x165:0x11 DW_TAG_variable
	$long,	.Linfo_string26                 // DW_AT_name
	$long,	374                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	40                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	__atomic_bit_barrier_my_barrier
	$byte,	10                              // Abbrev [10] 0x176:0xb DW_TAG_typedef
	$long,	385                             // DW_AT_type
	$long,	.Linfo_string28                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	40                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0x181:0x7 DW_TAG_base_type
	$long,	.Linfo_string27                 // DW_AT_name
	$byte,	8                               // DW_AT_encoding
	$byte,	1                               // DW_AT_byte_size
	$byte,	15                              // Abbrev [15] 0x188:0x1 DW_TAG_pointer_type
	$byte,	5                               // Abbrev [5] 0x189:0x5 DW_TAG_pointer_type
	$long,	227                             // DW_AT_type
	$byte,	5                               // Abbrev [5] 0x18e:0x5 DW_TAG_pointer_type
	$long,	403                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x193:0x1 DW_TAG_const_type
	$byte,	17                              // Abbrev [17] 0x194:0x85 DW_TAG_subprogram
	$long,	.Lfunc_begin0                   // DW_AT_low_pc
	$long,	.Lfunc_end0 - .Lfunc_begin0       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string35                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	21                              // DW_AT_decl_line
                                        // DW_AT_prototyped
                                        // DW_AT_external
	$byte,	18                              // Abbrev [18] 0x1a5:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc0                    // DW_AT_location
	$long,	.Linfo_string38                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	21                              // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x1b4:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc1                    // DW_AT_location
	$long,	.Linfo_string39                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	21                              // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x1c3:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc2                    // DW_AT_location
	$long,	.Linfo_string40                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	21                              // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x1d2:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc3                    // DW_AT_location
	$long,	.Linfo_string41                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	21                              // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x1e1:0x30 DW_TAG_lexical_block
	$long,	.Ltmp0                          // DW_AT_low_pc
	$long,	.Ltmp12 - .Ltmp0                  // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x1ea:0xf DW_TAG_variable
	$long,	.Ldebug_loc4                    // DW_AT_location
	$long,	.Linfo_string42                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	24                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x1f9:0x17 DW_TAG_lexical_block
	$long,	.Ltmp5                          // DW_AT_low_pc
	$long,	.Ltmp12 - .Ltmp5                  // DW_AT_high_pc
	$byte,	21                              // Abbrev [21] 0x202:0xd DW_TAG_variable
	$byte,	1                               // DW_AT_location
	$byte,	97
	$long,	.Linfo_string43                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	22                              // Abbrev [22] 0x211:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp6                          // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	23                              // Abbrev [23] 0x219:0xc DW_TAG_subprogram
	$long,	.Linfo_string29                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	549                             // DW_AT_type
	$byte,	1                               // DW_AT_inline
	$byte,	10                              // Abbrev [10] 0x225:0xb DW_TAG_typedef
	$long,	220                             // DW_AT_type
	$long,	.Linfo_string30                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	24                              // Abbrev [24] 0x230:0x2a DW_TAG_subprogram
	$long,	.Linfo_string31                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	25                              // Abbrev [25] 0x238:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string32                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	398                             // DW_AT_type
	$byte,	25                              // Abbrev [25] 0x243:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string33                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	392                             // DW_AT_type
	$byte,	25                              // Abbrev [25] 0x24e:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string34                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	220                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	26                              // Abbrev [26] 0x25a:0x374 DW_TAG_subprogram
	$long,	.Lfunc_begin1                   // DW_AT_low_pc
	$long,	.Lfunc_end1 - .Lfunc_begin1       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string36                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	53                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	20                              // Abbrev [20] 0x26f:0xf DW_TAG_variable
	$long,	.Ldebug_loc5                    // DW_AT_location
	$long,	.Linfo_string44                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	55                              // DW_AT_decl_line
	$long,	220                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x27e:0xf DW_TAG_variable
	$long,	.Ldebug_loc6                    // DW_AT_location
	$long,	.Linfo_string10                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	70                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x28d:0xf DW_TAG_variable
	$long,	.Ldebug_loc7                    // DW_AT_location
	$long,	.Linfo_string14                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	73                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x29c:0xf DW_TAG_variable
	$long,	.Ldebug_loc8                    // DW_AT_location
	$long,	.Linfo_string11                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	71                              // DW_AT_decl_line
	$long,	227                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2ab:0xf DW_TAG_variable
	$long,	.Ldebug_loc9                    // DW_AT_location
	$long,	.Linfo_string13                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	72                              // DW_AT_decl_line
	$long,	227                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2ba:0xf DW_TAG_variable
	$long,	.Ldebug_loc10                   // DW_AT_location
	$long,	.Linfo_string45                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	76                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2c9:0xf DW_TAG_variable
	$long,	.Ldebug_loc11                   // DW_AT_location
	$long,	.Linfo_string46                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	77                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2d8:0xf DW_TAG_variable
	$long,	.Ldebug_loc12                   // DW_AT_location
	$long,	.Linfo_string47                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	84                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2e7:0xf DW_TAG_variable
	$long,	.Ldebug_loc13                   // DW_AT_location
	$long,	.Linfo_string48                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	87                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2f6:0xf DW_TAG_variable
	$long,	.Ldebug_loc14                   // DW_AT_location
	$long,	.Linfo_string49                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	92                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x305:0xf DW_TAG_variable
	$long,	.Ldebug_loc15                   // DW_AT_location
	$long,	.Linfo_string50                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	93                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x314:0xf DW_TAG_variable
	$long,	.Ldebug_loc16                   // DW_AT_location
	$long,	.Linfo_string51                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	97                              // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x323:0xf DW_TAG_variable
	$long,	.Ldebug_loc17                   // DW_AT_location
	$long,	.Linfo_string52                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	101                             // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x332:0xf DW_TAG_variable
	$long,	.Ldebug_loc18                   // DW_AT_location
	$long,	.Linfo_string53                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	104                             // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x341:0xf DW_TAG_variable
	$long,	.Ldebug_loc19                   // DW_AT_location
	$long,	.Linfo_string54                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	105                             // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x350:0xf DW_TAG_variable
	$long,	.Ldebug_loc20                   // DW_AT_location
	$long,	.Linfo_string55                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	106                             // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x35f:0xf DW_TAG_variable
	$long,	.Ldebug_loc21                   // DW_AT_location
	$long,	.Linfo_string56                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	107                             // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x36e:0xf DW_TAG_variable
	$long,	.Ldebug_loc22                   // DW_AT_location
	$long,	.Linfo_string57                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	108                             // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x37d:0xf DW_TAG_variable
	$long,	.Ldebug_loc23                   // DW_AT_location
	$long,	.Linfo_string58                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	117                             // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x38c:0xf DW_TAG_variable
	$long,	.Ldebug_loc24                   // DW_AT_location
	$long,	.Linfo_string59                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	116                             // DW_AT_decl_line
	$long,	227                             // DW_AT_type
	$byte,	27                              // Abbrev [27] 0x39b:0xb DW_TAG_variable
	$long,	.Linfo_string41                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	112                             // DW_AT_decl_line
	$long,	1515                            // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x3a6:0xf DW_TAG_variable
	$long,	.Ldebug_loc25                   // DW_AT_location
	$long,	.Linfo_string60                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	109                             // DW_AT_decl_line
	$long,	393                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x3b5:0xf DW_TAG_variable
	$long,	.Ldebug_loc32                   // DW_AT_location
	$long,	.Linfo_string63                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	115                             // DW_AT_decl_line
	$long,	227                             // DW_AT_type
	$byte,	28                              // Abbrev [28] 0x3c4:0x10 DW_TAG_inlined_subroutine
	$long,	537                             // DW_AT_abstract_origin
	$long,	.Ltmp15                         // DW_AT_low_pc
	$long,	.Ltmp17 - .Ltmp15                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	55                              // DW_AT_call_line
	$byte,	28                              // DW_AT_call_column
	$byte,	29                              // Abbrev [29] 0x3d4:0x127 DW_TAG_lexical_block
	$long,	.Ldebug_ranges0                 // DW_AT_ranges
	$byte,	20                              // Abbrev [20] 0x3d9:0xf DW_TAG_variable
	$long,	.Ldebug_loc26                   // DW_AT_location
	$long,	.Linfo_string42                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	119                             // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x3e8:0x19 DW_TAG_lexical_block
	$long,	.Ltmp66                         // DW_AT_low_pc
	$long,	.Ltmp68 - .Ltmp66                 // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x3f1:0xf DW_TAG_variable
	$long,	.Ldebug_loc27                   // DW_AT_location
	$long,	.Linfo_string61                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	121                             // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	19                              // Abbrev [19] 0x401:0x8e DW_TAG_lexical_block
	$long,	.Ltmp68                         // DW_AT_low_pc
	$long,	.Ltmp86 - .Ltmp68                 // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x40a:0xf DW_TAG_variable
	$long,	.Ldebug_loc28                   // DW_AT_location
	$long,	.Linfo_string43                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	127                             // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	30                              // Abbrev [30] 0x419:0x27 DW_TAG_inlined_subroutine
	$long,	560                             // DW_AT_abstract_origin
	$long,	.Ltmp73                         // DW_AT_low_pc
	$long,	.Ltmp74 - .Ltmp73                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	130                             // DW_AT_call_line
	$byte,	4                               // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x429:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	94
	$long,	568                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x430:0x8 DW_TAG_formal_parameter
	$byte,	2                               // DW_AT_location
	$byte,	145
	$byte,	72
	$long,	579                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x438:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\002"                      // DW_AT_const_value
	$long,	590                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	30                              // Abbrev [30] 0x440:0x27 DW_TAG_inlined_subroutine
	$long,	560                             // DW_AT_abstract_origin
	$long,	.Ltmp77                         // DW_AT_low_pc
	$long,	.Ltmp78 - .Ltmp77                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	133                             // DW_AT_call_line
	$byte,	4                               // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x450:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	80
	$long,	568                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x457:0x8 DW_TAG_formal_parameter
	$byte,	2                               // DW_AT_location
	$byte,	145
	$byte,	76
	$long,	579                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x45f:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\002"                      // DW_AT_const_value
	$long,	590                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	30                              // Abbrev [30] 0x467:0x27 DW_TAG_inlined_subroutine
	$long,	560                             // DW_AT_abstract_origin
	$long,	.Ltmp81                         // DW_AT_low_pc
	$long,	.Ltmp82 - .Ltmp81                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	136                             // DW_AT_call_line
	$byte,	4                               // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x477:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	100
	$long,	568                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x47e:0x8 DW_TAG_formal_parameter
	$byte,	2                               // DW_AT_location
	$byte,	145
	$byte,	108
	$long,	579                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x486:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\002"                      // DW_AT_const_value
	$long,	590                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	30                              // Abbrev [30] 0x48f:0x28 DW_TAG_inlined_subroutine
	$long,	560                             // DW_AT_abstract_origin
	$long,	.Ltmp88                         // DW_AT_low_pc
	$long,	.Ltmp89 - .Ltmp88                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	144                             // DW_AT_call_line
	$byte,	3                               // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x49f:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	96
	$long,	568                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x4a6:0x9 DW_TAG_formal_parameter
	$byte,	3                               // DW_AT_location
	$byte,	145
	$ascii,	"\270\177"
	$long,	579                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x4af:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\002"                      // DW_AT_const_value
	$long,	590                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	30                              // Abbrev [30] 0x4b7:0x2c DW_TAG_inlined_subroutine
	$long,	560                             // DW_AT_abstract_origin
	$long,	.Ltmp92                         // DW_AT_low_pc
	$long,	.Ltmp94 - .Ltmp92                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	147                             // DW_AT_call_line
	$byte,	3                               // DW_AT_call_column
	$byte,	33                              // Abbrev [33] 0x4c7:0x9 DW_TAG_formal_parameter
	$long,	.Ldebug_loc31                   // DW_AT_location
	$long,	568                             // DW_AT_abstract_origin
	$byte,	33                              // Abbrev [33] 0x4d0:0x9 DW_TAG_formal_parameter
	$long,	.Ldebug_loc30                   // DW_AT_location
	$long,	579                             // DW_AT_abstract_origin
	$byte,	33                              // Abbrev [33] 0x4d9:0x9 DW_TAG_formal_parameter
	$long,	.Ldebug_loc29                   // DW_AT_location
	$long,	590                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	19                              // Abbrev [19] 0x4e3:0x17 DW_TAG_lexical_block
	$long,	.Ltmp100                        // DW_AT_low_pc
	$long,	.Ltmp110 - .Ltmp100               // DW_AT_high_pc
	$byte,	21                              // Abbrev [21] 0x4ec:0xd DW_TAG_variable
	$byte,	1                               // DW_AT_location
	$byte,	95
	$long,	.Linfo_string62                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	152                             // DW_AT_decl_line
	$long,	209                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	22                              // Abbrev [22] 0x4fb:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp18                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x502:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp19                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x509:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp20                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x510:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp26                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x517:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp32                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x51e:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp34                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x525:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp36                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x52c:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp38                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x533:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp40                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x53a:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp42                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x541:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp53                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x548:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp67                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x54f:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp73                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x556:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp75                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x55d:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp76                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x564:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp80                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x56b:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp81                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x572:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp83                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x579:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp85                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x580:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp87                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x587:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp90                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x58e:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp91                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x595:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp95                         // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x59c:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp104                        // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x5a3:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp105                        // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x5aa:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp106                        // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x5b1:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp113                        // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x5b8:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp114                        // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x5bf:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp115                        // DW_AT_low_pc
	$byte,	22                              // Abbrev [22] 0x5c6:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp116                        // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	26                              // Abbrev [26] 0x5ce:0x1d DW_TAG_subprogram
	$long,	.Lfunc_begin2                   // DW_AT_low_pc
	$long,	.Lfunc_end2 - .Lfunc_begin2       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string37                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	46                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	22                              // Abbrev [22] 0x5e3:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp120                        // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	5                               // Abbrev [5] 0x5eb:0x5 DW_TAG_pointer_type
	$long,	293                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
.Ldebug_info_end0:
	$section,	%debug_ranges,"",@progbits
.Ldebug_ranges0:
	$long,	.Ltmp42
	$long,	.Ltmp43
	$long,	.Ltmp54
	$long,	.Ltmp110
	$long,	0
	$long,	0
.Ldebug_ranges1:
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
	$asciz,	"/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/TS" // string offset=117
.Linfo_string3:
	$asciz,	"kernels"                       // string offset=186
.Linfo_string4:
	$asciz,	"int"                           // string offset=194
.Linfo_string5:
	$asciz,	"__ARRAY_SIZE_TYPE__"           // string offset=198
.Linfo_string6:
	$asciz,	"DPU_INPUT_ARGUMENTS"           // string offset=218
.Linfo_string7:
	$asciz,	"ts_length"                     // string offset=238
.Linfo_string8:
	$asciz,	"unsigned int"                  // string offset=248
.Linfo_string9:
	$asciz,	"uint32_t"                      // string offset=261
.Linfo_string10:
	$asciz,	"query_length"                  // string offset=270
.Linfo_string11:
	$asciz,	"query_mean"                    // string offset=283
.Linfo_string12:
	$asciz,	"int32_t"                       // string offset=294
.Linfo_string13:
	$asciz,	"query_std"                     // string offset=302
.Linfo_string14:
	$asciz,	"slice_per_dpu"                 // string offset=312
.Linfo_string15:
	$asciz,	"exclusion_zone"                // string offset=326
.Linfo_string16:
	$asciz,	"kernel"                        // string offset=341
.Linfo_string17:
	$asciz,	"kernel1"                       // string offset=348
.Linfo_string18:
	$asciz,	"nr_kernels"                    // string offset=356
.Linfo_string19:
	$asciz,	"dpu_arguments_t"               // string offset=367
.Linfo_string20:
	$asciz,	"DPU_RESULTS"                   // string offset=383
.Linfo_string21:
	$asciz,	"minValue"                      // string offset=395
.Linfo_string22:
	$asciz,	"minIndex"                      // string offset=404
.Linfo_string23:
	$asciz,	"maxValue"                      // string offset=413
.Linfo_string24:
	$asciz,	"maxIndex"                      // string offset=422
.Linfo_string25:
	$asciz,	"dpu_result_t"                  // string offset=431
.Linfo_string26:
	$asciz,	"__atomic_bit_barrier_my_barrier" // string offset=444
.Linfo_string27:
	$asciz,	"unsigned char"                 // string offset=476
.Linfo_string28:
	$asciz,	"uint8_t"                       // string offset=490
.Linfo_string29:
	$asciz,	"me"                            // string offset=498
.Linfo_string30:
	$asciz,	"sysname_t"                     // string offset=501
.Linfo_string31:
	$asciz,	"mram_read"                     // string offset=511
.Linfo_string32:
	$asciz,	"from"                          // string offset=521
.Linfo_string33:
	$asciz,	"to"                            // string offset=526
.Linfo_string34:
	$asciz,	"nb_of_bytes"                   // string offset=529
.Linfo_string35:
	$asciz,	"dot_product"                   // string offset=541
.Linfo_string36:
	$asciz,	"main_kernel1"                  // string offset=553
.Linfo_string37:
	$asciz,	"main"                          // string offset=566
.Linfo_string38:
	$asciz,	"vectorA"                       // string offset=571
.Linfo_string39:
	$asciz,	"vectorA_aux"                   // string offset=579
.Linfo_string40:
	$asciz,	"vectorB"                       // string offset=591
.Linfo_string41:
	$asciz,	"result"                        // string offset=599
.Linfo_string42:
	$asciz,	"i"                             // string offset=606
.Linfo_string43:
	$asciz,	"j"                             // string offset=608
.Linfo_string44:
	$asciz,	"tasklet_id"                    // string offset=610
.Linfo_string45:
	$asciz,	"myStartElem"                   // string offset=621
.Linfo_string46:
	$asciz,	"myEndElem"                     // string offset=633
.Linfo_string47:
	$asciz,	"mem_offset"                    // string offset=643
.Linfo_string48:
	$asciz,	"current_mram_block_addr_query" // string offset=654
.Linfo_string49:
	$asciz,	"starting_offset_ts"            // string offset=684
.Linfo_string50:
	$asciz,	"current_mram_block_addr_TS"    // string offset=703
.Linfo_string51:
	$asciz,	"current_mram_block_addr_TSMean" // string offset=730
.Linfo_string52:
	$asciz,	"current_mram_block_addr_TSSigma" // string offset=761
.Linfo_string53:
	$asciz,	"cache_TS"                      // string offset=793
.Linfo_string54:
	$asciz,	"cache_TS_aux"                  // string offset=802
.Linfo_string55:
	$asciz,	"cache_query"                   // string offset=815
.Linfo_string56:
	$asciz,	"cache_TSMean"                  // string offset=827
.Linfo_string57:
	$asciz,	"cache_TSSigma"                 // string offset=840
.Linfo_string58:
	$asciz,	"min_index"                     // string offset=854
.Linfo_string59:
	$asciz,	"min_distance"                  // string offset=864
.Linfo_string60:
	$asciz,	"cache_dotprods"                // string offset=877
.Linfo_string61:
	$asciz,	"d"                             // string offset=892
.Linfo_string62:
	$asciz,	"k"                             // string offset=894
.Linfo_string63:
	$asciz,	"distance"                      // string offset=896
	$addrsig,
	$addrsig_sym, main_kernel1
	$addrsig_sym, DPU_INPUT_ARGUMENTS
	$addrsig_sym, my_barrier
	$addrsig_sym, __sys_used_mram_end
	$addrsig_sym, DPU_RESULTS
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
	$file,	"div32.c"
	$section,	%text, __udiv32,"ax",@progbits
	$globl,	__udiv32                        //  -  -  Begin function __udiv32
	$type,	__udiv32,@function
__udiv32:                               // @__udiv32
div32..Lfunc_begin0:
// %bb.0:
	// inline asm

	$clz , r3, r1, max, div32.__udiv32_division_by_zero
	$clz , r4, r0
	$sub , r3, r4, r3, gtu, div32.__udiv32_result_0
	$move , r4, r1
	$move .u, d0, r0
	$jump , r3, div32.__udiv32_base
	$div_step , d0, r4, d0, 31
	$div_step , d0, r4, d0, 30
	$div_step , d0, r4, d0, 29
	$div_step , d0, r4, d0, 28
	$div_step , d0, r4, d0, 27
	$div_step , d0, r4, d0, 26
	$div_step , d0, r4, d0, 25
	$div_step , d0, r4, d0, 24
	$div_step , d0, r4, d0, 23
	$div_step , d0, r4, d0, 22
	$div_step , d0, r4, d0, 21
	$div_step , d0, r4, d0, 20
	$div_step , d0, r4, d0, 19
	$div_step , d0, r4, d0, 18
	$div_step , d0, r4, d0, 17
	$div_step , d0, r4, d0, 16
	$div_step , d0, r4, d0, 15
	$div_step , d0, r4, d0, 14
	$div_step , d0, r4, d0, 13
	$div_step , d0, r4, d0, 12
	$div_step , d0, r4, d0, 11
	$div_step , d0, r4, d0, 10
	$div_step , d0, r4, d0, 9
	$div_step , d0, r4, d0, 8
	$div_step , d0, r4, d0, 7
	$div_step , d0, r4, d0, 6
	$div_step , d0, r4, d0, 5
	$div_step , d0, r4, d0, 4
	$div_step , d0, r4, d0, 3
	$div_step , d0, r4, d0, 2
	$div_step , d0, r4, d0, 1
div32.__udiv32_base:
	$div_step , d0, r4, d0, 0
div32.__udiv32_exit:
	$jump , r23
div32.__udiv32_result_0:
	$move .u, d0, r0, true, div32.__udiv32_exit
div32.__udiv32_division_by_zero:
	$fault , 2
	// inline asm
div32..Lfunc_end0:
	$size,	__udiv32, div32..Lfunc_end0 - __udiv32
	$section,	%stack_sizes,"o",@progbits,%text, __udiv32
	$long,	div32..Lfunc_begin0
	$byte,	0
	$section,	%text, __udiv32,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, __div32,"ax",@progbits
	$globl,	__div32                         //  -  -  Begin function __div32
	$type,	__div32,@function
__div32:                                // @__div32
div32..Lfunc_begin1:
// %bb.0:
	// inline asm

	$sd , r22, 0, d22
	$add , r22, r22, 8
	$clo , r3, r0, z, div32.__div32_pos_dividend
	$clo , r3, r1, z, div32.__div32_neg_dividend_pos_divider
div32.__div32_neg_dividend_neg_divider:
	$neg , r0, r0
	$neg , r1, r1
	$call , r23, __udiv32
	$neg , r1, r1, true, div32.__div32_exit
div32.__div32_neg_dividend_pos_divider:
	$neg , r0, r0
	$call , r23, __udiv32
	$neg , r1, r1
	$neg , r0, r0, true, div32.__div32_exit
div32.__div32_pos_dividend:
	$clo , r3, r1, z, div32.__div32_pos_dividend_pos_divider
	$neg , r1, r1
	$call , r23, __udiv32
	$neg , r0, r0, true, div32.__div32_exit
div32.__div32_pos_dividend_pos_divider:
	$call , r23, __udiv32
div32.__div32_exit:
	$ld , d22, r22,  - 8
	$jump , r23

	// inline asm
div32..Lfunc_end1:
	$size,	__div32, div32..Lfunc_end1 - __div32
	$section,	%stack_sizes,"o",@progbits,%text, __div32
	$long,	div32..Lfunc_begin1
	$byte,	0
	$section,	%text, __div32,"ax",@progbits
                                        //  -  -  End function
	$addrsig,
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
