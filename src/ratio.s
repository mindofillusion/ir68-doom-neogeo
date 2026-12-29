 .include "view.uv64.inc"
 .include "norm19.inc"
 .include "dispatch17.inc"
 .text
 .global ratio
ratio:
 move.l 4(%sp),%d0
 move.l 8(%sp),%d1
 ble.s .Llarge11
 cmp.l #65535,%d1
 bhi.s .Llarge11
 cmp.l #65535,%d0
 bhi.s .Llarge11
 mulu.w 14(%sp),%d0
 divu.w %d1,%d0
 bvs.s .Lbad11
 and.l #65535,%d0
 rts
.Lbad11:
 move.l #32767,%d0
 rts
.Llarge11:
 move.l %d2,-(%sp)
 move.l 8(%sp),%d0
 move.l 12(%sp),%d1
 move.l 16(%sp),%d2
 tst.l %d1
 ble 4f
 move.l %d3,-(%sp)
 move.l %d0,%d3
 or.l %d1,%d3
 cmp.l #0xffffff,%d3
 bls.s 1f
 lsr.l #8,%d0
 lsr.l #8,%d1
 lsr.l #8,%d3
1:
 swap %d3
 tst.w %d3
 beq.s 6f
2:
 lsr.l #1,%d0
 lsr.l #1,%d1
 lsr.w #1,%d3
 bne.s 2b
6:
 move.l (%sp)+,%d3
 tst.w %d1
 bne.s 3f
4:
 move.l #32767,%d0
 bra 5f
3:
 mulu.w %d2,%d0
 divu.w %d1,%d0
 bvs 4b
 and.l #65535,%d0
5:
 move.l (%sp)+,%d2
 rts
 .global __mulsi3
__mulsi3:
 move.l 4(%sp),%d0
 mulu.w 8(%sp),%d0
 move.w 4(%sp),%d1
 mulu.w 10(%sp),%d1
 add.w %d1,%d0
 swap %d0
 clr.w %d0
 move.w 6(%sp),%d1
 mulu.w 10(%sp),%d1
 add.l %d1,%d0
 rts
| Tables des distances, sans orientation, position ni texture.
 | d1 hauteur, d0 début, d2 longueur. d3 conservé pour la limite de portail.
 .global clear_columns
clear_columns:
 lea 0x100300,%a0
 moveq #0,%d0
 .rept 20
 move.l %d0,(%a0)+
 .endr
 rts
 .global flat6
flat6:
 move.l %a0,%d4
 beq .Lfullsky
 | Les 256 hauteurs suivantes contiennent les bornes, pas des adresses.
 cmp.w #255,%d1
 bhi .Lhigh21
 lsl.w #3,%d1
 lea 0x1b800,%a3
 adda.w %d1,%a3
 move.l (%a3)+,%d4
 ble .Lnofast
 moveq #0,%d1
 move.w (%a3)+,%d1
 move.w %d1,0x2ffff0
 lsl.w #7,%d1
 move.l %a0,%d4
 swap %d4
 lsr.w #8,%d4
 and.w #31,%d4
 lsl.w #2,%d4
 add.w %d4,%d1
 lea 0xbe100,%a1
 move.l (%a1,%d1.w),%d4
 bne.s 1f
 move.w %a3,%d1
 sub.w #0xb806,%d1
 bra .Lslow21
1:
 movea.l %d4,%a0
 move.l -6(%a3),%d4
 tst.l %d6
 bpl .Lonlyflat
 movem.l %d3/%a2/%a4-%a5,-(%sp)
 move.l %a0,%d3
 lea 0x20000,%a4
 adda.w (%a3),%a4
 adda.w %d0,%a4
 movea.l %d4,%a3
 adda.l 56(%a6),%a3
 movea.l %d3,%a2
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 lea 0x6800(%a0),%a1
 add.w %d0,%d0
 adda.w %d0,%a3
 tst.l %d3
 bmi .Lwrap
 adda.w 60(%a6),%a2
 lsl.w #3,%d2
 lea .Lfend(%pc),%a5
 jmp (%a5,%d2.w)
 .rept 42
 move.w (%a3)+,%d1
 move.b (%a2,%d1.w),(%a0)+
 move.b (%a4)+,(%a1)+
 .endr
.Lfend:
 movem.l (%sp)+,%d3/%a2/%a4-%a5
 move.w 16(%a6),%d4
 rts
.Lwrap:
 move.w 60(%a6),%d3
 move.w #8191,%d4
 add.w %d2,%d2
 add.w %d2,%d2
 move.w %d2,%d0
 add.w %d2,%d2
 add.w %d0,%d2
 lea .Lflatend(%pc),%a5
 jmp (%a5,%d2.w)
 .rept 42
 move.w (%a3)+,%d1
 add.w %d3,%d1
 and.w %d4,%d1
 move.b (%a2,%d1.w),(%a0)+
 move.b (%a4)+,(%a1)+
 .endr
.Lflatend:
 movem.l (%sp)+,%d3/%a2/%a4-%a5
 move.w 16(%a6),%d4
 rts
 .Lfullsky:
 move.w 6(%a6),%d1
 lsl.w #2,%d1
 add.w #40,%d1
 sub.w 16(%a6),%d1
 and.w #255,%d1
 lsl.w #7,%d1
 move.w #6,0x2ffff0
 movea.l 0x20010,%a1
 adda.w %d1,%a1
 lea 20(%a1,%d0.w),%a1
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 tst.l %d6
 bmi .LskyZ
 add.w %d2,%d2
 add.w #168,%d2
 jmp 2(%pc,%d2.w)
 .rept 84
 move.b (%a1)+,(%a0)+
 .endr
.LendSky19:
 move.w 16(%a6),%d4
 rts
.LskyZ:
 neg.w %d2
 move.l %a2,-(%sp)
 lea 0x6800(%a0),%a2
 moveq #-1,%d1
 subq.w #1,%d2
1:
 move.b (%a1)+,(%a0)+
 move.b %d1,(%a2)+
 dbra %d2,1b
 movea.l (%sp)+,%a2
 move.w 16(%a6),%d4
 rts
.Lhigh21:
 lsl.w #3,%d1
 bra .Lslow21
 .Lnofast:
 | Le descripteur secondaire est indépendant du pointeur des plans directs.
 lea 0x1c000,%a3
 adda.w %d1,%a3
 move.w 2(%a3),%d4
 beq .Lslow21
 cmp.b (%a3),%d0
 blo .Lslow21
 sub.w %d2,%d0
 cmp.b 1(%a3),%d0
 bhi .Lback21
 add.w %d2,%d0
p_fold21:
 | Le signe dans le mot long d'angle sélectionne l'échange des axes.
 | Deux tables rendent le décalage 0..4095 dans la texture source.
 movem.l %d3/%a2/%a4-%a5,-(%sp)
 movea.l %a0,%a1
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 lea 0x6800(%a0),%a2
 lea 0x20000,%a5
 adda.w 6(%a3),%a5
 adda.w %d0,%a5
 move.w 4(%a3),0x2ffff0
 add.w %d0,%d0
 add.w %d4,%d0
 bmi.s .Lfixed21
 lea 0x1ffe00,%a3
 adda.w %d0,%a3
 move.w 16(%a6),%d0
 add.w %d0,%d0
 lea 0x20e00,%a4
 move.w (%a4,%d0.w),%d0
 move.w 178(%a6),%d4
 movea.l 180(%a6),%a4
 move.l 184(%a6),%d1
 bra.s .Lsign21
.Lfixed21:
 lea 0x37e00,%a3
 adda.w %d0,%a3
 move.w 16(%a6),%d0
 mulu.w #162,%d0
 move.w 178(%a6),%d4
 movea.l 180(%a6),%a4
 move.l 188(%a6),%d1
.Lsign21:
 bmi.s .Lmirror21
 adda.w %d0,%a3
 adda.l %d1,%a3
 bra .Lsample21
.Lmirror21:
 suba.w %d0,%a3
 adda.l %d1,%a3
 move.w #0x3f3f,%d3
 neg.w %d2
 subq.w #1,%d2
 tst.l %d6
 bmi.s 3f
4:
 ir68_uv64_10
 dbra %d2,4b
 bra .Lend21
3:
 ir68_uv64_11
 dbra %d2,3b
 bra .Lend21
.Lsample21:
 move.w #0x3f3f,%d3
 tst.l %d6
 bmi.s .Lmask21
 neg.w %d2
 subq.w #1,%d2
1:
 ir68_uv64_00
 dbra %d2,1b
 bra.s .Lend21
.Lmask21:
 neg.w %d2
 subq.w #1,%d2
2:
 ir68_uv64_01
 dbra %d2,2b
.Lend21:
 movem.l (%sp)+,%d3/%a2/%a4-%a5
 move.w 16(%a6),%d4
 rts
.Lback21:
 add.w %d2,%d0
.Lslow21:
 tst.w 140(%a6)
 bne p_axes23
p_raw21:
.Lmul23:
 | d1 = 8*h, d2 = -longueur. t reste le coefficient exact du modèle.
 movea.l %a0,%a1
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 move.l %a2,-(%sp)
 lea 0x6800(%a0),%a2
 lea 0x10000,%a3
 btst #4,%d1
 beq.s 1f
 lea 21504(%a3),%a3
1:
 lsr.w #6,%d1
 mulu.w #336,%d1
 adda.w %d1,%a3
 add.w %d0,%d0
 add.w %d0,%d0
 adda.w %d0,%a3
 move.w 4(%a6),%d4
 neg.w %d4
 lsl.w #6,%d4
 or.w #63,%d4
 neg.w %d2
 subq.w #1,%d2
2:
 move.w (%a3)+,%d0
 move.w %d0,%d1
 muls.w 76(%a6),%d1
 lsl.l #2,%d1
 swap %d1
 add.w 2(%a6),%d1
 and.w #63,%d1
 muls.w 78(%a6),%d0
 | Bits 14..19 du produit placés directement aux positions 6..11.
 | Effacer les bits fractionnaires avant la négation.
 lsr.l #8,%d0
 neg.w %d0
 add.w %d4,%d0
 and.w #4032,%d0
 or.w %d0,%d1
 move.b (%a1,%d1.w),(%a0)+
 move.w (%a3)+,%d0
 move.b %d0,(%a2)+
 dbra %d2,2b
 movea.l (%sp)+,%a2
 move.w 16(%a6),%d4
 rts
 | Les profondeurs ne sont lues que sous les objets et le réticule.
p_onlyflat:
.Lonlyflat:
 movea.l %d4,%a3
 adda.l 56(%a6),%a3
 movea.l %a0,%a1
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 add.w %d0,%d0
 adda.w %d0,%a3
 add.w %d2,%d2
 move.w %d2,%d0
 move.l %a1,%d1
 bmi .Lwraponly
 adda.w 60(%a6),%a1
 add.w %d2,%d2
 add.w %d0,%d2
 add.w #252,%d2
 jmp 2(%pc,%d2.w)
 .rept 42
 move.w (%a3)+,%d1
 move.b (%a1,%d1.w),(%a0)+
 .endr
 move.w 16(%a6),%d4
 rts
.Lwraponly:
 lsl.w #2,%d2
 add.w %d0,%d2
 add.w #420,%d2
 move.w #8191,%d4
 move.w 60(%a6),%d0
 jmp 2(%pc,%d2.w)
 .rept 42
 move.w (%a3)+,%d1
 add.w %d0,%d1
 and.w %d4,%d1
 move.b (%a1,%d1.w),(%a0)+
 .endr
 move.w 16(%a6),%d4
 rts
.Lqz11in:
 adda.l 56(%a6),%a3
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 adda.w %d0,%a4
 move.l %a2,-(%sp)
 lea 0x6800(%a0),%a2
 add.w %d0,%d0
 adda.w %d0,%a3
 lsl.w #3,%d2
 add.w #336,%d2
 jmp 2(%pc,%d2.w)
 .rept 42
 move.w (%a3)+,%d1
 move.b (%a1,%d1.w),(%a0)+
 move.b (%a4)+,(%a2)+
 .endr
 movea.l (%sp)+,%a2
 rts
 .global wall6
wall6:
 | Le chemin lointain conserve son ancrage non réduit.
.Ldraw:
 tst.w 8(%a1)
 beq.s .Lanchor12
 tst.l %d3
 bpl.s .Lanchor12
 move.l 48(%a6),%d3
 bsr .LslowU19
.Lanchor12:
 move.w 6(%a1),%d1
 sub.w 100(%a6),%d1
 bra .Loldwall
 | Mur inférieur. Le linteau a pu déjà produire U.
.Lbottom12:
 tst.l %d3
 bpl p_wallstart
 | Un linteau traité hors colonne cyclique fournit U non tourné.
 | Les dénominateurs complémentés ont toujours le bit 30 à un.
 btst #30,%d3
 bne.s .Lfirst12
 bclr #31,%d3
 rol.w #8,%d3
 bra p_wallstart
 .Lfirst12:
 not.l %d3
 bra .Lfirst19
.LslowU19:
 move.w 2(%a4),%d0
 sub.w 4(%a6),%d0
 muls.w 76(%a6),%d0
 move.w (%a4),%d1
 sub.w 2(%a6),%d1
 muls.w 78(%a6),%d1
 sub.l %d1,%d0
 | Le bit haut du pointeur sélectionne une réduction exacte de N.
 | L'adresse physique du 68000 porte sur les 24 bits de poids faible.
 move.l 8(%a4),%d1
 bpl.s 7f
 movea.l %d1,%a0
 and.b (%a0,%d3.w),%d0
 divu.w %d3,%d0
 bra.s 6f
7:
 move.l %d3,%d1
 tst.b 27(%a4)
 beq.s 8f
 move.w 10(%a4),%d3
 mulu.w %d1,%d3
 swap %d3
 add.w %d3,%d3
 lea 0x1da04,%a0
 and.w (%a0,%d3.w),%d0
 divu.w %d1,%d0
 bra.s 6f
8:
 move.l %d1,%d3
 swap %d3
 lea IR68_SHIFTS24(%pc),%a0
 move.b (%a0,%d3.w),%d3
 lsr.l %d3,%d0
 lsr.l %d3,%d1
 mulu.w 10(%a4),%d0
 divu.w %d1,%d0
6:
 moveq #0,%d3
 move.w %d0,%d3
 add.w 12(%a4),%d3
 rts
.Lrare19:
7:
 move.l %d3,%d1
 tst.b 27(%a4)
 beq.s 8f
 move.w 10(%a4),%d3
 mulu.w %d1,%d3
 swap %d3
 add.w %d3,%d3
 lea 0x1da04,%a0
 and.w (%a0,%d3.w),%d0
 divu.w %d1,%d0
 bra.s 6f
8:
 move.l %d1,%d3
 swap %d3
 lea IR68_SHIFTS24(%pc),%a0
 move.b (%a0,%d3.w),%d3
 lsr.l %d3,%d0
 lsr.l %d3,%d1
 mulu.w 10(%a4),%d0
 divu.w %d1,%d0
6:
 bra .Lput19
.Lzero19:
 not.l %d3
 bra .Lanchor12
 wall_offsets17
.Lfirst19:
 tst.w 8(%a1)
 beq .Lzero19
 move.w 2(%a4),%d0
 sub.w 4(%a6),%d0
 muls.w 76(%a6),%d0
 move.w (%a4),%d1
 sub.w 2(%a6),%d1
 muls.w 78(%a6),%d1
 sub.l %d1,%d0
 move.l 8(%a4),%d1
 bpl .Lrare19
 movea.l %d1,%a0
 and.b (%a0,%d3.w),%d0
 divu.w %d3,%d0
.Lput19:
 moveq #0,%d3
 move.w %d0,%d3
 add.w 12(%a4),%d3
 rol.w #8,%d3
p_wallstart:
 move.l (%a1),%d1
 beq .Lrestore13
 | Les deux coordonnées sont réduites ensemble par un seul masque.
 move.l %d3,%d0
 move.b 7(%a1),%d0
 sub.b 101(%a6),%d0
 and.w 4(%a1),%d0
p_wallread:
 add.l %d0,%d1
 movea.l %d1,%a1
 move.w #6,0x2ffff0
 movea.l 68(%a6),%a0
 adda.w %d2,%a0
 move.w %d2,%d0
 sub.w %a2,%d2
 move.w %d5,%d1
 add.w %d1,%d1
 add.w %d1,%d1
 lea 0xba000,%a2
 movea.l (%a2,%d1.w),%a2
 adda.w %d0,%a2
.Lrun13:
 tst.l %d6
 bmi .Lwithz
 select_wall17
p_wall84:
 bra .Lfull16
 nop
 .rept 83
 move.b (%a2)+,%d0
 move.b (%a1,%d0.w),(%a0)+
 .endr
 rts
p_withz:
.Lwithz:
 move.w %d2,%d4
 move.l %a3,-(%sp)
 lsl.w #3,%d4
 lea 0x6800(%a0),%a3
 move.w %d5,%d2
 lsr.w #2,%d2
 cmp.w #255,%d2
 bls.s 1f
 moveq #-1,%d2
1:
 moveq #0,%d0
 add.w #672,%d4
 jmp 2(%pc,%d4.w)
 .rept 84
 move.b (%a2)+,%d0
 move.b (%a1,%d0.w),(%a0)+
 move.b %d2,(%a3)+
 .endr
 move.w 16(%a6),%d4
 movea.l (%sp)+,%a3
 rts
.Lrestore13:
 | Le repli sans colonne cyclique attend U sur seize bits.
 ror.w #8,%d3
 bset #31,%d3
 bra .Lanchor12
.Loldwall:
 move.w %d2,10(%sp)
 move.w %a2,14(%sp)
 move.l 68(%a6),4(%sp)
 move.w 8(%a1),18(%sp)
 move.w %d3,22(%sp)
 move.w %d1,26(%sp)
 move.w %d5,30(%sp)
 bra wall
 .global wall
wall:
 movem.l %d2-%d5/%a2,-(%sp)
 move.w 30(%sp),%d0
 move.w 34(%sp),%d5
 sub.w %d0,%d5
 ble .Lwend
 subq.w #1,%d5
 movea.l 24(%sp),%a0
 adda.w %d0,%a0
 lea 0x6800(%a0),%a1
 moveq #0,%d1
 move.w 50(%sp),%d1
 move.w %d1,%d2
 lsr.w #2,%d2
 cmp.w #255,%d2
 bls.s 1f
 moveq #-1,%d2
1:
 move.w 38(%sp),%d3
 beq .Lblack
 lsl.w #3,%d3
 lea 0x2a600,%a2
 adda.w %d3,%a2
 move.w 42(%sp),%d3
 and.w 4(%a2),%d3
 move.w #6,0x2ffff0
 cmpa.l #0x2a6b8,%a2
 beq.s 8f
 lsl.w #8,%d3
 and.l #65535,%d3
 movea.l (%a2),%a2
 adda.l %d3,%a2
 bra.s 9f
8:
 lsl.w #7,%d3
 movea.l (%a2),%a2
 adda.w %d3,%a2
9:
 cmp.w #4096,%d1
 bhs.s 6f
 add.w %d1,%d1
 movea.l #0x1e000,%a1
 move.w (%a1,%d1.w),%d1
 lea 0x6800(%a0),%a1
 bra.s 7f
6:
 lsl.l #6,%d1
 divu.w #15,%d1
7:
 sub.w #42,%d0
 muls.w %d1,%d0
 move.w %d1,%d3
 lsr.w #1,%d3
 add.w %d3,%d0
 move.w 46(%sp),%d3
 lsl.w #8,%d3
 add.w %d3,%d0
 add.w %d0,%d0
 add.w %d1,%d1
.Lwnext:
 move.w %d0,%d3
 lsr.w #8,%d3
 lsr.w #1,%d3
 move.b (%a2,%d3.w),(%a0)+
 move.b %d2,(%a1)+
 add.w %d1,%d0
 dbra %d5,.Lwnext
.Lwend:
 movem.l (%sp)+,%d2-%d5/%a2
 rts
.Lblack:
 moveq #0,%d0
2:
 move.b %d0,(%a0)+
 move.b %d2,(%a1)+
 dbra %d5,2b
 bra.s .Lwend
 | Émission de deux bandes de 84 échantillons, sans stockage des codes SCB1.
 .global emit10
emit10:
 lea 0x3c0002,%a1
 .include "scb_pairs.inc"
 rts
 .global publish
publish:
 movem.l %d2-%d7/%a2-%a6,-(%sp)
 | La page précédente doit être active avant d'écrire l'autre page.
.Lcheckpage:
 tst.w 0x10027a
 bne.s .Lcheckpage
 | Banque de 80 bandes hors écran. Cartes de 14 tuiles à deux palettes logiques.
 lea 0x3c0002,%a1
 move.w #1,2(%a1)
 tst.w 0x10027c
 bne.s .Lready
 | Deux chaînes de 80 bandes de largeur quatre. Les 79 suiveurs
 | héritent de Y et de la hauteur. Chaque tête reste indépendante.
 move.w #0x8001,-2(%a1)
 move.w #159,%d1
1:
 move.w #0x03ff,(%a1)
 dbra %d1,1b
 move.w #0x8201,-2(%a1)
 moveq #1,%d0
1:
 move.w #0,(%a1)
 moveq #78,%d1
2:
 move.w #0x40,(%a1)
 dbra %d1,2b
 dbra %d0,1b
 move.w #0x8401,-2(%a1)
 move.w #0,(%a1)
 move.w #0x8451,-2(%a1)
 move.w #0,(%a1)
.Lready:
 | Les paires recouvertes ont attendu la composition des objets.
 movea.l #0x10db00,%a6
.Ldefer:
 cmpa.l 0x100284,%a6
 bhs.s .Lcommit
 move.b %d7,0x300001
 movea.l (%a6)+,%a0
 move.w (%a6)+,%d7
 move.w (%a6)+,%d0
 beq.s 1f
 bsr arm10
1:
 bsr emit10
 bra.s .Ldefer
.Lcommit:
 | Transférer les données FIX de la page avant de demander sa présentation.
 | Une commande sonore au plus par échange de page. Comparer les compteurs
 | sur le 68000, à cadence de jeu. Aucun retard si le pilote est occupé.
 moveq #0,%d0
 move.w 0x100226,%d1
 cmp.w 0x104994,%d1
 bls.s 1f
 moveq #68,%d0
1:
 move.w %d1,0x104994
 cmp.w #5,0x10495a
 bne.s 2f
 moveq #67,%d0
2:
 tst.w 0x100228
 beq.s 3f
 moveq #71,%d0
 tst.w 0x10495c
 beq.s 3f
 moveq #64,%d0
 add.w 0x10495c,%d0
3:
 tst.w 0x10494e
 beq.s 4f
 moveq #68,%d0
 add.w 0x10494e,%d0
4:
 move.b %d0,0x104996
 lea 0x10494a,%a0
 lea 0x104980,%a1
 .rept 4
 move.l (%a0)+,(%a1)+
 .endr
 move.w (%a0)+,(%a1)+
 move.w 0x100224,(%a1)
 move.w 0x100212,%d0
 and.w #1,%d0
 addq.w #1,%d0
 move.w %d0,0x10027a
 movem.l (%sp)+,%d2-%d7/%a2-%a6
 rts
 | Tests exacts sur les rayons entiers du champ courant.
 .global prepare6
prepare6:
 movem.l %d4-%d7/%a2-%a5,-(%sp)
 movea.l %a0,%a4
 movea.l 12(%a5),%a2
 move.w 16(%a5),%d7
 movea.l 44(%a6),%a3
 move.l %a3,(%a4)
 | Les arêtes face au joueur et leurs numérateurs dépendent de
 | l'origine seule. Les projections dépendent aussi de l'orientation.
 move.w %a5,%d0
 cmp.w #0x8c00,%d0
 bne.s 1f
 move.w #0x1ae0,%d0
1:
 lsr.w #3,%d0
 lea 0x107500,%a1
 move.l (%a1,%d0.w),%d1
 bne.s .Lreuse12
 movea.l 152(%a6),%a5
 move.l %a5,(%a1,%d0.w)
 bra .Lcnext
.Lreuse12:
 movea.l %d1,%a5
 moveq #-2,%d7
p_reuse12:
.Lcache12:
 move.l %a2,%d2
 move.w (%a5)+,%d2
 beq .Lready12
 movea.l %d2,%a2
 move.l (%a5)+,8(%a3)
 move.w (%a2),%d0
 sub.w 2(%a6),%d0
 move.w 2(%a2),%d1
 sub.w 4(%a6),%d1
 bra .Lproject12
p_cedge:
.Lcedge:
 move.w (%a2),%d0
 sub.w 2(%a6),%d0
 move.w 2(%a2),%d1
 sub.w 4(%a6),%d1
 moveq #0,%d2
 move.b 27(%a2),%d2
 beq.s .Lgennum
 cmp.w #78,%d2
 beq.s .Lplusy
 cmp.w #102,%d2
 beq.s .Lminusy
 move.w %d0,%d3
 cmp.w #76,%d2
 beq.s .Lscalednum
 neg.w %d3
 bra.s .Lscalednum
.Lminusy:
 move.w %d1,%d3
 neg.w %d3
 bra.s .Lscalednum
.Lplusy:
 move.w %d1,%d3
.Lscalednum:
 tst.w %d3
 bmi .Lcskip
 swap %d3
 clr.w %d3
 lsr.l #2,%d3
 move.l %d3,8(%a3)
 bra.s .Lnumok
.Lgennum:
 move.w 4(%a2),%d2
 muls.w %d1,%d2
 move.w 6(%a2),%d3
 muls.w %d0,%d3
 sub.l %d3,%d2
 bmi .Lcskip
 move.w 8(%a2),%d3
 beq.s 9f
 lsr.l %d3,%d2
 swap %d2
 clr.w %d2
 lsr.l #2,%d2
9:
 move.l %d2,8(%a3)
 | Un sommet donne deux intervalles inclusifs complémentaires sauf à l'égalité.
 | Une borne positive est une première colonne, une négative une dernière moins 80.
 | 80 est vide, -1 est plein. Le zéro signifie que la projection reste à faire.
p_numok:
.Lnumok:
 move.w %a2,(%a5)+
 move.l 8(%a3),(%a5)+
.Lproject12:
 move.w 16(%a6),%d4
 moveq #79,%d5
 lea 0x10d400,%a0
 adda.w 14(%a2),%a0
 moveq #0,%d2
 move.b (%a0),%d2
 bne.s 1f
 bsr .Lvertex
 moveq #0,%d2
 move.b (%a0),%d2
1:
 bmi.s 2f
 cmp.w %d2,%d4
 bge.s 3f
 move.w %d2,%d4
 bra.s 3f
2:
 add.b #80,%d2
 move.w %d2,%d5
3:
 cmp.w %d5,%d4
 bgt .Lcskip
 move.w 22(%a2),%d2
 and.w #0x03fe,%d2
 lea 0x10d400,%a0
 adda.w %d2,%a0
 moveq #0,%d2
 move.b 1(%a0),%d2
 bne.s 4f
 add.w 4(%a2),%d0
 add.w 6(%a2),%d1
 bsr .Lvertex
 moveq #0,%d2
 move.b 1(%a0),%d2
4:
 bmi.s 5f
 cmp.w %d2,%d4
 bge.s 6f
 move.w %d2,%d4
 bra.s 6f
5:
 add.b #80,%d2
 cmp.w %d2,%d5
 ble.s 6f
 move.w %d2,%d5
6:
 cmp.w %d5,%d4
 bgt.s .Lcskip
 move.b 27(%a2),(%a3)+
 move.b %d4,(%a3)+
 or.w #0xff00,%d5
 move.w %d5,(%a3)+
 move.l %a2,(%a3)+
 move.b 22(%a2),-4(%a3)
 move.b 22(%a2),%d2
 and.w #0x7c,%d2
 beq.s 8f
 jsr .Ldoor20
8:
 addq.l #4,%a3
.Lcskip:
 tst.w %d7
 bmi .Lcache12
 lea 32(%a2),%a2
.Lcnext:
 dbra %d7,.Lcedge
 clr.w (%a5)+
 move.l %a5,152(%a6)
.Lready12:
 movea.l 28(%sp),%a5
 move.w %a3,4(%a4)
 move.l %a3,44(%a6)
 | Réserver la liste de travail au secteur, une entrée par bord plus la sentinelle.
 move.l 108(%a6),12(%a4)
 move.l %a3,%d0
 sub.l (%a4),%d0
 addq.l #4,%d0
 add.l %d0,108(%a6)
 | Deux descriptions de surface, recalculées au premier passage dans ce secteur.
 .macro material off,base,bk,ceil
 move.l \off(%a5),%d1
 beq.s 5f
 .if \ceil
 move.w 2(%a5),%d0
 sub.w 100(%a6),%d0
 .else
 move.w 100(%a6),%d0
 sub.w (%a5),%d0
 .endif
 cmp.w #255,%d0
 bhi.s 5f
 lsl.w #3,%d0
 lea 0x1b800,%a0
 adda.w %d0,%a0
 move.l (%a0)+,\base+4(%a4)
 beq.s 5f
 move.w 2044(%a0),\base/4+48(%a4)
 move.w 2(%a0),\base/4+36(%a4)
 move.w (%a0),%d0
 move.w %d0,\bk(%a4)
 lsl.w #7,%d0
 swap %d1
 lsr.w #8,%d1
 and.w #31,%d1
 lsl.w #2,%d1
 add.w %d1,%d0
 lea 0xbe100,%a0
 move.l (%a0,%d0.w),%d1
 ble.s 5f
 movea.l %d1,%a0
 adda.w 60(%a6),%a0
 move.l %a0,%d1
 tst.b \base+4(%a4)
 bpl.s 4f
 bset #31,%d1
4:
 move.l %d1,\base(%a4)
 bra.s 6f
5:
 clr.l \base(%a4)
6:
 .endm
 | Le premier passage a aussi fixé les matériaux pour cette origine.
 | DBRA laisse -1 lors d'une première visite. Le chemin de reprise est
 | identifié par la valeur de fin propre au lecteur.
 cmp.w #-2,%d7
 beq .LreadyMaterial
 material 4,16,6,0
 material 8,24,10,1
.LreadyMaterial:
 movea.l %a4,%a0
 movem.l (%sp)+,%d4-%d7/%a2-%a5
 rts
 | Intervalle maximal sans changement de candidats, bornes inclusives.
 | Ne sert qu'à partir de la colonne courante et jusqu'au prochain événement.
p_interval:
.Linterval:
 movea.l (%a0),%a1
 movea.l 12(%a0),%a2
 moveq #79,%d1
 move.w 4(%a0),%d2
 moveq #0,%d0
 cmp.w %a1,%d2
 bls.s 4f
1:
 | Un candidat expiré ne nécessite plus la lecture de sa borne gauche.
 move.b 3(%a1),%d0
 cmp.b %d4,%d0
 blo.s 3f
 cmp.b 1(%a1),%d4
 blo.s 2f
 move.l %a1,(%a2)+
 cmp.b %d0,%d1
 bls.s 3f
 move.w %d0,%d1
3:
 lea 12(%a1),%a1
 cmp.w %a1,%d2
 bhi.s 1b
4:
 movea.l 12(%a0),%a1
 move.w %d1,8(%a0)
 move.l %a2,%d2
 sub.w %a1,%d2
 cmp.w #4,%d2
 beq 6f
 move.l %a1,32(%a0)
 clr.l (%a2)
 cmp.w #8,%d2
 beq.s 5f
 move.w #.Lmany13,38(%a0)
 rts
2:
 move.b 1(%a1),%d0
 subq.w #1,%d0
 cmp.b %d0,%d1
 bls.s 3b
 move.w %d0,%d1
 bra.s 3b
5:
 movea.l %a2,%a1
 | Deux sorties dans l'intervalle. La liste de travail peut retenir
 | le deuxième résultat si la même colonne revient dans le secteur.
 | Deux arêtes parallèles de même orientation. La division entière
 | par un même dénominateur positif préserve l'ordre. À égalité,
 | garder la première. Un pas monde vaut au moins deux unités de Z.
 movea.l -8(%a1),%a2
 movea.l -4(%a1),%a3
 move.b (%a2),%d2
 beq.s 7f
 cmp.b (%a3),%d2
 bne.s 7f
 move.l 8(%a2),%d2
 cmp.l 8(%a3),%d2
 bls.s 2f
 move.l %a3,-8(%a1)
 move.l %a2,-4(%a1)
2:
 bra .Lsorted15
7:
 | Si les demi-plans imposent un ordre strict, reporter le second
 | test à la traversée effective de la première arête.
 movea.l 4(%a2),%a4
 move.w %a4,%d0
 cmp.w #0x8200,%d0
 bhs .Lunknown14
 lsr.w #4,%d0
 lea 0x2d200,%a4
 move.w (%a4,%d0.w),%d2
 movea.l 4(%a3),%a4
 move.w %a4,%d0
 cmp.w #0x8200,%d0
 bhs .Lunknown14
 lsr.w #5,%d0
 add.w %d2,%d0
 movea.l #0x30000,%a4
 adda.w %d0,%a4
 tst.b (%a4)
 beq .Lunknown14
 bpl.s .Lsorted14
 move.l %a3,-8(%a1)
 move.l %a2,-4(%a1)
.Lsorted14:
 | Le bloc de colonnes a une première sortie certaine. Conserver
 | le pointeur direct. La seconde reste disponible à la réentrée.
.Lsorted15:
 movea.l -8(%a1),%a2
 move.l %a2,32(%a0)
 moveq #0,%d0
 move.b (%a2),%d0
 beq.s .LsortD15
 cmp.w 140(%a6),%d0
 bne.s .LsortA15
 move.l 8(%a2),%d1
 cmp.l #0x10000000,%d1
 bhs.s .LsortA15
 lsl.l #4,%d1
 swap %d1
 cmp.w #30000,%d1
 bhs.s .LsortA15
 move.w %d1,36(%a0)
 move.w #.LordF15,38(%a0)
 tst.w %d1
 beq.s 8f
 cmp.w #8192,%d1
 bhs.s 8f
 movea.l 4(%a2),%a1
 | Deux sorties ordonnées. Les quatre limites du premier portail
 | peuvent être partagées. Conserver la seconde sortie après le bloc.
 movea.l 12(%a0),%a3
 move.l 4(%a3),16(%a3)
 clr.l 20(%a3)
 move.w #.LsurfaceDuo15,38(%a0)
 move.w %d1,%d2
 bra .Lbounds15
8:
 rts
.LsortD15:
 move.w #.LordD15,38(%a0)
 rts
 .macro axes15 label
 .word \label\()76,\label\()78
 .space 22
 .word \label\()102,\label\()104
 .endm
.LsortA15:
 tst.b 176(%a6)
 beq.s 9f
 movea.l 12(%a0),%a1
 move.l %a1,32(%a0)
 move.w #.Lmany13,38(%a0)
 rts
9:
 move.w .LduoAxis15-76(%pc,%d0.w),38(%a0)
 rts
.LduoAxis15:
 axes15 .LordA15_
.Lunknown14:
 move.w #.Ldouble13,38(%a0)
 move.w #-1,4(%a1)
 rts
6:
 movea.l (%a1),%a2
 move.l %a2,32(%a0)
 moveq #0,%d0
 move.b (%a2),%d0
 bne.s 7f
 movea.l 4(%a2),%a3
 move.b 26(%a3),%d0
 move.w .LnormTable19(%pc,%d0.w),38(%a0)
 tst.b %d0
 bne.s 8f
 tst.w 140(%a6)
 beq.s 8f
 sub.w %d4,%d1
 cmp.w #5,%d1
 blo.s 8f
 bra p_grad17
8:
 rts
 normTable19
7:
 tst.b 176(%a6)
 beq.s 9f
 move.l %a1,32(%a0)
 clr.l 4(%a1)
 move.w #.Lmany13,38(%a0)
 rts
.LmonoAxis15:
 axes15 .Laxial15_
9:
 move.w .LmonoAxis15-76(%pc,%d0.w),38(%a0)
 cmp.w 140(%a6),%d0
 bne.s 1f
 move.l 8(%a2),%d2
 cmp.l #0x10000000,%d2
 bhs.s 1f
 lsl.l #4,%d2
 swap %d2
 cmp.w #30000,%d2
 bhs.s 1f
 move.w %d2,36(%a0)
 move.w #.Lfixed13,38(%a0)
 tst.w %d2
 beq.s 1f
 cmp.w #8192,%d2
 bhs.s 1f
 | Un seul bord perpendiculaire au regard. Toute la surface partage
 | ses quatre limites en Y. La liste active dispose ici de 16 octets.
 movea.l 4(%a2),%a1
 move.w #.Lsurface13,38(%a0)
.Lbounds15:
 lsr.w #2,%d2
 movea.l 12(%a0),%a3
 move.w %d2,14(%a3)
 movea.l 48(%a0),%a2
 moveq #0,%d1
 tst.b 25(%a1)
 bgt.s 2f
 move.b (%a2,%d2.w),%d1
2:
 move.w %d1,(%a3)
 movea.l 44(%a0),%a2
 moveq #84,%d1
 tst.b 24(%a1)
 bgt.s 2f
 move.b (%a2,%d2.w),%d1
2:
 move.w %d1,2(%a3)
 move.l 28(%a1),8(%a3)
 bpl.s .Lsurface12
1:
 rts
.Lsurface12:
 | U = base + floor(t*(102*col-4029)/4096). La partie fractionnaire
 | n'est jamais arrondie d'une colonne à l'autre.
 move.w 2(%a1),%d1
 sub.w 4(%a6),%d1
 cmp.w #76,%d0
 beq.s 3f
 cmp.w #104,%d0
 beq.s 4f
 move.w (%a1),%d1
 sub.w 2(%a6),%d1
 cmp.w #102,%d0
 beq.s 3f
4:
 neg.w %d1
3:
 add.w 12(%a1),%d1
 move.w %d1,12(%a3)
 move.l 8(%a3),%d0
 beq.s 1f
 movea.l %d0,%a2
 move.l %a0,-(%sp)
 moveq #0,%d1
 tst.b 25(%a1)
 bpl.s 2f
 movea.l 48(%a2),%a0
 move.b (%a0,%d2.w),%d1
2:
 move.w %d1,4(%a3)
 moveq #84,%d1
 tst.b 24(%a1)
 bpl.s 2f
 movea.l 44(%a2),%a0
 move.b (%a0,%d2.w),%d1
2:
 move.w %d1,6(%a3)
 movea.l (%sp)+,%a0
1:
 rts
 | Réduction au premier octant. La direction continue choisit uniquement
 | le rayon à tester. Le déterminant Q12 décide, égalités comprises.
.Lvertex:
 move.w -0x6100(%a0),%d2
 bne .Lrelative12
 move.w %d0,%d2
 bpl.s 1f
 neg.w %d2
1:
 move.w %d1,%d3
 bpl.s 2f
 neg.w %d3
2:
 cmp.w %d3,%d2
 blo.s .Lymajor
 tst.w %d2
 beq .Lorigin
 and.l #65535,%d3
 lsl.l #8,%d3
 divu.w %d2,%d3
 add.w %d3,%d3
 lea 0x1d800,%a1
 move.w (%a1,%d3.w),%d2
 bra.s .Lquad
.Lymajor:
 and.l #65535,%d2
 lsl.l #8,%d2
 divu.w %d3,%d2
 add.w %d2,%d2
 lea 0x1d800,%a1
 move.w #2048,%d3
 sub.w (%a1,%d2.w),%d3
 move.w %d3,%d2
.Lquad:
 tst.w %d0
 bpl.s 3f
 neg.w %d2
 add.w #4096,%d2
3:
 tst.w %d1
 bpl.s 4f
 neg.w %d2
4:
 | Le bit 14 rend distincts le zéro et une entrée absente.
 bset #14,%d2
 move.w %d2,-0x6100(%a0)
.Lrelative12:
 add.w 138(%a6),%d2
 and.w #8191,%d2
 move.w %d2,%d6
 and.w #4095,%d2
 lea 0x1c800,%a1
 moveq #0,%d3
 move.b (%a1,%d2.w),%d3
 movea.l 84(%a6),%a1
 bmi.s .Loutside
 move.w %d3,%d2
 lsl.w #2,%d3
 move.w %d1,-(%sp)
 muls.w (%a1,%d3.w),%d1
 move.w %d0,-(%sp)
 muls.w 2(%a1,%d3.w),%d0
 sub.l %d0,%d1
 btst #12,%d6
 beq.s 5f
 neg.l %d1
5:
 move.w %d2,%d3
 sub.w #80,%d3
 tst.l %d1
 beq.s 7f
 bpl.s 6f
 addq.w #1,%d2
 bra.s 7f
6:
 subq.w #1,%d3
 cmp.w #-81,%d3
 bne.s 7f
 moveq #80,%d3
7:
 tst.w %d2
 bne.s 8f
 moveq #-1,%d2
8:
 move.w (%sp)+,%d0
 move.w (%sp)+,%d1
 bra.s .Lsave11
.Loutside:
 | 128 + nombre de rayons de signe négatif, hors incertitude.
 move.w %d3,%d2
 sub.w #128,%d2
 beq.s 9f
 sub.w #209,%d3
 bra.s .Lsave11
9:
 moveq #-1,%d2
 moveq #80,%d3
.Lsave11:
 btst #12,%d6
 bne.s .Lrev11
 move.b %d2,(%a0)
 move.b %d3,1(%a0)
 rts
.Lrev11:
 move.b %d3,(%a0)
 move.b %d2,1(%a0)
 rts
.Lorigin:
 move.w #-1,(%a0)
 rts
 | Interface du parcours groupé. a6 = état, a5 secteur, a4 bord,
 | d7,d6 bornes [haut,bas[, d5 profondeur, d4 colonne.
 .global render6
render6:
 movem.l %d2-%d7/%a2-%a6,-(%sp)
 lea 0x100208,%a6
 move.l 48(%sp),%d0
 cmp.l #0xc400,%d0
 bhs.s 9f
 add.l #0x16b00,%d0
9:
 move.l %d0,64(%a6)
 move.l %d0,84(%a6)
 move.w 2(%a6),%d0
 add.w #768,%d0
 cmp.w #4576,%d0
 bhi.s 8f
 move.w 4(%a6),%d0
 add.w #4864,%d0
 cmp.w #2816,%d0
8:
 shi 176(%a6)
 move.w 6(%a6),%d0
 mulu.w #1680,%d0
 sub.l #84,%d0
 move.l %d0,56(%a6)
 move.w 6(%a6),%d1
 lea 0x20f00,%a4
 lea -512(%a4),%a3
 move.l (%a3,%d1.w),188(%a6)
 move.l (%a4,%d1.w),184(%a6)
 bmi.s .Lflip21
 move.l #0x2f0000,180(%a6)
 move.w 4(%a6),%d0
 move.w 2(%a6),%d1
 bra.s .Ljoin21
.Lflip21:
 move.l #0x2f8000,180(%a6)
 move.w 2(%a6),%d0
 move.w 4(%a6),%d1
.Ljoin21:
 ir68_uv64_origin
 move.w %d0,178(%a6)
 move.l #0x10db00,124(%a6)
 move.l #0x102000,128(%a6)
 move.w #64,120(%a6)
 btst #0,11(%a6)
 beq.s 1f
 add.w #5120,120(%a6)
1:
 | Tables de segments et de masques, puis pose repos/tir.
 lea 0xbe000,%a0
 tst.w 0x104956
 beq.s .Lpistol_pose
 lea 0xbf800,%a0
 tst.w 0x10495c
 beq.s .Lweapon_ready
.Lpistol_pose:
 tst.w 32(%a6)
 beq.s .Lweapon_ready
 lea 80(%a0),%a0
.Lweapon_ready:
 move.l %a0,132(%a6)
 move.l #0x10b100,108(%a6)
 clr.w 16(%a6)
 | Réinitialisation par secteur, sans dépendance au compteur de vues.
 lea 0x10dd08,%a0
 moveq #-1,%d0
 .set ici,0
 .rept 88
 move.w %d0,ici(%a0)
 .set ici,ici+56
 .endr
 | Même origine, orientation libre. Une direction absolue par sommet.
 | Les bornes projetées restent valides uniquement à pose identique.
 lea 0x10d400,%a0
 moveq #12,%d1
 tst.w 116(%a6)
 beq.s .Lclearboth
 move.l 2(%a6),%d0
 cmp.l 144(%a6),%d0
 bne.s .Lclearboth
 move.w 8(%a6),%d0
 cmp.w 150(%a6),%d0
 bne.s .Lclearboth
 move.w 6(%a6),%d0
 cmp.w 148(%a6),%d0
 beq .Lkeepboth
 bra .Lclearvertices
.Lclearboth:
 move.l 2(%a6),144(%a6)
 move.w 8(%a6),150(%a6)
 move.l #0x100c00,152(%a6)
 lea 0x107700,%a1
 moveq #0,%d0
 moveq #0,%d2
 moveq #0,%d3
 moveq #0,%d4
 moveq #0,%d5
 moveq #0,%d6
 moveq #0,%d7
 suba.l %a2,%a2
 lea 352(%a1),%a1
 .rept 11
 movem.l %d0/%d2-%d7/%a2,-(%a1)
 .endr
 | 0x10d900 peut recevoir les profondeurs de la paire de travail.
 | Conserver les angles dans une plage distincte à 0x107300.
 lea 0x107640,%a1
 .rept 26
 movem.l %d0/%d2-%d7/%a2,-(%a1)
 .endr
.Lclearvertices:
 move.w 6(%a6),148(%a6)
 moveq #0,%d0
 moveq #0,%d1
 moveq #0,%d2
 moveq #0,%d3
 moveq #0,%d4
 moveq #0,%d5
 moveq #0,%d6
 moveq #0,%d7
 lea 832(%a0),%a0
 .rept 26
 movem.l %d0-%d7,-(%a0)
 .endr
.Lkeepboth:
 move.w 6(%a6),%d0
 lsl.w #5,%d0
 neg.w %d0
 add.w #2048,%d0
 move.w %d0,138(%a6)
 move.w 6(%a6),%d0
 and.w #63,%d0
 bne.s 1f
 move.w 6(%a6),%d0
 lsr.w #6,%d0
 add.w %d0,%d0
 move.w .Laxis11(%pc,%d0.w),%d0
 bra.s 2f
.Laxis11:
 .word 76,78,104,102
1:
 moveq #0,%d0
2:
 move.w %d0,140(%a6)
 move.w 8(%a6),%d0
 lsl.w #5,%d0
 lea 0x21000,%a0
 adda.w %d0,%a0
 move.l 28(%a0),72(%a6)
 move.w (%a0),%d4
 clr.b 0x104948
 cmp.w #58,8(%a6)
 beq.s 7f
 cmp.w #87,8(%a6)
 bne.s 8f
 cmp.w #3540,2(%a6)
 blt.s 8f
 move.w #104,%d4
7:
 st 0x104948
8:
 add.w #41,%d4
 move.w %d4,100(%a6)
 move.l #0xe0100,%d1
 move.w %d4,%d0
 ext.l %d0
 lsl.l #8,%d0
 sub.l %d0,%d1
 | Les plans de projection sont communs aux 88 secteurs pour une altitude.
 | Les mettre à jour avant toute lecture d'une ouverture voisine.
 tst.w 116(%a6)
 beq.s 1f
 cmp.l 92(%a6),%d1
 beq.s 2f
1:
 move.l %d1,92(%a6)
 lea 0x21014,%a0
 lea 0x10dd2c,%a1
 moveq #87,%d2
3:
 move.l (%a0)+,%d0
 add.l %d1,%d0
 move.l %d0,(%a1)+
 move.l (%a0)+,%d0
 add.l %d1,%d0
 move.l %d0,(%a1)+
 lea 24(%a0),%a0
 lea 48(%a1),%a1
 dbra %d2,3b
2:
 move.l %d1,%d0
 add.l #(-48*256),%d0
 tst.b 0x104948
 beq.s 1f
 add.l #(152*256),%d0
1:
 move.l %d0,0x10f034
 lea -32(%sp),%sp
 moveq #0,%d4
 bra.s .Lpair
.Lagain16:
 move.w %d4,16(%a6)
p_pair:
.Lpair:
 move.b %d4,0x300001
 lea 0x100300,%a0
 move.w (%a0,%d4.w),112(%a6)
 bne.s .Llate
 tst.w 114(%a6)
 bne.s .Llate
 movea.l 132(%a6),%a0
 adda.w %d4,%a0
 move.w 1024(%a0),136(%a6)
 move.l #0x107100,68(%a6)
 bra.s .Lcolumn
.Llate:
 move.w #0x5454,136(%a6)
 move.l 128(%a6),68(%a6)
 movea.l 124(%a6),%a0
 move.l 68(%a6),(%a0)+
 move.w 120(%a6),(%a0)+
 movea.l 132(%a6),%a1
 move.w (%a1,%d4.w),(%a0)+
 move.l %a0,124(%a6)
p_column:
.Lcolumn:

 movea.l 64(%a6),%a0
 | Garder les composantes en registre jusqu'à l'écriture groupée.
 move.l (%a0)+,76(%a6)
 add.l #84,56(%a6)
 move.l %a0,64(%a6)
 movea.l 72(%a6),%a5
 | D7.W délimite la fenêtre supérieure. Le mot haut limite la
 | traversée d'un rayon à 28 sorties, même en cas de réentrée.
 moveq #27,%d7
 | Le masque de profondeur est un octet 0/1 par colonne.
 | Bit 31 de D6 réservé au masque, mot bas réservé au clip.
 moveq #0,%d6
 move.b 112(%a6),%d6
 ror.l #1,%d6
 move.b 136(%a6),%d6
 moveq #0,%d5
p_hop:
.Lcontinue15:
 swap %d7
.Lhop:
 cmp.w 8(%a5),%d4
 bgt.s 4f
 movea.w 38(%a5),%a1
 jmp (%a1)
4:
 movea.l %a5,%a0
 tst.w 8(%a5)
 bpl.s 2f
 bsr .Lsector14
 bsr prepare6
 movea.l %a0,%a5
2:
 bsr .Linterval
3:
 movea.w 38(%a5),%a1
 jmp (%a1)
.Lfixed13:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 ble .Lmiss7
 move.w 36(%a5),%d0
 cmp.w %d5,%d0
 blo .Lmiss7
 move.w %d0,%d5
 move.l #4096,%d3
 bra .Lfound
.Laxial15_76:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 76(%a6),%d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Lmiss7
.Laxial15_78:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 78(%a6),%d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Lmiss7
.Laxial15_102:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 78(%a6),%d3
 neg.w %d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Lmiss7
.Laxial15_104:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 76(%a6),%d3
 neg.w %d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Lmiss7
p_multi:
.Lmany13:
 movea.l 32(%a5),%a3
 move.l (%a3)+,%d0
 beq .Lmiss7
 movea.w #30000,%a4
 bra.s .Lcand
.Lpop:
 move.l (%a3)+,%d0
 beq .Lselected
p_cand:
.Lcand:
 movea.l %d0,%a0
.Ledge:
 cmp.b 2(%a0),%d4
 beq .Ltnext
 moveq #0,%d1
 move.b (%a0),%d1
 beq.s .Lgeneral
 cmp.b #102,%d1
 blo.s 8f
 neg.b %d1
 add.b #180,%d1
 move.w (%a6,%d1.w),%d1
 neg.w %d1
 bra.s 9f
8:
 move.w (%a6,%d1.w),%d1
9:
 ble .Ltnext
 move.l %d1,%d3
 move.l 8(%a0),%d0
 cmp.w #4096,%d1
 bne .Ldiv
 cmp.l #0x10000000,%d0
 bhs .Ltnext
 | Distance sur un axe Q12. Décalage et permutation pour d = 4*x.
 lsl.l #4,%d0
 swap %d0
 bra.s .Lquot
 .macro diagonale fail
 movea.l 4(%a0),%a1
 moveq #0,%d1
 move.w 4(%a1),%d1
 beq.s 6f
 muls.w 78(%a6),%d1
6:
 move.w 6(%a1),%d0
 beq.s 7f
 muls.w 76(%a6),%d0
 sub.l %d0,%d1
7:
 tst.l %d1
 ble \fail
 .endm
 .macro reduce17 fail
 move.l %d1,%d3
 move.l 8(%a0),%d0
 move.w 8(%a1),%d2
 beq.s 8f
 lsr.l %d2,%d1
 bra.s 9f
8:
 move.l %d1,%d2
 or.l %d0,%d2
 swap %d2
 lea IR68_SHIFTS24(%pc),%a2
 move.b (%a2,%d2.w),%d2
 lsr.l %d2,%d1
 lsr.l %d2,%d0
 tst.w %d1
 beq \fail
 swap %d0
 clr.w %d0
 lsr.l #2,%d0
9:
 .endm
p_general:
.Lgeneral:
 diagonale .Ltnext
 reduce17 .Ltnext
p_div:
.Ldiv:
 divu.w %d1,%d0
 bvs .Ltnext
.Lquot:
 cmp.w %d5,%d0
 blo .Ltnext
 cmp.w %a4,%d0
 bhs .Ltnext
 tst.l (%a3)
 bne.s 1f
 move.w %d0,%d5
 movea.l %a0,%a2
 bra .Lfound
1:
 movea.w %d0,%a4
 move.l %d3,48(%a6)
 move.l %a0,88(%a6)
.Ltnext:
 bra .Lpop
.Lselected:
 move.l %a4,%d5
 move.w %d5,%d0
 movea.l 88(%a6),%a2
 move.l 48(%a6),%d3
 cmp.w #30000,%d5
 beq .Lmiss7
 bra .Lfound
 | La première visite conserve le plus éloigné des deux candidats.
 | À la visite suivante, sa distance doit encore passer la limite entrante.
p_second12:
.Ldouble13:
 movea.l 32(%a5),%a3
 cmp.w 12(%a3),%d4
 bne.s .LtwoStart
 move.w 14(%a3),%d0
 cmp.w %d5,%d0
 blo .Lmiss7
 cmp.w #30000,%d0
 bhs .Lmiss7
 move.w #30000,14(%a3)
 move.w %d0,%d5
 movea.l 16(%a3),%a2
 move.l 20(%a3),%d3
 bra .Lfound
.LtwoStart:
 move.w %d4,12(%a3)
 move.w #30000,14(%a3)
 .macro one12 off,fail
 movea.l \off(%a3),%a0
 moveq #0,%d1
 move.b (%a0),%d1
 beq.s 2f
 cmp.b #102,%d1
 blo.s 8f
 neg.b %d1
 add.b #180,%d1
 move.w (%a6,%d1.w),%d1
 neg.w %d1
 bra.s 9f
8:
 move.w (%a6,%d1.w),%d1
9:
 ble \fail
 move.l %d1,%d3
 move.l 8(%a0),%d0
 cmp.w #4096,%d1
 bne.s 3f
 cmp.l #0x10000000,%d0
 bhs \fail
 lsl.l #4,%d0
 swap %d0
 bra.s 4f
2:
 diagonale \fail
 reduce17 \fail
3:
 divu.w %d1,%d0
 bvs \fail
4:
 cmp.w %d5,%d0
 blo \fail
 cmp.w #30000,%d0
 bhs \fail
 .endm
 one12 0,.LtrySecond
 movea.w %d0,%a4
 move.l %a0,16(%a3)
 move.l %d3,20(%a3)
 one12 4,.LuseFirst
 cmp.w %a4,%d0
 bhs.s .LkeepSecond
 move.w %a4,14(%a3)
 move.w %d0,%d5
 movea.l %a0,%a2
 bra .Lfound
.LkeepSecond:
 move.w %d0,14(%a3)
 move.w %a4,%d5
 move.w %d5,%d0
 movea.l 16(%a3),%a2
 move.l 20(%a3),%d2
 move.l %a0,16(%a3)
 move.l %d3,20(%a3)
 move.l %d2,%d3
 bra .Lfound
.LuseFirst:
 move.w %a4,%d5
 move.w %d5,%d0
 movea.l 16(%a3),%a2
 move.l 20(%a3),%d3
 bra .Lfound
.LtrySecond:
 movea.w #30000,%a4
 movea.l 4(%a3),%a0
 addq.l #8,%a3
 bra .Ledge
p_packet15:
.LordF15:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 ble .Llater15
 move.w 36(%a5),%d0
 cmp.w %d5,%d0
 blo .Llater15
 move.w %d0,%d5
 move.l #4096,%d3
 bra .Lfound
.LordA15_76:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 76(%a6),%d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Llater15
.LordA15_78:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 78(%a6),%d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Llater15
.LordA15_102:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 78(%a6),%d3
 neg.w %d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Llater15
.LordA15_104:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 beq.s 9f
 moveq #0,%d3
 move.w 76(%a6),%d3
 neg.w %d3
 ble.s 9f
 move.l 8(%a2),%d0
 divu.w %d3,%d0
 cmp.w %d5,%d0
 blo.s 9f
 bra .Ltake19
9:
 bra .Llater15
.Llater15:
 movea.l 12(%a5),%a3
 bra .LtrySecond
.LordD15:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq .Llater15
 diagonale .Llater15
 reduce17 .Llater15
 divu.w %d1,%d0
 bvs .Llater15
 cmp.w %d5,%d0
 blo .Llater15
 cmp.w #30000,%d0
 bhs .Llater15
 move.w %d0,%d5
 movea.l %a0,%a2
 bra .Lfound
 normBody19
.Lentry17:
 bra .Lgradient17
.Lbad19:
 bra .Lmiss7
.LjumpShared19:
 bra .Lshared12
p_singleD:
.Ldiag13:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq.s .Lbad19
 diagonale .Lbad19
.Lreduce17:
 reduce17 .Lbad19
 divu.w %d1,%d0
 bvs.s .Lbad19
 cmp.w %d5,%d0
 blo.s .Lbad19
 cmp.w #30000,%d0
 bhs.s .Lbad19
 movea.l %a0,%a2
.Ltake19:
 move.w %d0,%d5
p_found:
.Lfound:
 move.b %d4,2(%a2)
 move.l 4(%a2),%d1
 movea.l %d1,%a4
 bmi.s .LjumpShared19
 .macro near12
 | Deux profondeurs dans D5. La distance d'entrée intégrale survit
 | dans le demi-registre supérieur pendant la projection en quart d'unité.
 swap %d5
 move.w %d0,%d5
 lsr.w #2,%d5
 bne.s 1f
 move.w #1,%d5
 tst.w %d0
 bne.s 1f
 move.l #65537,%d5
1:
 .endm
 near12
 .macro localproj off
 movea.l \off(%a5),%a0
 moveq #0,%d0
 move.b (%a0,%d5.w),%d0
 .endm
 .macro proj reg,tab
 movea.l \tab,%a0
 moveq #0,%d0
 move.b (%a0,%d5.w),%d0
 .endm
 .macro proj_far reg,tab
 move.w \reg,%d1
 sub.w 100(%a6),%d1
 bsr distant6
 .endm
 .macro fill off,lo,hi
 movea.l \off(%a5),%a0
 move.w \lo,%d0
 move.w %d0,%d2
 sub.w \hi,%d2
 bsr flat6
 .endm
 cmp.w #2048,%d5
 bhs .Lfarcase
 | À l'intérieur de la fenêtre, rester dans la boucle de la colonne.
 | L'écriture du Z et le chemin général restent communs aux deux surfaces.
 .macro bande off,base,bk,ceil
 move.l \base(%a5),%d1
 ble .Lpartial\@
.Lwhole\@:
 movea.l %d1,%a1
 move.w \bk(%a5),0x2ffff0
 tst.l %d6
 bmi .Ldepth\@
 movea.l \base+4(%a5),%a3
 adda.l 56(%a6),%a3
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 add.w %d0,%d0
 adda.w %d0,%a3
 select_plane17
 .rept 42
 move.w (%a3)+,%d1
 move.b (%a1,%d1.w),(%a0)+
 .endr
 .pushsection .planes,"ax"
p_planeCold19_\@:
.Ldepth\@:
 move.l %a4,-(%sp)
 lea 0x20000,%a4
 adda.w \base/4+36(%a5),%a4
 movea.l \base+4(%a5),%a3
 bsr .Lqz11in
 movea.l (%sp)+,%a4
 bra .Lfin\@
 .Lpartial\@:
 beq.s .Lgeneral\@
 cmp.b \base/4+48(%a5),%d0
 blo.s .Lgeneral\@
 move.w %d0,%d1
 sub.w %d2,%d1
 cmp.b \base/4+49(%a5),%d1
 bls.s .Lreload19\@
 movea.w %d1,%a2
 | Queue hors plage. Ne recalculer que le suffixe de l'intervalle.
 moveq #0,%d1
 move.b \base/4+49(%a5),%d1
 cmp.w %d1,%d0
 bhs.s .Lgeneral\@
 move.w %d0,-(%sp)
 sub.w %d1,%d0
 move.w %d0,-(%sp)
 move.w %d1,%d0
 move.w %d0,%d2
 sub.w %a2,%d2

 bsr .Lsector14
 .if \ceil
 move.w 2(%a5),%d1
 sub.w 100(%a6),%d1
 .else
 move.w 100(%a6),%d1
 sub.w (%a5),%d1
 .endif
 movea.l \off(%a5),%a0
 bsr flat6
 movea.l 28(%a5),%a5
 move.w (%sp)+,%d2
 move.w (%sp)+,%d0
.Lreload19\@:
 move.l \base(%a5),%d1
 bra .Lwhole\@
.Lgeneral\@:
 bsr .Lsector14
 .if \ceil
 move.w 2(%a5),%d1
 sub.w 100(%a6),%d1
 .else
 move.w 100(%a6),%d1
 sub.w (%a5),%d1
 .endif
 movea.l \off(%a5),%a0
 bsr flat6
 movea.l 28(%a5),%a5
 bra .Lfin\@
 .popsection
.Lfin\@:
 .endm
 localproj 48
 cmp.w %d7,%d0
 ble .Lfloorp
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 move.w %d7,%d2
 move.w %d0,%d7
 move.w %d2,%d0
 sub.w %d7,%d2
p_ceil11:
 bande 8,24,10,1
 cmp.w %d6,%d7
 bge .Lnextcol
p_floorp:
.Lfloorp:
 localproj 44
 cmp.w %d6,%d0
 bge .Lfetch
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 move.w %d0,%d2
 sub.w %d6,%d2
 move.w %d0,%d6
p_floor11:
 bande 4,16,6,0
 cmp.w %d6,%d7
 bge .Lnextcol
p_fetch:
.Lfetch:
 move.l 28(%a4),%d0
 bmi .LnoWall11
 bne.s 1f
 movea.w %d6,%a2
 move.w %d7,%d2
 movea.l 18(%a4),%a1
 bsr .Lfirst19
 bra .Lnextcol
1:
 movea.l %d0,%a3
 tst.b 25(%a4)
 bpl .Llower
 proj 2(%a3),48(%a3)
 cmp.w %d7,%d0
 ble .Llower
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 movea.w %d0,%a2
 move.w %d7,%d2
 move.w %d0,%d7
 lea 0xbc000,%a1
 adda.w 16(%a4),%a1
 bsr .Lfirst19
 cmp.w %d7,%d6
 ble .Lnextcol
 | Le curseur du linteau désigne déjà la première ligne libre.
 | Pour la marche du même mur, conserver banque, cible et pas vertical.
p_samewall13:
 tst.b 24(%a4)
 bpl .Lthrough
 movea.l 44(%a3),%a1
 moveq #0,%d0
 move.b (%a1,%d5.w),%d0
 cmp.w %d6,%d0
 bge .Lthrough
.Ljoint15:
 tst.l %d3
 bmi .Llow12
 movea.l 18(%a4),%a1
 move.l (%a1),%d1
 beq .Llow12
 move.w %d0,%d2
 sub.w %d7,%d2
 bge.s 1f
 move.w %d7,%d0
 bra.s 2f
1:
 adda.w %d2,%a0
 adda.w %d2,%a2
2:
 move.w %d0,%d2
 sub.w %d6,%d2
 move.w %d0,%d6
 move.l %d3,%d0
 move.b 7(%a1),%d0
 sub.b 101(%a6),%d0
 and.w 4(%a1),%d0
 add.l %d0,%d1
 movea.l %d1,%a1
 bsr .Lrun13
 cmp.w %d7,%d6
 ble .Lnextcol
 bra .Lthrough
p_lower:
.Llower:
 tst.b 24(%a4)
 bpl.s .Lthrough
 proj (%a3),44(%a3)
 cmp.w %d6,%d0
 bge .Lthrough
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 movea.w %d6,%a2
 move.w %d0,%d2
 move.w %d0,%d6
 movea.l 18(%a4),%a1
 bsr .Lfirst19
 cmp.w %d7,%d6
 ble .Lnextcol
 bra.s .Lthrough
.Llow12:
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 movea.w %d6,%a2
 move.w %d0,%d2
 move.w %d0,%d6
 movea.l 18(%a4),%a1
 bsr .Lbottom12
 cmp.w %d7,%d6
 ble .Lnextcol
 bra.s .Lthrough
.LnoWall11:
 movea.l %d0,%a3
p_through:
.Lthrough:
 movea.l %a3,%a5
 swap %d5
 swap %d7
 dbra %d7,.Lcontinue15
 swap %d7
 bra .Lmiss
 | Un seul découpage en Y pour l'intervalle de surface, avec
 | intersection dynamique de la fenêtre entrante et du masque de l'arme.
p_surface12:
.Llead17:
 move.b %d4,2(%a2)
 movea.l 4(%a2),%a4
 move.w %d0,%d5
 swap %d5
 movea.l 12(%a5),%a3
 move.w 14(%a3),%d5
 bra p_span17
.LsurfaceDuo15:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 ble.s .LsecondSurface15
 move.w 36(%a5),%d0
 tst.w %d5
 beq.s .Llead17
 cmp.w %d5,%d0
 bhs.s .Lproject15
.LsecondSurface15:
 movea.w #30000,%a4
 movea.l 12(%a5),%a3
 movea.l 16(%a3),%a0
 lea 20(%a3),%a3
 bra .Ledge
.Lsurface13:
 movea.l 32(%a5),%a2
 cmp.b 2(%a2),%d4
 ble .Lmiss7
.Lstrip12:
 move.w 36(%a5),%d0
 tst.w %d5
 beq.s .Llead17
 cmp.w %d5,%d0
 blo .Lmiss7
.Lproject15:
 move.b %d4,2(%a2)
 movea.l 4(%a2),%a4
 move.w %d0,%d5
 swap %d5
 movea.l 12(%a5),%a3
 move.w 14(%a3),%d5
.Lsolo17:
 move.w (%a3),%d0
 cmp.w %d7,%d0
 ble .LsurfFloor
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 move.w %d7,%d2
 move.w %d0,%d7
 move.w %d2,%d0
 sub.w %d7,%d2
p_planeC12:
 bande 8,24,10,1
 cmp.w %d6,%d7
 bge .Lnextcol
 movea.l 12(%a5),%a3
.LsurfFloor:
 move.w 2(%a3),%d0
 cmp.w %d6,%d0
 bge .LsurfWall
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 move.w %d0,%d2
 sub.w %d6,%d2
 move.w %d0,%d6
p_planeF12:
 bande 4,16,6,0
 cmp.w %d6,%d7
 bge .Lnextcol
 movea.l 12(%a5),%a3
p_interp12:
.LsurfWall:
 move.l 8(%a3),%d0
 bmi .LnoWall11
 move.w %d4,%d0
 add.w %d0,%d0
 lea IR68_SLOPES,%a0
 move.w (%a0,%d0.w),%d0
 muls.w %d5,%d0
 lsl.l #4,%d0
 swap %d0
 moveq #0,%d3
 move.w %d0,%d3
 add.w 12(%a3),%d3
 rol.w #8,%d3
 tst.l 8(%a3)
 bne.s 1f
 movea.w %d6,%a2
 move.w %d7,%d2
 movea.l 18(%a4),%a1
 bsr p_wallstart
 bra .Lnextcol
1:
 move.w 4(%a3),%d0
 cmp.w %d7,%d0
 ble.s 2f
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 movea.w %d0,%a2
 move.w %d7,%d2
 move.w %d0,%d7
 lea 0xbc000,%a1
 adda.w 16(%a4),%a1
 bsr p_wallstart
 cmp.w %d7,%d6
 ble .Lnextcol
 | Le second morceau utilise le même pas de V et le même U.
 | Seuls l'ancrage et le début du matériau peuvent changer.
 move.w 6(%a3),%d0
 movea.l 8(%a3),%a3
 cmp.w %d6,%d0
 bge .Lthrough
 bra .Ljoint15
2:
 move.w 6(%a3),%d0
 movea.l 8(%a3),%a3
 cmp.w %d6,%d0
 bge .Lthrough
 bra .Llow12
p_shared12:
.Lshared12:
 cmp.w #257,24(%a4)
 bne.s 2f
 tst.w %d5
 bne.s 1f
 moveq #1,%d5
1:
 movea.l 28(%a4),%a5
 swap %d7
 dbra %d7,.Lcontinue15
 swap %d7
 bra .Lmiss
2:
 near12
 cmp.w #2048,%d5
 bhs .Lfarcase
 tst.b 25(%a4)
 bgt .Lfloorp
 localproj 48
 cmp.w %d7,%d0
 ble .Lfetch
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 move.w %d7,%d2
 move.w %d0,%d7
 move.w %d2,%d0
 sub.w %d7,%d2
p_planeShared:
 bande 8,24,10,1
 cmp.w %d6,%d7
 bge .Lnextcol
 bra .Lfetch
.Lfarcase:
 move.l %d3,48(%a6)
 bsr .Lsector14
 tst.b 25(%a4)
 bgt.s .Lfloorp_far
 proj_far 2(%a5),24(%a5)
 cmp.w %d7,%d0
 ble.s .Lfloorp_far
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 move.w %d0,%d3
 fill 8,%d7,%d3
 move.w %d3,%d7
 cmp.w %d6,%d7
 bge .Lnextcol
.Lfloorp_far:
 tst.b 24(%a4)
 bgt.s .Lfetch_far
 proj_far (%a5),20(%a5)
 cmp.w %d6,%d0
 bge.s .Lfetch_far
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 neg.w %d1
 move.w %d0,%d3
 fill 4,%d3,%d6
 move.w %d3,%d6
 cmp.w %d6,%d7
 bge .Lnextcol
.Lfetch_far:
 move.l 28(%a4),%d0
 beq .Lsolid
 movea.l %d0,%a5
 bsr .Lsector14
 movea.l %a5,%a3
 moveq #-1,%d3
 tst.b 25(%a4)
 bpl .Llower_far
 proj_far 2(%a3),24(%a3)
 cmp.w %d7,%d0
 ble .Llower_far
 cmp.w %d6,%d0
 ble.s 1f
 move.w %d6,%d0
1:
 movea.w %d0,%a2
 move.w %d7,%d2
 move.w %d0,%d7
 lea 0xbc000,%a1
 adda.w 16(%a4),%a1
 bsr .Ldraw
 cmp.w %d7,%d6
 ble .Lnextcol
 movea.l 92(%a6),%a2
 adda.w %d5,%a2
.Llower_far:
 tst.b 24(%a4)
 bpl.s .Lthrough_far
 proj_far (%a3),20(%a3)
 cmp.w %d6,%d0
 bge .Lthrough_far
 cmp.w %d7,%d0
 bge.s 1f
 move.w %d7,%d0
1:
 movea.w %d6,%a2
 move.w %d0,%d2
 move.w %d0,%d6
 movea.l 18(%a4),%a1
 bsr .Ldraw
 cmp.w %d7,%d6
 ble .Lnextcol
.Lthrough_far:
 movea.l 28(%a3),%a5
 swap %d5
 swap %d7
 dbra %d7,.Lcontinue15
 swap %d7
 bra .Lmiss
.Lsolid:
 movea.w %d6,%a2
 move.w %d7,%d2
 movea.l 18(%a4),%a1
 moveq #-1,%d3
 bsr .Ldraw
 bra.s .Lnextcol
.Lmiss7:
 move.w 16(%a6),%d4
.Lmiss:
 bsr .Lsector14
 addq.w #1,22(%a6)
 move.w 16(%a6),24(%a6)
 move.l %a5,%d0
 and.l #0xffffff,%d0
 sub.l #0x21000,%d0
 lsr.w #5,%d0
 move.w %d0,26(%a6)
 movea.l 68(%a6),%a0
 adda.w %d7,%a0
 sub.w %d7,%d6
 subq.w #1,%d6
1:
 clr.b 0x6800(%a0)
 clr.b (%a0)+
 dbra %d6,1b
p_nextcol:
.Lnextcol:
 btst #0,%d4
 bne.s .Lsecond
 move.b 137(%a6),136(%a6)
 bmi.s .Ladv17
 move.b 113(%a6),112(%a6)
 add.w #128,70(%a6)
 addq.w #1,%d4
 move.w %d4,16(%a6)
 bra .Lcolumn
.Ladv17:
 bra p_right17
.Lsecond:
 cmp.l #0x107180,68(%a6)
 bne.s .Ltag16
 lea 0x107100,%a0
.Lready16:
 move.w 120(%a6),%d7
 movea.l 132(%a6),%a1
 move.w -1(%a1,%d4.w),%d0
 beq.s 1f
 bsr arm10
1:
 bsr emit10
 bra.s .Lstep
.Ltag16:
 tst.b 68(%a6)
 beq.s .Lstep
 lea 0x107100,%a0
 cmp.w #-2,(%a0)
 beq p_wallPair16
 bra .Lrestore16
p_step:
.Lstep:
 add.w #256,130(%a6)
 add.w #128,120(%a6)
 move.w 16(%a6),%d4
 addq.w #1,%d4
 cmp.w #80,%d4
 blo .Lagain16
 lea 32(%sp),%sp
 movem.l (%sp)+,%d2-%d7/%a2-%a6
 rts
.Lsector14:
 | Du bloc de travail à la fiche immuable, seulement sur le chemin froid.
 move.w %d0,-(%sp)
 move.w %a5,%d0
 lsr.w #1,%d0
 lea 0x24380,%a5
 movea.l (%a5,%d0.w),%a5
 cmpa.l #0x21ae0,%a5
 bne.s 1f
 tst.b 0x104948
 beq.s 1f
 lea 0x28c00,%a5
1:
 move.w (%sp)+,%d0
 rts
distant6:
 move.w %d1,%d0
 bpl.s 1f
 neg.w %d0
1:
 mulu.w #60,%d0
 divu.w %d5,%d0
 tst.w %d1
 bmi.s 2f
 neg.w %d0
2:
 add.w #42,%d0
 rts
 | Appliquer les segments de l’arme à la fin de la paire, avant sa publication.
 | Au premier mur couvrant 84 lignes, conserver seulement la source.
 | Le second décide si les deux bandes sont admissibles.
.Lfull16:
 cmpa.l #0x107100,%a0
 bne.s .Lright16
 cmp.w #11,%d5
 blo .Lfallback16
 cmp.w #36,%d5
 bhi .Lfallback16
 movea.l 132(%a6),%a0
 tst.w (%a0,%d4.w)
 movea.l 68(%a6),%a0
 bne .Lfallback16
 move.b #-1,68(%a6)
 move.w #-1,(%a0)
 move.l %a1,2(%a0)
 move.l %a2,6(%a0)
 move.w %d5,10(%a0)
 rts
.Lright16:
 cmpa.l #0xff107180,%a0
 bne .Lfallback16
 cmp.w #11,%d5
 blo .Lfallback16
 cmp.w #36,%d5
 bhi .Lfallback16
 move.l %a1,14-128(%a0)
 move.w %d5,18-128(%a0)
 move.w #-2,-128(%a0)
 rts
.Lfallback16:
 moveq #0,%d0
 move.b (%a2)+,%d0
 move.b (%a1,%d0.w),(%a0)+
 bra p_wall84+6
.Lrestore16:
 movea.l 2(%a0),%a1
 movea.l 6(%a0),%a2
 move.w #6,0x2ffff0
 bsr .Lfallback16
 lea 0x107100,%a0
 bra .Lready16
p_wallPair16:
 move.w #6,0x2ffff0
 lea 0x107100,%a5
 lea 0x107900,%a0
 lea .Lspread16(%pc),%a3
 lea steps16,%a4
 lea 0x3c0002,%a2
 move.w #2,2(%a2)
 move.w 120(%a6),%d7
 move.w %d7,-2(%a2)
 movea.l 2(%a5),%a1
 move.w 10(%a5),%d0
 bsr.s .Lread16
 lea 28(%a0),%a0
 add.w #64,%d7
 move.w %d7,-2(%a2)
 movea.l 14(%a5),%a1
 move.w 18(%a5),%d0
 bsr.s .Lread16
 bra .Lsend16
.Lread16:
 sub.w #11,%d0
 add.w %d0,%d0
 move.w (%a4,%d0.w),%d1
 moveq #0,%d0
 jmp (%a4,%d1.w)
.Lspread16:
 | Réplication de deux bits en masque 16 bits, sans identifiant de tuile.
 .rept 32
 .word 0,0x5555,0xaaaa,0xffff
 .endr
 .section .kernels,"ax"
p_axes23:
 move.w %d1,%d4
 lsr.w #3,%d4
 and.w #248,%d4
 lea 0x28c20,%a3
 adda.w %d4,%a3
 cmp.w (%a3),%d1
 bne .Lmul23
 tst.w %d1
 beq .Lmul23
 cmp.b 2(%a3),%d0
 blo .Lmul23
 move.w %d0,%d4
 sub.w %d2,%d4
 cmp.b 3(%a3),%d4
 bhi .Lmul23
 movem.l %d3/%a2/%a4-%a5,-(%sp)
 movea.l %a0,%a1
 movea.l 68(%a6),%a0
 adda.w %d0,%a0
 lea 0x6800(%a0),%a2
 lea 0x20000,%a5
 adda.w 6(%a3),%a5
 adda.w %d0,%a5
 move.w #5,0x2ffff0
 add.w %d0,%d0
 add.w 4(%a3),%d0
 move.w 6(%a6),%d4
 move.w %d4,%d1
 add.w %d4,%d4
 add.w %d4,%d4
 add.w %d4,%d1
 move.w 16(%a6),%d4
 lsl.w #2,%d4
 add.w %d4,%d1
 lea 0x28700,%a4
 movea.l (%a4,%d1.w),%a3
 adda.w %d0,%a3
 move.w 178(%a6),%d4
 movea.l 180(%a6),%a4
 bra .Lsample21

 .text
 .include "sample16.inc"
 .section .kernels,"ax"
.global attrs16
attrs16:
.Lsend16:
 lea 0x107900,%a0
 move.w 120(%a6),%d7
 addq.w #1,%d7
 move.w %d7,-2(%a2)
 move.w #0x00f0,%d5
 move.w #0xf000,%d6
 .rept 14
 move.w (%a0),%d1
 move.w %d1,%d2
 and.w %d5,%d2
 beq.s 2f
 tst.b 29(%a0)
 bne.s 3f
 moveq #0,%d2
 bra.s 2f
3:
 lsl.w #4,%d2
2:
 and.w %d6,%d1
 beq.s 4f
 tst.b 28(%a0)
 beq.s 4f
 or.w %d1,%d2
4:
 move.w %d2,(%a2)
 move.w %d2,(%a0)+
 .endr
 add.w #64,%d7
 move.w %d7,-2(%a2)
 lea -28(%a0),%a0
 .rept 14
 move.w (%a0)+,(%a2)
 .endr
 move.w #1,2(%a2)
 bra .Lstep
 .text

 .section .kernels,"ax"
 | Un seul segment actif, 16 octets dans la liste de travail.
 | L'écart des rayons vaut (0,-102), (102,0), (0,102) ou (-102,0).
p_grad17:
 movea.l 4(%a2),%a3
 move.w 6(%a6),%d0
 btst #6,%d0
 bne.s 1f
 move.w 4(%a3),%d1
 bra.s 2f
1:
 move.w 6(%a3),%d1
2:
 tst.b %d0
 bmi.s 3f
 neg.w %d1
3:
 muls.w #102,%d1
 move.l %d1,4(%a1)
 move.w #-1,8(%a1)
 move.w #.Lentry17,38(%a0)
 rts
p_diag17:
.Lgradient17:
 movea.l 32(%a5),%a0
 cmp.b 2(%a0),%d4
 beq .Lmiss7
 movea.l 12(%a5),%a3
 movea.l 4(%a0),%a1
 cmp.w 8(%a3),%d4
 bne.s 3f
 move.l (%a3),%d1
 add.l 4(%a3),%d1
 bra.s 4f
3:
 move.w 4(%a1),%d1
 muls.w 78(%a6),%d1
 move.w 6(%a1),%d0
 muls.w 76(%a6),%d0
 sub.l %d0,%d1
 move.w %d4,8(%a3)
4:
 addq.w #1,8(%a3)
 move.l %d1,(%a3)
 ble .Lmiss7
 bra .Lreduce17
 .text

 .include "rows17.s"

 .section .kernels,"ax"
  .global arm10
arm10:
 lea 0xbe000,%a2
 adda.w %d0,%a2
 cmpa.l #0x107100,%a0
 bne .Larmfull
1:
 move.w (%a2)+,%d0
 bmi 4f
 lea (%a0,%d0.w),%a1
 move.w (%a2)+,%d1
 jmp 2(%pc,%d1.w)
 .rept 84
 move.b (%a2)+,(%a1)+
 .endr
 move.l %a2,%d0
 btst #0,%d0
 beq 1b
 addq.l #1,%a2
 bra 1b
4:
 rts
.Larmfull:
 moveq #0,%d2
1:
 move.w (%a2)+,%d0
 bmi 4f
 lea (%a0,%d0.w),%a1
 move.w (%a2)+,%d1
 move.w %d1,%d0
 add.w %d1,%d1
 add.w %d0,%d1
 jmp 2(%pc,%d1.w)
 .rept 84
 move.b %d2,0x6800(%a1)
 move.b (%a2)+,(%a1)+
 .endr
 move.l %a2,%d0
 btst #0,%d0
 beq 1b
 addq.l #1,%a2
 bra 1b
4:
 rts
 | Présélection des objets dans l'ordre initial, y compris les ramassages
 | hors champ. Le masque Z, l'animation et les tirs restent gérés en Rust.
 .global filter11
filter11:
 movem.l %d2-%d7/%a2-%a6,-(%sp)
 movea.l 48(%sp),%a0
 move.w 54(%sp),%d6
 move.w 58(%sp),%d7
 movea.w 62(%sp),%a4
 movea.w 66(%sp),%a5
 lea 0x2d000,%a1
 lea 0x105100,%a2
 lea 0x105200,%a3
.Lnewobj:
 moveq #0,%d0
 move.b (%a0)+,%d0
 cmp.b #255,%d0
 beq .Lendobj
 cmp.b #1,(%a2,%d0.w)
 beq.s .Lnewobj
 move.w %d0,%d1
 lsl.w #4,%d1
 lea (%a1,%d1.w),%a6
 move.w (%a6),%d1
 sub.w %a4,%d1
 move.w %d1,%d3
 add.w #1024,%d3
 cmp.w #2048,%d3
 bhi.s .Lnewobj
 move.w 2(%a6),%d2
 sub.w %a5,%d2
 move.w %d2,%d4
 add.w #1024,%d4
 cmp.w #2048,%d4
 bhi.s .Lnewobj
 moveq #0,%d5
 sub.w #1004,%d3
 cmp.w #40,%d3
 bhi.s 1f
 sub.w #1004,%d4
 cmp.w #40,%d4
 sls %d5
1:
 move.w %d1,%d3
 muls.w %d6,%d3
 move.w %d2,%d4
 muls.w %d7,%d4
 add.l %d4,%d3
 lsl.l #4,%d3
 swap %d3
 tst.b %d5
 bne.s 2f
 cmp.w #8,%d3
 blt .Lnewobj
 cmp.w #1023,%d3
 bgt .Lnewobj
2:
 muls.w %d7,%d1
 muls.w %d6,%d2
 sub.l %d2,%d1
 lsl.l #4,%d1
 swap %d1
 tst.b %d5
 bne.s 3f
 move.w %d1,%d4
 bpl.s 4f
 neg.w %d4
4:
 sub.w #60,%d4
 cmp.w %d3,%d4
 bgt .Lnewobj
3:
 ext.l %d1
 ext.l %d3
 move.l %d0,(%a3)+
 move.l %d5,(%a3)+
 move.l %d3,(%a3)+
 move.l %d1,(%a3)+
 bra .Lnewobj
.Lendobj:
 move.l #-1,(%a3)
 move.l #0x105200,%d0
 movem.l (%sp)+,%d2-%d7/%a2-%a6
 rts

 | Les intervalles sont inclusifs, l'égalité avec le seuil reste libre.
 .global walk
walk:
 movem.l %d2-%d6,-(%sp)
 move.w 26(%sp),%d5
 move.w 30(%sp),%d6
 move.w 0x100210,%d0
 lsl.w #5,%d0
 lea 0x21000,%a0
 lea 0x99000,%a1
 adda.w 18(%a0,%d0.w),%a1
 move.w (%a1)+,%d4
 bmi.s .Ltree12
1:
 move.w %d5,%d0
 sub.w (%a1),%d0
 cmp.w 2(%a1),%d0
 bhi.s 2f
 move.w %d6,%d1
 sub.w 4(%a1),%d1
 cmp.w 6(%a1),%d1
 bhi.s 2f
 move.w %d6,%d1
 sub.w 10(%a1),%d1
 muls.w 12(%a1),%d1
 move.w %d5,%d0
 sub.w 8(%a1),%d0
 muls.w 14(%a1),%d0
 sub.l %d0,%d1
 cmp.l 16(%a1),%d1
 bgt .Lblocked12
2:
 lea 20(%a1),%a1
 dbra %d4,1b
.Ltree12:
 move.w 0x20018,%d0
 lea 0x2c000,%a1
 bra.s 3f
1:
 lsl.w #4,%d0
 lea (%a1,%d0.w),%a0
 move.w %d6,%d1
 sub.w 2(%a0),%d1
 muls.w 4(%a0),%d1
 move.w %d5,%d2
 sub.w (%a0),%d2
 muls.w 6(%a0),%d2
 sub.l %d2,%d1
 ble.s 2f
 move.w 10(%a0),%d0
 bra.s 3f
2:
 move.w 8(%a0),%d0
3:
 tst.w %d0
 bpl.s 1b
 and.w #32767,%d0
 cmp.w 0x100210,%d0
 beq.s 8f
 | Le BSP peut prolonger une feuille au-delà du dernier sommet.
 | Exiger un passage autorisé entre les secteurs et une position dans
 | le rectangle de la destination, y compris au niveau des coins.
 move.w 0x100210,%d1
 lsl.w #4,%d1
 lea 0x29000,%a0
 adda.w %d1,%a0
 move.w %d0,%d1
 lsr.w #3,%d1
 btst %d0,(%a0,%d1.w)
 beq .Lblocked12
 move.w %d0,%d1
 lsl.w #3,%d1
 lea 0x29600,%a0
 adda.w %d1,%a0
 cmp.w (%a0)+,%d5
 blt .Lblocked12
 cmp.w (%a0)+,%d5
 bgt .Lblocked12
 cmp.w (%a0)+,%d6
 blt .Lblocked12
 cmp.w (%a0)+,%d6
 bgt .Lblocked12
8:
 move.w %d5,0x10020a
 move.w %d6,0x10020c
 move.w %d0,0x100210
.Lblocked12:
 movem.l (%sp)+,%d2-%d6
 rts

 | Rasterisation avec transparence et profondeur. Coordonnées Q8 en entrée.
 | Les bornes ont été découpées en Rust et les deux compteurs sont positifs.
 | Les textures des objets ont au plus 128 lignes et 128 colonnes.
 .global keyed13
keyed13:
 movem.l %d2-%d7/%a2-%a5,-(%sp)
 movea.l 44(%sp),%a2
 movea.l 48(%sp),%a3
 move.w 58(%sp),%d4
 move.w 62(%sp),%d5
 subq.w #1,%d4
 subq.w #1,%d5
 move.w 66(%sp),%d6
 move.l 68(%sp),%d7
 move.l 72(%sp),%d0
 lsl.l #8,%d0
 movea.l %d0,%a5
 movea.l 76(%sp),%a4
 move.l 80(%sp),%d3
 lsl.l #8,%d3
1:
 move.l %d7,%d0
 lsr.l #8,%d0
 muls.w 54(%sp),%d0
 lea (%a2,%d0.l),%a0
 movea.l %a3,%a1
 move.l %a5,%d1
 move.w %d5,%d2
2:
 cmp.b 0x6800(%a1),%d6
 bhi.s 3f
 move.l %d1,%d0
 swap %d0
 move.b (%a0,%d0.w),%d0
 cmp.b #255,%d0
 beq.s 3f
 move.b %d0,(%a1)
 move.b %d6,0x6800(%a1)
3:
 add.l %d3,%d1
 addq.l #1,%a1
 dbra %d2,2b
 add.l %a4,%d7
 lea 128(%a3),%a3
 dbra %d4,1b
 movem.l (%sp)+,%d2-%d7/%a2-%a5
 rts


 .text

 .include "multi18.s"

 .section .kernels,"ax"
 | Copies fermées en ROM. Les deux faces d'une porte partagent leur
 | centre. Le joueur ouvre automatiquement dans un carré de 112 unités
 | de rayon, avant tout franchissement. Aucun transfert de vue.
.Ldoor20:
 cmp.w #64,%d2
 blo.s 3f
 tst.b 0x104948
 beq.s 2f
 lsl.w #3,%d2
 lea 0x28200,%a0
 adda.w %d2,%a0
 move.l %a0,-4(%a3)
 move.b 22(%a0),-4(%a3)
 rts
3:
 lea 0x20100,%a0
 adda.w %d2,%a0
 move.w 2(%a6),%d3
 sub.w (%a0)+,%d3
 add.w #112,%d3
 cmp.w #224,%d3
 bhi.s 1f
 move.w 4(%a6),%d3
 sub.w (%a0),%d3
 add.w #112,%d3
 cmp.w #224,%d3
 bls.s 2f
1:
 lsl.w #3,%d2
 lea 0x28200,%a0
 adda.w %d2,%a0
 move.l %a0,-4(%a3)
2:
 rts
 .text
