; audio68, Z80 IM1. Le NMI place un seul message. Le timer B pilote le mixage.
; Les commandes du jeu sont acquittées après prise en charge.
org 0
    di
    jp init
    defs 038h-$,0
    jp audio_tick
    defs 066h-$,0
    push af
    in a,(0)
    cp 1
    jp z,slot
    cp 3
    jp z,reboot
    cp 2
    jr z,clear_latch
    ld (pending),a
clear_latch:
    xor a
    out (0),a
    pop af
    retn
pending equ 0f800h
playing equ 0f801h
songid equ 0f802h
position equ 0f803h
remain equ 0f804h
speed equ 0f805h
volume equ 0f806h
tracks equ 0f807h
fxlen equ 0f808h
fxprio equ 0f809h
ack equ 0f80ah
shadow equ 0f900h
; La bascule de slot doit quitter la ROM avant l'acquittement.
slot:
    di
    ld sp,0ffffh
    call mute_all
    ld hl,0fe18h
    ld (0fff0h),hl
    ld hl,0fff0h
    push hl
    ld a,1
    out (0ch),a
    retn
reboot:
    di
    ld sp,0ffffh
    ld hl,init
    push hl
    retn
init:
    di
    ld sp,0ffffh
    im 1
    xor a
    out (0),a
    out (0ch),a
    ld hl,pending
    ld (hl),a
    ld de,pending+1
    ld bc,31
    ldir
    call mute_all
    ld bc,026c6h
    call ym
    ld bc,0276ah
    call ym
    xor a
    out (8),a
    ei
idle:
    halt
    jr idle
; B = registre, C = valeur. Ne pas écraser BC, DE ou HL.
ym:
    in a,(4)
    rlca
    jr c,ym
    ld a,b
    out (4),a
    nop
    nop
    nop
    nop
    nop
    nop
    ld a,c
    out (5),a
    ret
mute_all:
    ld bc,02730h
    call ym
    ld bc,073fh
    call ym
    ld bc,0800h
    call ym
    ld bc,0900h
    call ym
    ld bc,0a00h
    jp ym
audio_tick:
    push af
    push bc
    push de
    push hl
    ld bc,0276ah
    call ym
    ld a,(pending)
    or a
    jr z,no_msg
    ld (ack),a
    xor a
    ld (pending),a
    ld a,(ack)
    and 07fh
    call apply
    ld a,(ack)
    out (0ch),a
no_msg:
    call effect_env
    pop hl
    pop de
    pop bc
    pop af
    ei
    reti
; 65 pistolet, 66 fusil, 67 impact, 68 équipement, 69 sortie, 70 défaite, 71 contact.
apply:
    sub 65
    cp 7
    ret nc
    add a,a
    ld e,a
    ld d,0
    ld hl,fx
    add hl,de
    ld b,6
    ld c,(hl)
    call ym
    inc hl
    ld a,(hl)
    ld (fxlen),a
    ld bc,0737h
    jp ym
effect_env:
    ld a,(fxlen)
    or a
    ret z
    dec a
    ld (fxlen),a
    jr z,write
    add a,4
    cp 15
    jr c,write
    ld a,14
write:
    ld b,8
    ld c,a
    jp ym
fx:
    db 6,10, 17,15, 27,11, 2,6, 4,8, 31,18, 19,7
