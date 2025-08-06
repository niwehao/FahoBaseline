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
	$file,	1 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/HST - S" "dpu/task.c"
	$file,	2 "/usr/bin/../share/upmem/include/stdlib" "stdint.h"
	$file,	3 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/HST - S" "dpu/../support/common.h"
	$section,	%text, histogram,"ax",@progbits
	$globl,	histogram                       //  -  -  Begin function histogram
	$type,	histogram,@function
histogram:                              // @histogram
.Lfunc_begin0:
	$loc,	1 27 0                          // dpu/task.c:27:0
	$cfi_sections, %debug_frame
	$cfi_startproc,
// %bb.0:
	//DEBUG_VALUE: histogram:histo < -  $r0
	//DEBUG_VALUE: histogram:bins < -  $r1
	//DEBUG_VALUE: histogram:input < -  $r2
	//DEBUG_VALUE: histogram:l_size < -  $r3
	$cfi_def_cfa_offset,  - 24
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 16, d22
	$add , r22, r22, 24
	$cfi_offset, 15,  - 16
	$cfi_offset, 14,  - 12
	$sd , r22,  - 16, d14
	$cfi_offset, 17,  - 24
	$cfi_offset, 16,  - 20
	$sd , r22,  - 24, d16
	$move , r14, r3
	$move , r15, r2
	$move , r16, r1
	$move , r17, r0
.Ltmp0:
	//DEBUG_VALUE: j < -  0
	//DEBUG_VALUE: histogram:l_size < -  $r14
	//DEBUG_VALUE: histogram:input < -  $r15
	//DEBUG_VALUE: histogram:bins < -  $r16
	//DEBUG_VALUE: histogram:histo < -  $r17
	$loc,	1 28 5 prologue_end             // dpu/task.c:28:5
	$jeq , r14, 0, .LBB0_2
.Ltmp1:
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: histogram:histo < -  $r17
	//DEBUG_VALUE: histogram:bins < -  $r16
	//DEBUG_VALUE: j < -  undef
	$loc,	1 30 15                         // dpu/task.c:30:15
	$lw , r0, r15, 0
.Ltmp2:
	//DEBUG_VALUE: d < -  $r0
	$loc,	1 31 18                         // dpu/task.c:31:18
	$move , r1, r16
	$call , r23, __mulsi3
.Ltmp3:
	$loc,	1 31 9 is_stmt 0                // dpu/task.c:31:9
	$lsr , r0, r0, 10
.Ltmp4:
	$loc,	1 31 26                         // dpu/task.c:31:26
	$and , r0, r0, 4194300
	$loc,	1 31 9                          // dpu/task.c:31:9
	$add , r0, r17, r0
	$loc,	1 31 36                         // dpu/task.c:31:36
	$lw , r1, r0, 0
	$add , r1, r1, 1
	$sw , r0, 0, r1
.Ltmp5:
	//DEBUG_VALUE: j < -  [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	$loc,	1 28 32 is_stmt 1               // dpu/task.c:28:32
	$add , r15, r15, 4
	$add , r14, r14,  - 1, nz, .LBB0_1
.Ltmp6:
.LBB0_2:
	//DEBUG_VALUE: histogram:histo < -  $r17
	//DEBUG_VALUE: histogram:bins < -  $r16
	$loc,	1 33 1                          // dpu/task.c:33:1
	$ld , d16, r22,  - 24
.Ltmp7:
	$ld , d14, r22,  - 16
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp8:
.Lfunc_end0:
	$size,	histogram, .Lfunc_end0 - histogram
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, histogram
	$long,	.Lfunc_begin0
	$byte,	24
	$section,	%text, histogram,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main_kernel1,"ax",@progbits
	$globl,	main_kernel1                    //  -  -  Begin function main_kernel1
	$type,	main_kernel1,@function
main_kernel1:                           // @main_kernel1
.Lfunc_begin1:
	$loc,	1 47 0                          // dpu/task.c:47:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 64
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 56, d22
	$add , r22, r22, 64
	$cfi_offset, 15,  - 40
	$cfi_offset, 14,  - 36
.Ltmp9:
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
.Ltmp10:
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r15
	$file,	4 "/usr/bin/../share/upmem/include/syslib" "defs.h"
	$loc,	4 35 12 prologue_end            // /usr/bin/../share/upmem/include/syslib/defs.h:35:12
	$move , r15, id, nz, .LBB1_2
.Ltmp11:
// %bb.1:
	$loc,	1 55 9                          // dpu/task.c:55:9
	$call , r23, mem_reset
.Ltmp12:
.LBB1_2:
	$loc,	1 59 5                          // dpu/task.c:59:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp13:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 3
	$loc,	1 60 5 is_stmt 1                // dpu/task.c:60:5
	$move , r0, r15
	$call , r23, print_debug
.Ltmp14:
	$loc,	1 62 57                         // dpu/task.c:62:57
	$lw , r20, zero, DPU_INPUT_ARGUMENTS
.Ltmp15:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	$move , r0, DPU_INPUT_ARGUMENTS
	$loc,	1 63 66                         // dpu/task.c:63:66
	$lw , r1, r0, 4
.Ltmp16:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  $r1
	$sw , r22,  - 12, r1
.Ltmp17:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	$loc,	1 64 41                         // dpu/task.c:64:41
	$lw , r14, r0, 8
.Ltmp18:
	//DEBUG_VALUE: main_kernel1:bins < -  $r14
	$loc,	1 67 40                         // dpu/task.c:67:40
	$lsl , r21, r15, 10
.Ltmp19:
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  undef
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r21
	$loc,	1 0 40 is_stmt 0                // dpu/task.c:0:40
	$move , r0, 1024
	$loc,	1 72 23 is_stmt 1               // dpu/task.c:72:23
	$call , r23, mem_alloc
.Ltmp20:
	$move , r17, r0
.Ltmp21:
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	$loc,	1 75 50                         // dpu/task.c:75:50
	$lsl , r16, r14, 2
	$loc,	1 75 35 is_stmt 0               // dpu/task.c:75:35
	$move , r0, r16
	$call , r23, mem_alloc
.Ltmp22:
	$move , r18, r0
.Ltmp23:
	//DEBUG_VALUE: main_kernel1:mram_base_addr_A < -  undef
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: i < -  0
	$loc,	1 78 5 is_stmt 1                // dpu/task.c:78:5
	$jeq , r14, 0, .LBB1_4
.Ltmp24:
// %bb.3:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r21
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	//DEBUG_VALUE: main_kernel1:bins < -  $r14
	//DEBUG_VALUE: i < -  0
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 0
.Ltmp25:
	$loc,	1 80 18 is_stmt 1               // dpu/task.c:80:18
	$move , r0, r18
	$move , r2, r16
	$call , r23, memset
.Ltmp26:
	//DEBUG_VALUE: i < -  [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
.LBB1_4:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r21
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	//DEBUG_VALUE: main_kernel1:bins < -  $r14
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  undef
	//DEBUG_VALUE: byte_index < -  $r21
	$sw , r22,  - 16, r16
	$sw , r22,  - 32, r14
.Ltmp27:
	$loc,	1 84 5                          // dpu/task.c:84:5
	$jleu , r20, r21, .LBB1_9
.Ltmp28:
// %bb.5:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r21
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r21
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	//DEBUG_VALUE: main_kernel1:bins < -  $r14
	$add , r19, r21, 1024
	$move , r0, 0
	$lsl_sub , r16, r0, r15, 10, true, .LBB1_6
.Ltmp29:
.LBB1_8:                                //   in Loop: Header=BB1_6 Depth=1
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r21
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	$loc,	1 88 45                         // dpu/task.c:88:45
	$add , r14, r0, r16
.Ltmp30:
	//DEBUG_VALUE: l_size_bytes < -  undef
	$loc,	1 0 45 is_stmt 0                // dpu/task.c:0:45
	$move , r1, 5
	$loc,	1 89 9 is_stmt 1                // dpu/task.c:89:9
	$move , r0, r15
	$call , r23, print_debug
.Ltmp31:
	$loc,	1 91 62                         // dpu/task.c:91:62
	$move , r0, __sys_used_mram_end
	$add , r0, r21, r0
	$move , r1,  - 1
.Ltmp32:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  undef
	//DEBUG_VALUE: mram_read:to < -  $r17
	//DEBUG_VALUE: mram_read:from < -  $r0
	$file,	5 "/usr/bin/../share/upmem/include/syslib" "mram.h"
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$lsr_add , r1, r1, r14, 3
	$lsl_add , r1, r17, r1, 24
	$ldma , r1, r0, 0
	$move , r1, 6
.Ltmp33:
	$loc,	1 92 9                          // dpu/task.c:92:9
	$move , r0, r15
.Ltmp34:
	$call , r23, print_debug
.Ltmp35:
	$loc,	1 95 54                         // dpu/task.c:95:54
	$lsr , r3, r14, 2
	$loc,	1 95 9 is_stmt 0                // dpu/task.c:95:9
	$move , r0, r18
	$lw , r14, r22,  - 32
	$move , r1, r14
	$move , r2, r17
	$call , r23, histogram
.Ltmp36:
	$loc,	1 84 96 is_stmt 1               // dpu/task.c:84:96
	$add , r21, r21, 16384
.Ltmp37:
	//DEBUG_VALUE: byte_index < -  $r21
	$loc,	1 84 61 is_stmt 0               // dpu/task.c:84:61
	$add , r19, r19, 16384
	$add , r16, r16,  - 16384
.Ltmp38:
	$loc,	1 84 5                          // dpu/task.c:84:5
	$jleu , r20, r21, .LBB1_9
.Ltmp39:
.LBB1_6:                                // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r21
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	//DEBUG_VALUE: byte_index < -  $r21
	$loc,	1 88 45 is_stmt 1               // dpu/task.c:88:45
	$move , r0, r20
	$jltu , r20, r19, .LBB1_8
.Ltmp40:
// %bb.7:                               //   in Loop: Header=BB1_6 Depth=1
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r21
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	$move , r0, r19, true, .LBB1_8
.Ltmp41:
.LBB1_9:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:cache_A < -  $r17
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  undef
	$loc,	1 97 5                          // dpu/task.c:97:5
	$lsl , r0, r15, 2
	$loc,	1 97 25 is_stmt 0               // dpu/task.c:97:25
	$sw , r0, message, r18
	$move , r1, 1
	$loc,	1 100 5 is_stmt 1               // dpu/task.c:100:5
	$move , r0, r15
	$call , r23, print_debug
.Ltmp42:
	$loc,	1 101 5                         // dpu/task.c:101:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp43:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 2
	$loc,	1 102 5 is_stmt 1               // dpu/task.c:102:5
	$move , r0, r15
	$call , r23, print_debug
.Ltmp44:
	$loc,	1 104 27                        // dpu/task.c:104:27
	$lw , r17, zero, message
.Ltmp45:
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	$sw , r22,  - 20, r15
	$move , r1, r14
.Ltmp46:
	//DEBUG_VALUE: i < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 106 5                         // dpu/task.c:106:5
	$jgeu , r15, r1, .LBB1_12
.Ltmp47:
// %bb.10:
	//DEBUG_VALUE: i < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r20
	//DEBUG_VALUE: main_kernel1:histo < -  $r18
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	$loc,	1 111 20                        // dpu/task.c:111:20
	$move , r16, message
	$lw , r0, r16, 4
	$sw , r22,  - 28, r0
	$lw , r0, r16, 8
	$sw , r22,  - 24, r0
	$lw , r2, r16, 12
	$lw , r3, r16, 16
	$lw , r4, r16, 20
	$lw , r5, r16, 24
	$lw , r6, r16, 28
	$lw , r7, r16, 32
	$lw , r8, r16, 36
	$lw , r9, r16, 40
	$lw , r10, r16, 44
	$lw , r11, r16, 48
	$lw , r12, r16, 52
	$lw , r13, r16, 56
	$lw , r18, r16, 60
.Ltmp48:
	$loc,	1 0 20 is_stmt 0                // dpu/task.c:0:20
	$lw , r20, r22,  - 20
.Ltmp49:
.LBB1_11:                               // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	//DEBUG_VALUE: i < -  $r20
	//DEBUG_VALUE: j < -  0
	//DEBUG_VALUE: b < -  0
	$loc,	1 111 18                        // dpu/task.c:111:18
	$lsl_add , r14, r17, r20, 2
	$lw , r16, r14, 0
.Ltmp50:
	//DEBUG_VALUE: b < -  $r16
	//DEBUG_VALUE: j < -  1
	$lw , r0, r22,  - 28
	$lsl_add , r19, r0, r20, 2
	$lw , r19, r19, 0
	$lw , r0, r22,  - 24
	$lsl_add , r21, r0, r20, 2
	$lw , r21, r21, 0
	$lsl_add , r15, r2, r20, 2
	$lw , r15, r15, 0
	$loc,	1 111 15                        // dpu/task.c:111:15
	$add , r16, r19, r16
.Ltmp51:
	//DEBUG_VALUE: b < -  $r16
	//DEBUG_VALUE: j < -  2
	$add , r16, r21, r16
.Ltmp52:
	//DEBUG_VALUE: b < -  $r16
	//DEBUG_VALUE: j < -  3
	$add , r15, r15, r16
.Ltmp53:
	//DEBUG_VALUE: b < -  $r15
	//DEBUG_VALUE: j < -  4
	$loc,	1 111 18                        // dpu/task.c:111:18
	$lsl_add , r16, r3, r20, 2
	$lw , r16, r16, 0
	$lsl_add , r19, r4, r20, 2
	$lw , r19, r19, 0
	$lsl_add , r21, r5, r20, 2
	$lw , r21, r21, 0
	$lsl_add , r0, r6, r20, 2
	$lw , r0, r0, 0
	$loc,	1 111 15                        // dpu/task.c:111:15
	$add , r15, r16, r15
.Ltmp54:
	//DEBUG_VALUE: b < -  $r15
	//DEBUG_VALUE: j < -  5
	$add , r15, r19, r15
.Ltmp55:
	//DEBUG_VALUE: b < -  $r15
	//DEBUG_VALUE: j < -  6
	$add , r15, r21, r15
.Ltmp56:
	//DEBUG_VALUE: b < -  $r15
	//DEBUG_VALUE: j < -  7
	$add , r0, r0, r15
.Ltmp57:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  8
	$loc,	1 111 18                        // dpu/task.c:111:18
	$lsl_add , r15, r7, r20, 2
	$lw , r15, r15, 0
	$lsl_add , r16, r8, r20, 2
	$lw , r16, r16, 0
	$lsl_add , r19, r9, r20, 2
	$lw , r19, r19, 0
	$lsl_add , r21, r10, r20, 2
	$lw , r21, r21, 0
	$loc,	1 111 15                        // dpu/task.c:111:15
	$add , r0, r15, r0
.Ltmp58:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  9
	$add , r0, r16, r0
.Ltmp59:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  10
	$add , r0, r19, r0
.Ltmp60:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  11
	$add , r0, r21, r0
.Ltmp61:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  12
	$loc,	1 111 18                        // dpu/task.c:111:18
	$lsl_add , r15, r11, r20, 2
	$lw , r15, r15, 0
	$lsl_add , r16, r12, r20, 2
	$lw , r16, r16, 0
	$lsl_add , r19, r13, r20, 2
	$lw , r19, r19, 0
	$lsl_add , r21, r18, r20, 2
	$lw , r21, r21, 0
	$loc,	1 111 15                        // dpu/task.c:111:15
	$add , r0, r15, r0
.Ltmp62:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  13
	$add , r0, r16, r0
.Ltmp63:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  14
	$add , r0, r19, r0
.Ltmp64:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  15
	$add , r0, r21, r0
.Ltmp65:
	//DEBUG_VALUE: b < -  $r0
	//DEBUG_VALUE: j < -  16
	$loc,	1 106 51 is_stmt 1              // dpu/task.c:106:51
	$add , r20, r20, 16
.Ltmp66:
	//DEBUG_VALUE: i < -  $r20
	$loc,	1 113 22                        // dpu/task.c:113:22
	$sw , r14, 0, r0
.Ltmp67:
	//DEBUG_VALUE: b < -  $r0
	$loc,	1 106 5                         // dpu/task.c:106:5
	$jltu , r20, r1, .LBB1_11
.Ltmp68:
.LBB1_12:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  undef
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 1
	$lw , r14, r22,  - 20
	$loc,	1 117 5 is_stmt 1               // dpu/task.c:117:5
	$move , r0, r14
	$call , r23, print_debug
.Ltmp69:
	$loc,	1 118 5                         // dpu/task.c:118:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp70:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 2
	$loc,	1 119 5 is_stmt 1               // dpu/task.c:119:5
	$move , r0, r14
	$call , r23, print_debug
.Ltmp71:
	$loc,	1 122 9                         // dpu/task.c:122:9
	$jneq , r14, 0, .LBB1_17
.Ltmp72:
// %bb.13:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	$loc,	1 0 9 is_stmt 0                 // dpu/task.c:0:9
	$move , r0, __sys_used_mram_end
	$move , r1, 2049
	$lw , r2, r22,  - 12
	$add , r16, r0, r2
.Ltmp73:
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  $r16
	$lw , r14, r22,  - 16
.Ltmp74:
	$loc,	1 124 13 is_stmt 1              // dpu/task.c:124:13
	$jgeu , r14, r1, .LBB1_14
.Ltmp75:
// %bb.18:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  $r16
	$loc,	1 0 13 is_stmt 0                // dpu/task.c:0:13
	$move , r15, 0
	$move , r1, 5
.Ltmp76:
	$loc,	1 125 9 is_stmt 1               // dpu/task.c:125:9
	$move , r0, r15
	$call , r23, print_debug
.Ltmp77:
	$loc,	1 0 9 is_stmt 0                 // dpu/task.c:0:9
	$move , r0,  - 1
.Ltmp78:
	//DEBUG_VALUE: mram_write:nb_of_bytes < -  $r14
	//DEBUG_VALUE: mram_write:to < -  $r16
	//DEBUG_VALUE: mram_write:from < -  $r17
	$loc,	5 53 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:53:24
	$lsr_add , r0, r0, r14, 3
	$lsl_add , r0, r17, r0, 24
	$sdma , r0, r16, 0
	$move , r1, 6
.Ltmp79:
	$loc,	1 127 13                        // dpu/task.c:127:13
	$move , r0, r15
	$call , r23, print_debug
.Ltmp80:
	$loc,	1 0 13 is_stmt 0                // dpu/task.c:0:13
	$jump , .LBB1_17
.Ltmp81:
.LBB1_14:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  $r16
	//DEBUG_VALUE: offset < -  0
	$loc,	1 130 79 is_stmt 1              // dpu/task.c:130:79
	$lw , r0, r22,  - 32
	$lsr , r0, r0, 9
	$and , r18, r0, 2097151
.Ltmp82:
	$loc,	1 130 13 is_stmt 0              // dpu/task.c:130:13
	$jeq , r18, 0, .LBB1_17
.Ltmp83:
// %bb.15:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main_kernel1:histo_dpu < -  $r17
	//DEBUG_VALUE: main_kernel1:mram_base_addr_histo < -  $r16
	//DEBUG_VALUE: offset < -  0
	$loc,	1 0 13                          // dpu/task.c:0:13
	$move , r15, 0
.Ltmp84:
.LBB1_16:                               // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: offset < -  undef
	$move , r1, 5
.Ltmp85:
	$loc,	1 132 17 is_stmt 1              // dpu/task.c:132:17
	$move , r0, r15
	$call , r23, print_debug
.Ltmp86:
	//DEBUG_VALUE: mram_write:nb_of_bytes < -  2048
	//DEBUG_VALUE: mram_write:from < -  undef
	//DEBUG_VALUE: mram_write:to < -  $r16
	$loc,	5 53 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:53:24
	$sdma , r17, r16, 255
	$move , r1, 6
.Ltmp87:
	$loc,	1 134 17                        // dpu/task.c:134:17
	$move , r0, r15
	$call , r23, print_debug
.Ltmp88:
	//DEBUG_VALUE: offset < -  [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	$loc,	1 130 50                        // dpu/task.c:130:50
	$add , r16, r16, 2048
.Ltmp89:
	$add , r17, r17, 2048
	$add , r18, r18,  - 1, nz, .LBB1_16
.Ltmp90:
.LBB1_17:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes_transfer < -  [DW_OP_constu 12, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 50 is_stmt 0                // dpu/task.c:0:50
	$move , r1, 4
	$loc,	1 137 5 is_stmt 1               // dpu/task.c:137:5
	$lw , r0, r22,  - 20
	$call , r23, print_debug
.Ltmp91:
	$loc,	1 138 5                         // dpu/task.c:138:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp92:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r0, 0
	$loc,	1 140 5 is_stmt 1               // dpu/task.c:140:5
	$ld , d20, r22,  - 64
	$ld , d18, r22,  - 56
	$ld , d16, r22,  - 48
	$ld , d14, r22,  - 40
	$ld , d22, r22,  - 8
.Ltmp93:
	$jump , r23
.Ltmp94:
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
	$loc,	1 40 0                          // dpu/task.c:40:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 8
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 0, d22
	$add , r22, r22, 8
.Ltmp95:
	$loc,	1 42 40 prologue_end            // dpu/task.c:42:40
	$move , r0, DPU_INPUT_ARGUMENTS
	$lw , r0, r0, 12
	$loc,	1 42 12 is_stmt 0               // dpu/task.c:42:12
	$lsl , r0, r0, 2
	$lw , r0, r0, kernels
	$call , r23, r0
.Ltmp96:
	$loc,	1 42 5                          // dpu/task.c:42:5
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp97:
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
	$zero,	16
	$size,	DPU_INPUT_ARGUMENTS, 16

	$type,	message,@object                 // @message
	$section,	%bss, message,"aw",@nobits
	$globl,	message
	$p2align,	2
message:
	$zero,	64
	$size,	message, 64

	$type,	histo_dpu,@object               // @histo_dpu
	$section,	%bss, histo_dpu,"aw",@nobits
	$globl,	histo_dpu
	$p2align,	2
histo_dpu:
	$long,	0
	$size,	histo_dpu, 4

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
	$long,	.Ltmp7 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc1:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp0 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp0 - .Lfunc_begin0
	$long,	.Ltmp7 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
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
	$long,	.Ltmp1 - .Lfunc_begin0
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
	$long,	.Ltmp1 - .Lfunc_begin0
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
	$long,	0
	$long,	0
.Ldebug_loc5:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Ltmp2 - .Lfunc_begin0
	$long,	.Ltmp4 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc6:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp10 - .Lfunc_begin1
	$long,	.Ltmp11 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	0
	$long,	0
.Ldebug_loc7:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp15 - .Lfunc_begin1
	$long,	.Ltmp49 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	100                             // DW_OP_reg20
	$long,	0
	$long,	0
.Ldebug_loc8:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp16 - .Lfunc_begin1
	$long,	.Ltmp17 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp17 - .Lfunc_begin1
	$long,	.Ltmp93 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	116                             //  - 12
	$long,	0
	$long,	0
.Ldebug_loc9:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp18 - .Lfunc_begin1
	$long,	.Ltmp29 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc10:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp73 - .Lfunc_begin1
	$long,	.Ltmp84 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
	$long,	0
	$long,	0
.Ldebug_loc11:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp19 - .Lfunc_begin1
	$long,	.Ltmp29 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	101                             // DW_OP_reg21
	$long,	0
	$long,	0
.Ldebug_loc12:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp21 - .Lfunc_begin1
	$long,	.Ltmp45 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc13:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp23 - .Lfunc_begin1
	$long,	.Ltmp48 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	98                              // DW_OP_reg18
	$long,	0
	$long,	0
.Ldebug_loc14:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp23 - .Lfunc_begin1
	$long,	.Ltmp26 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc15:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp45 - .Lfunc_begin1
	$long,	.Ltmp84 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc16:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp46 - .Lfunc_begin1
	$long,	.Ltmp49 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	108                             //  - 20
	$long,	.Ltmp49 - .Lfunc_begin1
	$long,	.Ltmp68 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	100                             // DW_OP_reg20
	$long,	0
	$long,	0
.Ldebug_loc17:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp49 - .Lfunc_begin1
	$long,	.Ltmp50 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp50 - .Lfunc_begin1
	$long,	.Ltmp51 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	49                              // DW_OP_lit1
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp51 - .Lfunc_begin1
	$long,	.Ltmp52 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	50                              // DW_OP_lit2
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp52 - .Lfunc_begin1
	$long,	.Ltmp53 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	51                              // DW_OP_lit3
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp53 - .Lfunc_begin1
	$long,	.Ltmp54 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	52                              // DW_OP_lit4
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp54 - .Lfunc_begin1
	$long,	.Ltmp55 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	53                              // DW_OP_lit5
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp55 - .Lfunc_begin1
	$long,	.Ltmp56 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	54                              // DW_OP_lit6
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp56 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	55                              // DW_OP_lit7
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp57 - .Lfunc_begin1
	$long,	.Ltmp58 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	56                              // DW_OP_lit8
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp58 - .Lfunc_begin1
	$long,	.Ltmp59 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	57                              // DW_OP_lit9
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp59 - .Lfunc_begin1
	$long,	.Ltmp60 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	58                              // DW_OP_lit10
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp60 - .Lfunc_begin1
	$long,	.Ltmp61 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	59                              // DW_OP_lit11
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp61 - .Lfunc_begin1
	$long,	.Ltmp62 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	60                              // DW_OP_lit12
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp62 - .Lfunc_begin1
	$long,	.Ltmp63 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	61                              // DW_OP_lit13
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp63 - .Lfunc_begin1
	$long,	.Ltmp64 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	62                              // DW_OP_lit14
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp64 - .Lfunc_begin1
	$long,	.Ltmp65 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	63                              // DW_OP_lit15
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp65 - .Lfunc_begin1
	$long,	.Ltmp68 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	64                              // DW_OP_lit16
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc18:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp49 - .Lfunc_begin1
	$long,	.Ltmp50 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp50 - .Lfunc_begin1
	$long,	.Ltmp53 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
	$long,	.Ltmp53 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	.Ltmp57 - .Lfunc_begin1
	$long,	.Ltmp68 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc19:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp81 - .Lfunc_begin1
	$long,	.Ltmp84 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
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
	$ascii,	"\211\202\001"                  // DW_TAG_GNU_call_site
	$byte,	0                               // DW_CHILDREN_no
	$ascii,	"\223B"                         // DW_AT_GNU_call_site_target
	$byte,	24                              // DW_FORM_exprloc
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	22                              // Abbreviation Code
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
	$byte,	23                              // Abbreviation Code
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
	$byte,	24                              // Abbreviation Code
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
	$byte,	25                              // Abbreviation Code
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
	$byte,	26                              // Abbreviation Code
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
	$byte,	27                              // Abbreviation Code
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
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	33                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	28                              // DW_AT_const_value
	$byte,	15                              // DW_FORM_udata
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
	$byte,	1                               // Abbrev [1] 0xb:0x494 DW_TAG_compile_unit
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
	$byte,	37                              // DW_AT_decl_line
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
	$long,	.Linfo_string15                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	32                              // DW_AT_decl_line
	$byte,	11                              // Abbrev [11] 0x78:0x35 DW_TAG_structure_type
	$byte,	16                              // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	24                              // DW_AT_decl_line
	$byte,	12                              // Abbrev [12] 0x7c:0xc DW_TAG_member
	$long,	.Linfo_string7                  // DW_AT_name
	$long,	173                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	25                              // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x88:0xc DW_TAG_member
	$long,	.Linfo_string10                 // DW_AT_name
	$long,	173                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
	$byte,	4                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x94:0xc DW_TAG_member
	$long,	.Linfo_string11                 // DW_AT_name
	$long,	173                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0xa0:0xc DW_TAG_member
	$long,	.Linfo_string12                 // DW_AT_name
	$long,	191                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	31                              // DW_AT_decl_line
	$byte,	12                              // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0xad:0xb DW_TAG_typedef
	$long,	184                             // DW_AT_type
	$long,	.Linfo_string9                  // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0xb8:0x7 DW_TAG_base_type
	$long,	.Linfo_string8                  // DW_AT_name
	$byte,	7                               // DW_AT_encoding
	$byte,	4                               // DW_AT_byte_size
	$byte,	13                              // Abbrev [13] 0xbf:0x19 DW_TAG_enumeration_type
	$long,	184                             // DW_AT_type
	$long,	.Linfo_string3                  // DW_AT_name
	$byte,	4                               // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	28                              // DW_AT_decl_line
	$byte,	14                              // Abbrev [14] 0xcb:0x6 DW_TAG_enumerator
	$long,	.Linfo_string13                 // DW_AT_name
	$byte,	0                               // DW_AT_const_value
	$byte,	14                              // Abbrev [14] 0xd1:0x6 DW_TAG_enumerator
	$long,	.Linfo_string14                 // DW_AT_name
	$byte,	1                               // DW_AT_const_value
	$byte,	0                               // End Of Children Mark
	$byte,	2                               // Abbrev [2] 0xd8:0x11 DW_TAG_variable
	$long,	.Linfo_string16                 // DW_AT_name
	$long,	233                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	message
	$byte,	3                               // Abbrev [3] 0xe9:0xc DW_TAG_array_type
	$long,	245                             // DW_AT_type
	$byte,	4                               // Abbrev [4] 0xee:0x6 DW_TAG_subrange_type
	$long,	84                              // DW_AT_type
	$byte,	16                              // DW_AT_count
	$byte,	0                               // End Of Children Mark
	$byte,	5                               // Abbrev [5] 0xf5:0x5 DW_TAG_pointer_type
	$long,	173                             // DW_AT_type
	$byte,	2                               // Abbrev [2] 0xfa:0x11 DW_TAG_variable
	$long,	.Linfo_string17                 // DW_AT_name
	$long,	245                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	20                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	histo_dpu
	$byte,	2                               // Abbrev [2] 0x10b:0x11 DW_TAG_variable
	$long,	.Linfo_string18                 // DW_AT_name
	$long,	284                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	23                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	__atomic_bit_barrier_my_barrier
	$byte,	10                              // Abbrev [10] 0x11c:0xb DW_TAG_typedef
	$long,	295                             // DW_AT_type
	$long,	.Linfo_string20                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	40                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0x127:0x7 DW_TAG_base_type
	$long,	.Linfo_string19                 // DW_AT_name
	$byte,	8                               // DW_AT_encoding
	$byte,	1                               // DW_AT_byte_size
	$byte,	15                              // Abbrev [15] 0x12e:0x1 DW_TAG_pointer_type
	$byte,	5                               // Abbrev [5] 0x12f:0x5 DW_TAG_pointer_type
	$long,	308                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x134:0x1 DW_TAG_const_type
	$byte,	17                              // Abbrev [17] 0x135:0x87 DW_TAG_subprogram
	$long,	.Lfunc_begin0                   // DW_AT_low_pc
	$long,	.Lfunc_end0 - .Lfunc_begin0       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string28                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
                                        // DW_AT_prototyped
                                        // DW_AT_external
	$byte,	18                              // Abbrev [18] 0x146:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc0                    // DW_AT_location
	$long,	.Linfo_string31                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
	$long,	245                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x155:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc1                    // DW_AT_location
	$long,	.Linfo_string11                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x164:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc2                    // DW_AT_location
	$long,	.Linfo_string32                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
	$long,	245                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x173:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc3                    // DW_AT_location
	$long,	.Linfo_string33                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x182:0x32 DW_TAG_lexical_block
	$long,	.Ltmp0                          // DW_AT_low_pc
	$long,	.Ltmp6 - .Ltmp0                   // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x18b:0xf DW_TAG_variable
	$long,	.Ldebug_loc4                    // DW_AT_location
	$long,	.Linfo_string34                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	28                              // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x19a:0x19 DW_TAG_lexical_block
	$long,	.Ltmp1                          // DW_AT_low_pc
	$long,	.Ltmp5 - .Ltmp1                   // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x1a3:0xf DW_TAG_variable
	$long,	.Ldebug_loc5                    // DW_AT_location
	$long,	.Linfo_string35                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	30                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	21                              // Abbrev [21] 0x1b4:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp3                          // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	22                              // Abbrev [22] 0x1bc:0xc DW_TAG_subprogram
	$long,	.Linfo_string21                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	456                             // DW_AT_type
	$byte,	1                               // DW_AT_inline
	$byte,	10                              // Abbrev [10] 0x1c8:0xb DW_TAG_typedef
	$long,	184                             // DW_AT_type
	$long,	.Linfo_string22                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	23                              // Abbrev [23] 0x1d3:0x2a DW_TAG_subprogram
	$long,	.Linfo_string23                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	24                              // Abbrev [24] 0x1db:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string24                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	303                             // DW_AT_type
	$byte,	24                              // Abbrev [24] 0x1e6:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string25                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	302                             // DW_AT_type
	$byte,	24                              // Abbrev [24] 0x1f1:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string26                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	23                              // Abbrev [23] 0x1fd:0x2a DW_TAG_subprogram
	$long,	.Linfo_string27                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	24                              // Abbrev [24] 0x205:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string24                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	303                             // DW_AT_type
	$byte,	24                              // Abbrev [24] 0x210:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string25                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	302                             // DW_AT_type
	$byte,	24                              // Abbrev [24] 0x21b:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string26                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	25                              // Abbrev [25] 0x227:0x25a DW_TAG_subprogram
	$long,	.Lfunc_begin1                   // DW_AT_low_pc
	$long,	.Lfunc_end1 - .Lfunc_begin1       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string29                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	46                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	20                              // Abbrev [20] 0x23c:0xf DW_TAG_variable
	$long,	.Ldebug_loc6                    // DW_AT_location
	$long,	.Linfo_string36                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x24b:0xf DW_TAG_variable
	$long,	.Ldebug_loc7                    // DW_AT_location
	$long,	.Linfo_string37                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	62                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x25a:0xf DW_TAG_variable
	$long,	.Ldebug_loc8                    // DW_AT_location
	$long,	.Linfo_string38                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	63                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x269:0xf DW_TAG_variable
	$long,	.Ldebug_loc9                    // DW_AT_location
	$long,	.Linfo_string11                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	64                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x278:0xf DW_TAG_variable
	$long,	.Ldebug_loc10                   // DW_AT_location
	$long,	.Linfo_string39                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	69                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x287:0xf DW_TAG_variable
	$long,	.Ldebug_loc11                   // DW_AT_location
	$long,	.Linfo_string40                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	67                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x296:0xf DW_TAG_variable
	$long,	.Ldebug_loc12                   // DW_AT_location
	$long,	.Linfo_string41                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	72                              // DW_AT_decl_line
	$long,	245                             // DW_AT_type
	$byte,	26                              // Abbrev [26] 0x2a5:0xb DW_TAG_variable
	$long,	.Linfo_string42                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	68                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2b0:0xf DW_TAG_variable
	$long,	.Ldebug_loc13                   // DW_AT_location
	$long,	.Linfo_string31                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	75                              // DW_AT_decl_line
	$long,	245                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x2bf:0xf DW_TAG_variable
	$long,	.Ldebug_loc15                   // DW_AT_location
	$long,	.Linfo_string17                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	104                             // DW_AT_decl_line
	$long,	245                             // DW_AT_type
	$byte,	27                              // Abbrev [27] 0x2ce:0x10 DW_TAG_inlined_subroutine
	$long,	444                             // DW_AT_abstract_origin
	$long,	.Ltmp9                          // DW_AT_low_pc
	$long,	.Ltmp11 - .Ltmp9                  // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	48                              // DW_AT_call_line
	$byte,	31                              // DW_AT_call_column
	$byte,	19                              // Abbrev [19] 0x2de:0x19 DW_TAG_lexical_block
	$long,	.Ltmp23                         // DW_AT_low_pc
	$long,	.Ltmp26 - .Ltmp23                 // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x2e7:0xf DW_TAG_variable
	$long,	.Ldebug_loc14                   // DW_AT_location
	$long,	.Linfo_string43                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	78                              // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	19                              // Abbrev [19] 0x2f7:0x4c DW_TAG_lexical_block
	$long,	.Ltmp27                         // DW_AT_low_pc
	$long,	.Ltmp41 - .Ltmp27                 // DW_AT_high_pc
	$byte,	28                              // Abbrev [28] 0x300:0xd DW_TAG_variable
	$byte,	1                               // DW_AT_location
	$byte,	101
	$long,	.Linfo_string44                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	84                              // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	29                              // Abbrev [29] 0x30d:0x35 DW_TAG_lexical_block
	$long,	.Ldebug_ranges0                 // DW_AT_ranges
	$byte,	26                              // Abbrev [26] 0x312:0xb DW_TAG_variable
	$long,	.Linfo_string45                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	88                              // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	30                              // Abbrev [30] 0x31d:0x24 DW_TAG_inlined_subroutine
	$long,	467                             // DW_AT_abstract_origin
	$long,	.Ltmp32                         // DW_AT_low_pc
	$long,	.Ltmp33 - .Ltmp32                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	91                              // DW_AT_call_line
	$byte,	9                               // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x32d:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	80
	$long,	475                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x334:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	97
	$long,	486                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x33b:0x5 DW_TAG_formal_parameter
	$long,	497                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	19                              // Abbrev [19] 0x343:0x47 DW_TAG_lexical_block
	$long,	.Ltmp46                         // DW_AT_low_pc
	$long,	.Ltmp68 - .Ltmp46                 // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x34c:0xf DW_TAG_variable
	$long,	.Ldebug_loc16                   // DW_AT_location
	$long,	.Linfo_string43                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	106                             // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	29                              // Abbrev [29] 0x35b:0x2e DW_TAG_lexical_block
	$long,	.Ldebug_ranges1                 // DW_AT_ranges
	$byte,	20                              // Abbrev [20] 0x360:0xf DW_TAG_variable
	$long,	.Ldebug_loc18                   // DW_AT_location
	$long,	.Linfo_string46                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	108                             // DW_AT_decl_line
	$long,	173                             // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x36f:0x19 DW_TAG_lexical_block
	$long,	.Ltmp47                         // DW_AT_low_pc
	$long,	.Ltmp65 - .Ltmp47                 // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x378:0xf DW_TAG_variable
	$long,	.Ldebug_loc17                   // DW_AT_location
	$long,	.Linfo_string34                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	109                             // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	30                              // Abbrev [30] 0x38a:0x26 DW_TAG_inlined_subroutine
	$long,	509                             // DW_AT_abstract_origin
	$long,	.Ltmp78                         // DW_AT_low_pc
	$long,	.Ltmp79 - .Ltmp78                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	126                             // DW_AT_call_line
	$byte,	13                              // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x39a:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	97
	$long,	517                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x3a1:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	96
	$long,	528                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x3a8:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	94
	$long,	539                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	19                              // Abbrev [19] 0x3b0:0x3d DW_TAG_lexical_block
	$long,	.Ltmp81                         // DW_AT_low_pc
	$long,	.Ltmp90 - .Ltmp81                 // DW_AT_high_pc
	$byte,	20                              // Abbrev [20] 0x3b9:0xf DW_TAG_variable
	$long,	.Ldebug_loc19                   // DW_AT_location
	$long,	.Linfo_string47                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	130                             // DW_AT_decl_line
	$long,	184                             // DW_AT_type
	$byte,	30                              // Abbrev [30] 0x3c8:0x24 DW_TAG_inlined_subroutine
	$long,	509                             // DW_AT_abstract_origin
	$long,	.Ltmp86                         // DW_AT_low_pc
	$long,	.Ltmp87 - .Ltmp86                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	133                             // DW_AT_call_line
	$byte,	17                              // DW_AT_call_column
	$byte,	32                              // Abbrev [32] 0x3d8:0x5 DW_TAG_formal_parameter
	$long,	517                             // DW_AT_abstract_origin
	$byte,	31                              // Abbrev [31] 0x3dd:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	96
	$long,	528                             // DW_AT_abstract_origin
	$byte,	33                              // Abbrev [33] 0x3e4:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\020"                      // DW_AT_const_value
	$long,	539                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	21                              // Abbrev [21] 0x3ed:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp12                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x3f4:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp13                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x3fb:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp14                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x402:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp20                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x409:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp22                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x410:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp26                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x417:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp31                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x41e:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp35                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x425:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp36                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x42c:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp42                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x433:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp43                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x43a:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp44                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x441:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp69                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x448:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp70                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x44f:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp71                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x456:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp77                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x45d:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp80                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x464:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp86                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x46b:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp88                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x472:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp91                         // DW_AT_low_pc
	$byte,	21                              // Abbrev [21] 0x479:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp92                         // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	25                              // Abbrev [25] 0x481:0x1d DW_TAG_subprogram
	$long,	.Lfunc_begin2                   // DW_AT_low_pc
	$long,	.Lfunc_end2 - .Lfunc_begin2       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string30                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	39                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	21                              // Abbrev [21] 0x496:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp96                         // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
.Ldebug_info_end0:
	$section,	%debug_ranges,"",@progbits
.Ldebug_ranges0:
	$long,	.Ltmp29
	$long,	.Ltmp36
	$long,	.Ltmp39
	$long,	.Ltmp41
	$long,	0
	$long,	0
.Ldebug_ranges1:
	$long,	.Ltmp47
	$long,	.Ltmp65
	$long,	.Ltmp66
	$long,	.Ltmp67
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
	$asciz,	"/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/HST - S" // string offset=117
.Linfo_string3:
	$asciz,	"kernels"                       // string offset=189
.Linfo_string4:
	$asciz,	"int"                           // string offset=197
.Linfo_string5:
	$asciz,	"__ARRAY_SIZE_TYPE__"           // string offset=201
.Linfo_string6:
	$asciz,	"DPU_INPUT_ARGUMENTS"           // string offset=221
.Linfo_string7:
	$asciz,	"size"                          // string offset=241
.Linfo_string8:
	$asciz,	"unsigned int"                  // string offset=246
.Linfo_string9:
	$asciz,	"uint32_t"                      // string offset=259
.Linfo_string10:
	$asciz,	"transfer_size"                 // string offset=268
.Linfo_string11:
	$asciz,	"bins"                          // string offset=282
.Linfo_string12:
	$asciz,	"kernel"                        // string offset=287
.Linfo_string13:
	$asciz,	"kernel1"                       // string offset=294
.Linfo_string14:
	$asciz,	"nr_kernels"                    // string offset=302
.Linfo_string15:
	$asciz,	"dpu_arguments_t"               // string offset=313
.Linfo_string16:
	$asciz,	"message"                       // string offset=329
.Linfo_string17:
	$asciz,	"histo_dpu"                     // string offset=337
.Linfo_string18:
	$asciz,	"__atomic_bit_barrier_my_barrier" // string offset=347
.Linfo_string19:
	$asciz,	"unsigned char"                 // string offset=379
.Linfo_string20:
	$asciz,	"uint8_t"                       // string offset=393
.Linfo_string21:
	$asciz,	"me"                            // string offset=401
.Linfo_string22:
	$asciz,	"sysname_t"                     // string offset=404
.Linfo_string23:
	$asciz,	"mram_read"                     // string offset=414
.Linfo_string24:
	$asciz,	"from"                          // string offset=424
.Linfo_string25:
	$asciz,	"to"                            // string offset=429
.Linfo_string26:
	$asciz,	"nb_of_bytes"                   // string offset=432
.Linfo_string27:
	$asciz,	"mram_write"                    // string offset=444
.Linfo_string28:
	$asciz,	"histogram"                     // string offset=455
.Linfo_string29:
	$asciz,	"main_kernel1"                  // string offset=465
.Linfo_string30:
	$asciz,	"main"                          // string offset=478
.Linfo_string31:
	$asciz,	"histo"                         // string offset=483
.Linfo_string32:
	$asciz,	"input"                         // string offset=489
.Linfo_string33:
	$asciz,	"l_size"                        // string offset=495
.Linfo_string34:
	$asciz,	"j"                             // string offset=502
.Linfo_string35:
	$asciz,	"d"                             // string offset=504
.Linfo_string36:
	$asciz,	"tasklet_id"                    // string offset=506
.Linfo_string37:
	$asciz,	"input_size_dpu_bytes"          // string offset=517
.Linfo_string38:
	$asciz,	"input_size_dpu_bytes_transfer" // string offset=538
.Linfo_string39:
	$asciz,	"mram_base_addr_histo"          // string offset=568
.Linfo_string40:
	$asciz,	"base_tasklet"                  // string offset=589
.Linfo_string41:
	$asciz,	"cache_A"                       // string offset=602
.Linfo_string42:
	$asciz,	"mram_base_addr_A"              // string offset=610
.Linfo_string43:
	$asciz,	"i"                             // string offset=627
.Linfo_string44:
	$asciz,	"byte_index"                    // string offset=629
.Linfo_string45:
	$asciz,	"l_size_bytes"                  // string offset=640
.Linfo_string46:
	$asciz,	"b"                             // string offset=653
.Linfo_string47:
	$asciz,	"offset"                        // string offset=655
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
