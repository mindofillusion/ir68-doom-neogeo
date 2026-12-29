 move.w #0x0303,%d4
 move.w #0x00f0,%d5
 move.w #0xf000,%d6
 .macro tile src
 move.w (\src)+,%d1
 and.w %d4,%d1
 add.w %d1,%d1
 add.w %d1,%d1
 or.w (\src)+,%d1
 and.w %d7,%d1
 add.w %d1,%d1
 add.w %d1,%d1
 move.w (\src)+,%d0
 and.w %d4,%d0
 or.w %d0,%d1
 move.w %d1,(%a1)
 .endm
.Lduo:
 move.w %d7,-2(%a1)
 add.w #64,%d7
 swap %d7
 move.w #0x0f0f,%d7
 lea 0x10b000,%a3
 .set row9,0
 .rept 14
 | Composition simultanée du code et des attributs de la première bande.
 | La palette stocke les groupes dans l'ordre inverse pour éviter une rotation.
 move.w (%a0)+,%d1
 move.w %d1,%d2
 and.w %d5,%d2
 beq.s 1f
 lsl.w #4,%d2
 tst.b 127(%a0)
 bne.s 1f
 moveq #0,%d2
1:
 and.w %d4,%d1
 add.w %d1,%d1
 add.w %d1,%d1
 or.w (%a0)+,%d1
 and.w %d7,%d1
 add.w %d1,%d1
 add.w %d1,%d1
 move.w (%a0)+,%d0
 move.w %d0,%d3
 and.w %d6,%d3
 beq.s 2f
 tst.b 126(%a0)
 beq.s 2f
 or.w %d3,%d2
2:
 and.w %d4,%d0
 or.w %d0,%d1
 move.w %d1,(%a1)
 move.w %d2,(%a1)
 .if row9==0
 movea.w %d2,%a2
 .elseif row9==1
 movea.w %d2,%a4
 .elseif row9==2
 movea.w %d2,%a5
 .else
 .if row9!=13
 move.w %d2,(%a3)+
 .endif
 .endif
 .set row9,row9+1
 .endr
 swap %d7
 move.w %d7,-2(%a1)
 swap %d7
 lea 0x10b000,%a3
 lea 44(%a0),%a0
 .set row9,0
 .rept 14
 tile %a0
 .if row9==0
 move.w %a2,(%a1)
 .elseif row9==1
 move.w %a4,(%a1)
 .elseif row9==2
 move.w %a5,(%a1)
 .else
 .if row9==13
 move.w %d2,(%a1)
 .else
 move.w (%a3)+,(%a1)
 .endif
 .endif
 .set row9,row9+1
 .endr
