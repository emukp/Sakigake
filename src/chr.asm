;============================================================================
; CHR ROM data (256 KiB, 32 banks x 8KB; banks 0-15 original, 16-31 Chinese font)
;============================================================================
    .segment "CHR"
    .incbin "chr.bin"
    .incbin "gen/chr_cn.bin"
