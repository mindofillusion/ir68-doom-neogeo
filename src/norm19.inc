 .macro normTable19
.LnormTable19:
 .word .Ldiag13,p_norm19_1,p_norm19_2,p_norm19_3,p_norm19_4,p_norm19_5,p_norm19_6,p_norm19_7,p_norm19_8,p_norm19_9,p_norm19_10,p_norm19_11,p_norm19_12,p_norm19_13,p_norm19_14,p_norm19_15,p_norm19_16,p_norm19_17,p_norm19_18
 .endm
 .macro normBody19
p_norm19_1:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w 78(%a6),%d1
 add.w %d1,%d1
 add.w %d1,%d1
 add.w 76(%a6),%d1
 ext.l %d1
 lsl.l #5,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_2:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w 76(%a6),%d1
 add.w %d1,%d1
 add.w 76(%a6),%d1
 move.w 78(%a6),%d0
 add.w %d0,%d0
 add.w %d0,%d0
 add.w %d0,%d1
 neg.w %d1
 ext.l %d1
 lsl.l #5,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_3:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #248,%d1
 muls.w 78(%a6),%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_4:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #168,%d1
 muls.w 78(%a6),%d1
 move.w #32,%d0
 muls.w 76(%a6),%d0
 sub.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_5:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #136,%d1
 muls.w 78(%a6),%d1
 move.w #64,%d0
 muls.w 76(%a6),%d0
 sub.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_6:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w 76(%a6),%d1
 add.w %d1,%d1
 add.w 76(%a6),%d1
 move.w 78(%a6),%d0
 add.w %d0,%d0
 add.w %d0,%d0
 sub.w %d0,%d1
 ext.l %d1
 lsl.l #5,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_7:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w 76(%a6),%d1
 move.w 78(%a6),%d0
 add.w %d0,%d0
 add.w %d0,%d0
 sub.w %d0,%d1
 ext.l %d1
 lsl.l #5,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_8:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #248,%d1
 muls.w 76(%a6),%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_9:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w 78(%a6),%d1
 move.w 76(%a6),%d0
 add.w %d0,%d0
 add.w %d0,%d1
 neg.w %d1
 ext.l %d1
 lsl.l #6,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_10:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w 78(%a6),%d1
 move.w 76(%a6),%d0
 add.w %d0,%d0
 sub.w %d0,%d1
 ext.l %d1
 lsl.l #6,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_11:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #288,%d1
 muls.w 76(%a6),%d1
 move.w #40,%d0
 muls.w 78(%a6),%d0
 sub.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_12:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #608,%d1
 muls.w 78(%a6),%d1
 neg.l %d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_13:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #64,%d1
 muls.w 78(%a6),%d1
 move.w #40,%d0
 muls.w 76(%a6),%d0
 add.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_14:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #224,%d1
 muls.w 78(%a6),%d1
 move.w #96,%d0
 muls.w 76(%a6),%d0
 sub.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_15:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #40,%d1
 muls.w 76(%a6),%d1
 move.w #280,%d0
 muls.w 78(%a6),%d0
 sub.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_16:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #136,%d1
 muls.w 76(%a6),%d1
 move.w #64,%d0
 muls.w 78(%a6),%d0
 sub.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_17:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #496,%d1
 muls.w 78(%a6),%d1
 neg.l %d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
p_norm19_18:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s 8f
 movea.l 4(%a0),%a1
 move.w #96,%d1
 muls.w 76(%a6),%d1
 move.w #248,%d0
 muls.w 78(%a6),%d0
 sub.l %d0,%d1
 ble.s 8f
 bra .Lreduce17
8:
 bra .Lmiss7
 .endm
