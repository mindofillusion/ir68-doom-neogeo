 .macro ir68_uv64_origin
 neg.w %d0
 and.w #63,%d0
 lsl.w #8,%d0
 and.w #63,%d1
 or.w %d1,%d0
 .endm
 .macro ir68_uv64_00
 move.w (%a3)+,%d1
 and.w %d3,%d1
 add.w %d4,%d1
 and.w %d3,%d1
 add.w %d1,%d1
 move.w (%a4,%d1.w),%d1
 move.b (%a1,%d1.w),(%a0)+
 .endm
 .macro ir68_uv64_01
 move.w (%a3)+,%d1
 and.w %d3,%d1
 add.w %d4,%d1
 and.w %d3,%d1
 add.w %d1,%d1
 move.w (%a4,%d1.w),%d1
 move.b (%a1,%d1.w),(%a0)+
 move.b (%a5)+,(%a2)+
 .endm
 .macro ir68_uv64_10
 move.w (%a3)+,%d1
 move.w %d1,%d0
 lsr.w #6,%d0
 and.w #0x0303,%d0
 and.w %d3,%d1
 add.w %d0,%d1
 add.w %d4,%d1
 and.w %d3,%d1
 add.w %d1,%d1
 move.w (%a4,%d1.w),%d1
 move.b (%a1,%d1.w),(%a0)+
 .endm
 .macro ir68_uv64_11
 move.w (%a3)+,%d1
 move.w %d1,%d0
 lsr.w #6,%d0
 and.w #0x0303,%d0
 and.w %d3,%d1
 add.w %d0,%d1
 add.w %d4,%d1
 and.w %d3,%d1
 add.w %d1,%d1
 move.w (%a4,%d1.w),%d1
 move.b (%a1,%d1.w),(%a0)+
 move.b (%a5)+,(%a2)+
 .endm
