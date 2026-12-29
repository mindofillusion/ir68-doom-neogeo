#!/usr/bin/env bash
# Depuis n'importe quel dossier, fournir en argument un répertoire neuf.
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
src=$(cd "$(dirname "$0")" && pwd)
dst=${1:?Indiquer un nouveau dossier de compilation}
mkdir "$dst"
cp "$src"/*.s "$src"/*.inc "$src"/effects.asm "$src"/map.ld "$src"/pack.py "$dst/"
cd "$dst"
prefix=${CROSS_COMPILE:-m68k-linux-gnu-}
"${prefix}as" -m68000 -o view.o view.s
"${prefix}as" -m68000 -o ratio.o ratio.s
"${prefix}ld" -T map.ld -Map=game.map --gc-sections view.o ratio.o -o game.elf
"${prefix}objcopy" -O binary game.elf rust.bin
"${prefix}nm" game.elf | awk '$3=="ir68_init"{print "INIT_RUST equ $"$1} $3=="ir68_frame"{print "FRAME_RUST equ $"$1} END{print "RAM_BYTES equ 0"}' > symbols.inc
"${VASM:-vasmm68k_mot}" -m68000 -quiet -Fbin -o start.bin startup.s
"${PASMO:-pasmo}" --bin effects.asm mute.bin
python3 -B pack.py

