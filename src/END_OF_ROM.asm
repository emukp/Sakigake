
;============================================================================
; Saki!! Otoko Juku (J).nes
;
; END_OF_ROM ($fffa - $ffff)
; Interrupt vectors
;============================================================================

    .segment "END_OF_ROM"
    .reloc

NMI_VECTOR:
    .word VBlankHandler

RESET_VECTOR:
    .word Reset

IRQ_VECTOR:
    .word IrqHandler

