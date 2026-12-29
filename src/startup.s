    include "symbols.inc"
    include "header.inc"
softdip:
    dc.b 'IR68 AUDIO LAB  '
    dcb.b 48,0
player_start:
    move.b #1,$10fdb6.l
simple_return:
    rts
sys_return:
    jmp $c00444.l
vblank:
    btst #7,$10fd80.l
    bne.s .ours
    jmp $c00438.l
.ours:
    move.w #4,$3c000c
    move.b d0,$300001
    addq.w #1,$100200
    tst.w $10027a
    beq.w .done
    bsr.w palette_change
    bsr.w hud22
    movem.l d0-d1/a1,-(sp)
    lea $3c0002,a1
    move.w #1,2(a1)
    move.w #$8201,-2(a1)
    move.w #$fc0e,d0
    moveq #0,d1
    cmpi.w #1,$10027a
    beq.s .ready
    exg d0,d1
.ready:
    move.w d0,(a1)
    move.w #$8251,-2(a1)
    move.w d1,(a1)
    clr.w $10027a
    movem.l (sp)+,d0-d1/a1
.done:
    rte
irq2:
    move.w #2,$3c000c
    rte
irq3:
    move.w #1,$3c000c
    rte
    dcb.b $400-*,0
program_entry:
    move.b d0,$300001
    cmpi.b #2,$10fdae
    blo.w sys_return
    move.w #$2700,sr
    lea $10f300,sp
    move.b d0,$3a0013
    move.b d0,$3a001b
    move.b d0,$3a001f
    move.b d0,$3a0001
    move.w #7,$3c000c
    move.b #3,$320000
    move.w #0,$3c0006
    lea $100200,a0
    move.w #895,d0
.zero:
    clr.l (a0)+
    dbra d0,.zero
    ifne RAM_BYTES
    lea DATA_ROM.l,a0
    lea $101000,a1
    move.w #(RAM_BYTES/2)-1,d0
.data:
    move.w (a0)+,(a1)+
    dbra d0,.data
    endc
    move.w #1,$3c0004
    move.w #$8200,$3c0000
    move.w #511,d0
.hide:
    move.w #0,$3c0002
    dbra d0,.hide
    move.w #$7000,$3c0000
    move.w #1279,d0
.fix:
    move.w #0,$3c0002
    dbra d0,.fix
    move.b d0,$300001
    jsr INIT_RUST.l
    move.w #7,$3c000c
    move.w #$2000,sr
.loop:
    stop #$2000
.poll:
    move.w $100212,d2
    jsr FRAME_RUST.l
    cmp.w $100212,d2
    bne.s .poll
    bra.s .loop

palette_change:
    include "palette.inc"
    rts
hud22:
    movem.l d0-d5/a0-a3,-(sp)
    move.b $104996,d0
    beq.s .quiet
    move.b d0,$320000
.quiet:
    lea $3c0000,a2
    lea 2(a2),a1
    move.w #32,4(a2)
    lea $104a00,a3
    lea .stats(pc),a0
    moveq #35,d2
.copy:
    move.b (a0)+,(a3)+
    dbra d2,.copy
    lea $104980,a0
    lea $104a04,a3
    move.w (a0)+,d0
    bsr.w .number
    lea $104a0c,a3
    move.w (a0)+,d0
    bsr.w .number
    lea $104a14,a3
    move.w 4(a0),d0
    tst.w 8(a0)
    bne.s .shell
    move.w 14(a0),d0
.shell:
    move.w d0,d5
    bsr.w .number
    move.w 2(a0),d0
    add.b #48,d0
    move.b d0,$104a20
    moveq #0,d4
    tst.w 12(a0)
    beq.s .health
    move.w #$1000,d4
.health:
    move.w #$7043,(a2)
    lea $104a00,a3
    bsr.w .line
    lea .pistol(pc),a3
    tst.w 6(a0)
    beq.s .weapon
    lea .found(pc),a3
    tst.w 8(a0)
    beq.s .weapon
    lea .shotgun(pc),a3
.weapon:
    tst.w d5
    bne.s .result
    lea .empty(pc),a3
.result:
    moveq #0,d4
    tst.w (a0)
    beq.s .draw
    lea .dead(pc),a3
    move.w #$1000,d4
    cmp.w #1,(a0)
    bne.s .draw
    lea .won(pc),a3
    move.w #$2000,d4
.draw:
    move.w #$705b,(a2)
    bsr.s .line
    move.w #1,4(a2)
    movem.l (sp)+,d0-d5/a0-a3
    rts
.line:
    moveq #35,d2
    moveq #0,d0
.more:
    move.b (a3)+,d0
    or.w d4,d0
    move.w d0,(a1)
    dbra d2,.more
    rts
.number:
    and.l #65535,d0
    divu.w #10,d0
    swap d0
    add.b #48,d0
    move.b d0,2(a3)
    clr.w d0
    swap d0
    divu.w #10,d0
    add.b #48,d0
    move.b d0,(a3)
    swap d0
    add.b #48,d0
    move.b d0,1(a3)
    rts
.stats:
    dc.b 'VIE 000 ARM 000 MUN 000  CIBLES 0/6 '
.pistol:
    dc.b 'PISTOLET  A TIR  C+DIR PAS  B RESET '
.found:
    dc.b 'PISTOLET  A TIR  D FUSIL    B RESET '
.shotgun:
    dc.b 'FUSIL     A TIR  D PISTOLET B RESET '
.empty:
    dc.b 'A CORPS A CORPS  D ARME     B RESET '
.dead:
    dc.b '    HORS COMBAT   /   B REJOUER     '
.won:
    dc.b '    NIVEAU FINI   /   B REJOUER     '

