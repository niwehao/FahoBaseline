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
	$file,	1 "/usr/bin/../share/upmem/include/stdlib" "stdint.h"
	$file,	2 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/GEMV" "dpu/../support/common.h"
	$file,	3 "/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/GEMV" "dpu/task.c"
	$section,	%text, gemv,"ax",@progbits
	$globl,	gemv                            //  -  -  Begin function gemv
	$type,	gemv,@function
gemv:                                   // @gemv
.Lfunc_begin0:
	$loc,	3 19 0                          // dpu/task.c:19:0
	$cfi_sections, %debug_frame
	$cfi_startproc,
// %bb.0:
	//DEBUG_VALUE: gemv:bufferC < -  $r0
	//DEBUG_VALUE: gemv:bufferC < -  $r0
	//DEBUG_VALUE: gemv:bufferA < -  $r1
	//DEBUG_VALUE: gemv:bufferB < -  $r2
	//DEBUG_VALUE: gemv:pos < -  $r3
	//DEBUG_VALUE: gemv:pos < -  $r3
	$cfi_def_cfa_offset,  - 32
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 24, d22
	$add , r22, r22, 32
	$cfi_offset, 15,  - 16
	$cfi_offset, 14,  - 12
	$sd , r22,  - 16, d14
	$cfi_offset, 17,  - 24
	$cfi_offset, 16,  - 20
	$sd , r22,  - 24, d16
	$cfi_offset, 19,  - 32
	$cfi_offset, 18,  - 28
	$sd , r22,  - 32, d18
	$lsl_add , r16, r0, r3, 2
.Ltmp0:
	//DEBUG_VALUE: i < -  0
	$loc,	3 22 16 prologue_end            // dpu/task.c:22:16
	$lw , r17, r16, 0
	$move , r14, r2
.Ltmp1:
	//DEBUG_VALUE: gemv:bufferB < -  $r14
	$loc,	3 0 16 is_stmt 0                // dpu/task.c:0:16
	$move , r15, r1
.Ltmp2:
	//DEBUG_VALUE: gemv:bufferA < -  $r15
	$move , r18, 0
.Ltmp3:
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	//DEBUG_VALUE: gemv:bufferA < -  $r15
	//DEBUG_VALUE: gemv:bufferB < -  $r14
	//DEBUG_VALUE: gemv:pos < -  $r3
	//DEBUG_VALUE: i < -  $r18
	$loc,	3 22 19                         // dpu/task.c:22:19
	$lsl_add , r0, r15, r18, 2
	$lw , r1, r0, 0
	$loc,	3 22 32                         // dpu/task.c:22:32
	$lsl_add , r0, r14, r18, 2
	$lw , r0, r0, 0
	$loc,	3 22 30                         // dpu/task.c:22:30
	$call , r23, __mulsi3
.Ltmp4:
	$loc,	3 22 16                         // dpu/task.c:22:16
	$add , r17, r17, r0
	$sw , r16, 0, r17
.Ltmp5:
	$loc,	3 20 56 is_stmt 1               // dpu/task.c:20:56
	$add , r18, r18, 1
.Ltmp6:
	//DEBUG_VALUE: i < -  $r18
	$loc,	3 20 2 is_stmt 0                // dpu/task.c:20:2
	$jneq , r18, 512, .LBB0_1
.Ltmp7:
// %bb.2:
	//DEBUG_VALUE: gemv:bufferA < -  $r15
	//DEBUG_VALUE: gemv:bufferB < -  $r14
	//DEBUG_VALUE: gemv:pos < -  $r3
	$loc,	3 24 2 is_stmt 1                // dpu/task.c:24:2
	$ld , d18, r22,  - 32
	$ld , d16, r22,  - 24
	$ld , d14, r22,  - 16
.Ltmp8:
	$ld , d22, r22,  - 8
	$jump , r23
.Ltmp9:
.Lfunc_end0:
	$size,	gemv, .Lfunc_end0 - gemv
	$cfi_endproc,
	$section,	%stack_sizes,"o",@progbits,%text, gemv
	$long,	.Lfunc_begin0
	$byte,	32
	$section,	%text, gemv,"ax",@progbits
                                        //  -  -  End function
	$section,	%text, main,"ax",@progbits
	$globl,	main                            //  -  -  Begin function main
	$type,	main,@function
main:                                   // @main
.Lfunc_begin1:
	$loc,	3 32 0                          // dpu/task.c:32:0
	$cfi_startproc,
// %bb.0:
	$cfi_def_cfa_offset,  - 104
	$cfi_offset, 23,  - 8
	$cfi_offset, 22,  - 4
	$sd , r22, 96, d22
	$add , r22, r22, 104
	$cfi_offset, 15,  - 80
	$cfi_offset, 14,  - 76
.Ltmp10:
	$sd , r22,  - 80, d14
	$cfi_offset, 17,  - 88
	$cfi_offset, 16,  - 84
	$sd , r22,  - 88, d16
	$cfi_offset, 19,  - 96
	$cfi_offset, 18,  - 92
	$sd , r22,  - 96, d18
	$cfi_offset, 21,  - 104
	$cfi_offset, 20,  - 100
	$sd , r22,  - 104, d20
.Ltmp11:
	//DEBUG_VALUE: main:tasklet_id < -  $r14
	$file,	4 "/usr/bin/../share/upmem/include/syslib" "defs.h"
	$loc,	4 35 12 prologue_end            // /usr/bin/../share/upmem/include/syslib/defs.h:35:12
	$move , r14, id, nz, .LBB1_2
.Ltmp12:
// %bb.1:
	$loc,	3 40 3                          // dpu/task.c:40:3
	$call , r23, mem_reset
.Ltmp13:
.LBB1_2:
	$loc,	3 44 2                          // dpu/task.c:44:2
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp14:
	$loc,	3 0 2 is_stmt 0                 // dpu/task.c:0:2
	$move , r1, 3
	$loc,	3 45 2 is_stmt 1                // dpu/task.c:45:2
	$move , r0, r14
	$call , r23, print_debug
.Ltmp15:
	//DEBUG_VALUE: main:n_size < -  undef
	$loc,	3 47 39                         // dpu/task.c:47:39
	$move , r2, DPU_INPUT_ARGUMENTS
.Ltmp16:
	//DEBUG_VALUE: main:n_size_pad < -  undef
	$loc,	3 49 41                         // dpu/task.c:49:41
	$lw , r1, r2, 8
.Ltmp17:
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r1
	//DEBUG_VALUE: main:nrows < -  $r1
	//DEBUG_VALUE: main:max_rows < -  undef
	//DEBUG_VALUE: main:nr_rows < -  $r1
	$loc,	3 56 35                         // dpu/task.c:56:35
	$lsr , r0, r1, 4
	$and , r15, r0, 268435454
.Ltmp18:
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r15
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	$sw , r22,  - 40, r1
.Ltmp19:
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	$loc,	3 58 33                         // dpu/task.c:58:33
	$and , r0, r1, 31
.Ltmp20:
	//DEBUG_VALUE: main:rest_rows < -  $r0
	$loc,	3 60 18                         // dpu/task.c:60:18
	$lsl , r3, r14, 1
	$add , r1, r15, 2
.Ltmp21:
	$loc,	3 60 6 is_stmt 0                // dpu/task.c:60:6
	$move , r17, r1
	$jltu , r3, r0, .LBB1_4
.Ltmp22:
// %bb.3:
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r15
	//DEBUG_VALUE: main:rest_rows < -  $r0
	$move , r17, r15
.Ltmp23:
.LBB1_4:
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r15
	//DEBUG_VALUE: main:rest_rows < -  $r0
	$loc,	3 0 0                           // dpu/task.c:0:0
	$lw , r4, zero, DPU_INPUT_ARGUMENTS
.Ltmp24:
	//DEBUG_VALUE: main:n_size < -  $r4
	$sw , r22,  - 32, r4
.Ltmp25:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	$lw , r19, r2, 4
.Ltmp26:
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	$lw , r16, r2, 12
.Ltmp27:
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	$sw , r22,  - 60, r14
	$loc,	3 62 6 is_stmt 1                // dpu/task.c:62:6
	$jeq , r0, 0, .LBB1_11
.Ltmp28:
// %bb.5:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	//DEBUG_VALUE: main:rest_rows < -  $r0
	$loc,	3 64 7                          // dpu/task.c:64:7
	$jgeu , r3, r0, .LBB1_6
.Ltmp29:
// %bb.10:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	//DEBUG_VALUE: main:rest_rows < -  $r0
	$loc,	3 73 27                         // dpu/task.c:73:27
	$move , r0, r1, true, .LBB1_12
.Ltmp30:
.LBB1_11:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	//DEBUG_VALUE: main:rest_rows < -  $r0
	$loc,	3 77 26                         // dpu/task.c:77:26
	$move , r0, r15
.Ltmp31:
.LBB1_12:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	$loc,	3 0 0 is_stmt 0                 // dpu/task.c:0:0
	$move , r1, r14
	$call , r23, __mulsi3
.Ltmp32:
	//DEBUG_VALUE: main:start_row < -  $r15
	$move , r15, r0, true, .LBB1_13
.Ltmp33:
.LBB1_6:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: main:rows_per_tasklet < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	//DEBUG_VALUE: main:rest_rows < -  $r0
	$move , r14, r17
.Ltmp34:
	$loc,	3 66 43 is_stmt 1               // dpu/task.c:66:43
	$lsr , r17, r0, 1
.Ltmp35:
	//DEBUG_VALUE: hlf_rest_rows < -  $r17
	$loc,	3 67 19                         // dpu/task.c:67:19
	$lw , r0, r22,  - 40
.Ltmp36:
	$and , r0, r0, 1, nz, .LBB1_7
.Ltmp37:
// %bb.9:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: hlf_rest_rows < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	$loc,	3 70 33                         // dpu/task.c:70:33
	$move , r0, r1
	$move , r1, r17
	$call , r23, __mulsi3
.Ltmp38:
	$move , r18, r0
	$loc,	3 70 66 is_stmt 0               // dpu/task.c:70:66
	$lw , r0, r22,  - 60
	$sub , r0, r0, r17, true, .LBB1_8
.Ltmp39:
.LBB1_7:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: hlf_rest_rows < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	$loc,	3 68 32 is_stmt 1               // dpu/task.c:68:32
	$add , r0, r17, 1
	$loc,	3 68 37 is_stmt 0               // dpu/task.c:68:37
	$call , r23, __mulsi3
.Ltmp40:
	$move , r18, r0
	$loc,	3 68 74                         // dpu/task.c:68:74
	$not , r0, r17
	$lw , r1, r22,  - 60
	$add , r0, r1, r0
.Ltmp41:
.LBB1_8:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: hlf_rest_rows < -  $r17
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:dbl_chunks < -  $r15
	$loc,	3 0 0                           // dpu/task.c:0:0
	$move , r1, r15
	$call , r23, __mulsi3
.Ltmp42:
	$add , r15, r18, r0
.Ltmp43:
	//DEBUG_VALUE: main:start_row < -  $r15
	$move , r17, r14
.Ltmp44:
.LBB1_13:
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:n_size_pad < -  $r19
	//DEBUG_VALUE: main:max_rows < -  $r16
	//DEBUG_VALUE: main:start_row < -  $r15
	//DEBUG_VALUE: main:mram_base_addr_A < -  undef
	$loc,	3 82 74 is_stmt 1               // dpu/task.c:82:74
	$lsl , r20, r19, 2
	$loc,	3 82 87 is_stmt 0               // dpu/task.c:82:87
	$move , r0, r20
	$move , r1, r16
	$call , r23, __mulsi3
.Ltmp45:
	$move , r21, r0
.Ltmp46:
	//DEBUG_VALUE: main:mram_temp_addr_A < -  undef
	//DEBUG_VALUE: main:mram_base_addr_C < -  undef
	//DEBUG_VALUE: main:mram_temp_addr_B < -  undef
	//DEBUG_VALUE: main:mram_base_addr_B < -  undef
	$loc,	3 0 87                          // dpu/task.c:0:87
	$move , r0, 2056
	$loc,	3 88 20 is_stmt 1               // dpu/task.c:88:20
	$call , r23, mem_alloc
.Ltmp47:
	$move , r16, r0
.Ltmp48:
	//DEBUG_VALUE: main:cache_A < -  $r16
	$loc,	3 0 20 is_stmt 0                // dpu/task.c:0:20
	$move , r19, 8
.Ltmp49:
	$loc,	3 89 24 is_stmt 1               // dpu/task.c:89:24
	$move , r0, r19
	$call , r23, mem_alloc
.Ltmp50:
	$sw , r22,  - 48, r0
.Ltmp51:
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	$loc,	3 0 24 is_stmt 0                // dpu/task.c:0:24
	$move , r0, 2048
	$loc,	3 90 20 is_stmt 1               // dpu/task.c:90:20
	$call , r23, mem_alloc
.Ltmp52:
	$move , r18, r0
.Ltmp53:
	//DEBUG_VALUE: main:cache_B < -  $r18
	$loc,	3 91 20                         // dpu/task.c:91:20
	$move , r0, r19
	$call , r23, mem_alloc
.Ltmp54:
	$move , r1, r0
.Ltmp55:
	//DEBUG_VALUE: i < -  $r15
	//DEBUG_VALUE: main:offset < -  0
	//DEBUG_VALUE: main:cache_C < -  $r1
	//DEBUG_VALUE: main:mram_base_addr_C < -  undef
	$loc,	3 96 49                         // dpu/task.c:96:49
	$add , r0, r15, r17
	$move , r14, r15
.Ltmp56:
	//DEBUG_VALUE: main:start_row < -  $r14
	$sw , r22,  - 16, r0
.Ltmp57:
	//DEBUG_VALUE: i < -  $r14
	$loc,	3 96 2 is_stmt 0                // dpu/task.c:96:2
	$jgeu , r14, r0, .LBB1_20
.Ltmp58:
// %bb.14:
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_B < -  $r18
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: i < -  $r14
	//DEBUG_VALUE: main:start_row < -  $r14
	//DEBUG_VALUE: main:cache_C < -  $r1
	//DEBUG_VALUE: main:offset < -  0
	$loc,	3 0 0                           // dpu/task.c:0:0
	$move , r0, __sys_used_mram_end
	$add , r0, r0, r21
.Ltmp59:
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r0
	//DEBUG_VALUE: main:mram_base_addr_B < -  $r0
	$sw , r22,  - 28, r0
.Ltmp60:
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	$loc,	3 83 99 is_stmt 1               // dpu/task.c:83:99
	$add , r0, r0, r20
	$loc,	3 83 124 is_stmt 0              // dpu/task.c:83:124
	$lsl_add , r0, r0, r14, 2
.Ltmp61:
	//DEBUG_VALUE: main:mram_base_addr_C < -  $r0
	$sw , r22,  - 20, r0
.Ltmp62:
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	3 0 124                         // dpu/task.c:0:124
	$lw , r0, r22,  - 32
	$lsl , r2, r0, 2
	$sw , r22,  - 12, r2
	$add , r0, r0,  - 512
	$sw , r22,  - 56, r0
	$move , r0, 0
.Ltmp63:
	$sw , r22,  - 64, r0
	$sw , r22,  - 52, r1
	$jump , .LBB1_15
.Ltmp64:
.LBB1_19:                               //   in Loop: Header=BB1_15 Depth=1
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	$move , r1, 5
	$lw , r17, r22,  - 60
.Ltmp65:
	$loc,	3 187 3 is_stmt 1               // dpu/task.c:187:3
	$move , r0, r17
	$call , r23, print_debug
.Ltmp66:
	$loc,	3 0 3 is_stmt 0                 // dpu/task.c:0:3
	$lw , r19, r22,  - 20
.Ltmp67:
	//DEBUG_VALUE: mram_write:nb_of_bytes < -  8
	//DEBUG_VALUE: mram_write:from < -  $r15
	//DEBUG_VALUE: mram_write:to < -  $r19
	$file,	5 "/usr/bin/../share/upmem/include/syslib" "mram.h"
	$loc,	5 53 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:53:24
	$sdma , r15, r19, 0
	$move , r1, 6
.Ltmp68:
	$loc,	3 189 3                         // dpu/task.c:189:3
	$move , r0, r17
	$call , r23, print_debug
.Ltmp69:
	$loc,	3 96 71                         // dpu/task.c:96:71
	$add , r14, r14, 2
.Ltmp70:
	//DEBUG_VALUE: i < -  $r14
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	$loc,	3 192 20                        // dpu/task.c:192:20
	$add , r19, r19, 8
.Ltmp71:
	//DEBUG_VALUE: main:mram_base_addr_C < -  $r19
	$sw , r22,  - 20, r19
.Ltmp72:
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	$loc,	3 0 20 is_stmt 0                // dpu/task.c:0:20
	$move , r1, r15
.Ltmp73:
	$loc,	3 96 2 is_stmt 1                // dpu/task.c:96:2
	$lw , r0, r22,  - 16
	$jgeu , r14, r0, .LBB1_20
.Ltmp74:
.LBB1_15:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_17 Depth 2
                                        //       Child Loop BB1_22 Depth 3
                                        //         Child Loop BB1_24 Depth 4
                                        //       Child Loop BB1_30 Depth 3
                                        //       Child Loop BB1_34 Depth 3
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: i < -  $r14
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_A < -  undef
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: i < -  $r14
	$loc,	3 102 14                        // dpu/task.c:102:14
	$sw , r1, 0, 0
	$loc,	3 103 14                        // dpu/task.c:103:14
	$sw , r1, 4, 0
.Ltmp75:
	$loc,	3 104 38                        // dpu/task.c:104:38
	$lw , r0, r22,  - 40
	$move , r15, r1
.Ltmp76:
	//DEBUG_VALUE: pos < -  0
	$jgeu , r14, r0, .LBB1_19
.Ltmp77:
// %bb.16:                              //   in Loop: Header=BB1_15 Depth=1
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: i < -  $r14
	$loc,	3 99 68                         // dpu/task.c:99:68
	$lw , r0, r22,  - 12
	$move , r1, r14
	$call , r23, __mulsi3
.Ltmp78:
	$loc,	3 99 55 is_stmt 0               // dpu/task.c:99:55
	$move , r1, __sys_used_mram_end
	$add , r17, r1, r0
.Ltmp79:
	//DEBUG_VALUE: main:mram_temp_addr_A < -  $r17
	$loc,	3 0 55                          // dpu/task.c:0:55
	$move , r0, 0
	$move , r2, 1
	$sw , r22,  - 24, r0
	$sw , r22,  - 68, r0
	$sw , r22,  - 36, r14
	$jump , .LBB1_17
.Ltmp80:
.LBB1_35:                               //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: j < -  $r19
	//DEBUG_VALUE: main:cache_A < -  $r16
	$loc,	3 168 6 is_stmt 1               // dpu/task.c:168:6
	$move , r0, .Lstr
	$call , r23, puts
.Ltmp81:
.LBB1_37:                               //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	$loc,	3 174 21                        // dpu/task.c:174:21
	$lsl_add , r17, r17, r14, 2
.Ltmp82:
	//DEBUG_VALUE: main:mram_temp_addr_A < -  $r17
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	$loc,	3 177 25                        // dpu/task.c:177:25
	$and , r0, r17, 7
	$lw , r14, r22,  - 36
.Ltmp83:
	$loc,	3 104 63                        // dpu/task.c:104:63
	$lw , r1, r22,  - 68
	$add , r1, r1, r14
.Ltmp84:
	//DEBUG_VALUE: pos < -  undef
	$loc,	3 0 63 is_stmt 0                // dpu/task.c:0:63
	$add , r1, r1, 1
	$lw , r2, r22,  - 40
	$sub , r1, r1, r2, ltu
	$loc,	3 104 38                        // dpu/task.c:104:38
	$lw , r2, r22,  - 44
	$and , r1, r2, r1
	$move , r2, 0
.Ltmp85:
	$loc,	3 177 29 is_stmt 1              // dpu/task.c:177:29
	$sub , r0, r0, r2, neq
.Ltmp86:
	//DEBUG_VALUE: main:offset < -  $r0
	$sw , r22,  - 64, r0
.Ltmp87:
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	$loc,	3 0 29 is_stmt 0                // dpu/task.c:0:29
	$move , r0, 1
	$sw , r22,  - 68, r0
.Ltmp88:
	$loc,	3 104 38 is_stmt 1              // dpu/task.c:104:38
	$jz , r1, .LBB1_19
.Ltmp89:
.LBB1_17:                               //   Parent Loop BB1_15 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB1_22 Depth 3
                                        //         Child Loop BB1_24 Depth 4
                                        //       Child Loop BB1_30 Depth 3
                                        //       Child Loop BB1_34 Depth 3
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:mram_temp_addr_A < -  $r17
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_A < -  $r17
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: n < -  0
	$loc,	3 107 4                         // dpu/task.c:107:4
	$lw , r0, r22,  - 56
	$sw , r22,  - 72, r17
	$sw , r22,  - 44, r2
	$jlts , r0, 1, .LBB1_18
.Ltmp90:
// %bb.21:                              //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:mram_temp_addr_A < -  $r17
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: n < -  0
	$loc,	3 0 4 is_stmt 0                 // dpu/task.c:0:4
	$move , r14, 0
	$lw , r21, r22,  - 28
	$jump , .LBB1_22
.Ltmp91:
.LBB1_26:                               //   in Loop: Header=BB1_22 Depth=3
	//DEBUG_VALUE: main:mram_temp_addr_A < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r21
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: n < -  $r14
	$loc,	3 136 22 is_stmt 1              // dpu/task.c:136:22
	$add , r19, r19, 2048
	$sw , r22,  - 72, r19
.Ltmp92:
.LBB1_27:                               //   in Loop: Header=BB1_22 Depth=3
	//DEBUG_VALUE: main:mram_temp_addr_A < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r21
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: n < -  $r14
	$loc,	3 0 22 is_stmt 0                // dpu/task.c:0:22
	$lw , r15, r22,  - 52
	$move , r18, r20
	$loc,	3 133 5 is_stmt 1               // dpu/task.c:133:5
	$move , r0, r15
	$move , r1, r16
	$move , r2, r18
	$lw , r3, r22,  - 68
	$call , r23, gemv
.Ltmp93:
	//DEBUG_VALUE: main:mram_temp_addr_A < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	$loc,	3 107 68                        // dpu/task.c:107:68
	$add , r14, r14, 512
.Ltmp94:
	//DEBUG_VALUE: n < -  $r14
	$loc,	3 137 22                        // dpu/task.c:137:22
	$add , r21, r21, 2048
.Ltmp95:
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r21
	$loc,	3 107 4                         // dpu/task.c:107:4
	$lw , r0, r22,  - 56
	$jges , r14, r0, .LBB1_28
.Ltmp96:
.LBB1_22:                               //   Parent Loop BB1_15 Depth=1
                                        //     Parent Loop BB1_17 Depth=2
                                        // =>    This Loop Header: Depth=3
                                        //         Child Loop BB1_24 Depth 4
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r21
	//DEBUG_VALUE: main:mram_temp_addr_A < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	$loc,	3 0 4 is_stmt 0                 // dpu/task.c:0:4
	$move , r17, r18
	$move , r20, 5
.Ltmp97:
	//DEBUG_VALUE: n < -  $r14
	$lw , r18, r22,  - 60
.Ltmp98:
	$loc,	3 109 5 is_stmt 1               // dpu/task.c:109:5
	$move , r0, r18
	$move , r1, r20
	$call , r23, print_debug
.Ltmp99:
	$loc,	3 0 5 is_stmt 0                 // dpu/task.c:0:5
	$lw , r19, r22,  - 72
.Ltmp100:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	//DEBUG_VALUE: mram_read:to < -  $r16
	//DEBUG_VALUE: mram_read:from < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	$loc,	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r16, r19, 255
	$move , r15, 6
.Ltmp101:
	$loc,	3 112 5                         // dpu/task.c:112:5
	$move , r0, r18
	$move , r1, r15
	$call , r23, print_debug
.Ltmp102:
	$loc,	3 113 5                         // dpu/task.c:113:5
	$move , r0, r18
	$move , r1, r20
	$call , r23, print_debug
.Ltmp103:
	$loc,	3 0 5 is_stmt 0                 // dpu/task.c:0:5
	$move , r20, r17
.Ltmp104:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	//DEBUG_VALUE: mram_read:to < -  $r20
	//DEBUG_VALUE: mram_read:from < -  $r21
	$loc,	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r17, r21, 255
.Ltmp105:
	$loc,	3 115 5                         // dpu/task.c:115:5
	$move , r0, r18
	$move , r1, r15
	$call , r23, print_debug
.Ltmp106:
	$loc,	3 117 9                         // dpu/task.c:117:9
	$lw , r0, r22,  - 64
	$jeq , r0, 0, .LBB1_26
.Ltmp107:
// %bb.23:                              //   in Loop: Header=BB1_22 Depth=3
	//DEBUG_VALUE: mram_read:from < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_A < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: mram_read:from < -  $r21
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r21
	//DEBUG_VALUE: mram_read:to < -  $r20
	//DEBUG_VALUE: mram_read:to < -  $r16
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: n < -  $r14
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	$loc,	3 0 9 is_stmt 0                 // dpu/task.c:0:9
	$move , r0, 1
.Ltmp108:
.LBB1_24:                               //   Parent Loop BB1_15 Depth=1
                                        //     Parent Loop BB1_17 Depth=2
                                        //       Parent Loop BB1_22 Depth=3
                                        // =>      This Inner Loop Header: Depth=4
	//DEBUG_VALUE: main:mram_temp_addr_A < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r21
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: n < -  $r14
	//DEBUG_VALUE: off < -  [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	$loc,	3 122 22 is_stmt 1              // dpu/task.c:122:22
	$lsl_add , r1, r16, r0, 2
	$lw , r2, r1, 0
	$loc,	3 122 20 is_stmt 0              // dpu/task.c:122:20
	$sw , r1,  - 4, r2
.Ltmp109:
	//DEBUG_VALUE: off < -  $r0
	$loc,	3 120 37 is_stmt 1              // dpu/task.c:120:37
	$add , r0, r0, 1
.Ltmp110:
	$loc,	3 0 37 is_stmt 0                // dpu/task.c:0:37
	$jneq , r0, 512, .LBB1_24
.Ltmp111:
// %bb.25:                              //   in Loop: Header=BB1_22 Depth=3
	//DEBUG_VALUE: main:mram_temp_addr_A < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:mram_temp_addr_B < -  $r21
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: n < -  $r14
	$move , r1, 5
	$loc,	3 124 6 is_stmt 1               // dpu/task.c:124:6
	$move , r0, r18
	$call , r23, print_debug
.Ltmp112:
	$loc,	3 0 6 is_stmt 0                 // dpu/task.c:0:6
	$lw , r0, r22,  - 72
	$loc,	3 126 59 is_stmt 1              // dpu/task.c:126:59
	$add , r0, r0, 2048
	$lw , r15, r22,  - 48
	$sw , r22,  - 72, r0
.Ltmp113:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  8
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  [DW_OP_constu 72, DW_OP_minus] [$r22 + 0]
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r15, r0, 0
	$move , r1, 6
.Ltmp114:
	$loc,	3 127 6                         // dpu/task.c:127:6
	$move , r0, r18
	$call , r23, print_debug
.Ltmp115:
	$loc,	3 129 44                        // dpu/task.c:129:44
	$lw , r0, r15, 0
	$loc,	3 129 42 is_stmt 0              // dpu/task.c:129:42
	$sw , r16, 2044, r0
	$jump , .LBB1_27
.Ltmp116:
.LBB1_18:                               //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_temp_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:mram_temp_addr_A < -  $r17
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: n < -  0
	$loc,	3 0 0                           // dpu/task.c:0:0
	$lw , r21, r22,  - 28
.Ltmp117:
	$lw , r14, r22,  - 24
.Ltmp118:
.LBB1_28:                               //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	$move , r1, 5
	$lw , r20, r22,  - 60
	$loc,	3 139 4 is_stmt 1               // dpu/task.c:139:4
	$move , r0, r20
	$call , r23, print_debug
.Ltmp119:
	$loc,	3 0 4 is_stmt 0                 // dpu/task.c:0:4
	$lw , r17, r22,  - 72
.Ltmp120:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	//DEBUG_VALUE: mram_read:to < -  $r16
	//DEBUG_VALUE: mram_read:from < -  $r17
	$loc,	5 35 24 is_stmt 1               // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r16, r17, 255
	$move , r1, 6
.Ltmp121:
	$loc,	3 142 4                         // dpu/task.c:142:4
	$move , r0, r20
	$call , r23, print_debug
.Ltmp122:
	$loc,	3 144 8                         // dpu/task.c:144:8
	$lw , r0, r22,  - 64
	$jeq , r0, 0, .LBB1_32
.Ltmp123:
// %bb.29:                              //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: mram_read:from < -  $r17
	//DEBUG_VALUE: mram_read:to < -  $r16
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	$loc,	3 0 8 is_stmt 0                 // dpu/task.c:0:8
	$move , r0, 1
.Ltmp124:
.LBB1_30:                               //   Parent Loop BB1_15 Depth=1
                                        //     Parent Loop BB1_17 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: off < -  [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	$loc,	3 149 21 is_stmt 1              // dpu/task.c:149:21
	$lsl_add , r1, r16, r0, 2
	$lw , r2, r1, 0
	$loc,	3 149 19 is_stmt 0              // dpu/task.c:149:19
	$sw , r1,  - 4, r2
.Ltmp125:
	//DEBUG_VALUE: off < -  $r0
	$loc,	3 146 36 is_stmt 1              // dpu/task.c:146:36
	$add , r0, r0, 1
.Ltmp126:
	$loc,	3 146 5 is_stmt 0               // dpu/task.c:146:5
	$jneq , r0, 512, .LBB1_30
.Ltmp127:
// %bb.31:                              //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	$loc,	3 0 5                           // dpu/task.c:0:5
	$move , r1, 5
	$lw , r20, r22,  - 60
	$loc,	3 151 5 is_stmt 1               // dpu/task.c:151:5
	$move , r0, r20
	$call , r23, print_debug
.Ltmp128:
	$loc,	3 153 58                        // dpu/task.c:153:58
	$add , r0, r17, 2048
	$lw , r19, r22,  - 48
.Ltmp129:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  8
	//DEBUG_VALUE: mram_read:to < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: mram_read:from < -  $r0
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r19, r0, 0
	$move , r1, 6
.Ltmp130:
	$loc,	3 154 5                         // dpu/task.c:154:5
	$move , r0, r20
.Ltmp131:
	$call , r23, print_debug
.Ltmp132:
	$loc,	3 156 43                        // dpu/task.c:156:43
	$lw , r0, r19, 0
	$loc,	3 156 41 is_stmt 0              // dpu/task.c:156:41
	$sw , r16, 2044, r0
.Ltmp133:
.LBB1_32:                               //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	$loc,	3 0 41                          // dpu/task.c:0:41
	$move , r1, 5
	$loc,	3 158 4 is_stmt 1               // dpu/task.c:158:4
	$move , r0, r20
	$call , r23, print_debug
.Ltmp134:
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	//DEBUG_VALUE: mram_read:to < -  $r18
	//DEBUG_VALUE: mram_read:from < -  $r21
	$loc,	5 35 24                         // /usr/bin/../share/upmem/include/syslib/mram.h:35:24
	$ldma , r18, r21, 255
	$move , r1, 6
.Ltmp135:
	$loc,	3 161 4                         // dpu/task.c:161:4
	$move , r0, r20
	$call , r23, print_debug
.Ltmp136:
	//DEBUG_VALUE: j < -  0
	$loc,	3 163 33                        // dpu/task.c:163:33
	$lw , r0, r22,  - 32
	$sub , r14, r0, r14
.Ltmp137:
	$loc,	3 163 4 is_stmt 0               // dpu/task.c:163:4
	$jlts , r14, 1, .LBB1_37
.Ltmp138:
// %bb.33:                              //   in Loop: Header=BB1_17 Depth=2
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: mram_read:from < -  $r21
	//DEBUG_VALUE: mram_read:to < -  $r18
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: j < -  0
	//DEBUG_VALUE: mram_read:nb_of_bytes < -  2048
	$loc,	3 0 4                           // dpu/task.c:0:4
	$move , r19, 0
.Ltmp139:
.LBB1_34:                               //   Parent Loop BB1_15 Depth=1
                                        //     Parent Loop BB1_17 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	//DEBUG_VALUE: j < -  $r19
	$loc,	3 166 9 is_stmt 1               // dpu/task.c:166:9
	$jeq , r19, 512, .LBB1_35
.Ltmp140:
// %bb.36:                              //   in Loop: Header=BB1_34 Depth=3
	//DEBUG_VALUE: pos < -  [DW_OP_constu 68, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:offset < -  [DW_OP_constu 64, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_C < -  [DW_OP_constu 20, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:mram_base_addr_B < -  [DW_OP_constu 28, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: j < -  $r19
	//DEBUG_VALUE: main:cache_A < -  $r16
	$loc,	3 171 21                        // dpu/task.c:171:21
	$lsl_add , r0, r16, r19, 2
	$lw , r1, r0, 0
	$loc,	3 171 34 is_stmt 0              // dpu/task.c:171:34
	$lsl_add , r0, r18, r19, 2
	$lw , r0, r0, 0
	$loc,	3 171 32                        // dpu/task.c:171:32
	$call , r23, __mulsi3
.Ltmp141:
	$loc,	3 171 18                        // dpu/task.c:171:18
	$lw , r1, r22,  - 68
	$lsl_add , r1, r15, r1, 2
	$lw , r2, r1, 0
	$add , r0, r2, r0
.Ltmp142:
	$loc,	3 163 40 is_stmt 1              // dpu/task.c:163:40
	$add , r19, r19, 1
.Ltmp143:
	//DEBUG_VALUE: j < -  $r19
	$loc,	3 171 18                        // dpu/task.c:171:18
	$sw , r1, 0, r0
.Ltmp144:
	$loc,	3 163 4                         // dpu/task.c:163:4
	$jneq , r14, r19, .LBB1_34
	$jump , .LBB1_37
.Ltmp145:
.LBB1_20:
	//DEBUG_VALUE: main:cache_A_aux < -  [DW_OP_constu 48, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:n_size < -  [DW_OP_constu 32, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nr_rows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:nrows < -  [DW_OP_constu 40, DW_OP_minus] [$r22 + 0]
	//DEBUG_VALUE: main:chunks < -  [DW_OP_constu 40, DW_OP_minus, DW_OP_deref_size 4, DW_OP_constu 5, DW_OP_shr, DW_OP_stack_value] $r22
	//DEBUG_VALUE: main:cache_A < -  $r16
	$loc,	3 0 4 is_stmt 0                 // dpu/task.c:0:4
	$move , r1, 4
	$loc,	3 194 2 is_stmt 1               // dpu/task.c:194:2
	$lw , r0, r22,  - 60
	$call , r23, print_debug
.Ltmp146:
	$loc,	3 195 2                         // dpu/task.c:195:2
	$move , r0, my_barrier
	$call , r23, barrier_wait
.Ltmp147:
	$loc,	3 0 2 is_stmt 0                 // dpu/task.c:0:2
	$move , r0, 0
	$loc,	3 199 1 is_stmt 1               // dpu/task.c:199:1
	$ld , d20, r22,  - 104
	$ld , d18, r22,  - 96
	$ld , d16, r22,  - 88
.Ltmp148:
	$ld , d14, r22,  - 80
	$ld , d22, r22,  - 8
.Ltmp149:
	$jump , r23
.Ltmp150:
.Lfunc_end1:
	$size,	main, .Lfunc_end1 - main
	$cfi_endproc,
	$file,	6 "/usr/bin/../share/upmem/include/syslib" "sysdef.h"
	$section,	%stack_sizes,"o",@progbits,%text, main
	$long,	.Lfunc_begin1
	$byte,	104
	$section,	%text, main,"ax",@progbits
                                        //  -  -  End function
	$type,	DPU_INPUT_ARGUMENTS,@object     // @DPU_INPUT_ARGUMENTS
	$section,	%dpu_host,"aw",@progbits
	$globl,	DPU_INPUT_ARGUMENTS
	$p2align,	3
DPU_INPUT_ARGUMENTS:
	$zero,	16
	$size,	DPU_INPUT_ARGUMENTS, 16

	$type,	dpu_info,@object                // @dpu_info
	$section,	%bss, dpu_info,"aw",@nobits
	$globl,	dpu_info
	$p2align,	2
dpu_info:
	$long,	0
	$size,	dpu_info, 4

	$type,	__atomic_bit_barrier_my_barrier,@object // @__atomic_bit_barrier_my_barrier
	$section,	%atomic,"aw",@progbits
	$globl,	__atomic_bit_barrier_my_barrier
__atomic_bit_barrier_my_barrier:
	$byte,	0                               // 0x0
	$size,	__atomic_bit_barrier_my_barrier, 1

	$type,	.Lstr,@object                   // @str
	$section,	%rodata, str1.1,"aMS",@progbits,1
.Lstr:
	$asciz,	"error"
	$size,	.Lstr, 6

	$section,	%debug_loc,"",@progbits
.Ldebug_loc0:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp3 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc1:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp2 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp2 - .Lfunc_begin0
	$long,	.Ltmp8 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	0
	$long,	0
.Ldebug_loc2:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Lfunc_begin0 - .Lfunc_begin0
	$long,	.Ltmp1 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	82                              // DW_OP_reg2
	$long,	.Ltmp1 - .Lfunc_begin0
	$long,	.Ltmp8 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc3:
	$long,	 - 1
	$long,	.Lfunc_begin0                   //   base address
	$long,	.Ltmp0 - .Lfunc_begin0
	$long,	.Ltmp3 - .Lfunc_begin0
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp3 - .Lfunc_begin0
	$long,	.Ltmp7 - .Lfunc_begin0
	$short,	1                               // Loc expr size
	$byte,	98                              // DW_OP_reg18
	$long,	0
	$long,	0
.Ldebug_loc4:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp11 - .Lfunc_begin1
	$long,	.Ltmp12 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc5:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp24 - .Lfunc_begin1
	$long,	.Ltmp25 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	84                              // DW_OP_reg4
	$long,	.Ltmp25 - .Lfunc_begin1
	$long,	.Ltmp149 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	96                              //  - 32
	$long,	0
	$long,	0
.Ldebug_loc6:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp26 - .Lfunc_begin1
	$long,	.Ltmp49 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	0
	$long,	0
.Ldebug_loc7:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp17 - .Lfunc_begin1
	$long,	.Ltmp19 - .Lfunc_begin1
	$short,	5                               // Loc expr size
	$byte,	113                             // DW_OP_breg1
	$byte,	0                               // 0
	$byte,	53                              // DW_OP_lit5
	$byte,	37                              // DW_OP_shr
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp19 - .Lfunc_begin1
	$long,	.Ltmp149 - .Lfunc_begin1
	$short,	7                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	88                              //  - 40
	$byte,	148                             // DW_OP_deref_size
	$byte,	4                               // 
	$byte,	53                              // DW_OP_lit5
	$byte,	37                              // DW_OP_shr
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc8:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp17 - .Lfunc_begin1
	$long,	.Ltmp19 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp19 - .Lfunc_begin1
	$long,	.Ltmp149 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	88                              //  - 40
	$long,	0
	$long,	0
.Ldebug_loc9:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp27 - .Lfunc_begin1
	$long,	.Ltmp48 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
	$long,	0
	$long,	0
.Ldebug_loc10:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp17 - .Lfunc_begin1
	$long,	.Ltmp19 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	.Ltmp19 - .Lfunc_begin1
	$long,	.Ltmp149 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	88                              //  - 40
	$long,	0
	$long,	0
.Ldebug_loc11:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp18 - .Lfunc_begin1
	$long,	.Ltmp27 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	.Ltmp27 - .Lfunc_begin1
	$long,	.Ltmp35 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc12:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp18 - .Lfunc_begin1
	$long,	.Ltmp43 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	0
	$long,	0
.Ldebug_loc13:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp20 - .Lfunc_begin1
	$long,	.Ltmp31 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp33 - .Lfunc_begin1
	$long,	.Ltmp36 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc14:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp32 - .Lfunc_begin1
	$long,	.Ltmp33 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	.Ltmp43 - .Lfunc_begin1
	$long,	.Ltmp56 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	.Ltmp56 - .Lfunc_begin1
	$long,	.Ltmp64 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc15:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp35 - .Lfunc_begin1
	$long,	.Ltmp44 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc16:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp79 - .Lfunc_begin1
	$long,	.Ltmp80 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	.Ltmp82 - .Lfunc_begin1
	$long,	.Ltmp91 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	.Ltmp91 - .Lfunc_begin1
	$long,	.Ltmp116 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	184                             //  - 72
	$byte,	127                             // 
	$long,	.Ltmp116 - .Lfunc_begin1
	$long,	.Ltmp118 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	97                              // DW_OP_reg17
	$long,	0
	$long,	0
.Ldebug_loc17:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp61 - .Lfunc_begin1
	$long,	.Ltmp62 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp62 - .Lfunc_begin1
	$long,	.Ltmp71 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	108                             //  - 20
	$long,	.Ltmp71 - .Lfunc_begin1
	$long,	.Ltmp72 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	.Ltmp72 - .Lfunc_begin1
	$long,	.Ltmp145 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	108                             //  - 20
	$long,	0
	$long,	0
.Ldebug_loc18:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp59 - .Lfunc_begin1
	$long,	.Ltmp60 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp60 - .Lfunc_begin1
	$long,	.Ltmp80 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	100                             //  - 28
	$long,	.Ltmp82 - .Lfunc_begin1
	$long,	.Ltmp91 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	100                             //  - 28
	$long,	.Ltmp91 - .Lfunc_begin1
	$long,	.Ltmp116 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	101                             // DW_OP_reg21
	$long,	.Ltmp116 - .Lfunc_begin1
	$long,	.Ltmp118 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	100                             //  - 28
	$long,	0
	$long,	0
.Ldebug_loc19:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp59 - .Lfunc_begin1
	$long,	.Ltmp60 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp60 - .Lfunc_begin1
	$long,	.Ltmp145 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	100                             //  - 28
	$long,	0
	$long,	0
.Ldebug_loc20:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp48 - .Lfunc_begin1
	$long,	.Ltmp148 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	96                              // DW_OP_reg16
	$long,	0
	$long,	0
.Ldebug_loc21:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp51 - .Lfunc_begin1
	$long,	.Ltmp149 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	80                              //  - 48
	$long,	0
	$long,	0
.Ldebug_loc22:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp53 - .Lfunc_begin1
	$long,	.Ltmp64 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	98                              // DW_OP_reg18
	$long,	0
	$long,	0
.Ldebug_loc23:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp55 - .Lfunc_begin1
	$long,	.Ltmp57 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	95                              // DW_OP_reg15
	$long,	.Ltmp57 - .Lfunc_begin1
	$long,	.Ltmp64 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	.Ltmp70 - .Lfunc_begin1
	$long,	.Ltmp80 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	0
	$long,	0
.Ldebug_loc24:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp55 - .Lfunc_begin1
	$long,	.Ltmp64 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	17                              // DW_OP_consts
	$byte,	0                               // 0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp64 - .Lfunc_begin1
	$long,	.Ltmp86 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	64                              //  - 64
	$long,	.Ltmp86 - .Lfunc_begin1
	$long,	.Ltmp87 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	.Ltmp87 - .Lfunc_begin1
	$long,	.Ltmp145 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	64                              //  - 64
	$long,	0
	$long,	0
.Ldebug_loc25:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp55 - .Lfunc_begin1
	$long,	.Ltmp64 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	81                              // DW_OP_reg1
	$long,	0
	$long,	0
.Ldebug_loc26:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp76 - .Lfunc_begin1
	$long,	.Ltmp77 - .Lfunc_begin1
	$short,	2                               // Loc expr size
	$byte,	48                              // DW_OP_lit0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp80 - .Lfunc_begin1
	$long,	.Ltmp84 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	188                             //  - 68
	$byte,	127                             // 
	$long,	.Ltmp89 - .Lfunc_begin1
	$long,	.Ltmp145 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	134                             // DW_OP_breg22
	$byte,	188                             //  - 68
	$byte,	127                             // 
	$long,	0
	$long,	0
.Ldebug_loc27:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp80 - .Lfunc_begin1
	$long,	.Ltmp81 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	.Ltmp136 - .Lfunc_begin1
	$long,	.Ltmp139 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	17                              // DW_OP_consts
	$byte,	0                               // 0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp139 - .Lfunc_begin1
	$long,	.Ltmp145 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	99                              // DW_OP_reg19
	$long,	0
	$long,	0
.Ldebug_loc28:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp89 - .Lfunc_begin1
	$long,	.Ltmp91 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	17                              // DW_OP_consts
	$byte,	0                               // 0
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp91 - .Lfunc_begin1
	$long,	.Ltmp96 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	.Ltmp97 - .Lfunc_begin1
	$long,	.Ltmp116 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	94                              // DW_OP_reg14
	$long,	.Ltmp116 - .Lfunc_begin1
	$long,	.Ltmp118 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	17                              // DW_OP_consts
	$byte,	0                               // 0
	$byte,	159                             // DW_OP_stack_value
	$long,	0
	$long,	0
.Ldebug_loc29:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp108 - .Lfunc_begin1
	$long,	.Ltmp109 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	112                             // DW_OP_breg0
	$byte,	127                             //  - 1
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp109 - .Lfunc_begin1
	$long,	.Ltmp110 - .Lfunc_begin1
	$short,	1                               // Loc expr size
	$byte,	80                              // DW_OP_reg0
	$long,	0
	$long,	0
.Ldebug_loc30:
	$long,	 - 1
	$long,	.Lfunc_begin1                   //   base address
	$long,	.Ltmp124 - .Lfunc_begin1
	$long,	.Ltmp125 - .Lfunc_begin1
	$short,	3                               // Loc expr size
	$byte,	112                             // DW_OP_breg0
	$byte,	127                             //  - 1
	$byte,	159                             // DW_OP_stack_value
	$long,	.Ltmp125 - .Lfunc_begin1
	$long,	.Ltmp126 - .Lfunc_begin1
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
	$byte,	15                              // DW_TAG_pointer_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	4                               // Abbreviation Code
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
	$byte,	5                               // Abbreviation Code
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
	$byte,	6                               // Abbreviation Code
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
	$byte,	9                               // Abbreviation Code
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
	$byte,	10                              // Abbreviation Code
	$byte,	15                              // DW_TAG_pointer_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	11                              // Abbreviation Code
	$byte,	38                              // DW_TAG_const_type
	$byte,	0                               // DW_CHILDREN_no
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	12                              // Abbreviation Code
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
	$byte,	13                              // Abbreviation Code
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
	$byte,	14                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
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
	$byte,	15                              // Abbreviation Code
	$byte,	11                              // DW_TAG_lexical_block
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	18                              // DW_AT_high_pc
	$byte,	6                               // DW_FORM_data4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	16                              // Abbreviation Code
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
	$byte,	17                              // Abbreviation Code
	$ascii,	"\211\202\001"                  // DW_TAG_GNU_call_site
	$byte,	0                               // DW_CHILDREN_no
	$ascii,	"\223B"                         // DW_AT_GNU_call_site_target
	$byte,	24                              // DW_FORM_exprloc
	$byte,	17                              // DW_AT_low_pc
	$byte,	1                               // DW_FORM_addr
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	18                              // Abbreviation Code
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
	$byte,	19                              // Abbreviation Code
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
	$byte,	20                              // Abbreviation Code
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
	$byte,	21                              // Abbreviation Code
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
	$byte,	73                              // DW_AT_type
	$byte,	19                              // DW_FORM_ref4
	$byte,	63                              // DW_AT_external
	$byte,	25                              // DW_FORM_flag_present
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	22                              // Abbreviation Code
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
	$byte,	23                              // Abbreviation Code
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
	$byte,	24                              // Abbreviation Code
	$byte,	11                              // DW_TAG_lexical_block
	$byte,	1                               // DW_CHILDREN_yes
	$byte,	85                              // DW_AT_ranges
	$byte,	23                              // DW_FORM_sec_offset
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	25                              // Abbreviation Code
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
	$byte,	26                              // Abbreviation Code
	$byte,	5                               // DW_TAG_formal_parameter
	$byte,	0                               // DW_CHILDREN_no
	$byte,	2                               // DW_AT_location
	$byte,	24                              // DW_FORM_exprloc
	$byte,	49                              // DW_AT_abstract_origin
	$byte,	19                              // DW_FORM_ref4
	$byte,	0                               // EOM(1)
	$byte,	0                               // EOM(2)
	$byte,	27                              // Abbreviation Code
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
	$byte,	1                               // Abbrev [1] 0xb:0x5be DW_TAG_compile_unit
	$long,	.Linfo_string0                  // DW_AT_producer
	$short,	12                              // DW_AT_language
	$long,	.Linfo_string1                  // DW_AT_name
	$long,	.Lline_table_start0             // DW_AT_stmt_list
	$long,	.Linfo_string2                  // DW_AT_comp_dir
	$long,	0                               // DW_AT_low_pc
	$long,	.Ldebug_ranges3                 // DW_AT_ranges
	$byte,	2                               // Abbrev [2] 0x26:0x11 DW_TAG_variable
	$long,	.Linfo_string3                  // DW_AT_name
	$long,	55                              // DW_AT_type
                                        // DW_AT_external
	$byte,	2                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	dpu_info
	$byte,	3                               // Abbrev [3] 0x37:0x5 DW_TAG_pointer_type
	$long,	60                              // DW_AT_type
	$byte,	4                               // Abbrev [4] 0x3c:0x2d DW_TAG_structure_type
	$long,	.Linfo_string9                  // DW_AT_name
	$byte,	12                              // DW_AT_byte_size
	$byte,	2                               // DW_AT_decl_file
	$byte,	13                              // DW_AT_decl_line
	$byte,	5                               // Abbrev [5] 0x44:0xc DW_TAG_member
	$long,	.Linfo_string4                  // DW_AT_name
	$long,	105                             // DW_AT_type
	$byte,	2                               // DW_AT_decl_file
	$byte,	14                              // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	5                               // Abbrev [5] 0x50:0xc DW_TAG_member
	$long,	.Linfo_string7                  // DW_AT_name
	$long,	105                             // DW_AT_type
	$byte,	2                               // DW_AT_decl_file
	$byte,	15                              // DW_AT_decl_line
	$byte,	4                               // DW_AT_data_member_location
	$byte,	5                               // Abbrev [5] 0x5c:0xc DW_TAG_member
	$long,	.Linfo_string8                  // DW_AT_name
	$long,	105                             // DW_AT_type
	$byte,	2                               // DW_AT_decl_file
	$byte,	16                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	6                               // Abbrev [6] 0x69:0xb DW_TAG_typedef
	$long,	116                             // DW_AT_type
	$long,	.Linfo_string6                  // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0x74:0x7 DW_TAG_base_type
	$long,	.Linfo_string5                  // DW_AT_name
	$byte,	7                               // DW_AT_encoding
	$byte,	4                               // DW_AT_byte_size
	$byte,	8                               // Abbrev [8] 0x7b:0x12 DW_TAG_variable
	$long,	.Linfo_string10                 // DW_AT_name
	$long,	141                             // DW_AT_type
                                        // DW_AT_external
	$byte,	3                               // DW_AT_decl_file
	$byte,	15                              // DW_AT_decl_line
	$byte,	8                               // DW_AT_alignment
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	DPU_INPUT_ARGUMENTS
	$byte,	6                               // Abbrev [6] 0x8d:0xb DW_TAG_typedef
	$long,	152                             // DW_AT_type
	$long,	.Linfo_string15                 // DW_AT_name
	$byte,	2                               // DW_AT_decl_file
	$byte,	10                              // DW_AT_decl_line
	$byte,	9                               // Abbrev [9] 0x98:0x35 DW_TAG_structure_type
	$byte,	16                              // DW_AT_byte_size
	$byte,	2                               // DW_AT_decl_file
	$byte,	5                               // DW_AT_decl_line
	$byte,	5                               // Abbrev [5] 0x9c:0xc DW_TAG_member
	$long,	.Linfo_string11                 // DW_AT_name
	$long,	105                             // DW_AT_type
	$byte,	2                               // DW_AT_decl_file
	$byte,	6                               // DW_AT_decl_line
	$byte,	0                               // DW_AT_data_member_location
	$byte,	5                               // Abbrev [5] 0xa8:0xc DW_TAG_member
	$long,	.Linfo_string12                 // DW_AT_name
	$long,	105                             // DW_AT_type
	$byte,	2                               // DW_AT_decl_file
	$byte,	7                               // DW_AT_decl_line
	$byte,	4                               // DW_AT_data_member_location
	$byte,	5                               // Abbrev [5] 0xb4:0xc DW_TAG_member
	$long,	.Linfo_string13                 // DW_AT_name
	$long,	105                             // DW_AT_type
	$byte,	2                               // DW_AT_decl_file
	$byte,	8                               // DW_AT_decl_line
	$byte,	8                               // DW_AT_data_member_location
	$byte,	5                               // Abbrev [5] 0xc0:0xc DW_TAG_member
	$long,	.Linfo_string14                 // DW_AT_name
	$long,	105                             // DW_AT_type
	$byte,	2                               // DW_AT_decl_file
	$byte,	9                               // DW_AT_decl_line
	$byte,	12                              // DW_AT_data_member_location
	$byte,	0                               // End Of Children Mark
	$byte,	2                               // Abbrev [2] 0xcd:0x11 DW_TAG_variable
	$long,	.Linfo_string16                 // DW_AT_name
	$long,	222                             // DW_AT_type
                                        // DW_AT_external
	$byte,	3                               // DW_AT_decl_file
	$byte,	28                              // DW_AT_decl_line
	$byte,	5                               // DW_AT_location
	$byte,	3
	$long,	__atomic_bit_barrier_my_barrier
	$byte,	6                               // Abbrev [6] 0xde:0xb DW_TAG_typedef
	$long,	233                             // DW_AT_type
	$long,	.Linfo_string18                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	40                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0xe9:0x7 DW_TAG_base_type
	$long,	.Linfo_string17                 // DW_AT_name
	$byte,	8                               // DW_AT_encoding
	$byte,	1                               // DW_AT_byte_size
	$byte,	10                              // Abbrev [10] 0xf0:0x1 DW_TAG_pointer_type
	$byte,	3                               // Abbrev [3] 0xf1:0x5 DW_TAG_pointer_type
	$long,	105                             // DW_AT_type
	$byte,	6                               // Abbrev [6] 0xf6:0xb DW_TAG_typedef
	$long,	257                             // DW_AT_type
	$long,	.Linfo_string20                 // DW_AT_name
	$byte,	1                               // DW_AT_decl_file
	$byte,	29                              // DW_AT_decl_line
	$byte,	7                               // Abbrev [7] 0x101:0x7 DW_TAG_base_type
	$long,	.Linfo_string19                 // DW_AT_name
	$byte,	5                               // DW_AT_encoding
	$byte,	4                               // DW_AT_byte_size
	$byte,	3                               // Abbrev [3] 0x108:0x5 DW_TAG_pointer_type
	$long,	269                             // DW_AT_type
	$byte,	11                              // Abbrev [11] 0x10d:0x1 DW_TAG_const_type
	$byte,	12                              // Abbrev [12] 0x10e:0x6c DW_TAG_subprogram
	$long,	.Lfunc_begin0                   // DW_AT_low_pc
	$long,	.Lfunc_end0 - .Lfunc_begin0       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string28                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
                                        // DW_AT_prototyped
                                        // DW_AT_external
	$byte,	13                              // Abbrev [13] 0x11f:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc0                    // DW_AT_location
	$long,	.Linfo_string30                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$long,	241                             // DW_AT_type
	$byte,	13                              // Abbrev [13] 0x12e:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc1                    // DW_AT_location
	$long,	.Linfo_string31                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$long,	241                             // DW_AT_type
	$byte,	13                              // Abbrev [13] 0x13d:0xf DW_TAG_formal_parameter
	$long,	.Ldebug_loc2                    // DW_AT_location
	$long,	.Linfo_string32                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$long,	241                             // DW_AT_type
	$byte,	14                              // Abbrev [14] 0x14c:0xd DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	83
	$long,	.Linfo_string33                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	18                              // DW_AT_decl_line
	$long,	257                             // DW_AT_type
	$byte,	15                              // Abbrev [15] 0x159:0x19 DW_TAG_lexical_block
	$long,	.Ltmp0                          // DW_AT_low_pc
	$long,	.Ltmp7 - .Ltmp0                   // DW_AT_high_pc
	$byte,	16                              // Abbrev [16] 0x162:0xf DW_TAG_variable
	$long,	.Ldebug_loc3                    // DW_AT_location
	$long,	.Linfo_string34                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	20                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	17                              // Abbrev [17] 0x172:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp4                          // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	18                              // Abbrev [18] 0x17a:0xc DW_TAG_subprogram
	$long,	.Linfo_string21                 // DW_AT_name
	$byte,	4                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	390                             // DW_AT_type
	$byte,	1                               // DW_AT_inline
	$byte,	6                               // Abbrev [6] 0x186:0xb DW_TAG_typedef
	$long,	116                             // DW_AT_type
	$long,	.Linfo_string22                 // DW_AT_name
	$byte,	6                               // DW_AT_decl_file
	$byte,	27                              // DW_AT_decl_line
	$byte,	19                              // Abbrev [19] 0x191:0x2a DW_TAG_subprogram
	$long,	.Linfo_string23                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	20                              // Abbrev [20] 0x199:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string24                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	264                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x1a4:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string25                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	240                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x1af:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string26                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	51                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	19                              // Abbrev [19] 0x1bb:0x2a DW_TAG_subprogram
	$long,	.Linfo_string27                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
                                        // DW_AT_prototyped
	$byte,	1                               // DW_AT_inline
	$byte,	20                              // Abbrev [20] 0x1c3:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string24                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	264                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x1ce:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string25                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	240                             // DW_AT_type
	$byte,	20                              // Abbrev [20] 0x1d9:0xb DW_TAG_formal_parameter
	$long,	.Linfo_string26                 // DW_AT_name
	$byte,	5                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	21                              // Abbrev [21] 0x1e5:0x3e3 DW_TAG_subprogram
	$long,	.Lfunc_begin1                   // DW_AT_low_pc
	$long,	.Lfunc_end1 - .Lfunc_begin1       // DW_AT_high_pc
	$byte,	1                               // DW_AT_frame_base
	$byte,	102
                                        // DW_AT_GNU_all_call_sites
	$long,	.Linfo_string29                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	31                              // DW_AT_decl_line
	$long,	257                             // DW_AT_type
                                        // DW_AT_external
	$byte,	16                              // Abbrev [16] 0x1fa:0xf DW_TAG_variable
	$long,	.Ldebug_loc4                    // DW_AT_location
	$long,	.Linfo_string35                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	33                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x209:0xf DW_TAG_variable
	$long,	.Ldebug_loc5                    // DW_AT_location
	$long,	.Linfo_string11                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	47                              // DW_AT_decl_line
	$long,	246                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x218:0xf DW_TAG_variable
	$long,	.Ldebug_loc6                    // DW_AT_location
	$long,	.Linfo_string12                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	48                              // DW_AT_decl_line
	$long,	246                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x227:0xf DW_TAG_variable
	$long,	.Ldebug_loc7                    // DW_AT_location
	$long,	.Linfo_string36                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	55                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x236:0xf DW_TAG_variable
	$long,	.Ldebug_loc8                    // DW_AT_location
	$long,	.Linfo_string37                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	52                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x245:0xf DW_TAG_variable
	$long,	.Ldebug_loc9                    // DW_AT_location
	$long,	.Linfo_string14                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	50                              // DW_AT_decl_line
	$long,	105                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x254:0xf DW_TAG_variable
	$long,	.Ldebug_loc10                   // DW_AT_location
	$long,	.Linfo_string13                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	49                              // DW_AT_decl_line
	$long,	105                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x263:0xf DW_TAG_variable
	$long,	.Ldebug_loc11                   // DW_AT_location
	$long,	.Linfo_string38                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	53                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x272:0xf DW_TAG_variable
	$long,	.Ldebug_loc12                   // DW_AT_location
	$long,	.Linfo_string39                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	56                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x281:0xf DW_TAG_variable
	$long,	.Ldebug_loc13                   // DW_AT_location
	$long,	.Linfo_string40                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	58                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x290:0xf DW_TAG_variable
	$long,	.Ldebug_loc14                   // DW_AT_location
	$long,	.Linfo_string41                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	54                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	22                              // Abbrev [22] 0x29f:0xb DW_TAG_variable
	$long,	.Linfo_string43                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	81                              // DW_AT_decl_line
	$long,	105                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x2aa:0xf DW_TAG_variable
	$long,	.Ldebug_loc16                   // DW_AT_location
	$long,	.Linfo_string44                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	84                              // DW_AT_decl_line
	$long,	105                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x2b9:0xf DW_TAG_variable
	$long,	.Ldebug_loc17                   // DW_AT_location
	$long,	.Linfo_string45                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	83                              // DW_AT_decl_line
	$long,	105                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x2c8:0xf DW_TAG_variable
	$long,	.Ldebug_loc18                   // DW_AT_location
	$long,	.Linfo_string46                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	85                              // DW_AT_decl_line
	$long,	105                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x2d7:0xf DW_TAG_variable
	$long,	.Ldebug_loc19                   // DW_AT_location
	$long,	.Linfo_string47                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	82                              // DW_AT_decl_line
	$long,	105                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x2e6:0xf DW_TAG_variable
	$long,	.Ldebug_loc20                   // DW_AT_location
	$long,	.Linfo_string48                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	88                              // DW_AT_decl_line
	$long,	241                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x2f5:0xf DW_TAG_variable
	$long,	.Ldebug_loc21                   // DW_AT_location
	$long,	.Linfo_string49                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	89                              // DW_AT_decl_line
	$long,	241                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x304:0xf DW_TAG_variable
	$long,	.Ldebug_loc22                   // DW_AT_location
	$long,	.Linfo_string50                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	90                              // DW_AT_decl_line
	$long,	241                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x313:0xf DW_TAG_variable
	$long,	.Ldebug_loc24                   // DW_AT_location
	$long,	.Linfo_string51                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	93                              // DW_AT_decl_line
	$long,	257                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x322:0xf DW_TAG_variable
	$long,	.Ldebug_loc25                   // DW_AT_location
	$long,	.Linfo_string52                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	91                              // DW_AT_decl_line
	$long,	241                             // DW_AT_type
	$byte,	23                              // Abbrev [23] 0x331:0x10 DW_TAG_inlined_subroutine
	$long,	378                             // DW_AT_abstract_origin
	$long,	.Ltmp10                         // DW_AT_low_pc
	$long,	.Ltmp12 - .Ltmp10                 // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	33                              // DW_AT_call_line
	$byte,	28                              // DW_AT_call_column
	$byte,	15                              // Abbrev [15] 0x341:0x19 DW_TAG_lexical_block
	$long,	.Ltmp34                         // DW_AT_low_pc
	$long,	.Ltmp44 - .Ltmp34                 // DW_AT_high_pc
	$byte,	16                              // Abbrev [16] 0x34a:0xf DW_TAG_variable
	$long,	.Ldebug_loc15                   // DW_AT_location
	$long,	.Linfo_string42                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	66                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	24                              // Abbrev [24] 0x35a:0x18d DW_TAG_lexical_block
	$long,	.Ldebug_ranges2                 // DW_AT_ranges
	$byte,	16                              // Abbrev [16] 0x35f:0xf DW_TAG_variable
	$long,	.Ldebug_loc23                   // DW_AT_location
	$long,	.Linfo_string34                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	96                              // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	25                              // Abbrev [25] 0x36e:0x25 DW_TAG_inlined_subroutine
	$long,	401                             // DW_AT_abstract_origin
	$long,	.Ltmp67                         // DW_AT_low_pc
	$long,	.Ltmp68 - .Ltmp67                 // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	188                             // DW_AT_call_line
	$byte,	3                               // DW_AT_call_column
	$byte,	26                              // Abbrev [26] 0x37e:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	95
	$long,	409                             // DW_AT_abstract_origin
	$byte,	26                              // Abbrev [26] 0x385:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	99
	$long,	420                             // DW_AT_abstract_origin
	$byte,	27                              // Abbrev [27] 0x38c:0x6 DW_TAG_formal_parameter
	$byte,	8                               // DW_AT_const_value
	$long,	431                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	24                              // Abbrev [24] 0x393:0x153 DW_TAG_lexical_block
	$long,	.Ldebug_ranges1                 // DW_AT_ranges
	$byte,	16                              // Abbrev [16] 0x398:0xf DW_TAG_variable
	$long,	.Ldebug_loc26                   // DW_AT_location
	$long,	.Linfo_string33                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	104                             // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	24                              // Abbrev [24] 0x3a7:0x13e DW_TAG_lexical_block
	$long,	.Ldebug_ranges0                 // DW_AT_ranges
	$byte,	16                              // Abbrev [16] 0x3ac:0xf DW_TAG_variable
	$long,	.Ldebug_loc27                   // DW_AT_location
	$long,	.Linfo_string53                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	106                             // DW_AT_decl_line
	$long,	257                             // DW_AT_type
	$byte,	16                              // Abbrev [16] 0x3bb:0xf DW_TAG_variable
	$long,	.Ldebug_loc28                   // DW_AT_location
	$long,	.Linfo_string54                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	106                             // DW_AT_decl_line
	$long,	257                             // DW_AT_type
	$byte,	25                              // Abbrev [25] 0x3ca:0x28 DW_TAG_inlined_subroutine
	$long,	443                             // DW_AT_abstract_origin
	$long,	.Ltmp100                        // DW_AT_low_pc
	$long,	.Ltmp101 - .Ltmp100               // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	111                             // DW_AT_call_line
	$byte,	5                               // DW_AT_call_column
	$byte,	26                              // Abbrev [26] 0x3da:0x9 DW_TAG_formal_parameter
	$byte,	3                               // DW_AT_location
	$byte,	145
	$ascii,	"\270\177"
	$long,	451                             // DW_AT_abstract_origin
	$byte,	26                              // Abbrev [26] 0x3e3:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	96
	$long,	462                             // DW_AT_abstract_origin
	$byte,	27                              // Abbrev [27] 0x3ea:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\020"                      // DW_AT_const_value
	$long,	473                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	25                              // Abbrev [25] 0x3f2:0x26 DW_TAG_inlined_subroutine
	$long,	443                             // DW_AT_abstract_origin
	$long,	.Ltmp104                        // DW_AT_low_pc
	$long,	.Ltmp105 - .Ltmp104               // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	114                             // DW_AT_call_line
	$byte,	5                               // DW_AT_call_column
	$byte,	26                              // Abbrev [26] 0x402:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	101
	$long,	451                             // DW_AT_abstract_origin
	$byte,	26                              // Abbrev [26] 0x409:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	100
	$long,	462                             // DW_AT_abstract_origin
	$byte,	27                              // Abbrev [27] 0x410:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\020"                      // DW_AT_const_value
	$long,	473                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	15                              // Abbrev [15] 0x418:0x19 DW_TAG_lexical_block
	$long,	.Ltmp108                        // DW_AT_low_pc
	$long,	.Ltmp111 - .Ltmp108               // DW_AT_high_pc
	$byte,	16                              // Abbrev [16] 0x421:0xf DW_TAG_variable
	$long,	.Ldebug_loc29                   // DW_AT_location
	$long,	.Linfo_string55                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	120                             // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	25                              // Abbrev [25] 0x431:0x28 DW_TAG_inlined_subroutine
	$long,	443                             // DW_AT_abstract_origin
	$long,	.Ltmp113                        // DW_AT_low_pc
	$long,	.Ltmp114 - .Ltmp113               // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	126                             // DW_AT_call_line
	$byte,	6                               // DW_AT_call_column
	$byte,	26                              // Abbrev [26] 0x441:0x9 DW_TAG_formal_parameter
	$byte,	3                               // DW_AT_location
	$byte,	145
	$ascii,	"\270\177"
	$long,	451                             // DW_AT_abstract_origin
	$byte,	26                              // Abbrev [26] 0x44a:0x8 DW_TAG_formal_parameter
	$byte,	2                               // DW_AT_location
	$byte,	145
	$byte,	80
	$long,	462                             // DW_AT_abstract_origin
	$byte,	27                              // Abbrev [27] 0x452:0x6 DW_TAG_formal_parameter
	$byte,	8                               // DW_AT_const_value
	$long,	473                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	25                              // Abbrev [25] 0x459:0x26 DW_TAG_inlined_subroutine
	$long,	443                             // DW_AT_abstract_origin
	$long,	.Ltmp120                        // DW_AT_low_pc
	$long,	.Ltmp121 - .Ltmp120               // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	141                             // DW_AT_call_line
	$byte,	4                               // DW_AT_call_column
	$byte,	26                              // Abbrev [26] 0x469:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	97
	$long,	451                             // DW_AT_abstract_origin
	$byte,	26                              // Abbrev [26] 0x470:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	96
	$long,	462                             // DW_AT_abstract_origin
	$byte,	27                              // Abbrev [27] 0x477:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\020"                      // DW_AT_const_value
	$long,	473                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	15                              // Abbrev [15] 0x47f:0x19 DW_TAG_lexical_block
	$long,	.Ltmp124                        // DW_AT_low_pc
	$long,	.Ltmp127 - .Ltmp124               // DW_AT_high_pc
	$byte,	16                              // Abbrev [16] 0x488:0xf DW_TAG_variable
	$long,	.Ldebug_loc30                   // DW_AT_location
	$long,	.Linfo_string55                 // DW_AT_name
	$byte,	3                               // DW_AT_decl_file
	$byte,	146                             // DW_AT_decl_line
	$long,	116                             // DW_AT_type
	$byte,	0                               // End Of Children Mark
	$byte,	25                              // Abbrev [25] 0x498:0x26 DW_TAG_inlined_subroutine
	$long,	443                             // DW_AT_abstract_origin
	$long,	.Ltmp129                        // DW_AT_low_pc
	$long,	.Ltmp130 - .Ltmp129               // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	153                             // DW_AT_call_line
	$byte,	5                               // DW_AT_call_column
	$byte,	26                              // Abbrev [26] 0x4a8:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	80
	$long,	451                             // DW_AT_abstract_origin
	$byte,	26                              // Abbrev [26] 0x4af:0x8 DW_TAG_formal_parameter
	$byte,	2                               // DW_AT_location
	$byte,	145
	$byte,	80
	$long,	462                             // DW_AT_abstract_origin
	$byte,	27                              // Abbrev [27] 0x4b7:0x6 DW_TAG_formal_parameter
	$byte,	8                               // DW_AT_const_value
	$long,	473                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	25                              // Abbrev [25] 0x4be:0x26 DW_TAG_inlined_subroutine
	$long,	443                             // DW_AT_abstract_origin
	$long,	.Ltmp134                        // DW_AT_low_pc
	$long,	.Ltmp135 - .Ltmp134               // DW_AT_high_pc
	$byte,	3                               // DW_AT_call_file
	$byte,	160                             // DW_AT_call_line
	$byte,	4                               // DW_AT_call_column
	$byte,	26                              // Abbrev [26] 0x4ce:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	101
	$long,	451                             // DW_AT_abstract_origin
	$byte,	26                              // Abbrev [26] 0x4d5:0x7 DW_TAG_formal_parameter
	$byte,	1                               // DW_AT_location
	$byte,	98
	$long,	462                             // DW_AT_abstract_origin
	$byte,	27                              // Abbrev [27] 0x4dc:0x7 DW_TAG_formal_parameter
	$ascii,	"\200\020"                      // DW_AT_const_value
	$long,	473                             // DW_AT_abstract_origin
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
	$byte,	17                              // Abbrev [17] 0x4e7:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp13                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x4ee:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp14                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x4f5:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp15                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x4fc:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp32                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x503:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp38                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x50a:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp40                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x511:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp42                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x518:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp45                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x51f:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp47                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x526:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp50                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x52d:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp52                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x534:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp54                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x53b:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp66                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x542:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp69                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x549:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp78                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x550:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp81                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x557:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp93                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x55e:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp99                         // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x565:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp102                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x56c:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp103                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x573:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp106                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x57a:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp112                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x581:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp115                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x588:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp119                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x58f:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp122                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x596:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp128                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x59d:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp132                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x5a4:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp134                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x5ab:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp136                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x5b2:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp141                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x5b9:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp146                        // DW_AT_low_pc
	$byte,	17                              // Abbrev [17] 0x5c0:0x7 DW_TAG_GNU_call_site
	$byte,	1                               // DW_AT_GNU_call_site_target
	$byte,	103
	$long,	.Ltmp147                        // DW_AT_low_pc
	$byte,	0                               // End Of Children Mark
	$byte,	0                               // End Of Children Mark
.Ldebug_info_end0:
	$section,	%debug_ranges,"",@progbits
.Ldebug_ranges0:
	$long,	.Ltmp80
	$long,	.Ltmp83
	$long,	.Ltmp85
	$long,	.Ltmp88
	$long,	.Ltmp89
	$long,	.Ltmp116
	$long,	.Ltmp117
	$long,	.Ltmp145
	$long,	0
	$long,	0
.Ldebug_ranges1:
	$long,	.Ltmp75
	$long,	.Ltmp77
	$long,	.Ltmp80
	$long,	.Ltmp116
	$long,	.Ltmp117
	$long,	.Ltmp145
	$long,	0
	$long,	0
.Ldebug_ranges2:
	$long,	.Ltmp55
	$long,	.Ltmp58
	$long,	.Ltmp63
	$long,	.Ltmp145
	$long,	0
	$long,	0
.Ldebug_ranges3:
	$long,	.Lfunc_begin0
	$long,	.Lfunc_end0
	$long,	.Lfunc_begin1
	$long,	.Lfunc_end1
	$long,	0
	$long,	0
	$section,	%debug_str,"MS",@progbits,1
.Linfo_string0:
	$asciz,	"clang version 12.0.0 (https://github.com/upmem/llvm - project.git d36425841d9a4d1420b7aa155675f6ae8bcf9f08)" // string offset=0
.Linfo_string1:
	$asciz,	"dpu/task.c"                    // string offset=106
.Linfo_string2:
	$asciz,	"/home/krakos/niwe/normal/python_cpp/uPIMulator_frontend/benchmark/GEMV" // string offset=117
.Linfo_string3:
	$asciz,	"dpu_info"                      // string offset=188
.Linfo_string4:
	$asciz,	"rows_per_dpu"                  // string offset=197
.Linfo_string5:
	$asciz,	"unsigned int"                  // string offset=210
.Linfo_string6:
	$asciz,	"uint32_t"                      // string offset=223
.Linfo_string7:
	$asciz,	"rows_per_dpu_pad"              // string offset=232
.Linfo_string8:
	$asciz,	"prev_rows_dpu"                 // string offset=249
.Linfo_string9:
	$asciz,	"dpu_info_t"                    // string offset=263
.Linfo_string10:
	$asciz,	"DPU_INPUT_ARGUMENTS"           // string offset=274
.Linfo_string11:
	$asciz,	"n_size"                        // string offset=294
.Linfo_string12:
	$asciz,	"n_size_pad"                    // string offset=301
.Linfo_string13:
	$asciz,	"nr_rows"                       // string offset=312
.Linfo_string14:
	$asciz,	"max_rows"                      // string offset=320
.Linfo_string15:
	$asciz,	"dpu_arguments_t"               // string offset=329
.Linfo_string16:
	$asciz,	"__atomic_bit_barrier_my_barrier" // string offset=345
.Linfo_string17:
	$asciz,	"unsigned char"                 // string offset=377
.Linfo_string18:
	$asciz,	"uint8_t"                       // string offset=391
.Linfo_string19:
	$asciz,	"int"                           // string offset=399
.Linfo_string20:
	$asciz,	"int32_t"                       // string offset=403
.Linfo_string21:
	$asciz,	"me"                            // string offset=411
.Linfo_string22:
	$asciz,	"sysname_t"                     // string offset=414
.Linfo_string23:
	$asciz,	"mram_write"                    // string offset=424
.Linfo_string24:
	$asciz,	"from"                          // string offset=435
.Linfo_string25:
	$asciz,	"to"                            // string offset=440
.Linfo_string26:
	$asciz,	"nb_of_bytes"                   // string offset=443
.Linfo_string27:
	$asciz,	"mram_read"                     // string offset=455
.Linfo_string28:
	$asciz,	"gemv"                          // string offset=465
.Linfo_string29:
	$asciz,	"main"                          // string offset=470
.Linfo_string30:
	$asciz,	"bufferC"                       // string offset=475
.Linfo_string31:
	$asciz,	"bufferA"                       // string offset=483
.Linfo_string32:
	$asciz,	"bufferB"                       // string offset=491
.Linfo_string33:
	$asciz,	"pos"                           // string offset=499
.Linfo_string34:
	$asciz,	"i"                             // string offset=503
.Linfo_string35:
	$asciz,	"tasklet_id"                    // string offset=505
.Linfo_string36:
	$asciz,	"chunks"                        // string offset=516
.Linfo_string37:
	$asciz,	"nrows"                         // string offset=523
.Linfo_string38:
	$asciz,	"rows_per_tasklet"              // string offset=529
.Linfo_string39:
	$asciz,	"dbl_chunks"                    // string offset=546
.Linfo_string40:
	$asciz,	"rest_rows"                     // string offset=557
.Linfo_string41:
	$asciz,	"start_row"                     // string offset=567
.Linfo_string42:
	$asciz,	"hlf_rest_rows"                 // string offset=577
.Linfo_string43:
	$asciz,	"mram_base_addr_A"              // string offset=591
.Linfo_string44:
	$asciz,	"mram_temp_addr_A"              // string offset=608
.Linfo_string45:
	$asciz,	"mram_base_addr_C"              // string offset=625
.Linfo_string46:
	$asciz,	"mram_temp_addr_B"              // string offset=642
.Linfo_string47:
	$asciz,	"mram_base_addr_B"              // string offset=659
.Linfo_string48:
	$asciz,	"cache_A"                       // string offset=676
.Linfo_string49:
	$asciz,	"cache_A_aux"                   // string offset=684
.Linfo_string50:
	$asciz,	"cache_B"                       // string offset=696
.Linfo_string51:
	$asciz,	"offset"                        // string offset=704
.Linfo_string52:
	$asciz,	"cache_C"                       // string offset=711
.Linfo_string53:
	$asciz,	"j"                             // string offset=719
.Linfo_string54:
	$asciz,	"n"                             // string offset=721
.Linfo_string55:
	$asciz,	"off"                           // string offset=723
	$addrsig,
	$addrsig_sym, my_barrier
	$addrsig_sym, DPU_INPUT_ARGUMENTS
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
