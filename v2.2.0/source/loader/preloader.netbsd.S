/*
	(c) 2021 Dmitry Grinberg   https://dmitry.gr
	Non-commercial use only OR licensing@dmitry.gr
*/

.globl stack_start
.globl start
.globl __bss_start
.globl __bss_end
.set noreorder
.set noat


#include "../hypercall.h"

.globl preloader
.section .preloader
entry:
	b     pre_entry
	nop
	
promcall:
	b     handle_promcall
	nop

pre_entry:
	li    $a1, 0x00000200		//to 0x80000200
	li    $a0, 1				//sector 1
	li    $at, H_STOR_READ
	b     continuation
	.word HYPERCALL
	.balign 512

continuation:
	