 .section .kernels,"ax"
 | Premier segment sans masque et sans arme. La borne inclusive
 | établit que le rayon droit a le même premier impact.
p_span17:
 cmp.l #0x107100,68(%a6)
 bne .Lsolo17
 cmp.w #0x5454,136(%a6)
 bne .Lsolo17
 cmp.w 8(%a5),%d4
 bge .Lsolo17
 cmp.w #84,2(%a3)
 beq.s 1f
 tst.l 16(%a5)
 ble .Lsolo17
1:
 tst.w (%a3)
 beq.s 1f
 tst.l 24(%a5)
 ble .Lsolo17
1:
 cmp.w #42,(%a3)
 bhi .Lsolo17
 cmp.w #42,2(%a3)
 blo .Lsolo17
 move.w (%a3),%d7
 move.w 2(%a3),%d6
 move.b #-1,137(%a6)
 move.w %d7,%d2
 beq.s 1f
 neg.w %d2
 moveq #0,%d0
 movea.l 24(%a5),%a1
 move.w 10(%a5),0x2ffff0
 movea.l 28(%a5),%a3
 bsr p_rows17
1:
 move.w %d6,%d2
 sub.w #84,%d2
 beq.s 2f
 move.w %d6,%d0
 movea.l 16(%a5),%a1
 move.w 6(%a5),0x2ffff0
 movea.l 20(%a5),%a3
 bsr p_rows17
2:
 movea.l 32(%a5),%a2
 movea.l 4(%a2),%a4
 movea.l 12(%a5),%a3
 cmp.w %d6,%d7
 bge .Lnextcol
 bra p_join18
p_right17:
 cmp.b #-1,137(%a6)
 bne p_resume18
 move.w #0x5454,136(%a6)
 add.w #128,70(%a6)
 addq.w #1,%d4
 move.w %d4,16(%a6)
 movea.l 64(%a6),%a0
 move.l (%a0)+,76(%a6)
 add.l #84,56(%a6)
 move.l %a0,64(%a6)
 movea.l 72(%a6),%a5
 movea.l 32(%a5),%a2
 move.b %d4,2(%a2)
 movea.l 4(%a2),%a4
 movea.l 12(%a5),%a3
 move.w 36(%a5),%d5
 swap %d5
 move.w 14(%a3),%d5
 moveq #27,%d7
 swap %d7
 move.w (%a3),%d7
 move.w 2(%a3),%d6
 cmp.w %d6,%d7
 bge .Lnextcol
 bra .LsurfWall
 .text
 .include "rows17.inc"
