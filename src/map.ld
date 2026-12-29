ENTRY(ir68_init)
EXTERN(ir68_frame)
SECTIONS {
 . = 0x1000;
 .text : { *(.text*) *(.rodata*) KEEP(*(.planes)) }
 ASSERT(. < 0x6000, "Code trop grand")
 . = 0x6000;
 .kernels : { KEEP(*(.kernels)) KEEP(*(.slope17)) }
 ASSERT(. <= 0xc400, "Noyaux trop grands")
 .data : { *(.data*) *(.bss*) *(COMMON) }
 ASSERT(SIZEOF(.data)==0,"Donnees modifiables inattendues")
 /DISCARD/ : { *(.comment*) *(.note*) *(.eh_frame*) }
}
