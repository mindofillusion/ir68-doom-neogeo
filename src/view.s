	.text
	.file	"view.5e2c78ce0f58ce84-cgu.0"
	.section	.text.ir68_wide,"ax",@progbits
	.globl	ir68_wide
	.p2align	1
	.type	ir68_wide,@function
ir68_wide:
 move.w 10(%sp),%d0
 muls.w 6(%sp),%d0
 rts
.Lfunc_end0:
	.size	ir68_wide, .Lfunc_end0-ir68_wide

	.section	.text.ir68_dot2,"ax",@progbits
	.globl	ir68_dot2
	.p2align	1
	.type	ir68_dot2,@function
ir68_dot2:
	suba.l	#12, %sp
	movem.l	%d2, (8,%sp)
	move.w	(18,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(22,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	move.l	%d0, %d2
	move.w	(26,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(30,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	add.l	%d2, %d0
	movem.l	(8,%sp), %d2
	adda.l	#12, %sp
	rts
.Lfunc_end1:
	.size	ir68_dot2, .Lfunc_end1-ir68_dot2

	.section	.text.ir68_det2,"ax",@progbits
	.globl	ir68_det2
	.p2align	1
	.type	ir68_det2,@function
ir68_det2:
	suba.l	#12, %sp
	movem.l	%d2, (8,%sp)
	move.w	(18,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(30,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	move.l	%d0, %d2
	move.w	(22,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(26,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	sub.l	%d0, %d2
	move.l	%d2, %d0
	movem.l	(8,%sp), %d2
	adda.l	#12, %sp
	rts
.Lfunc_end2:
	.size	ir68_det2, .Lfunc_end2-ir68_det2

	.section	.text.ir68_stage_palette,"ax",@progbits
	.globl	ir68_stage_palette
	.p2align	1
	.type	ir68_stage_palette,@function
ir68_stage_palette:
	suba.l	#4, %sp
	movem.l	%d2, (0,%sp)
	move.l	(8,%sp), %d0
	move.l	#1049210, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB3_1
.LBB3_4:
	move.b	#0, 0x300001
	cmpi.w	#0, (%a0)
	bne	.LBB3_4
.LBB3_1:
	move.l	#1068550, %a0
	add.l	#8, %d0
	move.l	%d0, %a1
.LBB3_2:
	move.w	(-6,%a1), (-6,%a0)
	move.w	(-4,%a1), (-4,%a0)
	move.w	(-2,%a1), (-2,%a0)
	move.w	(%a1), (%a0)
	move.l	%a1, %d0
	add.l	#32, %d0
	move.l	%a0, %d1
	add.l	#8, %d1
	move.l	%d1, %d2
	sub.l	#1068678, %d2
	move.l	%d0, %a1
	move.l	%d1, %a0
	bne	.LBB3_2
	move.w	#1, 0x10027e
	movem.l	(0,%sp), %d2
	adda.l	#4, %sp
	rts
.Lfunc_end3:
	.size	ir68_stage_palette, .Lfunc_end3-ir68_stage_palette

	.section	.text.ir68_init,"ax",@progbits
	.globl	ir68_init
	.p2align	1
	.type	ir68_init,@function
ir68_init:
	suba.l	#4, %sp
	move.l	0x20000, %d0
	sub.l	#1230124600, %d0
	bne	.LBB4_2
	move.l	#176128, (%sp)
	jsr	ir68_stage_palette
	move.w	#0, 0x401ffe
	move.w	#0, 0x10027c
	move.w	#26692, 0x100208
	move.w	0x20004, 0x10020a
	move.w	0x20006, 0x10020c
	move.w	0x20008, 0x10020e
	move.w	0x2000a, 0x100210
	jsr	_ZN4view13objects_reset17h5081b41312b01a78E
	bra	.LBB4_3
.LBB4_2:
	move.w	#2989, 0x100208
.LBB4_3:
	adda.l	#4, %sp
	rts
.Lfunc_end4:
	.size	ir68_init, .Lfunc_end4-ir68_init

	.section	.text.ir68_frame,"ax",@progbits
	.globl	ir68_frame
	.p2align	1
	.type	ir68_frame,@function
ir68_frame:
	suba.l	#64, %sp
	movem.l	%d2-%d7/%a2-%a6, (16,%sp)
	move.l	#1049096, %a0
	move.w	(%a0), %d0
	and.l	#65535, %d0
	sub.l	#26692, %d0
	bne	.LBB5_23
	moveq	#1, %d1
	moveq	#0, %d4
	moveq	#5, %d3
	move.l	#3145728, %a0
	move.b	(%a0), %d0
	and.l	#255, %d0
	move.l	%d0, %d2
	not.l	%d2
	move.l	%d2, %d5
	and.l	#63, %d5
	move.l	#_ZN4view7PROFILE17he9f49d4dc9069e49E, %a0
.LBB5_2:
	move.b	(0,%a0,%d3), %d6
	move.b	%d6, %d7
	sub.b	#20, %d7
	bcc	.LBB5_3
	and.l	#255, %d6
	move.l	%d5, %d7
	lsr.l	%d6, %d7
	and.l	#1, %d7
	neg.l	%d7
	and.l	%d1, %d7
	or.l	%d7, %d4
.LBB5_3:
	lsl.l	#1, %d1
	add.l	#1, %d3
	move.l	%d3, %d6
	sub.l	#14, %d6
	bne	.LBB5_2
	move.l	%d4, %d1
	and.l	#3, %d1
	sub.l	#3, %d1
	bne	.LBB5_6
	and.l	#-4, %d4
.LBB5_6:
	move.l	%d4, %d1
	and.l	#12, %d1
	sub.l	#12, %d1
	bne	.LBB5_8
	and.l	#-13, %d4
.LBB5_8:
	and.l	#64, %d0
	move.l	%d4, %d1
	and.l	#12, %d1
	cmpi.l	#0, %d1
	sne	%d3
	cmpi.l	#0, %d0
	seq	%d7
	move.w	0x10494e, %d1
	move.l	%d4, %d0
	and.l	#32, %d0
	bne	.LBB5_10
	cmpi.w	#0, %d1
	bne	.LBB5_23
.LBB5_10:
	move.l	%d4, %d5
	and.l	#63, %d5
	move.l	#131584, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB5_11
.LBB5_13:
	move.w	0x100200, %d1
	movem.l	%d1, (60,%sp)
	move.w	%d5, 0x100214
	move.w	#0, 0x10021e
	cmpi.l	#0, %d0
	beq	.LBB5_15
	move.w	0x20004, 0x10020a
	move.w	0x20006, 0x10020c
	move.w	0x20008, 0x10020e
	move.w	0x2000a, 0x100210
	jsr	_ZN4view13objects_reset17h5081b41312b01a78E
.LBB5_15:
	and.l	#128, %d2
	beq	.LBB5_16
	move.l	#1067352, %a0
	cmpi.w	#0, (%a0)
	bne	.LBB5_16
	move.l	#1067348, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB5_16
	move.w	0x104956, %d0
	eori.w	#1, %d0
	move.w	%d0, 0x104956
.LBB5_16:
	and.b	%d3, %d7
	move.w	%d2, 0x104958
	move.l	#1067354, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB5_18
	add.w	#-1, (%a0)
.LBB5_18:
	move.l	#1049102, %a0
	move.w	(%a0), %d0
	and.l	#65535, %d0
	and.b	#1, %d7
	cmpi.b	#0, %d7
	movem.l	%d5, (8,%sp)
	beq	.LBB5_27
	moveq	#0, %d5
	bra	.LBB5_30
.LBB5_27:
	move.l	%d4, %d1
	and.l	#4, %d1
	cmpi.l	#0, %d1
	bne	.LBB5_28
	moveq	#28, %d1
	move.l	%d4, %d5
	lsl.l	%d1, %d5
	moveq	#31, %d1
	asr.l	%d1, %d5
	and.l	#-4, %d5
	bra	.LBB5_30
.LBB5_11:
	move.w	0x10027c, %d1
	cmpi.l	#0, %d5
	bne	.LBB5_13
	cmpi.w	#0, %d1
	beq	.LBB5_13
	move.l	#1049128, %a0
	cmpi.w	#0, (%a0)
	bne	.LBB5_13
	move.l	#1049214, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB5_23
	move.l	#1049210, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB5_13
	bra	.LBB5_23
.LBB5_28:
	moveq	#4, %d5
.LBB5_30:
	add.l	%d0, %d5
	and.l	#255, %d5
	move.w	%d5, 0x10020e
	move.l	%d5, %d0
	lsl.l	#2, %d0
	move.l	#172032, %d1
	move.l	%d0, %a0
	move.w	(0,%a0,%d1), %d0
	move.l	#172034, %d1
	move.w	(0,%a0,%d1), %d1
	move.l	%d4, %d6
	and.l	#3, %d6
	move.l	%d0, %a5
	movea.w %a5,%a5
	move.l	%d1, %a6
	movea.w %a6,%a6
	cmpi.l	#0, %d6
	beq	.LBB5_35
	move.l	#1049098, %a2
	move.w	(%a2), %d2
	ext.l	%d2
	move.l	%a5, (4,%sp)
	move.l	%d4, %d0
	and.l	#1, %d0
	cmpi.l	#0, %d0
	beq	.LBB5_32
	move.l	#15, %a3
	bra	.LBB5_34
.LBB5_32:
	move.l	#-15, %a3
.LBB5_34:
	move.l	%a3, (%sp)
	jsr	ir68_wide
	move.l	#1049100, %a4
	move.w	(%a4), %d1
	ext.l	%d1
	move.l	%d1, (4,%sp)
	add.l	#2048, %d0
	moveq	#12, %d6
	asr.l	%d6, %d0
	add.l	%d2, %d0
	move.l	%d0, (%sp)
	jsr	walk
	move.w	(%a2), %d2
	ext.l	%d2
	move.w	(%a4), %d3
	ext.l	%d3
	move.l	%a6, (4,%sp)
	move.l	%a3, (%sp)
	jsr	ir68_wide
	move.l	%d2, (%sp)
	add.l	#2048, %d0
	asr.l	%d6, %d0
	add.l	%d3, %d0
	move.l	%d0, (4,%sp)
	jsr	walk
.LBB5_35:
	cmpi.b	#0, %d7
	beq	.LBB5_36
	move.l	#1049098, %a2
	move.w	(%a2), %d6
	ext.l	%d6
	move.l	%a6, (4,%sp)
	and.l	#8, %d4
	cmpi.l	#0, %d4
	beq	.LBB5_39
	moveq	#15, %d4
	bra	.LBB5_41
.LBB5_39:
	moveq	#-15, %d4
.LBB5_41:
	move.l	%d4, (%sp)
	jsr	ir68_wide
	move.l	#1049100, %a3
	move.w	(%a3), %d1
	ext.l	%d1
	move.l	%d1, (4,%sp)
	add.l	#2048, %d0
	moveq	#12, %d7
	asr.l	%d7, %d0
	add.l	%d6, %d0
	move.l	%d0, (%sp)
	jsr	walk
	move.w	(%a2), %d2
	ext.l	%d2
	move.w	(%a3), %d6
	ext.l	%d6
	move.l	%a5, (4,%sp)
	move.l	%d4, (%sp)
	jsr	ir68_wide
	move.l	%d2, (%sp)
	add.l	#2048, %d0
	asr.l	%d7, %d0
	sub.l	%d0, %d6
	move.l	%d6, (4,%sp)
	jsr	walk
.LBB5_36:
	move.l	#1069568, 0x100234
	move.w	#1, 0x100216
	move.l	%d5, %d0
	and.l	#65535, %d0
	move.l	%d0, (%sp)
	move.l	#80, (4,%sp)
	jsr	ir68_wide
	move.l	%d0, %d4
	move.w	0x10020c, %d0
	move.w	0x10020a, %d1
	and.w	#63, %d1
	lsl.w	#7, %d0
	neg.w	%d0
	and.w	#8064, %d0
	or.w	%d1, %d0
	move.w	%d0, 0x100244
	jsr	clear_columns
	move.l	%a5, %d0
	move.l	%a6, %d1
	movem.l	(8,%sp), %d2
	move.l	%d2, %a0
	jsr	_ZN4view7objects17h505cc466b8b4e513E
	move.w	0x100228, %d1
	move.l	%a5, %d1
	move.l	%a6, %a0
	jsr	_ZN4view6guards17h7b58cf9f53418e77E
	move.l	%d0, %d2
	add.l	#45056, %d4
	move.l	%d4, (%sp)
	jsr	render6
	move.l	%d2, %d0
	jsr	_ZN4view7compose17h4fb353823acdc840E
	move.l	#1067338, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB5_37
	move.l	#1067334, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB5_45
	moveq	#1, %d0
	bra	.LBB5_44
.LBB5_37:
	moveq	#2, %d0
.LBB5_44:
	move.w	%d0, 0x10494e
.LBB5_45:
	move.w	#2, 0x100216
	jsr	publish
	move.w	#0, 0x100216
	move.w	0x100200, %d0
	movem.l	(60,%sp), %d1
	sub.w	%d1, %d0
	move.w	%d0, 0x10021a
	move.w	#1, 0x10027c
	move.l	#1049106, %a0
	add.w	#1, (%a0)
.LBB5_23:
	movem.l	(16,%sp), %d2-%d7/%a2-%a6
	adda.l	#64, %sp
	rts
.Lfunc_end5:
	.size	ir68_frame, .Lfunc_end5-ir68_frame

	.section	.text._ZN4view13objects_reset17h5081b41312b01a78E,"ax",@progbits
	.p2align	1
	.type	_ZN4view13objects_reset17h5081b41312b01a78E,@function
_ZN4view13objects_reset17h5081b41312b01a78E:
	suba.l	#8, %sp
	movem.l	%d2-%d3, (0,%sp)
	move.l	#131098, %a0
	cmpi.w	#0, (%a0)
	beq	.LBB6_3
	move.l	#0, %a1
	move.l	#1069312, %d0
.LBB6_2:
	move.b	#0, (0,%a1,%d0)
	move.l	%a1, %d1
	add.l	#1, %d1
	move.w	(%a0), %d2
	and.l	#65535, %d2
	move.l	%d1, %d3
	sub.l	%d2, %d3
	move.l	%d1, %a1
	bcs	.LBB6_2
.LBB6_3:
	move.l	#-4, %a0
	move.l	#1067268, %d0
.LBB6_4:
	move.l	#0, (0,%a0,%d0)
	move.l	%a0, %d1
	add.l	#4, %d1
	move.l	%d1, %d2
	sub.l	#92, %d2
	move.l	%d1, %a0
	bcs	.LBB6_4
	move.w	#100, 0x10494a
	move.w	#50, 0x100224
	move.w	#0, 0x100226
	move.w	#0, 0x100228
	move.w	#0, 0x10022a
	move.w	#0, 0x10022c
	move.l	0x20034, 0x104952
	movem.l	(0,%sp), %d2-%d3
	adda.l	#8, %sp
	rts
.Lfunc_end6:
	.size	_ZN4view13objects_reset17h5081b41312b01a78E, .Lfunc_end6-_ZN4view13objects_reset17h5081b41312b01a78E

	.section	.text._ZN4view6sprite17h520cbf762abed5a0E,"ax",@progbits
	.p2align	1
	.type	_ZN4view6sprite17h520cbf762abed5a0E,@function
_ZN4view6sprite17h520cbf762abed5a0E:
	suba.l	#92, %sp
	movem.l	%d2-%d7/%a2-%a3, (60,%sp)
	move.l	%a1, %d2
	movem.l	%d2, (52,%sp)
	move.l	%a0, %d3
	move.l	%d1, %d2
	move.l	%d0, %a2
	move.l	(100,%sp), %d4
	move.l	%d4, %d6
	add.l	%d3, %d6
	move.l	%d6, %d0
	sub.l	#84, %d0
	blt	.LBB7_2
	moveq	#84, %d6
.LBB7_2:
	moveq	#0, %d0
	cmpi.l	#0, %d3
    bgt .Lir68_ccr_516
	move.l	%d3, %d1
    bra .Lir68_ccr_516_end
.Lir68_ccr_516:
	move.l	%d3, %d1
    bra .LBB7_4
.Lir68_ccr_516_end:
	move.l	%d0, %d1
.LBB7_4:
	movem.l	%d1, (56,%sp)
	cmpi.l	#0, %d2
    bgt .Lir68_ccr_522
	move.l	%d2, %d7
    bra .Lir68_ccr_522_end
.Lir68_ccr_522:
	move.l	%d2, %d7
    bra .LBB7_6
.Lir68_ccr_522_end:
	move.l	%d0, %d7
.LBB7_6:
	move.l	(96,%sp), %d0
	move.l	%d0, %d5
	add.l	%d2, %d5
	move.l	%d5, %d1
	sub.l	#80, %d1
	blt	.LBB7_8
	moveq	#80, %d5
.LBB7_8:
	sub.l	%d7, %d5
	movem.l	(56,%sp), %d1
	ble	.LBB7_13
	sub.l	%d1, %d6
	ble	.LBB7_13
	movem.l	%d4, (48,%sp)
	move.w	(2,%a2), %d4
	and.l	#65535, %d4
	move.w	(%a2), %d1
	and.l	#65535, %d1
	move.l	%d0, (4,%sp)
	move.l	%d1, (%sp)
	move.l	#256, (8,%sp)
	jsr	ratio
	movem.l	(48,%sp), %d1
	move.l	%d1, (4,%sp)
	movem.l	%d4, (48,%sp)
	move.l	%d4, (%sp)
	movem.l	%d3, (40,%sp)
	move.l	%d0, %d3
	move.l	#256, (8,%sp)
	jsr	ratio
	move.l	%d0, %d4
	movem.l	%d3, (44,%sp)
	ext.l	%d3
	move.l	%d3, (4,%sp)
	move.l	%d7, %d0
	sub.l	%d2, %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	ir68_wide
	movem.l	(56,%sp), %d1
	move.l	%d0, %a3
	move.l	%d4, %d2
	ext.l	%d4
	move.l	%d4, (4,%sp)
	move.l	%d1, %d0
	movem.l	(40,%sp), %d3
	sub.l	%d3, %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	movem.l	(52,%sp), %d3
	asr.l	#2, %d3
	move.l	%d3, %d0
	sub.l	#255, %d0
	blt	.LBB7_12
	move.l	#255, %d3
.LBB7_12:
	lsl.l	#7, %d7
	add.l	%d1, %d7
	jsr	ir68_wide
	move.l	%d2, (36,%sp)
	movem.l	(44,%sp), %d1
	move.l	%d1, (32,%sp)
	move.l	%d0, (28,%sp)
	move.l	%a3, (24,%sp)
	move.l	%d3, (20,%sp)
	move.l	%d6, (16,%sp)
	move.l	%d5, (12,%sp)
	movem.l	(48,%sp), %d0
	move.l	%d0, (8,%sp)
	add.l	#1056768, %d7
	move.l	%d7, (4,%sp)
	move.l	%a2, %d0
	add.l	#8, %d0
	move.l	%d0, (%sp)
	jsr	keyed13
.LBB7_13:
	movem.l	(60,%sp), %d2-%d7/%a2-%a3
	adda.l	#92, %sp
	rts
.Lfunc_end7:
	.size	_ZN4view6sprite17h520cbf762abed5a0E, .Lfunc_end7-_ZN4view6sprite17h520cbf762abed5a0E

	.section	.text._ZN4view6nearby17h477052dd8cce9edcE,"ax",@progbits
	.p2align	1
	.type	_ZN4view6nearby17h477052dd8cce9edcE,@function
_ZN4view6nearby17h477052dd8cce9edcE:
	suba.l	#44, %sp
	movem.l	%d2-%d6, (24,%sp)
	move.l	#1049098, %a0
	move.w	(%a0), %d2
	ext.l	%d2
	moveq	#10, %d6
	move.l	%d2, %d4
	asr.l	%d6, %d4
	add.l	#8, %d4
	move.l	#1049100, %a0
	move.w	(%a0), %d3
	ext.l	%d3
	move.l	%d3, %d5
	asr.l	%d6, %d5
	add.l	#8, %d5
	move.l	%d5, %d6
	or.l	%d4, %d6
	sub.l	#15, %d6
	bhi	.LBB8_1
	lsl.l	#1, %d4
	lsl.l	#5, %d5
	or.l	%d4, %d5
	or.l	#110592, %d5
	move.l	%d5, %a0
	move.w	(%a0), %d4
	and.l	#65535, %d4
	or.l	#65536, %d4
	bra	.LBB8_3
.LBB8_1:
	move.l	#121872, %d4
.LBB8_3:
	move.l	%d3, (16,%sp)
	move.l	%d2, (12,%sp)
	move.l	%d1, (8,%sp)
	move.l	%d0, (4,%sp)
	move.l	%d4, (%sp)
	jsr	filter11
	movem.l	(24,%sp), %d2-%d6
	adda.l	#44, %sp
	rts
.Lfunc_end8:
	.size	_ZN4view6nearby17h477052dd8cce9edcE, .Lfunc_end8-_ZN4view6nearby17h477052dd8cce9edcE

	.section	.text._ZN4view7collect17hbd6a41b91824a7d1E,"ax",@progbits
	.p2align	1
	.type	_ZN4view7collect17hbd6a41b91824a7d1E,@function
_ZN4view7collect17hbd6a41b91824a7d1E:
	suba.l	#8, %sp
	movem.l	%d2-%d3, (0,%sp)
	moveq	#0, %d1
	move.l	%d0, %d2
	add.l	#-2001, %d2
	move.l	%d2, %d3
	sub.l	#18, %d3
	bhi	.LBB9_6
	lsl.l	#2, %d2
	move.l	#.LJTI9_0, %a0
	move.l	(0,%a0,%d2), %a0
	jmp	(%a0)
.LBB9_2:
	move.w	#1, 0x104954
	move.w	0x104952, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	moveq	#1, %d1
	move.l	%d2, %d3
	sub.l	#49, %d3
	bhi	.LBB9_44
	sub.l	#42, %d2
	bcs	.LBB9_5
	moveq	#42, %d0
.LBB9_5:
	add.w	#8, %d0
	move.w	%d0, 0x104952
	bra	.LBB9_44
.LBB9_6:
	move.l	%d0, %d2
	sub.l	#2048, %d2
	beq	.LBB9_38
	sub.l	#2049, %d0
	bne	.LBB9_44
	move.w	0x104952, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	move.l	%d2, %d3
	sub.l	#49, %d3
	bhi	.LBB9_44
	sub.l	#30, %d2
	bcs	.LBB9_11
	moveq	#30, %d0
.LBB9_11:
	add.w	#20, %d0
	bra	.LBB9_20
.LBB9_12:
	move.w	0x10494a, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	move.l	%d2, %d3
	sub.l	#99, %d3
	bhi	.LBB9_44
	sub.l	#75, %d2
	bcs	.LBB9_15
	moveq	#75, %d0
.LBB9_15:
	add.w	#25, %d0
	bra	.LBB9_37
.LBB9_16:
	move.w	0x104952, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	move.l	%d2, %d3
	sub.l	#49, %d3
	bhi	.LBB9_44
	sub.l	#46, %d2
	bcs	.LBB9_19
	moveq	#46, %d0
.LBB9_19:
	add.w	#4, %d0
.LBB9_20:
	move.w	%d0, 0x104952
	bra	.LBB9_43
.LBB9_21:
	move.l	#1067340, %a0
	move.w	(%a0), %d0
	and.l	#65535, %d0
	sub.l	#199, %d0
	bhi	.LBB9_44
	moveq	#1, %d1
	move.w	#200, 0x10494c
	bra	.LBB9_44
.LBB9_23:
	move.w	0x10494a, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	move.l	%d2, %d3
	sub.l	#99, %d3
	bhi	.LBB9_44
	sub.l	#90, %d2
	bcs	.LBB9_26
	moveq	#90, %d0
.LBB9_26:
	add.w	#10, %d0
	bra	.LBB9_37
.LBB9_27:
	move.w	0x100224, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	move.l	%d2, %d3
	sub.l	#199, %d3
	bhi	.LBB9_44
	sub.l	#190, %d2
	bcs	.LBB9_30
	move.w	#190, %d0
.LBB9_30:
	add.w	#10, %d0
	bra	.LBB9_42
.LBB9_31:
	move.w	0x10494c, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	sub.l	#199, %d2
	bhi	.LBB9_44
	add.w	#1, %d0
	move.w	%d0, 0x10494c
	bra	.LBB9_43
.LBB9_33:
	move.l	#1067340, %a0
	move.w	(%a0), %d0
	and.l	#65535, %d0
	sub.l	#99, %d0
	bhi	.LBB9_44
	moveq	#1, %d1
	move.w	#100, 0x10494c
	bra	.LBB9_44
.LBB9_35:
	move.w	0x10494a, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	sub.l	#199, %d2
	bhi	.LBB9_44
	add.w	#1, %d0
.LBB9_37:
	move.w	%d0, 0x10494a
	bra	.LBB9_43
.LBB9_38:
	move.w	0x100224, %d0
	move.l	%d0, %d2
	and.l	#65535, %d2
	move.l	%d2, %d3
	sub.l	#199, %d3
	bhi	.LBB9_44
	sub.l	#150, %d2
	bcs	.LBB9_41
	move.w	#150, %d0
.LBB9_41:
	add.w	#50, %d0
.LBB9_42:
	move.w	%d0, 0x100224
.LBB9_43:
	moveq	#1, %d1
.LBB9_44:
	move.l	%d1, %d0
	and.l	#255, %d0
	movem.l	(0,%sp), %d2-%d3
	adda.l	#8, %sp
	rts
.Lfunc_end9:
	.size	_ZN4view7collect17hbd6a41b91824a7d1E, .Lfunc_end9-_ZN4view7collect17hbd6a41b91824a7d1E
	.section	.rodata._ZN4view7collect17hbd6a41b91824a7d1E,"a",@progbits
	.p2align	1, 0x0
.LJTI9_0:
	.long	.LBB9_2
	.long	.LBB9_44
	.long	.LBB9_44
	.long	.LBB9_44
	.long	.LBB9_44
	.long	.LBB9_44
	.long	.LBB9_27
	.long	.LBB9_16
	.long	.LBB9_44
	.long	.LBB9_44
	.long	.LBB9_23
	.long	.LBB9_12
	.long	.LBB9_44
	.long	.LBB9_35
	.long	.LBB9_31
	.long	.LBB9_44
	.long	.LBB9_44
	.long	.LBB9_33
	.long	.LBB9_21

	.section	.text._ZN4view4pick17hbe12305ebb54dc8cE,"ax",@progbits
	.p2align	1
	.type	_ZN4view4pick17hbe12305ebb54dc8cE,@function
_ZN4view4pick17hbe12305ebb54dc8cE:
	suba.l	#12, %sp
	movem.l	%d2-%d3/%a2, (0,%sp)
	move.l	%a0, %d3
	move.l	%d0, %a2
	add.l	#-66, %d3
	moveq	#0, %d2
	sub.l	#-50, %d3
	bcc	.LBB10_1
.LBB10_8:
	move.l	%d2, %d0
	and.l	#255, %d0
	movem.l	(0,%sp), %d2-%d3/%a2
	adda.l	#12, %sp
	rts
.LBB10_1:
	move.l	%d1, %d0
	sub.l	#2027, %d0
	bgt	.LBB10_4
	move.l	%d1, %d0
	sub.l	#35, %d0
	beq	.LBB10_8
	move.l	%d1, %d0
	sub.l	#48, %d0
	bne	.LBB10_6
	bra	.LBB10_8
.LBB10_4:
	move.l	%d1, %d0
	sub.l	#2028, %d0
	beq	.LBB10_8
	move.l	%d1, %d0
	sub.l	#2035, %d0
	beq	.LBB10_8
.LBB10_6:
	move.l	%d1, %d0
	jsr	_ZN4view7collect17hbd6a41b91824a7d1E
	cmpi.b	#0, %d0
	beq	.LBB10_8
	move.b	#1, (%a2)
	move.l	#1049126, %a0
	add.w	#1, (%a0)
	moveq	#1, %d2
	bra	.LBB10_8
.Lfunc_end10:
	.size	_ZN4view4pick17hbe12305ebb54dc8cE, .Lfunc_end10-_ZN4view4pick17hbe12305ebb54dc8cE

	.section	.text._ZN4view7objects17h505cc466b8b4e513E,"ax",@progbits
	.p2align	1
	.type	_ZN4view7objects17h505cc466b8b4e513E,@function
_ZN4view7objects17h505cc466b8b4e513E:
	suba.l	#84, %sp
	movem.l	%d2-%d7/%a2-%a6, (40,%sp)
	move.l	%a0, %d2
	move.l	#1049104, %a0
	move.w	(%a0), %d3
	and.l	#65535, %d3
	lsl.l	#5, %d3
	move.l	#135168, %a0
	move.l	%d3, %a1
	move.w	(0,%a1,%a0), %d3
	ext.l	%d3
	movem.l	%d3, (36,%sp)
	jsr	_ZN4view6nearby17h477052dd8cce9edcE
	move.l	%d0, %a0
	and.l	#16, %d2
	moveq	#0, %d0
	move.b	%d0, (14,%sp)
	moveq	#0, %d0
	cmpi.l	#0, %d2
	beq	.LBB11_7
	move.l	#1049128, %a1
	cmpi.w	#0, (%a1)
	bne	.LBB11_7
	move.b	#1, 0x100328
	move.w	0x104956, %d0
	cmpi.w	#0, %d0
	beq	.LBB11_3
	move.l	#1067346, %a1
	bra	.LBB11_5
.LBB11_3:
	move.l	#1049124, %a1
.LBB11_5:
	move.w	(%a1), %d1
	cmpi.w	#0, %d1
	beq	.LBB11_6
	add.w	#-1, %d1
	move.w	%d1, (%a1)
	add.w	#1, %d0
	bra	.LBB11_12
.LBB11_6:
	moveq	#0, %d0
.LBB11_12:
	move.w	%d0, 0x10495c
	moveq	#1, %d0
	move.b	%d0, (14,%sp)
	moveq	#1, %d0
.LBB11_7:
	move.w	%d0, 0x100228
	move.l	(%a0), %d0
	cmpi.l	#0, %d0
	bmi	.LBB11_8
	movem.l	(36,%sp), %d1
	add.l	#41, %d1
	movem.l	%d1, (36,%sp)
	move.l	#1049600, %a2
	move.l	#1069312, %a3
	move.l	#184324, %a4
	moveq	#16, %d1
	movem.l	%d1, (32,%sp)
	move.l	%a0, %d1
.LBB11_39:
	movem.l	%a2, (16,%sp)
	add.l	#16, %d1
	move.l	%d1, %a5
	move.l	%d0, %a6
.LBB11_40:
	move.l	(-8,%a5), %d2
	move.l	(-4,%a5), %d6
	move.b	(0,%a6,%a3), %d7
	move.l	%a6, %d0
	move.l	%d0, %d3
	lsl.l	#4, %d3
	move.l	%d3, %a0
	move.l	(0,%a0,%a4), %d5
	move.l	%d5, %d1
	movem.l	(32,%sp), %d4
	asr.l	%d4, %d1
	movem.l	(36,%sp), %d4
	sub.l	%d1, %d4
	and.l	#65535, %d5
	add.l	#1069312, %d0
	cmpi.l	#0, (-12,%a5)
	move.l	%d0, %a2
	beq	.LBB11_14
	move.l	%a2, %d0
	move.l	%d5, %d1
	move.l	%d4, %a0
	jsr	_ZN4view4pick17hbe12305ebb54dc8cE
	move.l	%d2, %d1
	add.l	#-1024, %d1
	sub.l	#-1016, %d1
	bcs	.LBB11_43
	cmpi.b	#0, %d0
	bne	.LBB11_43
	moveq	#31, %d0
	move.l	%d6, %d1
	asr.l	%d0, %d1
	move.l	%d6, %d0
	eor.l	%d1, %d0
	sub.l	%d1, %d0
	move.l	%d2, %d1
	add.l	#60, %d1
	sub.l	%d1, %d0
	ble	.LBB11_14
.LBB11_43:
	move.l	%a5, %d0
	add.l	#16, %d0
	move.l	(%a5), %d1
	cmpi.l	#0, %d1
	move.l	%d0, %a5
	move.l	%d1, %a6
	bpl	.LBB11_40
	bra	.LBB11_44
.LBB11_14:
	move.l	%d3, %a0
	move.l	#184328, %d0
	move.l	(0,%a0,%d0), %a0
	move.b	%d7, %d0
	sub.b	#1, %d0
	bls	.LBB11_15
	move.b	%d7, %d0
	sub.b	#2, %d0
	beq	.LBB11_34
	move.l	#131120, %a0
	moveq	#1, %d0
	bra	.LBB11_36
.LBB11_34:
	move.l	#131116, %a0
	moveq	#3, %d0
.LBB11_36:
	move.l	(%a0), %a0
	move.b	%d0, (%a2)
.LBB11_15:
	movem.l	%a0, (28,%sp)
	move.w	(%a0), %d0
	and.l	#65535, %d0
	move.l	%d0, (%sp)
	move.l	%d2, (4,%sp)
	move.l	#40, (8,%sp)
	jsr	ratio
	movem.l	%d0, (24,%sp)
	movem.l	(28,%sp), %a0
	move.w	(2,%a0), %d0
	and.l	#65535, %d0
	move.l	%d0, (%sp)
	move.l	%d2, (4,%sp)
	move.l	#60, (8,%sp)
	cmpi.b	#0, %d7
	seq	%d3
	sub.l	#2035, %d5
	seq	%d5
	jsr	ratio
	movem.l	%d0, (20,%sp)
	movem.l	(28,%sp), %a0
	move.w	(4,%a0), %d0
	ext.l	%d0
	moveq	#1, %d1
	movem.l	(24,%sp), %d7
	sub.l	#1, %d7
	bgt	.LBB11_17
	move.l	%d1, %d7
	movem.l	%d7, (24,%sp)
.LBB11_17:
	movem.l	(20,%sp), %d7
	sub.l	#1, %d7
	movem.l	(16,%sp), %a2
	bgt	.LBB11_19
	movem.l	%d1, (20,%sp)
.LBB11_19:
	move.b	(14,%sp), %d1
	and.b	%d1, %d3
	moveq	#31, %d1
	move.l	%d6, %d7
	asr.l	%d1, %d7
	move.l	%d6, %d1
	eor.l	%d7, %d1
	sub.l	%d7, %d1
	and.b	%d5, %d3
	sub.l	%d0, %d6
	sub.l	#13, %d1
	slt	%d5
	and.b	%d3, %d5
	move.l	#40, %a0
	move.l	%d6, %d0
	move.l	%d2, %d1
	jsr	_ZN4view5scale17h7a21d5b85a469118E
	move.l	%d0, %d6
	movem.l	(28,%sp), %a0
	move.w	(6,%a0), %d0
	ext.l	%d0
	sub.l	%d0, %d4
	add.l	#40, %d6
	move.l	#60, %a0
	move.l	%d4, %d0
	move.l	%d2, %d1
	jsr	_ZN4view5scale17h7a21d5b85a469118E
	add.l	#42, %d0
	move.b	%d5, %d1
	sub.b	#1, %d1
	bne	.LBB11_37
	move.l	%d6, %d1
	movem.l	(24,%sp), %d4
	add.l	%d4, %d1
.LBB11_21:
	move.l	#0, %a0
	cmpi.l	#0, %d1
	bgt	.LBB11_23
	move.l	%a0, %d1
.LBB11_23:
	move.l	%d1, %d3
	sub.l	#80, %d3
	blt	.LBB11_25
	moveq	#80, %d1
.LBB11_25:
	cmpi.l	#0, %d6
    bgt .Lir68_ccr_1111
	move.l	%d6, %d3
    bra .Lir68_ccr_1111_end
.Lir68_ccr_1111:
	move.l	%d6, %d3
    bra .LBB11_27
.Lir68_ccr_1111_end:
	move.l	%a0, %d3
.LBB11_27:
	sub.l	%d3, %d1
	bls	.LBB11_30
	add.l	#1049344, %d3
	move.l	%d3, %a0
.LBB11_29:
	move.b	#1, (%a0)
	move.l	%a0, %d3
	add.l	#1, %d3
	add.l	#-1, %d1
	move.l	%d3, %a0
	bne	.LBB11_29
.LBB11_30:
	movem.l	(28,%sp), %a0
	move.l	%a0, (%a2)
	move.l	%d6, (4,%a2)
	move.l	%d0, (8,%a2)
	move.l	%d2, (12,%a2)
	move.l	%d4, (16,%a2)
	movem.l	(20,%sp), %d0
	move.l	%d0, (20,%a2)
	cmpi.b	#0, %d5
	bne	.LBB11_32
	move.l	#255, %a6
.LBB11_32:
	move.l	%a6, (24,%a2)
	move.l	%a2, %d0
	add.l	#28, %d0
	move.l	%d0, %a2
	bra	.LBB11_38
.LBB11_37:
	move.l	%d6, %d1
	sub.l	#80, %d1
	movem.l	(24,%sp), %d4
	bge	.LBB11_38
	move.l	%d6, %d1
	add.l	%d4, %d1
	cmpi.l	#0, %d1
	ble	.LBB11_38
	move.l	%d0, %d3
	sub.l	#83, %d3
	bgt	.LBB11_38
	move.l	%d0, %d3
	movem.l	(20,%sp), %d7
	add.l	%d7, %d3
	cmpi.l	#0, %d3
	bgt	.LBB11_21
.LBB11_38:
	move.l	(%a5), %d0
	cmpi.l	#0, %d0
    bmi .Lir68_ccr_1164
	move.l	%a5, %d1
    bra .Lir68_ccr_1164_end
.Lir68_ccr_1164:
	move.l	%a5, %d1
    bra .LBB11_9
.Lir68_ccr_1164_end:
	bra	.LBB11_39
.LBB11_44:
	movem.l	(16,%sp), %a2
	bra	.LBB11_9
.LBB11_8:
	move.l	#1049600, %a2
.LBB11_9:
	move.l	%a2, %d0
	movem.l	(40,%sp), %d2-%d7/%a2-%a6
	adda.l	#84, %sp
	rts
.Lfunc_end11:
	.size	_ZN4view7objects17h505cc466b8b4e513E, .Lfunc_end11-_ZN4view7objects17h505cc466b8b4e513E

	.section	.text._ZN4view7compose17h4fb353823acdc840E,"ax",@progbits
	.p2align	1
	.type	_ZN4view7compose17h4fb353823acdc840E,@function
_ZN4view7compose17h4fb353823acdc840E:
	suba.l	#36, %sp
	movem.l	%d2-%d6/%a2, (12,%sp)
	move.l	%d0, %d2
	sub.l	#1049601, %d0
	blt	.LBB12_7
	move.l	#1024, %d6
	move.l	#255, %d3
	move.l	#1049600, %a2
.LBB12_2:
	move.l	(12,%a2), %d4
	move.l	(24,%a2), %d5
	move.l	%d5, %d0
	sub.l	#255, %d0
	bne	.LBB12_10
.LBB12_3:
	move.l	(%a2), %d0
	bra	.LBB12_4
.LBB12_10:
	move.l	%d5, %d0
	sub.l	#192, %d0
	bge	.LBB12_11
	move.l	%d4, %d0
	sub.l	%d6, %d0
	bge	.LBB12_3
	bra	.LBB12_14
.LBB12_11:
	move.l	%d5, %d0
	move.l	%d4, %d1
	jsr	_ZN4view6attack17hd41fdcdf0f3445beE
	cmpi.b	#0, %d0
	beq	.LBB12_8
	move.l	%d4, %d0
	sub.l	%d6, %d0
	bge	.LBB12_8
.LBB12_14:
	move.w	0x10495c, %d0
	move.l	%d4, %d1
	sub.l	#73, %d1
	blt	.LBB12_16
	cmpi.w	#0, %d0
	beq	.LBB12_8
.LBB12_16:
	move.l	#1088554, %a0
	move.b	(%a0), %d0
	and.l	#255, %d0
	move.l	%d4, %d1
	asr.l	#2, %d1
	sub.l	%d0, %d1
	bgt	.LBB12_8
	move.l	%d5, %d3
	move.l	%d4, %d6
.LBB12_8:
	move.l	(%a2), %d0
	add.l	#-192, %d5
	sub.l	#6, %d5
	bcc	.LBB12_4
	moveq	#24, %d1
	move.l	%d0, %d5
	asr.l	%d1, %d5
	move.w	%d5, 0x2ffff0
.LBB12_4:
	move.l	(4,%a2), %d1
	move.l	(8,%a2), %a0
	move.l	(16,%a2), %a1
	move.l	(20,%a2), %d5
	move.l	%d5, (4,%sp)
	move.l	%a1, (%sp)
	and.l	#16777215, %d0
	move.l	%d4, %a1
	jsr	_ZN4view6sprite17h520cbf762abed5a0E
	move.l	%a2, %d0
	add.l	#28, %d0
	move.l	%d0, %d1
	sub.l	%d2, %d1
	move.l	%d0, %a2
	blt	.LBB12_2
	move.l	%d3, %d0
	sub.l	#255, %d0
	beq	.LBB12_7
	move.l	%d3, %d0
	jsr	_ZN4view4hurt17h729cb429f0d942d0E
.LBB12_7:
	movem.l	(12,%sp), %d2-%d6/%a2
	adda.l	#36, %sp
	rts
.Lfunc_end12:
	.size	_ZN4view7compose17h4fb353823acdc840E, .Lfunc_end12-_ZN4view7compose17h4fb353823acdc840E

	.section	.text._ZN4view5scale17h7a21d5b85a469118E,"ax",@progbits
	.p2align	1
	.type	_ZN4view5scale17h7a21d5b85a469118E,@function
_ZN4view5scale17h7a21d5b85a469118E:
	suba.l	#20, %sp
	movem.l	%d2, (16,%sp)
	move.l	%d0, %d2
	move.l	%a0, (8,%sp)
	move.l	%d1, (4,%sp)
	moveq	#31, %d0
	move.l	%d2, %d1
	asr.l	%d0, %d1
	move.l	%d2, %d0
	eor.l	%d1, %d0
	sub.l	%d1, %d0
	move.l	%d0, (%sp)
	jsr	ratio
	cmpi.l	#0, %d2
	bpl	.LBB13_2
	neg.l	%d0
.LBB13_2:
	movem.l	(16,%sp), %d2
	adda.l	#20, %sp
	rts
.Lfunc_end13:
	.size	_ZN4view5scale17h7a21d5b85a469118E, .Lfunc_end13-_ZN4view5scale17h7a21d5b85a469118E

	.section	.kernels,"ax",@progbits
	.p2align	1
	.type	_ZN4view6guards17h7b58cf9f53418e77E,@function
_ZN4view6guards17h7b58cf9f53418e77E:
	suba.l	#128, %sp
	movem.l	%d2-%d7/%a2-%a6, (80,%sp)
	movem.l	%d1/%a0, (56,%sp)
	move.w	0x20200, %d1
	move.w	0x10020a, %a0
	move.l	#1049100, %a1
	move.w	(%a1), %d2
	ext.l	%d2
	movem.l	%d2, (64,%sp)
	move.l	#1049104, %a3
	move.w	(%a3), %d2
	and.l	#65535, %d2
	lsl.l	#5, %d2
	move.l	#135168, %a1
	move.l	%d2, %a2
	move.w	(0,%a2,%a1), %d4
	ext.l	%d4
	move.l	%d1, %d2
	and.l	#65535, %d2
	sub.l	#6, %d2
    bcs .Lir68_ccr_1323
	move.w	%d1, %d2
    bra .Lir68_ccr_1323_end
.Lir68_ccr_1323:
	move.w	%d1, %d2
    bra .LBB14_2
.Lir68_ccr_1323_end:
	moveq	#6, %d2
.LBB14_2:
	move.l	%a0, %d3
	ext.l	%d3
	movem.l	%d3, (76,%sp)
	cmpi.w	#0, %d1
	beq	.LBB14_3
	move.l	%d2, %d1
	and.l	#65535, %d1
	movem.l	%d1, (72,%sp)
	move.l	%d4, %d1
	add.l	#41, %d1
	movem.l	%d1, (20,%sp)
	moveq	#0, %d6
	moveq	#0, %d3
	add.l	#-7, %d4
	movem.l	%d4, (36,%sp)
	move.l	%d0, %a0
	movem.l	%a3, (24,%sp)
.LBB14_5:
	movem.l	%a0, (28,%sp)
	movem.l	%d6, (124,%sp)
	move.l	%d3, %d0
	lsl.l	#3, %d0
	add.l	#1067268, %d0
	move.l	%d3, %d6
	lsl.l	#7, %d6
	add.l	#132096, %d6
	move.l	%d3, %d1
	lsl.l	#5, %d1
	add.l	#1067668, %d1
	move.l	%d0, %a6
	move.l	%d1, %a5
.LBB14_6:
	movem.l	%d3, (68,%sp)
	move.l	#-935682, %d0
	move.w	(0,%a6,%d0), %d0
	ext.l	%d0
	movem.l	(76,%sp), %d1
	sub.l	%d1, %d0
	move.l	#-935680, %d1
	move.w	(0,%a6,%d1), %d7
	ext.l	%d7
	moveq	#31, %d5
	move.l	%d0, %d1
	asr.l	%d5, %d1
	move.l	%d0, %d2
	eor.l	%d1, %d2
	sub.l	%d1, %d2
	add.l	#1, %d3
	sub.l	#1023, %d2
	bgt	.LBB14_43
	movem.l	(64,%sp), %d1
	sub.l	%d1, %d7
	move.l	%d7, %d1
	asr.l	%d5, %d1
	move.l	%d7, %d2
	eor.l	%d1, %d2
	sub.l	%d1, %d2
	sub.l	#1023, %d2
	bgt	.LBB14_43
	move.w	(-4,%a6), %d1
	and.l	#65535, %d1
	sub.l	#1, %d1
	bhi	.LBB14_43
	move.w	(-2,%a6), %d1
	and.l	#65535, %d1
	add.l	#1, %d1
	move.w	%d1, (-2,%a6)
	movem.l	%d1, (52,%sp)
	lsr.l	#3, %d1
	and.l	#2, %d1
	move.w	(%a6), %d2
	and.l	#65535, %d2
	sub.l	%d1, %d2
	move.l	%d2, %d1
	add.l	#1, %d1
	move.w	%d1, (%a6)
	movem.l	(56,%sp), %d1
	move.l	%d1, %a4
	movea.w %a4,%a4
	move.l	%a4, (4,%sp)
	move.l	%d2, %a0
	lea	(1,%a0,%d0), %a2
	move.l	%a2, %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	movem.l	(60,%sp), %d0
	move.l	%d0, %a3
	movea.w %a3,%a3
	jsr	ir68_wide
	move.l	%d0, %d2
	move.l	%a3, (4,%sp)
	move.l	%d7, %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	ir68_wide
	move.l	%d0, %d4
	add.l	%d2, %d4
	moveq	#12, %d2
	asr.l	%d2, %d4
	move.l	%d4, %d0
	add.l	#-1024, %d0
	sub.l	#-1016, %d0
	bcs	.LBB14_43
	move.l	%a3, (4,%sp)
	move.l	%a2, %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	ir68_wide
	movem.l	%d4, (48,%sp)
	move.l	%d0, %d4
	move.l	%a4, (4,%sp)
	move.l	%d7, %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	ir68_wide
	sub.l	%d0, %d4
	asr.l	%d2, %d4
	move.l	%d4, %d0
	asr.l	%d5, %d0
	movem.l	%d4, (44,%sp)
	move.l	%d4, %d1
	movem.l	(48,%sp), %d4
	eor.l	%d0, %d1
	sub.l	%d0, %d1
	move.l	%d4, %d0
	add.l	#16, %d0
	sub.l	%d0, %d1
	bhi	.LBB14_43
	movem.l	(44,%sp), %d0
	add.l	#-12, %d0
	move.l	#40, %a0
	move.l	%d4, %d1
	jsr	_ZN4view5scale17h7a21d5b85a469118E
	move.l	%d0, %d5
	move.l	%d4, (4,%sp)
	move.l	#40, (8,%sp)
	move.l	#24, (%sp)
	jsr	ratio
	move.l	%d0, %d7
	move.l	%d4, (4,%sp)
	move.l	#60, (8,%sp)
	move.l	#48, (%sp)
	jsr	ratio
	movem.l	%d0, (40,%sp)
	move.l	#-935678, %a4
	move.w	(0,%a6,%a4), %d1
	ext.l	%d1
	movem.l	(36,%sp), %d0
	sub.l	%d1, %d0
	add.l	#40, %d5
	move.l	#60, %a0
	move.l	%d4, %d1
	jsr	_ZN4view5scale17h7a21d5b85a469118E
	move.l	%d5, %d1
	sub.l	#79, %d1
	bgt	.LBB14_43
	moveq	#1, %d1
	movem.l	(40,%sp), %d2
	sub.l	#1, %d2
	bgt	.LBB14_14
	move.l	%d1, %d2
	movem.l	%d2, (40,%sp)
.LBB14_14:
	move.l	%d7, %d2
	sub.l	#1, %d2
	bgt	.LBB14_16
	move.l	%d1, %d7
.LBB14_16:
	movem.l	%d7, (16,%sp)
	add.l	%d5, %d7
	cmpi.l	#0, %d7
	ble	.LBB14_43
	move.l	%d0, %d1
	add.l	#42, %d1
	move.l	%d1, %d2
	sub.l	#83, %d2
	bgt	.LBB14_43
	move.l	%d0, %a0
	movem.l	(40,%sp), %d0
	lea	(42,%a0,%d0), %a0
	move.l	%a0, %d0
	cmpi.l	#0, %d0
	bgt	.LBB14_19
.LBB14_43:
	move.l	%a6, %d0
	add.l	#8, %d0
	add.l	#128, %d6
	move.l	%a5, %d1
	add.l	#32, %d1
	move.l	%d3, %d2
	movem.l	(72,%sp), %d4
	sub.l	%d4, %d2
	move.l	%d0, %a6
	move.l	%d1, %a5
	blt	.LBB14_6
	bra	.LBB14_44
.LBB14_19:
	cmpi.l	#0, %d5
    bgt .Lir68_ccr_1525
	move.l	%d5, %d0
    bra .Lir68_ccr_1525_end
.Lir68_ccr_1525:
	move.l	%d5, %d0
    bra .LBB14_21
.Lir68_ccr_1525_end:
	moveq	#0, %d0
.LBB14_21:
	move.l	%d7, %d2
	sub.l	#80, %d2
	bcs	.LBB14_23
	moveq	#80, %d7
.LBB14_23:
	sub.l	%d0, %d7
	bls	.LBB14_26
	add.l	#1049344, %d0
	move.l	%d0, %a0
.LBB14_25:
	move.b	#1, (%a0)
	move.l	%a0, %d0
	add.l	#1, %d0
	add.l	#-1, %d7
	move.l	%d0, %a0
	bne	.LBB14_25
.LBB14_26:
	movem.l	(52,%sp), %d0
	lsl.l	#2, %d0
	and.l	#124, %d0
	move.l	%d0, %a0
	move.l	(0,%a0,%d6), %d2
	move.l	%d5, (-16,%a5)
	move.l	%d1, (-12,%a5)
	movem.l	(16,%sp), %d0
	move.l	%d0, (-4,%a5)
	movem.l	(40,%sp), %d0
	move.l	%d0, (%a5)
	moveq	#24, %d0
	move.l	%d2, %d1
	asr.l	%d0, %d1
	move.w	%d1, 0x2ffff0
	movem.l	%d2, (52,%sp)
	move.l	%d2, %d0
	and.l	#16777215, %d0
	move.l	%d0, %a2
	move.w	(4,%a2), %d1
	ext.l	%d1
	movem.l	(44,%sp), %d0
	sub.l	%d1, %d0
	move.l	#40, %a0
	move.l	%d4, %d1
	jsr	_ZN4view5scale17h7a21d5b85a469118E
	move.l	%d0, %d2
	move.w	(0,%a6,%a4), %d1
	ext.l	%d1
	move.w	(6,%a2), %d0
	ext.l	%d0
	add.l	%d0, %d1
	movem.l	(20,%sp), %d0
	sub.l	%d1, %d0
	move.l	#60, %a0
	move.l	%d4, %d1
	jsr	_ZN4view5scale17h7a21d5b85a469118E
	movem.l	%d0, (44,%sp)
	move.w	(%a2), %d0
	and.l	#65535, %d0
	move.l	%d0, (%sp)
	move.l	%d4, (4,%sp)
	move.l	#40, (8,%sp)
	jsr	ratio
	move.l	%d0, %d5
	move.w	(2,%a2), %d0
	and.l	#65535, %d0
	move.l	%d4, (4,%sp)
	move.l	%d0, (%sp)
	move.l	#60, (8,%sp)
	moveq	#1, %d7
	move.l	%d5, %d0
	sub.l	#1, %d0
	movem.l	(24,%sp), %a3
	bgt	.LBB14_28
	move.l	%d7, %d5
.LBB14_28:
	jsr	ratio
	move.l	%d0, %d1
	sub.l	#1, %d1
	movem.l	(28,%sp), %a2
	bgt	.LBB14_30
	move.l	%d7, %d0
.LBB14_30:
	movem.l	%d0, (40,%sp)
	add.l	#40, %d2
	move.l	%d2, %d1
	sub.l	#80, %d1
	bge	.LBB14_31
	move.l	%d5, %d1
	add.l	%d2, %d1
	cmpi.l	#0, %d1
	ble	.LBB14_31
	move.l	%d1, %d7
	sub.l	#80, %d7
	bcs	.LBB14_39
	moveq	#80, %d1
.LBB14_39:
	move.l	%d2, %d7
	sub.l	%d1, %d7
	bge	.LBB14_31
	cmpi.l	#0, %d2
	move.l	%d2, %a0
	bgt	.LBB14_42
	move.l	#0, %a0
.LBB14_42:
	move.l	#1049344, %a1
	move.b	#1, (0,%a0,%a1)
	move.l	%a0, %d6
	add.l	#1, %d6
	move.l	%d6, %d7
	sub.l	%d1, %d7
	move.l	%d6, %a0
	bcs	.LBB14_42
.LBB14_31:
	movem.l	(124,%sp), %d6
	add.w	#1, %d6
	movem.l	(68,%sp), %d1
	add.l	#192, %d1
	move.l	%d5, %d0
	movem.l	(44,%sp), %d5
	add.l	#42, %d5
	movem.l	(52,%sp), %d7
	move.l	%d7, (%a2)
	move.l	%d2, (4,%a2)
	move.l	%d5, (8,%a2)
	move.l	%d4, (12,%a2)
	move.l	%d0, (16,%a2)
	movem.l	(40,%sp), %d0
	move.l	%d0, (20,%a2)
	move.l	%d1, (24,%a2)
	move.l	%a2, %d0
	add.l	#28, %d0
	move.l	%d3, %d1
	movem.l	(72,%sp), %d2
	sub.l	%d2, %d1
	move.l	%d0, %a0
	blt	.LBB14_5
	bra	.LBB14_32
.LBB14_44:
	movem.l	(28,%sp), %a0
	move.l	%a0, %d0
	movem.l	(24,%sp), %a3
	movem.l	(124,%sp), %d6
	bra	.LBB14_32
.LBB14_3:
	moveq	#0, %d6
.LBB14_32:
	move.w	%d6, 0x104940
	move.w	(%a3), %d1
	and.l	#65535, %d1
	sub.l	#70, %d1
	bne	.LBB14_35
	movem.l	(76,%sp), %d1
	sub.l	#2967, %d1
	bgt	.LBB14_35
	movem.l	(64,%sp), %d1
	add.l	#4815, %d1
	sub.l	#95, %d1
	bcc	.LBB14_35
	move.w	#1, 0x104946
.LBB14_35:
	movem.l	(80,%sp), %d2-%d7/%a2-%a6
	adda.l	#128, %sp
	rts
.Lfunc_end14:
	.size	_ZN4view6guards17h7b58cf9f53418e77E, .Lfunc_end14-_ZN4view6guards17h7b58cf9f53418e77E

	.p2align	1
	.type	_ZN4view4hurt17h729cb429f0d942d0E,@function
_ZN4view4hurt17h729cb429f0d942d0E:
	suba.l	#8, %sp
	movem.l	%d2-%d3, (0,%sp)
	move.l	%d0, %d1
	sub.l	#191, %d1
	ble	.LBB15_1
	lsl.l	#3, %d0
	move.l	#1065728, %d1
	move.l	%d0, %a0
	move.w	(0,%a0,%d1), %d3
	and.l	#65535, %d3
	move.l	#1067356, %a0
	move.w	(%a0), %d2
	and.l	#65535, %d2
	sub.l	#2, %d2
	beq	.LBB15_4
	moveq	#1, %d2
	bra	.LBB15_6
.LBB15_1:
	move.l	#1069312, %d1
	move.l	%d0, %a0
	move.b	#2, (0,%a0,%d1)
	bra	.LBB15_2
.LBB15_4:
	moveq	#2, %d2
.LBB15_6:
	add.l	%d3, %d2
	move.l	%d0, %a0
	move.l	%d2, %d0
	sub.l	#1, %d0
	bls	.LBB15_7
	move.l	#1067344, %a1
	add.w	#1, (%a1)
.LBB15_7:
	move.w	%d2, (0,%a0,%d1)
	move.l	#1067330, %a0
	add.w	#1, (%a0)
.LBB15_2:
	move.l	#1049130, %a0
	add.w	#1, (%a0)
	movem.l	(0,%sp), %d2-%d3
	adda.l	#8, %sp
	rts
.Lfunc_end15:
	.size	_ZN4view4hurt17h729cb429f0d942d0E, .Lfunc_end15-_ZN4view4hurt17h729cb429f0d942d0E

	.p2align	1
	.type	_ZN4view6attack17hd41fdcdf0f3445beE,@function
_ZN4view6attack17hd41fdcdf0f3445beE:
	suba.l	#28, %sp
	movem.l	%d2-%d7, (4,%sp)
	add.l	#-192, %d0
	move.l	%d0, %d2
	lsl.l	#5, %d2
	move.l	#1067652, %a0
	move.l	%d2, %a1
	move.l	(0,%a1,%a0), %d4
	move.l	#1067656, %a0
	move.l	(0,%a1,%a0), %d2
	movem.l	%d2, (0,%sp)
	move.l	#1067664, %a0
	move.l	(0,%a1,%a0), %d5
	move.l	#1067668, %a0
	move.l	(0,%a1,%a0), %d2
	move.l	%d1, %d6
	sub.l	#512, %d6
	bgt	.LBB16_3
	move.l	%d5, %d6
	asr.l	#1, %d6
	add.l	%d4, %d6
	move.l	%d6, %d7
	sub.l	#79, %d7
	bhi	.LBB16_3
	move.l	%d2, %d3
	asr.l	#1, %d3
	movem.l	(0,%sp), %d7
	add.l	%d7, %d3
	move.l	%d3, %d7
	sub.l	#84, %d7
	bcc	.LBB16_3
	lsl.l	#3, %d0
	move.l	#1067266, %a0
	move.l	%d0, %a1
	move.w	(0,%a1,%a0), %d0
	and.w	#31, %d0
	cmpi.w	#0, %d0
	bne	.LBB16_3
	lsl.l	#7, %d6
	add.l	%d3, %d6
	move.l	#1083392, %a0
	move.b	(0,%a0,%d6), %d0
	and.l	#255, %d0
	asr.l	#2, %d1
	sub.l	%d0, %d1
	bgt	.LBB16_3
	move.l	#1067332, %a0
	add.w	#1, (%a0)
	move.w	0x10494c, %d0
	move.l	%d0, %d1
	and.l	#65535, %d1
	sub.l	#3, %d1
    bcs .Lir68_ccr_1797
	move.w	%d0, %d1
    bra .Lir68_ccr_1797_end
.Lir68_ccr_1797:
	move.w	%d0, %d1
    bra .LBB16_13
.Lir68_ccr_1797_end:
	moveq	#3, %d1
.LBB16_13:
	sub.w	%d1, %d0
	move.w	%d0, 0x10494c
	and.l	#65535, %d1
	move.l	#1067338, %a0
	move.w	(%a0), %d0
	and.l	#65535, %d0
	add.l	%d1, %d0
	move.l	%d0, %d1
	sub.l	#8, %d1
	bhi	.LBB16_15
	moveq	#8, %d0
.LBB16_15:
	add.w	#-8, %d0
	move.w	%d0, 0x10494a
	move.w	#5, 0x10495a
.LBB16_3:
	move.w	0x100228, %d1
	moveq	#0, %d0
	move.l	%d4, %d3
	sub.l	#40, %d3
	bgt	.LBB16_8
	cmpi.w	#0, %d1
	beq	.LBB16_8
	movem.l	(0,%sp), %d1
	sub.l	#42, %d1
	bgt	.LBB16_8
	add.l	%d4, %d5
	sub.l	#41, %d5
	blt	.LBB16_8
	movem.l	(0,%sp), %d0
	add.l	%d0, %d2
	sub.l	#42, %d2
	sgt	%d0
.LBB16_8:
	and.l	#255, %d0
	and.l	#1, %d0
	movem.l	(4,%sp), %d2-%d7
	adda.l	#28, %sp
	rts
.Lfunc_end16:
	.size	_ZN4view6attack17hd41fdcdf0f3445beE, .Lfunc_end16-_ZN4view6attack17hd41fdcdf0f3445beE

	.section	.text.ir68_q8,"ax",@progbits
	.globl	ir68_q8
	.p2align	1
	.type	ir68_q8,@function
ir68_q8:
	suba.l	#12, %sp
	move.w	(18,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(22,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	lsr.l	#8, %d0
	ext.l	%d0
	adda.l	#12, %sp
	rts
.Lfunc_end17:
	.size	ir68_q8, .Lfunc_end17-ir68_q8

	.section	.text.ir68_q15,"ax",@progbits
	.globl	ir68_q15
	.p2align	1
	.type	ir68_q15,@function
ir68_q15:
	suba.l	#12, %sp
	move.w	(18,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(22,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	moveq	#15, %d1
	lsr.l	%d1, %d0
	ext.l	%d0
	adda.l	#12, %sp
	rts
.Lfunc_end18:
	.size	ir68_q15, .Lfunc_end18-ir68_q15

	.section	.text.ir68_q16,"ax",@progbits
	.globl	ir68_q16
	.p2align	1
	.type	ir68_q16,@function
ir68_q16:
	move.w	(10,%sp), %d0
	move.w	(6,%sp), %d1
	muls	%d1, %d0
	asr.l	#8, %d0
	asr.l	#8, %d0
	ext.l	%d0
	rts
.Lfunc_end19:
	.size	ir68_q16, .Lfunc_end19-ir68_q16

	.section	.text.ir68_q17,"ax",@progbits
	.globl	ir68_q17
	.p2align	1
	.type	ir68_q17,@function
ir68_q17:
	suba.l	#12, %sp
	move.w	(18,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(22,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	moveq	#17, %d1
	asr.l	%d1, %d0
	adda.l	#12, %sp
	rts
.Lfunc_end20:
	.size	ir68_q17, .Lfunc_end20-ir68_q17

	.section	.text.ir68_q19,"ax",@progbits
	.globl	ir68_q19
	.p2align	1
	.type	ir68_q19,@function
ir68_q19:
	suba.l	#12, %sp
	move.w	(18,%sp), %d0
	ext.l	%d0
	move.l	%d0, (4,%sp)
	move.w	(22,%sp), %d0
	ext.l	%d0
	move.l	%d0, (%sp)
	jsr	__mulsi3
	moveq	#19, %d1
	asr.l	%d1, %d0
	adda.l	#12, %sp
	rts
.Lfunc_end21:
	.size	ir68_q19, .Lfunc_end21-ir68_q19

	.type	IR68_SLOPES,@object
	.section	.slope17,"a",@progbits
	.globl	IR68_SLOPES
	.p2align	1, 0x0
IR68_SLOPES:
	.ascii	"\360C\360\251\361\017\361u\361\333\362A\362\247\363\r\363s\363\331\364?\364\245\365\013\365q\365\327\366=\366\243\367\t\367o\367\325\370;\370\241\371\007\371m\371\323\3729\372\237\373\005\373k\373\321\3747\374\235\375\003\375i\375\317\3765\376\233\377\001\377g\377\315\0003\000\231\000\377\001e\001\313\0021\002\227\002\375\003c\003\311\004/\004\225\004\373\005a\005\307\006-\006\223\006\371\007_\007\305\b+\b\221\b\367\t]\t\303\n)\n\217\n\365\013[\013\301\f'\f\215\f\363\rY\r\277\016%\016\213\016\361\017W\017\275"
	.size	IR68_SLOPES, 160

	.type	IR68_SHIFTS24,@object
	.section	.rodata.IR68_SHIFTS24,"a",@progbits
	.globl	IR68_SHIFTS24
IR68_SHIFTS24:
	.ascii	"\000\001\002\002\003\003\003\003\004\004\004\004\004\004\004\004\005\005\005\005\005\005\005\005\005\005\005\005\005\005\005\005\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\007\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b"
	.size	IR68_SHIFTS24, 256

	.type	_ZN4view7PROFILE17he9f49d4dc9069e49E,@object
	.section	.rodata._ZN4view7PROFILE17he9f49d4dc9069e49E,"a",@progbits
_ZN4view7PROFILE17he9f49d4dc9069e49E:
	.ascii	"\000\000\000\200\200\000\001\002\003\004\005\006\007\b"
	.size	_ZN4view7PROFILE17he9f49d4dc9069e49E, 14

	.ident	"rustc version 1.85.1 (4eb161250 2025-03-15) (built from a source tarball)"
	.section	".note.GNU-stack","",@progbits
