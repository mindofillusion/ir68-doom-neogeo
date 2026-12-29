 | Fenêtre commune [D7,D6[. L'intervalle de surface inclut les deux rayons.
 | Au moindre doute, la colonne droite reprend après le dernier portail commun.
 .section .kernels,"ax"
 .global p_join18,p_hop18,p_continue18,p_wall18,p_split18,p_resume18
p_join18:
 move.l 8(%a3),%d0
 bmi .Lexit18
 beq .LsurfWall
 | Les colonnes cycliques manquantes doivent suivre la voie individuelle.
 move.w 4(%a3),%d1
 cmp.w %d7,%d1
 ble.s 1f
 lea 0xbc000,%a1
 adda.w 16(%a4),%a1
 tst.l (%a1)
 beq .LsurfWall
1:
 move.w 6(%a3),%d0
 cmp.w %d6,%d0
 bge.s 2f
 movea.l 18(%a4),%a1
 tst.l (%a1)
 beq .LsurfWall
 bra.s 3f
2:
 cmp.w %d7,%d1
 ble .Lexit18
3:
 | Former les deux U depuis la pente exacte de chaque rayon.
 move.w %d4,%d0
 add.w %d0,%d0
 lea IR68_SLOPES,%a0
 adda.w %d0,%a0
 move.w (%a0)+,%d0
 muls.w %d5,%d0
 lsl.l #4,%d0
 swap %d0
 add.w 12(%a3),%d0
 rol.w #8,%d0
 move.w %d0,172(%a6)
 move.w (%a0),%d0
 muls.w %d5,%d0
 lsl.l #4,%d0
 swap %d0
 add.w 12(%a3),%d0
 rol.w #8,%d0
 move.w %d0,174(%a6)
 move.w #6,0x2ffff0
 move.w 4(%a3),%d0
 cmp.w %d7,%d0
 ble.s 4f
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 move.w %d7,%d2
 move.w %d0,%d7
 move.w %d2,%d0
 sub.w %d7,%d2
 lea 0xbc000,%a1
 adda.w 16(%a4),%a1
 bsr p_wall18
 cmp.w %d6,%d7
 bge .Ldone18
 movea.l 12(%a5),%a3
 movea.l 32(%a5),%a2
 movea.l 4(%a2),%a4
4:
 move.w 6(%a3),%d0
 cmp.w %d6,%d0
 bge.s .Lexit18
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 move.w %d0,%d2
 sub.w %d6,%d2
 move.w %d0,%d6
 movea.l 18(%a4),%a1
 bsr p_wall18
 cmp.w %d6,%d7
 bge .Ldone18
 movea.l 12(%a5),%a3
.Lexit18:
 | Le marqueur de droite vaut aussi visite pour le rayon gauche.
 movea.l 32(%a5),%a2
 move.w %d4,%d0
 addq.w #1,%d0
 move.b %d0,2(%a2)
 movea.l 8(%a3),%a5
 swap %d5
 swap %d7
 dbra %d7,p_hop18
 swap %d7
 move.b #-3,137(%a6)
 bsr .Lcheckpoint18
 bra .Lmiss
p_hop18:
 swap %d7
 cmp.w 8(%a5),%d4
 bge p_split18
p_valid18:
 move.w 38(%a5),%d0
 cmp.w #.Lsurface13,%d0
 beq.s 1f
 cmp.w #.LsurfaceDuo15,%d0
 bne p_split18
1:
p_fixed18:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 ble p_split18
 move.w 36(%a5),%d0
 cmp.w %d5,%d0
 blo p_split18
p_bound18:
 movea.l 12(%a5),%a3
 cmp.w 2(%a3),%d6
 ble.s 1f
 tst.l 16(%a5)
 ble p_split18
1:
 cmp.w (%a3),%d7
 bge.s 1f
 tst.l 24(%a5)
 ble p_split18
1:
 cmp.w #42,(%a3)
 bhi p_split18
 cmp.w #42,2(%a3)
 blo p_split18
p_continue18:
 bsr .Lcheckpoint18
 move.b #-2,137(%a6)
 move.b %d4,2(%a2)
 move.w %d0,%d5
 swap %d5
 move.w 14(%a3),%d5
 move.w (%a3),%d1
 cmp.w %d7,%d1
 ble.s 2f
 cmp.w %d6,%d1
 ble.s 1f
 move.w %d6,%d1
1:
 move.w %d7,%d0
 move.w %d7,%d2
 move.w %d1,%d7
 sub.w %d7,%d2
 movea.l 24(%a5),%a1
 move.w 10(%a5),0x2ffff0
 movea.l 28(%a5),%a3
 bsr p_rows17
 cmp.w %d6,%d7
 bge .Ldone18
 movea.l 12(%a5),%a3
2:
 move.w 2(%a3),%d0
 cmp.w %d6,%d0
 bge.s 3f
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 move.w %d0,%d2
 sub.w %d6,%d2
 move.w %d0,%d6
 movea.l 16(%a5),%a1
 move.w 6(%a5),0x2ffff0
 movea.l 20(%a5),%a3
 bsr p_rows17
 cmp.w %d6,%d7
 bge .Ldone18
 movea.l 12(%a5),%a3
3:
 movea.l 32(%a5),%a2
 movea.l 4(%a2),%a4
 bra p_join18
.Lcheckpoint18:
 movem.l %d5-%d7/%a5,156(%a6)
 rts
p_split18:
 movem.l %d5-%d7/%a5,156(%a6)
 move.b #-2,137(%a6)
 bra .Lhop
p_resume18:
 move.w #0x5454,136(%a6)
 add.w #128,70(%a6)
 addq.w #1,%d4
 move.w %d4,16(%a6)
 movea.l 64(%a6),%a0
 move.l (%a0)+,76(%a6)
 add.l #84,56(%a6)
 move.l %a0,64(%a6)
 movem.l 156(%a6),%d5-%d7/%a5
 tst.l %d7
 bmi .Lmiss
 bra .Lhop
.Ldone18:
 addq.w #1,%d4
 move.w %d4,16(%a6)
 addq.l #4,64(%a6)
 add.l #84,56(%a6)
 lea 0x107100,%a0
 bra .Lready16
p_wall18:
 | D0 début, D2 longueur négative. Une seule lecture du pas de V.
 lea 0x107100,%a0
 adda.w %d0,%a0
 lea 128(%a0),%a4
 lea 0xba000,%a2
 move.w %d5,%d1
 add.w %d1,%d1
 add.w %d1,%d1
 movea.l (%a2,%d1.w),%a2
 adda.w %d0,%a2
 moveq #0,%d0
 move.w 172(%a6),%d0
 move.b 7(%a1),%d0
 sub.b 101(%a6),%d0
 moveq #0,%d1
 move.w 174(%a6),%d1
 move.b %d0,%d1
 and.w 4(%a1),%d0
 and.w 4(%a1),%d1
 movea.l (%a1),%a1
 movea.l %a1,%a3
 adda.l %d0,%a1
 adda.l %d1,%a3
 moveq #0,%d0
 add.w %d2,%d2
 move.w %d2,%d1
 lsl.w #2,%d2
 add.w %d1,%d2
 add.w #840,%d2
 jmp 2(%pc,%d2.w)
 .rept 84
 move.b (%a2)+,%d0
 move.b (%a1,%d0.w),(%a0)+
 move.b (%a3,%d0.w),(%a4)+
 .endr
 rts
 .text
