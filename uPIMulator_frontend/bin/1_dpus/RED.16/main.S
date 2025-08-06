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
	$file,	1 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/RED" "dpu/task.c"
	$file,	2 "/usr/bin/../share/upmem/include/stdlib" "stdint.h"
	$file,	3 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/RED" "dpu/../support/common.h"
	$section,	%text, timer_start,"ax",@progbits
	$globl,	timer_start                     //  -  -  Begin function timer_start
	$type,	timer_start,@function
timer_start:                            // @timer_start
.Lfunc_begin0:
	$file,	4 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/RED" "dpu/../support/cyclecount.h"
	$loc,	4 11 0                          // dpu/../support/cyclecount.h:11:0
	$cfi_sections, %debug_frame
	$cfi_startproc,
// %bb.0:
	//DEBUG_VALUE: timer_start:cycles < -  $r0
	$cfi_def_cfa_offset,  - 16
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 8, d22
	$add , r22, r22, 16
	$cfi_offset, 15,  - 16
	$cfi_offset, 14,  - 12
	$sd , r22,  - 16, d14
	$move , r14, r0
.Ltmp0:
	//DEBUG_VALUE: timer_start:cycles < -  $r14
	$loc,	4 12 21 prologue_end            // dpu/../support/cyclecount.h:12:21
	$call , r23, perfcounter_get
.Ltmp1:
	$loc,	4 12 19 is_stmt 0               // dpu/../support/cyclecount.h:12:19
	$sd , r14, 0, d0
	$loc,	4 13 1 is_stmt 1                // dpu/../support/cyclecount.h:13:1
	$ld , d14, r22,  - 16
.Ltmp2:
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp3:
.Lfunc_end0:
	$size,	timer_start, .Lfunc_end0 - timer_start
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, timer_start
	$long,	.Lfunc_begin0
	$byte,	16
	$section,	%text, timer_start,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, timer_stop,"ax",@progbits
	$globl,	timer_stop                      //  -  -  Begin function timer_stop
	$type,	timer_stop,@function
timer_stop:                             // @timer_stop
.Lfunc_begin1:
	$loc,	4 15 0                          // dpu/../support/cyclecount.h:15:0
	$cfi_startproc,
// %bb.0:
	//DEBUG_VALUE: timer_stop:cycles < -  $r0
	$cfi_def_cfa_offset,  - 16
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 8, d22
	$add , r22, r22, 16
	$cfi_offset, 15,  - 16
	$cfi_offset, 14,  - 12
	$sd , r22,  - 16, d14
	$move , r14, r0
.Ltmp4:
	//DEBUG_VALUE: timer_stop:cycles < -  $r14
	$loc,	4 16 19 prologue_end            // dpu/../support/cyclecount.h:16:19
	$call , r23, perfcounter_get
.Ltmp5:
	$loc,	4 16 17 is_stmt 0               // dpu/../support/cyclecount.h:16:17
	$sd , r14, 8, d0
	$loc,	4 17 20 is_stmt 1               // dpu/../support/cyclecount.h:17:20
	$call , r23, perfcounter_get
.Ltmp6:
	$loc,	4 17 18 is_stmt 0               // dpu/../support/cyclecount.h:17:18
	$sd , r14, 16, d0
	$loc,	4 18 66 is_stmt 1               // dpu/../support/cyclecount.h:18:66
	$ld , d2, r14, 0
	$loc,	4 18 45 is_stmt 0               // dpu/../support/cyclecount.h:18:45
	$ld , d4, r14, 8
	$loc,	4 18 72                         // dpu/../support/cyclecount.h:18:72
	$lsrx , r6, r2, 4
	$lsr_add , r7, r6, r3, 4
	$lsr , r6, r2, 4
	$loc,	4 18 96                         // dpu/../support/cyclecount.h:18:96
	$lsrx , r2, r0, 4
	$lsr_add , r3, r2, r1, 4
	$lsr , r2, r0, 4
	$lsrx , r0, r4, 3
	$lsr_add , r1, r0, r5, 3
	$lsr , r0, r4, 3
	$and , r1, r1, 4294967294
	$and , r0, r0, 0
	$loc,	4 18 102                        // dpu/../support/cyclecount.h:18:102
	$add , r3, r7, r3
	$addc , r2, r6, r2
	$loc,	4 18 79                         // dpu/../support/cyclecount.h:18:79
	$sub , r1, r1, r3
	$subc , r0, r0, r2
	$loc,	4 18 127                        // dpu/../support/cyclecount.h:18:127
	$lslx , r2, r1, 4
	$lsl_add , r2, r2, r0, 4
	$lsl , r3, r1, 4
	$and , r1, r3, 4294967280
	$and , r0, r2, 15
	$loc,	4 18 5                          // dpu/../support/cyclecount.h:18:5
	$ld , d14, r22,  - 16
.Ltmp7:
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp8:
.Lfunc_end1:
	$size,	timer_stop, .Lfunc_end1 - timer_stop
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, timer_stop
	$long,	.Lfunc_begin1
	$byte,	16
	$section,	%text, timer_stop,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, reduction,"ax",@progbits
	$globl,	reduction                       //  -  -  Begin function reduction
	$type,	reduction,@function
reduction:                              // @reduction
.Lfunc_begin2:
	$loc,	1 25 0 is_stmt 1                // dpu/task.c:25:0
	$cfi_startproc,
// %bb.0:
	//DEBUG_VALUE: reduction:input < -  $r0
	//DEBUG_VALUE: reduction:l_size < -  $r1
	$cfi_def_cfa_offset, 0
	$move , r2, r1
	$move , r3, r0
.Ltmp9:
	//DEBUG_VALUE: j < -  0
	//DEBUG_VALUE: reduction:output < -  0
	//DEBUG_VALUE: reduction:l_size < -  $r2
	//DEBUG_VALUE: reduction:input < -  $r3
	$move .s, d0, 0
.Ltmp10:
	$loc,	1 27 5 prologue_end             // dpu/task.c:27:5
	$jeq , r2, 0, .LBB2_2
.Ltmp11:
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: reduction:output < -  $d0
	//DEBUG_VALUE: j < -  undef
	$loc,	1 29 19                         // dpu/task.c:29:19
	$ld , d4, r3, 0
	$loc,	1 29 16 is_stmt 0               // dpu/task.c:29:16
	$add , r1, r5, r1
.Ltmp12:
	$addc , r0, r4, r0
.Ltmp13:
	//DEBUG_VALUE: j < -  [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	//DEBUG_VALUE: reduction:output < -  $d0
	$loc,	1 27 32 is_stmt 1               // dpu/task.c:27:32
	$add , r3, r3, 8
	$add , r2, r2,  - 1, nz, .LBB2_1
.Ltmp14:
.LBB2_2:
	$loc,	1 31 5                          // dpu/task.c:31:5
	$jump , r23
.Ltmp15:
.Lfunc_end2:
	$size,	reduction, .Lfunc_end2 - reduction
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, reduction
	$long,	.Lfunc_begin2
	$byte,	0
	$section,	%text, reduction,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main_kernel1,"ax",@progbits
	$globl,	main_kernel1                    //  -  -  Begin function main_kernel1
	$type,	main_kernel1,@function
main_kernel1:                           // @main_kernel1
.Lfunc_begin3:
	$loc,	1 49 0                          // dpu/task.c:49:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 56
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 48, d22
	$add , r22, r22, 56
	$cfi_offset, 15,  - 32
	$cfi_offset, 14,  - 28
.Ltmp16:
	$sd , r22,  - 32, d14
	$cfi_offset, 17,  - 40
	$cfi_offset, 16,  - 36
	$sd , r22,  - 40, d16
	$cfi_offset, 19,  - 48
	$cfi_offset, 18,  - 44
	$sd , r22,  - 48, d18
	$cfi_offset, 21,  - 56
	$cfi_offset, 20,  - 52
	$sd , r22,  - 56, d20
.Ltmp17:
	//DEBUG_VALUE: main_kernel1:tasklet_id < -  $r14
	$file,	5 "/usr/bin/../share/upmem/include/syslib" "defs.h"
	$loc,	5 35 12 prologue_end            // /usr/bin/../share/upmem/include/syslib/defs.h:35:12
	$move , r14, id, nz, .LBB3_2
.Ltmp18:
// %bb.1:
	$loc,	1 57 9                          // dpu/task.c:57:9
	$call , r23, mem_reset
.Ltmp19:
.LBB3_2:
	$loc,	1 64 5                          // dpu/task.c:64:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp20:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 3
	$loc,	1 65 6 is_stmt 1                // dpu/task.c:65:6
	$move , r0, r14
	$call , r23, print_debug
.Ltmp21:
	//DEBUG_VALUE: main_kernel1:result < -  undef
	$loc,	1 74 57                         // dpu/task.c:74:57
	$lw , r15, zero, DPU_INPUT_ARGUMENTS
.Ltmp22:
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r15
	$sw , r22,  - 24, r14
	$loc,	1 77 40                         // dpu/task.c:77:40
	$lsl , r17, r14, 11
.Ltmp23:
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r17
	$loc,	1 0 40 is_stmt 0                // dpu/task.c:0:40
	$move , r0, 2048
	$loc,	1 81 23 is_stmt 1               // dpu/task.c:81:23
	$call , r23, mem_alloc
.Ltmp24:
	$sw , r22,  - 20, r0
.Ltmp25:
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 23 is_stmt 0                // dpu/task.c:0:23
	$move .s, d18, 0
.Ltmp26:
	//DEBUG_VALUE: main_kernel1:mram_base_addr_A < -  undef
	//DEBUG_VALUE: byte_index < -  $r17
	//DEBUG_VALUE: main_kernel1:l_count < -  0
	$loc,	1 87 5 is_stmt 1                // dpu/task.c:87:5
	$jleu , r15, r17, .LBB3_7
.Ltmp27:
// %bb.3:
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r17
	//DEBUG_VALUE: main_kernel1:base_tasklet < -  $r17
	//DEBUG_VALUE: main_kernel1:input_size_dpu_bytes < -  $r15
	//DEBUG_VALUE: main_kernel1:l_count < -  0
	$add , r20, r17, 2048
	$move , r0, 0
	$lw , r1, r22,  - 24
	$lsl_sub , r21, r0, r1, 11
	$move .s, d18, 0
	$sw , r22,  - 16, r15
	$jump , .LBB3_4
.Ltmp28:
.LBB3_6:                                //   in Loop: Header=BB3_4 Depth=1
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r17
	//DEBUG_VALUE: main_kernel1:l_count < -  $d18
	$loc,	1 91 45                         // dpu/task.c:91:45
	$add , r14, r0, r21
.Ltmp29:
	//DEBUG_VALUE: l_size_bytes < -  undef
	$loc,	1 0 45 is_stmt 0                // dpu/task.c:0:45
	$move , r1, 5
	$lw , r15, r22,  - 24
	$loc,	1 92 9 is_stmt 1                // dpu/task.c:92:9
	$move , r0, r15
	$call , r23, print_debug
.Ltmp30:
	$loc,	1 95 62                         // dpu/task.c:95:62
	$move , r0, __sys_used_mram_end
	$add , r0, r17, r0
	$move , r1,  - 1
.Ltmp31:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  undef
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r0
	$file,	6 "/usr/bin/../share/upmem/include/syslib" "mram.h"
	$loc,	6 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$lsr_add , r1, r1, r14, 3
	$lw , r16, r22,  - 20
	$lsl_add , r1, r16, r1, 24
	$ldma , r1, r0, 0
	$move , r1, 6
.Ltmp32:
	$loc,	1 96 9                          // dpu/task.c:96:9
	$move , r0, r15
.Ltmp33:
	$call , r23, print_debug
.Ltmp34:
	$loc,	6 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$lsr , r1, r14, 3
.Ltmp35:
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 99 20                         // dpu/task.c:99:20
	$move , r0, r16
	$call , r23, reduction
.Ltmp36:
	$loc,	1 99 17 is_stmt 0               // dpu/task.c:99:17
	$add , r19, r1, r19
.Ltmp37:
	$addc , r18, r0, r18
.Ltmp38:
	//DEBUG_VALUE: main_kernel1:l_count < -  $d18
	$loc,	1 87 96 is_stmt 1               // dpu/task.c:87:96
	$add , r17, r17, 32768
.Ltmp39:
	//DEBUG_VALUE: byte_index < -  $r17
	$loc,	1 87 61 is_stmt 0               // dpu/task.c:87:61
	$add , r20, r20, 32768
	$add , r21, r21,  - 32768
	$lw , r15, r22,  - 16
.Ltmp40:
	$loc,	1 87 5                          // dpu/task.c:87:5
	$jleu , r15, r17, .LBB3_7
.Ltmp41:
.LBB3_4:                                // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r17
	//DEBUG_VALUE: main_kernel1:l_count < -  $d18
	//DEBUG_VALUE: byte_index < -  $r17
	$loc,	1 91 45 is_stmt 1               // dpu/task.c:91:45
	$move , r0, r15
	$jltu , r15, r20, .LBB3_6
.Ltmp42:
// %bb.5:                               //   in Loop: Header=BB3_4 Depth=1
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: byte_index < -  $r17
	//DEBUG_VALUE: main_kernel1:l_count < -  $d18
	$move , r0, r20, true, .LBB3_6
.Ltmp43:
.LBB3_7:
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 45 is_stmt 0                // dpu/task.c:0:45
	$lw , r14, r22,  - 24
	$loc,	1 104 5 is_stmt 1               // dpu/task.c:104:5
	$lsl , r16, r14, 3
	$loc,	1 104 25 is_stmt 0              // dpu/task.c:104:25
	$sd , r16, message, d18
	$loc,	1 144 5 is_stmt 1               // dpu/task.c:144:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp44:
	$loc,	1 145 9                         // dpu/task.c:145:9
	$jeq , r14, 0, .LBB3_8
.Ltmp45:
// %bb.9:
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 9 is_stmt 0                 // dpu/task.c:0:9
	$move , r1, 1
	$loc,	1 155 5 is_stmt 1               // dpu/task.c:155:5
	$move , r0, r14
	$call , r23, print_debug
.Ltmp46:
	$loc,	1 156 5                         // dpu/task.c:156:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp47:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 2
	$loc,	1 157 5 is_stmt 1               // dpu/task.c:157:5
	$move , r0, r14
	$call , r23, print_debug
.Ltmp48:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$jump , .LBB3_10
.Ltmp49:
.LBB3_8:
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$ld , d0, zero, message
	$move , r2, message
.Ltmp50:
	//DEBUG_VALUE: each_tasklet < -  1
	$loc,	1 149 27 is_stmt 1              // dpu/task.c:149:27
	$ld , d4, r2, 8
	$ld , d6, r2, 16
	$ld , d8, r2, 24
	$loc,	1 149 24 is_stmt 0              // dpu/task.c:149:24
	$add , r1, r1, r5
	$addc , r0, r0, r4
.Ltmp51:
	//DEBUG_VALUE: each_tasklet < -  2
	$add , r1, r1, r7
	$addc , r0, r0, r6
.Ltmp52:
	//DEBUG_VALUE: each_tasklet < -  3
	$add , r1, r1, r9
	$addc , r0, r0, r8
.Ltmp53:
	//DEBUG_VALUE: each_tasklet < -  4
	$loc,	1 149 27                        // dpu/task.c:149:27
	$ld , d4, r2, 32
	$ld , d6, r2, 40
	$ld , d8, r2, 48
	$ld , d10, r2, 56
	$loc,	1 149 24                        // dpu/task.c:149:24
	$add , r1, r1, r5
	$addc , r0, r0, r4
.Ltmp54:
	//DEBUG_VALUE: each_tasklet < -  5
	$add , r1, r1, r7
	$addc , r0, r0, r6
.Ltmp55:
	//DEBUG_VALUE: each_tasklet < -  6
	$add , r1, r1, r9
	$addc , r0, r0, r8
.Ltmp56:
	//DEBUG_VALUE: each_tasklet < -  7
	$add , r1, r1, r11
	$addc , r0, r0, r10
.Ltmp57:
	//DEBUG_VALUE: each_tasklet < -  8
	$loc,	1 149 27                        // dpu/task.c:149:27
	$ld , d4, r2, 64
	$ld , d6, r2, 72
	$ld , d8, r2, 80
	$ld , d10, r2, 88
	$loc,	1 149 24                        // dpu/task.c:149:24
	$add , r1, r1, r5
	$addc , r0, r0, r4
.Ltmp58:
	//DEBUG_VALUE: each_tasklet < -  9
	$add , r1, r1, r7
	$addc , r0, r0, r6
.Ltmp59:
	//DEBUG_VALUE: each_tasklet < -  10
	$add , r1, r1, r9
	$addc , r0, r0, r8
.Ltmp60:
	//DEBUG_VALUE: each_tasklet < -  11
	$add , r1, r1, r11
	$addc , r0, r0, r10
.Ltmp61:
	//DEBUG_VALUE: each_tasklet < -  12
	$loc,	1 149 27                        // dpu/task.c:149:27
	$ld , d4, r2, 96
	$ld , d6, r2, 104
	$ld , d8, r2, 112
	$ld , d2, r2, 120
	$loc,	1 149 24                        // dpu/task.c:149:24
	$add , r1, r1, r5
	$addc , r0, r0, r4
.Ltmp62:
	//DEBUG_VALUE: each_tasklet < -  13
	$add , r1, r1, r7
	$addc , r0, r0, r6
.Ltmp63:
	//DEBUG_VALUE: each_tasklet < -  14
	$add , r1, r1, r9
	$addc , r0, r0, r8
.Ltmp64:
	//DEBUG_VALUE: each_tasklet < -  15
	$add , r1, r1, r3
	$addc , r0, r0, r2
.Ltmp65:
	//DEBUG_VALUE: each_tasklet < -  16
	$sd , zero, message, d0
	$move , r15, 0
	$move , r1, 1
.Ltmp66:
	$loc,	1 155 5 is_stmt 1               // dpu/task.c:155:5
	$move , r0, r15
	$call , r23, print_debug
.Ltmp67:
	$loc,	1 156 5                         // dpu/task.c:156:5
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp68:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r1, 2
	$loc,	1 157 5 is_stmt 1               // dpu/task.c:157:5
	$move , r0, r15
	$call , r23, print_debug
.Ltmp69:
	$loc,	1 161 27                        // dpu/task.c:161:27
	$ld , d0, r16, message
	$loc,	1 161 25 is_stmt 0              // dpu/task.c:161:25
	$move , r2, DPU_RESULTS
	$sd , r2, 8, d0
.Ltmp70:
.LBB3_10:
	//DEBUG_VALUE: main_kernel1:cache_A < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	1 0 25                          // dpu/task.c:0:25
	$move , r1, 4
	$loc,	1 164 5 is_stmt 1               // dpu/task.c:164:5
	$move , r0, r14
	$call , r23, print_debug
.Ltmp71:
	$loc,	1 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r0, 0
	$loc,	1 170 5 is_stmt 1               // dpu/task.c:170:5
	$ld , d20, r22,  - 56
	$ld , d18, r22,  - 48
	$ld , d16, r22,  - 40
	$ld , d14, r22,  - 32
	$ld , d22, r22,  - 8
.Ltmp72:
	$jump , r23
.Ltmp73:
.Lfunc_end3:
	$size,	main_kernel1, .Lfunc_end3 - main_kernel1
	$cfi_endproc,
	$file,	7 "/usr/bin/../share/upmem/include/syslib" "sysdef.h"
	$section,	%stack_sizes,"o",@progbits,%text, main_kernel1
	$long,	.Lfunc_begin3
	$byte,	56
	$section,	%text, main_kernel1,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main,"ax",@progbits
	$globl,	main                            //  -  -  Begin function main
	$type,	main,@function
main:                                   // @main
.Lfunc_begin4:
	$loc,	1 42 0                          // dpu/task.c:42:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 8
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 0, d22
	$add , r22, r22, 8
.Ltmp74:
	$loc,	1 44 40 prologue_end            // dpu/task.c:44:40
	$move , r0, DPU_INPUT_ARGUMENTS
	$lw , r0, r0, 4
	$loc,	1 44 12 is_stmt 0               // dpu/task.c:44:12
	$lsl , r0, r0, 2
	$lw , r0, r0, kernels
	$call , r23, r0
.Ltmp75:
	$loc,	1 44 5                          // dpu/task.c:44:5
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp76:
.Lfunc_end4:
	$size,	main, .Lfunc_end4 - main
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, main
	$long,	.Lfunc_begin4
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

	$type,	DPU_RESULTS,@object             // @DPU_RESULTS
	$globl,	DPU_RESULTS
	$p2align,	3
DPU_RESULTS:
	$zero,	256
	$size,	DPU_RESULTS, 256

	$type,	message,@object                 // @message
	$section,	%bss, message,"aw",@nobits
	$globl,	message
	$p2align,	3
message:
	$zero,	128
	$size,	message, 128

	$type,	__atomic_bit_barrier_my_barrier,@object // @__atomic_bit_barrier_my_barrier
	$section,	%atomic,"aw",@progbits
	$globl,	__atomic_bit_barrier_my_barrier
__atomic_bit_barrier_my_barrier:
	$byte,	0                               // 0x0
	$size,	__atomic_bit_barrier_my_barrier, 1

	$file,	8 "/usr/bin/../share/upmem/include/syslib" "perfcounter.h"
	$section,	%debug_loc,"",@progbits
.Ldebug_loc0:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp0 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp0 - .Lfunc_begin0
	$long,	.Ltmp2 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc1:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Lfunc_begin1 - .Lfunc_begin1
	$long,	.Ltmp4 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp4 - .Lfunc_begin1
	$long,	.Ltmp7 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc2:
	$long,	 - 1
	$long,	.Lfunc_begin2                   //   base address
	$long,	.Lfunc_begin2 - .Lfunc_begin2
	$long,	.Ltmp9 - .Lfunc_begin2
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp9 - .Lfunc_begin2
	$long,	.Ltmp11 - .Lfunc_begin2
	$short,	1                               // Loc expr size
	$byte,	83                              // DW_OP_reg3
	$long,	0
	$long,	0
.Ldebug_loc3:
	$long,	 - 1
	$long,	.Lfunc_begin2                   //   base address
	$long,	.Lfunc_begin2 - .Lfunc_begin2
	$long,	.Ltmp9 - .Lfunc_begin2
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp9 - .Lfunc_begin2
	$long,	.Ltmp11 - .Lfunc_begin2
	$short,	1                               // Loc expr size
	$byte,	82                              // DW_OP_reg2
	$long,	0
	$long,	0
.Ldebug_loc4:
	$long,	 - 1
	$long,	.Lfunc_begin2                   //   base address
	$long,	.Ltmp9 - .Lfunc_begin2
	$long,	.Ltmp11 - .Lfunc_begin2
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc5:
	$long,	 - 1
	$long,	.Lfunc_begin2                   //   base address
	$long,	.Ltmp9 - .Lfunc_begin2
	$long,	.Ltmp11 - .Lfunc_begin2
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp11 - .Lfunc_begin2
	$long,	.Ltmp12 - .Lfunc_begin2
	$short,	6                               // Loc expr size
	$byte,	81                              // sub - register DW_OP_reg1
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$byte,	80                              // sub - register DW_OP_reg0
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$long,	.Ltmp13 - .Lfunc_begin2
	$long,	.Ltmp14 - .Lfunc_begin2
	$short,	6                               // Loc expr size
	$byte,	81                              // sub - register DW_OP_reg1
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$byte,	80                              // sub - register DW_OP_reg0
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$long,	0
	$long,	0
.Ldebug_loc6:
	$long,	 - 1
	$long,	.Lfunc_begin3                   //   base address
	$long,	.Ltmp17 - .Lfunc_begin3
	$long,	.Ltmp18 - .Lfunc_begin3
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc7:
	$long,	 - 1
	$long,	.Lfunc_begin3                   //   base address
	$long,	.Ltmp22 - .Lfunc_begin3
	$long,	.Ltmp28 - .Lfunc_begin3
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	0
	$long,	0
.Ldebug_loc8:
	$long,	 - 1
	$long,	.Lfunc_begin3                   //   base address
	$long,	.Ltmp23 - .Lfunc_begin3
	$long,	.Ltmp28 - .Lfunc_begin3
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc9:
	$long,	 - 1
	$long,	.Lfunc_begin3                   //   base address
	$long,	.Ltmp25 - .Lfunc_begin3
	$long,	.Ltmp72 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	108                             //  - 20
	$long,	0
	$long,	0
.Ldebug_loc10:
	$long,	 - 1
	$long,	.Lfunc_begin3                   //   base address
	$long,	.Ltmp26 - .Lfunc_begin3
	$long,	.Ltmp28 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp28 - .Lfunc_begin3
	$long,	.Ltmp37 - .Lfunc_begin3
	$short,	6                               // Loc expr size
	$byte,	99                              // sub - register DW_OP_reg19
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$byte,	98                              // sub - register DW_OP_reg18
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$long,	.Ltmp38 - .Lfunc_begin3
	$long,	.Ltmp43 - .Lfunc_begin3
	$short,	6                               // Loc expr size
	$byte,	99                              // sub - register DW_OP_reg19
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$byte,	98                              // sub - register DW_OP_reg18
	$byte,	147                             // DW_OP_piece
	$byte,	4                               // 4
	$long,	0
	$long,	0
.Ldebug_loc11:
	$long,	 - 1
	$long,	.Lfunc_begin3                   //   base address
	$long,	.Ltmp31 - .Lfunc_begin3
	$long,	.Ltmp33 - .Lfunc_begin3
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc12:
	$long,	 - 1
	$long,	.Lfunc_begin3                   //   base address
	$long,	.Ltmp50 - .Lfunc_begin3
	$long,	.Ltmp51 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	49                              // DW_OP_lit1
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp51 - .Lfunc_begin3
	$long,	.Ltmp52 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	50                              // DW_OP_lit2
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp52 - .Lfunc_begin3
	$long,	.Ltmp53 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	51                              // DW_OP_lit3
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp53 - .Lfunc_begin3
	$long,	.Ltmp54 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	52                              // DW_OP_lit4
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp54 - .Lfunc_begin3
	$long,	.Ltmp55 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	53                              // DW_OP_lit5
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp55 - .Lfunc_begin3
	$long,	.Ltmp56 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	54                              // DW_OP_lit6
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp56 - .Lfunc_begin3
	$long,	.Ltmp57 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	55                              // DW_OP_lit7
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp57 - .Lfunc_begin3
	$long,	.Ltmp58 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	56                              // DW_OP_lit8
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp58 - .Lfunc_begin3
	$long,	.Ltmp59 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	57                              // DW_OP_lit9
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp59 - .Lfunc_begin3
	$long,	.Ltmp60 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	58                              // DW_OP_lit10
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp60 - .Lfunc_begin3
	$long,	.Ltmp61 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	59                              // DW_OP_lit11
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp61 - .Lfunc_begin3
	$long,	.Ltmp62 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	60                              // DW_OP_lit12
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp62 - .Lfunc_begin3
	$long,	.Ltmp63 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	61                              // DW_OP_lit13
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp63 - .Lfunc_begin3
	$long,	.Ltmp64 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	62                              // DW_OP_lit14
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp64 - .Lfunc_begin3
	$long,	.Ltmp65 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	63                              // DW_OP_lit15
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp65 - .Lfunc_begin3
	$long,	.Ltmp70 - .Lfunc_begin3
	$short,	2                               // Loc expr size
	$byte,	64                              // DW_OP_lit16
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
	$ascii,	"\211\202\001"                  // DW_TAG_GNU_call_site
	$byte,	0                               // DW_CHILDREN_no
	$ascii,	"\223B"                         // DW_AT_GNU_call_site_target
	$byte,	24                              // DW_FORM_exprloc
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	20                              // Abbreviation Code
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
	$byte,	21                              // Abbreviation Code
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
	$byte,	22                              // Abbreviation Code
	$byte,	11                              // DW_TAG_lexical_block
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	18                              // DW_AT_high_pc
	$byte,	6                               // DW_FORM_data4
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
	$byte,	85                              // DW_AT_ranges
	$byte,	23                              // DW_FORM_sec_offset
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
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	32                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	24                              // DW_FORM_exprloc
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	33                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	34                              // Abbreviation Code
	$byte,	19                              // DW_TAG_structure_type
	$byte,	1                               // DW_CHILDREN_yes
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
	$byte,	0                               // EOM(3)
	$section,	%debug_info,"",@progbits
.Lcu_begin0:
	$long,	.Ldebug_info_end0 - .Ldebug_info_start0 // Length of Unit
.Ldebug_info_start0:
	$short,	4                               // DWARF version number
	$long,	%debug_abbrev                   // Offset Into Abbrev. Section
	$byte,	4                               // Address Size (in bytes)
	$byte,	1                               // Abbrev [1] 0xb:0x42e DW_TAG_compile_unit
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
	$byte,	39                              // DW_AT_decl_line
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
	$long,	.Linfo_string16                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	49                              // DW_AT_decl_line
	$byte,	11                              // Abbrev [11] 0x78:0x29 DW_TAG_structure_type
	$byte,	16                              // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	42                              // DW_AT_decl_line
	$byte,	12                              // Abbrev [12] 0x7c:0xc DW_TAG_member
	$long,	.Linfo_string7                  // DW_AT_name
	$long,	161                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	43                              // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x88:0xc DW_TAG_member
	$long,	.Linfo_string10                 // DW_AT_name
	$long,	179                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	47                              // DW_AT_decl_line
	$byte,	4                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x94:0xc DW_TAG_member
	$long,	.Linfo_string13                 // DW_AT_name
	$long,	204                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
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
	$byte,	44                              // DW_AT_decl_line
	$byte,	14                              // Abbrev [14] 0xbf:0x6 DW_TAG_enumerator
	$long,	.Linfo_string11                 // DW_AT_name
	$byte,	0                               // DW_AT_const_value
	$byte,	14                              // Abbrev [14] 0xc5:0x6 DW_TAG_enumerator
	$long,	.Linfo_string12                 // DW_AT_name
	$byte,	1                               // DW_AT_const_value
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0xcc:0xb DW_TAG_typedef
	$long,	215                             // DW_AT_type
	$long,	.Linfo_string15                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0xd7:0x7 DW_TAG_base_type
	$long,	.Linfo_string14                 // DW_AT_name
	$byte,	5                               // DW_AT_encoding
	$byte,	8                               // DW_AT_byte_size
	$byte,	9                               // Abbrev [9] 0xde:0x12 DW_TAG_variable
	$long,	.Linfo_string17                 // DW_AT_name
	$long,	240                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_alignment
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	DPU_RESULTS
	$byte,	3                               // Abbrev [3] 0xf0:0xc DW_TAG_array_type
	$long,	252                             // DW_AT_type
	$byte,	4                               // Abbrev [4] 0xf5:0x6 DW_TAG_subrange_type
	$long,	84                              // DW_AT_type
	$byte,	16                              // DW_AT_count
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0xfc:0xb DW_TAG_typedef
	$long,	263                             // DW_AT_type
	$long,	.Linfo_string21                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	54                              // DW_AT_decl_line
	$byte,	11                              // Abbrev [11] 0x107:0x1d DW_TAG_structure_type
	$byte,	16                              // DW_AT_byte_size
	$byte,	3                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$byte,	12                              // Abbrev [12] 0x10b:0xc DW_TAG_member
	$long,	.Linfo_string18                 // DW_AT_name
	$long,	292                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	52                              // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x117:0xc DW_TAG_member
	$long,	.Linfo_string13                 // DW_AT_name
	$long,	204                             // DW_AT_type
	$byte,	3                               // DW_AT_decl_file
	$byte,	53                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0x124:0xb DW_TAG_typedef
	$long,	303                             // DW_AT_type
	$long,	.Linfo_string20                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	53                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0x12f:0x7 DW_TAG_base_type
	$long,	.Linfo_string19                 // DW_AT_name
	$byte,	7                               // DW_AT_encoding
	$byte,	8                               // DW_AT_byte_size
	$byte,	2                               // Abbrev [2] 0x136:0x11 DW_TAG_variable
	$long,	.Linfo_string22                 // DW_AT_name
	$long,	327                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	21                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	message
	$byte,	3                               // Abbrev [3] 0x147:0xc DW_TAG_array_type
	$long,	204                             // DW_AT_type
	$byte,	4                               // Abbrev [4] 0x14c:0x6 DW_TAG_subrange_type
	$long,	84                              // DW_AT_type
	$byte,	16                              // DW_AT_count
	$byte,	0                               // End Of Children Mark
	$byte,	2                               // Abbrev [2] 0x153:0x11 DW_TAG_variable
	$long,	.Linfo_string23                 // DW_AT_name
	$long,	356                             // DW_AT_type
                                        // DW_AT_external
	$byte,	1                               // DW_AT_decl_file
	$byte,	35                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	__atomic_bit_barrier_my_barrier
	$byte,	10                              // Abbrev [10] 0x164:0xb DW_TAG_typedef
	$long,	367                             // DW_AT_type
	$long,	.Linfo_string25                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	40                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0x16f:0x7 DW_TAG_base_type
	$long,	.Linfo_string24                 // DW_AT_name
	$byte,	8                               // DW_AT_encoding
	$byte,	1                               // DW_AT_byte_size
	$byte,	15                              // Abbrev [15] 0x176:0x1 DW_TAG_pointer_type
	$byte,	5                               // Abbrev [5] 0x177:0x5 DW_TAG_pointer_type
	$long,	204                             // DW_AT_type
	$byte,	5                               // Abbrev [5] 0x17c:0x5 DW_TAG_pointer_type
	$long,	385                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x181:0x1 DW_TAG_const_type
	$byte,	17                              // Abbrev [17] 0x182:0x28 DW_TAG_subprogram
	$long,	.Lfunc_begin0                   // DW_AT_low_pc
	$long,	.Lfunc_end0 - .Lfunc_begin0       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string32                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	11                              // DW_AT_decl_line
                                        // DW_AT_prototyped
                                        // DW_AT_external
	$byte,	18                              // Abbrev [18] 0x193:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc0                    // DW_AT_location
	$long,	.Linfo_string18                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	11                              // DW_AT_decl_line
	$long,	1003                            // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x1a2:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp1                          // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	20                              // Abbrev [20] 0x1aa:0x33 DW_TAG_subprogram
	$long,	.Lfunc_begin1                   // DW_AT_low_pc
	$long,	.Lfunc_end1 - .Lfunc_begin1       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string33                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	15                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	292                             // DW_AT_type
                                        // DW_AT_external
	$byte,	18                              // Abbrev [18] 0x1bf:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc1                    // DW_AT_location
	$long,	.Linfo_string18                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	15                              // DW_AT_decl_line
	$long,	1003                            // DW_AT_type
	$byte,	19                              // Abbrev [19] 0x1ce:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp5                          // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x1d5:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp6                          // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	20                              // Abbrev [20] 0x1dd:0x5c DW_TAG_subprogram
	$long,	.Lfunc_begin2                   // DW_AT_low_pc
	$long,	.Lfunc_end2 - .Lfunc_begin2       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string34                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	24                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	204                             // DW_AT_type
                                        // DW_AT_external
	$byte,	18                              // Abbrev [18] 0x1f2:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc2                    // DW_AT_location
	$long,	.Linfo_string42                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	24                              // DW_AT_decl_line
	$long,	375                             // DW_AT_type
	$byte,	18                              // Abbrev [18] 0x201:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc3                    // DW_AT_location
	$long,	.Linfo_string43                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	24                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	21                              // Abbrev [21] 0x210:0xf DW_TAG_variable
	$long,	.Ldebug_loc5                    // DW_AT_location
	$long,	.Linfo_string45                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	26                              // DW_AT_decl_line
	$long,	204                             // DW_AT_type
	$byte,	22                              // Abbrev [22] 0x21f:0x19 DW_TAG_lexical_block
	$long,	.Ltmp10                         // DW_AT_low_pc
	$long,	.Ltmp14 - .Ltmp10                 // DW_AT_high_pc
	$byte,	21                              // Abbrev [21] 0x228:0xf DW_TAG_variable
	$long,	.Ldebug_loc4                    // DW_AT_location
	$long,	.Linfo_string44                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	23                              // Abbrev [23] 0x239:0xc DW_TAG_subprogram
	$long,	.Linfo_string26                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	581                             // DW_AT_type
	$byte,	1                               // DW_AT_inline
	$byte,	10                              // Abbrev [10] 0x245:0xb DW_TAG_typedef
	$long,	172                             // DW_AT_type
	$long,	.Linfo_string27                 // DW_AT_name
	$byte,	7                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	24                              // Abbrev [24] 0x250:0x2a DW_TAG_subprogram
	$long,	.Linfo_string28                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	25                              // Abbrev [25] 0x258:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string29                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	380                             // DW_AT_type
	$byte,	25                              // Abbrev [25] 0x263:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string30                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	374                             // DW_AT_type
	$byte,	25                              // Abbrev [25] 0x26e:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string31                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	20                              // Abbrev [20] 0x27a:0x154 DW_TAG_subprogram
	$long,	.Lfunc_begin3                   // DW_AT_low_pc
	$long,	.Lfunc_end3 - .Lfunc_begin3       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string35                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	21                              // Abbrev [21] 0x28f:0xf DW_TAG_variable
	$long,	.Ldebug_loc6                    // DW_AT_location
	$long,	.Linfo_string46                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	50                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	26                              // Abbrev [26] 0x29e:0xb DW_TAG_variable
	$long,	.Linfo_string47                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	67                              // DW_AT_decl_line
	$long,	1075                            // DW_AT_type
	$byte,	21                              // Abbrev [21] 0x2a9:0xf DW_TAG_variable
	$long,	.Ldebug_loc7                    // DW_AT_location
	$long,	.Linfo_string48                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	74                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	21                              // Abbrev [21] 0x2b8:0xf DW_TAG_variable
	$long,	.Ldebug_loc8                    // DW_AT_location
	$long,	.Linfo_string49                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	77                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	21                              // Abbrev [21] 0x2c7:0xf DW_TAG_variable
	$long,	.Ldebug_loc9                    // DW_AT_location
	$long,	.Linfo_string50                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	81                              // DW_AT_decl_line
	$long,	375                             // DW_AT_type
	$byte,	26                              // Abbrev [26] 0x2d6:0xb DW_TAG_variable
	$long,	.Linfo_string51                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	78                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	21                              // Abbrev [21] 0x2e1:0xf DW_TAG_variable
	$long,	.Ldebug_loc10                   // DW_AT_location
	$long,	.Linfo_string53                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	84                              // DW_AT_decl_line
	$long,	204                             // DW_AT_type
	$byte,	27                              // Abbrev [27] 0x2f0:0x10 DW_TAG_inlined_subroutine
	$long,	569                             // DW_AT_abstract_origin
	$long,	.Ltmp16                         // DW_AT_low_pc
	$long,	.Ltmp18 - .Ltmp16                 // DW_AT_high_pc
	$byte,	1                               // DW_AT_call_file
	$byte,	50                              // DW_AT_call_line
	$byte,	31                              // DW_AT_call_column
	$byte,	22                              // Abbrev [22] 0x300:0x4b DW_TAG_lexical_block
	$long,	.Ltmp26                         // DW_AT_low_pc
	$long,	.Ltmp43 - .Ltmp26                 // DW_AT_high_pc
	$byte,	28                              // Abbrev [28] 0x309:0xd DW_TAG_variable
	$byte,	1                               // DW_AT_location
	$byte,	97
	$long,	.Linfo_string52                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	87                              // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	29                              // Abbrev [29] 0x316:0x34 DW_TAG_lexical_block
	$long,	.Ldebug_ranges1                 // DW_AT_ranges
	$byte,	26                              // Abbrev [26] 0x31b:0xb DW_TAG_variable
	$long,	.Linfo_string54                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	91                              // DW_AT_decl_line
	$long,	161                             // DW_AT_type
	$byte,	30                              // Abbrev [30] 0x326:0x23 DW_TAG_inlined_subroutine
	$long,	592                             // DW_AT_abstract_origin
	$long,	.Ldebug_ranges0                 // DW_AT_ranges
	$byte,	1                               // DW_AT_call_file
	$byte,	95                              // DW_AT_call_line
	$byte,	9                               // DW_AT_call_column
	$byte,	31                              // Abbrev [31] 0x332:0x9 DW_TAG_formal_parameter
	$long,	.Ldebug_loc11                   // DW_AT_location
	$long,	600                             // DW_AT_abstract_origin
	$byte,	32                              // Abbrev [32] 0x33b:0x8 DW_TAG_formal_parameter
	$byte,	2                               // DW_AT_location
	$byte,	145
	$byte,	108
	$long,	611                             // DW_AT_abstract_origin
	$byte,	33                              // Abbrev [33] 0x343:0x5 DW_TAG_formal_parameter
	$long,	622                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	22                              // Abbrev [22] 0x34b:0x19 DW_TAG_lexical_block
	$long,	.Ltmp50                         // DW_AT_low_pc
	$long,	.Ltmp66 - .Ltmp50                 // DW_AT_high_pc
	$byte,	21                              // Abbrev [21] 0x354:0xf DW_TAG_variable
	$long,	.Ldebug_loc12                   // DW_AT_location
	$long,	.Linfo_string55                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	147                             // DW_AT_decl_line
	$long,	172                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	19                              // Abbrev [19] 0x364:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp19                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x36b:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp20                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x372:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp21                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x379:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp24                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x380:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp30                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x387:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp34                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x38e:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp36                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x395:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp44                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x39c:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp46                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x3a3:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp47                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x3aa:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp48                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x3b1:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp67                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x3b8:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp68                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x3bf:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp69                         // DW_AT_low_pc
	$byte,	19                              // Abbrev [19] 0x3c6:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp71                         // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	20                              // Abbrev [20] 0x3ce:0x1d DW_TAG_subprogram
	$long,	.Lfunc_begin4                   // DW_AT_low_pc
	$long,	.Lfunc_end4 - .Lfunc_begin4       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string36                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	41                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$long,	77                              // DW_AT_type
                                        // DW_AT_external
	$byte,	19                              // Abbrev [19] 0x3e3:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp75                         // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	5                               // Abbrev [5] 0x3eb:0x5 DW_TAG_pointer_type
	$long,	1008                            // DW_AT_type
	$byte,	10                              // Abbrev [10] 0x3f0:0xb DW_TAG_typedef
	$long,	1019                            // DW_AT_type
	$long,	.Linfo_string41                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	9                               // DW_AT_decl_line
	$byte,	34                              // Abbrev [34] 0x3fb:0x2d DW_TAG_structure_type
	$long,	.Linfo_string41                 // DW_AT_name
	$byte,	24                              // DW_AT_byte_size
	$byte,	4                               // DW_AT_decl_file
	$byte,	4                               // DW_AT_decl_line
	$byte,	12                              // Abbrev [12] 0x403:0xc DW_TAG_member
	$long,	.Linfo_string37                 // DW_AT_name
	$long,	1064                            // DW_AT_type
	$byte,	4                               // DW_AT_decl_file
	$byte,	5                               // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x40f:0xc DW_TAG_member
	$long,	.Linfo_string39                 // DW_AT_name
	$long,	1064                            // DW_AT_type
	$byte,	4                               // DW_AT_decl_file
	$byte,	6                               // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	12                              // Abbrev [12] 0x41b:0xc DW_TAG_member
	$long,	.Linfo_string40                 // DW_AT_name
	$long,	1064                            // DW_AT_type
	$byte,	4                               // DW_AT_decl_file
	$byte,	7                               // DW_AT_decl_line
	$byte,	16                              // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	10                              // Abbrev [10] 0x428:0xb DW_TAG_typedef
	$long,	292                             // DW_AT_type
	$long,	.Linfo_string38                 // DW_AT_name
	$byte,	8                               // DW_AT_decl_file
	$byte,	22                              // DW_AT_decl_line
	$byte,	5                               // Abbrev [5] 0x433:0x5 DW_TAG_pointer_type
	$long,	252                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
.Ldebug_info_end0:
	$section,	%debug_ranges,"",@progbits
.Ldebug_ranges0:
	$long,	.Ltmp31
	$long,	.Ltmp32
	$long,	.Ltmp34
	$long,	.Ltmp35
	$long,	0
	$long,	0
.Ldebug_ranges1:
	$long,	.Ltmp28
	$long,	.Ltmp38
	$long,	.Ltmp41
	$long,	.Ltmp43
	$long,	0
	$long,	0
.Ldebug_ranges2:
	$long,	.Lfunc_begin0
	$long,	.Lfunc_end0
	$long,	.Lfunc_begin1
	$long,	.Lfunc_end1
	$long,	.Lfunc_begin2
	$long,	.Lfunc_end2
	$long,	.Lfunc_begin3
	$long,	.Lfunc_end3
	$long,	.Lfunc_begin4
	$long,	.Lfunc_end4
	$long,	0
	$long,	0
	$section,	%debug_str,"MS",@progbits,1
.Linfo_string0:
	$asciz,	"clang version 12.0.0 (https://github.com/upmem/llvm - project.git d36425841d9a4d1420b7aa155675f6ae8bcf9f08)" // string offset=0
.Linfo_string1:
	$asciz,	"dpu/task.c"                    // string offset=106
.Linfo_string2:
	$asciz,	"/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/RED" // string offset=117
.Linfo_string3:
	$asciz,	"kernels"                       // string offset=187
.Linfo_string4:
	$asciz,	"int"                           // string offset=195
.Linfo_string5:
	$asciz,	"__ARRAY_SIZE_TYPE__"           // string offset=199
.Linfo_string6:
	$asciz,	"DPU_INPUT_ARGUMENTS"           // string offset=219
.Linfo_string7:
	$asciz,	"size"                          // string offset=239
.Linfo_string8:
	$asciz,	"unsigned int"                  // string offset=244
.Linfo_string9:
	$asciz,	"uint32_t"                      // string offset=257
.Linfo_string10:
	$asciz,	"kernel"                        // string offset=266
.Linfo_string11:
	$asciz,	"kernel1"                       // string offset=273
.Linfo_string12:
	$asciz,	"nr_kernels"                    // string offset=281
.Linfo_string13:
	$asciz,	"t_count"                       // string offset=292
.Linfo_string14:
	$asciz,	"long long int"                 // string offset=300
.Linfo_string15:
	$asciz,	"int64_t"                       // string offset=314
.Linfo_string16:
	$asciz,	"dpu_arguments_t"               // string offset=322
.Linfo_string17:
	$asciz,	"DPU_RESULTS"                   // string offset=338
.Linfo_string18:
	$asciz,	"cycles"                        // string offset=350
.Linfo_string19:
	$asciz,	"long unsigned int"             // string offset=357
.Linfo_string20:
	$asciz,	"uint64_t"                      // string offset=375
.Linfo_string21:
	$asciz,	"dpu_results_t"                 // string offset=384
.Linfo_string22:
	$asciz,	"message"                       // string offset=398
.Linfo_string23:
	$asciz,	"__atomic_bit_barrier_my_barrier" // string offset=406
.Linfo_string24:
	$asciz,	"unsigned char"                 // string offset=438
.Linfo_string25:
	$asciz,	"uint8_t"                       // string offset=452
.Linfo_string26:
	$asciz,	"me"                            // string offset=460
.Linfo_string27:
	$asciz,	"sysname_t"                     // string offset=463
.Linfo_string28:
	$asciz,	"mram_read"                     // string offset=473
.Linfo_string29:
	$asciz,	"from"                          // string offset=483
.Linfo_string30:
	$asciz,	"to"                            // string offset=488
.Linfo_string31:
	$asciz,	"nb_of_bytes"                   // string offset=491
.Linfo_string32:
	$asciz,	"timer_start"                   // string offset=503
.Linfo_string33:
	$asciz,	"timer_stop"                    // string offset=515
.Linfo_string34:
	$asciz,	"reduction"                     // string offset=526
.Linfo_string35:
	$asciz,	"main_kernel1"                  // string offset=536
.Linfo_string36:
	$asciz,	"main"                          // string offset=549
.Linfo_string37:
	$asciz,	"start"                         // string offset=554
.Linfo_string38:
	$asciz,	"perfcounter_t"                 // string offset=560
.Linfo_string39:
	$asciz,	"end"                           // string offset=574
.Linfo_string40:
	$asciz,	"end2"                          // string offset=578
.Linfo_string41:
	$asciz,	"perfcounter_cycles"            // string offset=583
.Linfo_string42:
	$asciz,	"input"                         // string offset=602
.Linfo_string43:
	$asciz,	"l_size"                        // string offset=608
.Linfo_string44:
	$asciz,	"j"                             // string offset=615
.Linfo_string45:
	$asciz,	"output"                        // string offset=617
.Linfo_string46:
	$asciz,	"tasklet_id"                    // string offset=624
.Linfo_string47:
	$asciz,	"result"                        // string offset=635
.Linfo_string48:
	$asciz,	"input_size_dpu_bytes"          // string offset=642
.Linfo_string49:
	$asciz,	"base_tasklet"                  // string offset=663
.Linfo_string50:
	$asciz,	"cache_A"                       // string offset=676
.Linfo_string51:
	$asciz,	"mram_base_addr_A"              // string offset=684
.Linfo_string52:
	$asciz,	"byte_index"                    // string offset=701
.Linfo_string53:
	$asciz,	"l_count"                       // string offset=712
.Linfo_string54:
	$asciz,	"l_size_bytes"                  // string offset=720
.Linfo_string55:
	$asciz,	"each_tasklet"                  // string offset=733
	$addrsig,
	$addrsig_sym, main_kernel1
	$addrsig_sym, DPU_INPUT_ARGUMENTS
	$addrsig_sym, my_barrier
	$addrsig_sym, DPU_RESULTS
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
	$file,	"perfcounter.c"
	$section,	%text, perfcounter_get,"ax",@progbits
	$globl,	perfcounter_get                 //  -  -  Begin function perfcounter_get
	$type,	perfcounter_get,@function
perfcounter_get:                        // @perfcounter_get
perfcounter..Lfunc_begin0:
// %bb.0:
	// inline asm
	$time , r0
	// inline asm
	$move .u, d2, r0
	$lslx , r0, r3, 4
	$lsl_add , r0, r0, r2, 4
	$lsl , r1, r3, 4
	$jump , r23
perfcounter..Lfunc_end0:
	$size,	perfcounter_get, perfcounter..Lfunc_end0 - perfcounter_get
	$section,	%stack_sizes,"o",@progbits,%text, perfcounter_get
	$long,	perfcounter..Lfunc_begin0
	$byte,	0
	$section,	%text, perfcounter_get,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, perfcounter_config,"ax",@progbits
	$globl,	perfcounter_config              //  -  -  Begin function perfcounter_config
	$type,	perfcounter_config,@function
perfcounter_config:                     // @perfcounter_config
perfcounter..Lfunc_begin1:
// %bb.0:
	$lsl_add , r0, r1, r0, 1
	// inline asm
	$time_cfg , r0, r0
	// inline asm
	$move .u, d2, r0
	$lslx , r0, r3, 4
	$lsl_add , r0, r0, r2, 4
	$lsl , r1, r3, 4
	$jump , r23
perfcounter..Lfunc_end1:
	$size,	perfcounter_config, perfcounter..Lfunc_end1 - perfcounter_config
	$section,	%stack_sizes,"o",@progbits,%text, perfcounter_config
	$long,	perfcounter..Lfunc_begin1
	$byte,	0
	$section,	%text, perfcounter_config,"ax",@progbits
                                        //  -  -  End function
	$addrsig,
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
