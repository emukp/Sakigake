
;============================================================================
; Saki!! Otoko Juku (J).nes - Main assembly file
;
; 128 KiB PRG (8 x 16 KiB banks), 128 KiB CHR
; Mapper 16 (Bandai FCG/FCG-3)
;
; Bank map:
;   PRG0-PRG6  Switchable banks mapped to $8000-$BFFF
;   PRG7       Fixed bank mapped to $C000-$FFFF
;============================================================================

.feature string_escapes

.INCLUDE "DEFS.asm"
.INCLUDE "ZEROPAGE.asm"
.INCLUDE "RAM.asm"
.INCLUDE "PPU.asm"
.INCLUDE "APU_IO.asm"

.INCLUDE "header.asm"

.INCLUDE "PRG0.asm"
.INCLUDE "PRG1.asm"
.INCLUDE "PRG2.asm"
.INCLUDE "PRG3.asm"
.INCLUDE "PRG4.asm"
.INCLUDE "PRG5.asm"
.INCLUDE "PRG6.asm"
.INCLUDE "PRG7.asm"

.INCLUDE "chr.asm"
