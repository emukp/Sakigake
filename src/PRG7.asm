
;============================================================================
; Saki!! Otoko Juku (J).nes
;
; PRG7 ($c000 - $ffff) - the fixed bank
;============================================================================

    .segment "PRG7"
    .reloc

        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $F8, $F8, $F8, $F8, $F8, $F8, $F8, $F8
        .byte $F8, $F8, $F8, $F8, $FA, $FA, $FA, $FA
        .byte $FC, $FC, $FC, $FC, $FE
DAT_PRG7__c055:
        .byte $FE, $FE, $FE, $00, $00
DAT_PRG7__c05a:
        .byte $02, $02, $04, $04, $04, $04, $06, $06
        .byte $06, $06, $08, $08, $08, $08, $08, $08
        .byte $08, $08, $08, $08, $08, $08, $01, $02
        .byte $04, $08, $01, $02, $04, $08
DAT_PRG7__c078:
        .byte $12, $0A, $10, $0C, $12, $0A, $10, $0C
        .word UpdateCameraTarget
        .word GetTileCollision
        .word SubFromScrollPtrX
        .word AddToScrollPtrX
        .word JmpTbl_Unk_F229
        .byte $00, $03, $00, $02
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .word JmpTbl_IrqSplitHandler
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $02, $02, $03, $03, $04, $04, $05, $05
        .byte $06, $06, $07, $07, $08, $00, $00, $00
        .byte $00, $00, $00, $00, $08, $08, $08, $08
        .byte $00, $FE, $01, $FE, $02, $FE, $02, $FF
        .byte $02, $00, $02, $01, $02, $02, $01, $02
        .byte $00, $02, $FF, $02, $FE, $02, $FE, $01
        .byte $FE, $00, $FE, $FF, $FE, $FE, $FF, $FE
        .byte $00, $00
DAT_PRG7__c0e2:
        .byte $31, $11, $37, $11
DAT_PRG7__c0e6:
        .byte $26, $37, $25, $26, $31, $37, $07, $0C
        .byte $06, $26, $05, $0C, $11, $11, $11, $11
DAT_PRG7__c0f6:
        .byte $1C
        .byte $11, $26, $11, $16, $11, $00, $10, $4B
        .byte $88
DAT_PRG7__c100:
        .byte $00
DAT_PRG7__c101:
        .byte $00
DAT_PRG7__c102:
        .byte $00
DAT_PRG7__c103:
        .byte $00
DAT_PRG7__c104:
        .byte $00, $00
DAT_PRG7__c106:
        .byte $00
DAT_PRG7__c107:
        .byte $00, $68, $03, $35, $25, $0F, $00, $00
        .byte $01, $6C, $03, $17, $07, $0F, $03, $00
        .byte $00, $6C, $03, $36, $16, $0F, $00, $05
        .byte $01, $68, $03, $26, $16, $0F, $04, $01
        .byte $01, $66, $03, $00, $10, $0F, $18, $10
        .byte $01, $80, $80, $0F, $0F, $0F, $00, $00
        .byte $00, $66, $02, $20, $10, $0F, $1E, $00
        .byte $01, $80, $03, $20, $17, $0F, $04, $00
        .byte $00, $80, $03, $20, $10, $0F, $08, $00
        .byte $00, $64, $03, $20, $0F, $0F, $00, $00
        .byte $00, $64, $03, $29, $19, $0F, $00, $00
        .byte $01, $64, $02, $20, $27, $0F
DAT_PRG7__c165:
        .byte $10, $00, $00, $64, $02, $19, $09, $0F
        .byte $00, $00, $00, $6C, $02, $27, $17, $0F
DAT_PRG7__c175:
        .byte $08, $02, $01, $6E, $03, $36, $11, $0F
        .byte $00, $00, $00, $6A, $03, $27, $17, $0F
        .byte $0C, $01, $01, $6A, $03, $20, $10, $0F
        .byte $06, $01, $01, $6A, $03, $37, $27, $16
DAT_PRG7__c195:
        .byte $08, $00, $01, $68, $02, $20, $10, $00
        .byte $00, $00, $00, $68, $03, $20, $10, $0F
        .byte $00, $00, $00, $80, $80, $35, $25, $0F
        .byte $08, $00, $00, $64, $03, $20, $17, $0F
        .byte $00, $00, $00, $6A, $02, $20, $16, $0F
DAT_PRG7__c1bd:
        .byte $10, $04, $01, $6C, $02, $36, $11, $0F
        .byte $00, $00, $00, $6C, $02, $36, $11, $0F
        .byte $00, $00, $00, $6A, $02, $36, $11, $0F
        .byte $00, $00, $00, $6A, $02, $36, $11, $0F
        .byte $00, $00, $00, $6C, $02, $36, $11, $0F
        .byte $00, $00, $00, $68, $02, $36, $11, $0F
        .byte $00, $00, $00, $6A, $02, $36, $11, $0F
        .byte $00, $00, $00, $66, $03, $35, $16, $0F
        .byte $00, $00, $00
SUB_PRG7__c200:
        jmp FUN_PRG7__ecc6
SUB_PRG7__c203:
        jmp TextRowWriter


;============================================================================
; thunk_FUN_PRG7__e6e8
;============================================================================
; thunk_FUN_PRG7__e6e8 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

thunk_FUN_PRG7__e6e8:
        jmp FUN_PRG7__e6e8


;============================================================================
; Thunk_DispatchTableCall
;============================================================================
; Thunk_DispatchTableCall (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

Thunk_DispatchTableCall:
        jmp DispatchTableCall
SUB_PRG7__c20c:
        jmp FUN_PRG7__d3c9
SUB_PRG7__c20f:
        jmp FUN_PRG7__e62a
SUB_PRG7__c212:
        jmp SetChrBanks
SUB_PRG7__c215:
        jmp ApplySplitChrBanks
SUB_PRG7__c218:
        jmp FUN_PRG7__dce4
Thunk_InitPaaletteFade:
        jmp InitPaletteFade


;============================================================================
; ApiFadeToState
;============================================================================
; ApiFadeToState (size 3)
;
; API: JSR $C21E = FadeToState(A=$8N)：JMP $D553 → $235=A、$236=$10，NMI 16then $57=A 。 API
;
;============================================================================

ApiFadeToState:
        jmp LAB_PRG7__d553
SUB_PRG7__c221:
        jmp FUN_PRG7__d3da
SUB_PRG7__c224:
        jmp FUN_PRG7__e72d
        jmp RestorePrgBank
Thunk_CallBankedRountine:
        jmp CallBankedRoutine
SUB_PRG7__c22d:
        jmp LAB_PRG7__ecce


;============================================================================
; Prg7JumpDispatchTable
;============================================================================
; Prg7JumpDispatchTable (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

Prg7JumpDispatchTable:
        jmp JmpTbl_IrqSplitHandler
SUB_PRG7__c233:
        jmp JmpTbl_ScrollHelper
SUB_PRG7__c236:
        jmp JmpTbl_AddToScrollPtrY
        jmp JmpTbl_Unk_F229
        jmp AddToScrollPtrX
        jmp SubFromScrollPtrX
Thunk_DispatchByBitMask:
        jmp DispatchByBitMask
SUB_PRG7__c245:
        jmp JmpTbl_Unk_DD62
SUB_PRG7__c248:
        jmp JmpTbl_Unk_DBD1
SUB_PRG7__c24b:
        jmp JmpTbl_Unk_DAFE
SUB_PRG7__c24e:
        jmp JmpTbl_Unk_DBB6
SUB_PRG7__c251:
        jmp JmpTbl_Unk_DC0D
SUB_PRG7__c254:
        jmp JmpTbl_Unk_DD44
LAB_PRG7__c257:
        jmp JmpTbl_Unk_D45D


;============================================================================
; JmpTbl_Unk_DACE
;============================================================================
; JmpTbl_Unk_DACE (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DACE:
        jmp JmpTbl_Unk_DACE_PRG72
SUB_PRG7__c25d:
        jmp JmpTbl_InitScreenFull
SUB_PRG7__c260:
        jmp JmpTbl_Unk_DBC8
SUB_PRG7__c263:
        jmp JmpTbl_Unk_DB24
SUB_PRG7__c266:
        jmp JmpTbl_Unk_DB54
SUB_PRG7__c269:
        jmp JmpTbl_ApplyPalettePreset
SUB_PRG7__c26c:
        jmp JmpTbl_Unk_DCB7
SUB_PRG7__c26f:
        jmp JmpTbl_Unk_DD0D
SUB_PRG7__c272:
        jmp JmpTbl_Unk_DDBD
        jmp JmpTbl_Unk_DB82
LAB_PRG7__c278:
        jmp JmpTbl_Unk_D5BE
SUB_PRG7__c27b:
        jmp JmpTbl_Unk_C95A
        jmp JmpTbl_Unk_DD6E
SUB_PRG7__c281:
        jmp JmpTbl_Unk_DB5B
LAB_PRG7__c284:
        jmp JmpTbl_Unk_DC16
SUB_PRG7__c287:
        jmp JmpTbl_LoadRoundUiColors
SUB_PRG7__c28a:
        jmp JmpTbl_PlayMusicByNum
SUB_PRG7__c28d:
        jmp JmpTbl_ApiStartMusic
SUB_PRG7__c290:
        jmp FUN_PRG7__ebf7
        jmp LoadSceneScrollSetup
        jmp ResetFrameScratch
SUB_PRG7__c299:
        jmp SelectIrqHandler
Thunk_ClearSoundQueue:
        jmp ClearSoundQueue
SUB_PRG7__c29f:
        jmp FUN_PRG7__f8b0
        .byte $19, $02, $24, $02, $22, $02, $27, $02
        .byte $2B, $02, $17, $02, $22, $02, $27, $02
        .byte $2B, $02, $32, $02, $A0, $12, $DF, $05
        .byte $39, $3E, $A0, $1F, $A2, $00, $29, $02
        .byte $30, $02, $37, $02, $29, $02, $36, $02
        .byte $29, $02, $34, $02, $29, $02, $37, $04
        .byte $A3, $00, $36, $02, $34, $02, $32, $02
        .byte $30, $02, $29, $02, $27, $02, $A0, $12
        .byte $DF, $02, $24, $1A, $3B, $01, $44, $05
        .byte $A0, $1B, $A3, $20, $29, $04, $1F, $02
        .byte $27, $02, $29, $04, $1F, $02, $27, $02
        .byte $29, $01, $1F, $01, $29, $01
DAT_PRG7__c300:
        .byte $FA, $F4, $EE, $E8, $E2, $DC, $D6, $D0
        .byte $CA, $C4, $BE, $B8, $B2, $AC, $A6, $A0
        .byte $9C, $98, $94, $90, $8E, $8C, $8A, $88
        .byte $88, $8A, $8C, $8E, $90, $94, $98, $9C
        .byte $A0, $A6, $AC, $B2, $B8, $BE, $C4, $CA
        .byte $D0, $D6, $DC, $E2, $E8, $EE, $F4, $FA
DAT_PRG7__c330:
        .byte $01, $01, $01, $01, $02, $03, $04, $05
        .byte $06, $07, $A4, $FE, $A1, $93, $69, $10
DAT_PRG7__c340:
        .byte $21
DAT_PRG7__c341:
        .byte $11
DAT_PRG7__c342:
        .byte $2C, $37, $0C, $2C, $25, $1C, $2C, $21
        .byte $1C, $2C, $17, $07, $2C, $17, $07, $2C
        .byte $17, $07, $2C, $17, $07, $2C, $21, $11
        .byte $2C, $17, $07, $2C, $29, $19, $2C, $29
        .byte $19, $17, $21, $11, $2C, $36, $20, $2C
        .byte $36, $20, $2C, $36, $20, $2C, $36, $20
        .byte $2C, $36, $20, $2C, $36, $20, $2C, $36
        .byte $20, $2C, $35, $16, $16, $21, $11, $21
        .byte $10, $00, $0F, $20, $31, $20, $02, $19
        .byte $10, $34, $02, $22, $02, $26, $FF, $08
        .byte $08, $0A, $15, $FF, $FF, $FF, $08, $FF
        .byte $0A, $FF, $0C, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $15, $FF, $19, $FF, $19
        .byte $08, $FF, $FF, $FF, $1E, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $10, $01
        .byte $01, $02, $20, $02, $02, $04, $30, $03
        .byte $03, $06, $A0, $06, $05, $0A, $02, $24
        .byte $01, $1F, $01, $24, $01, $1F, $01, $22
        .byte $02, $1B, $06, $1F, $04, $19, $04, $1B
        .byte $04, $22, $06, $24, $08, $1F, $02, $A4
        .byte $FE, $A1, $93, $69, $10, $FF, $06, $7F
        .byte $00, $00, $FE, $FE, $FE, $FE, $09, $02
        .byte $14, $02, $12, $02, $17, $02
DAT_PRG7__c400:
        .byte $1A, $01, $1A, $02
DAT_PRG7__c404:
        .byte $10, $11, $10, $12
DAT_PRG7__c408:
        .byte $FF, $08, $08, $0A, $15, $FF, $FF, $FF
        .byte $08, $FF, $0A, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $15, $FF, $19
        .byte $FF, $19, $08, $FF, $1E, $FF, $1E, $FF
        .byte $10, $20
DAT_PRG7__c42a:
        .byte $40
DAT_PRG7__c42b:
        .byte $80
DAT_PRG7__c42c:
        .byte $04, $0A, $06, $08, $08, $08, $08, $04
DAT_PRG7__c434:
        .byte $06, $05, $06, $05, $04, $04, $04, $04
DAT_PRG7__c43c:
        .byte $03, $03, $03, $03
DAT_PRG7__c440:
        .byte $08, $06, $0A, $04


;============================================================================
; FUN_PRG7__c444
;============================================================================
; FUN_PRG7__c444 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c444:
        lda z:GameModeFlags
        bpl LAB_PRG7__c44b
        jmp FUN_PRG7__cbe2
LAB_PRG7__c44b:
        jsr FUN_PRG7__c54b
        lda z:DAT_00b6
        and #$60


;============================================================================
; FUN_PRG7__c452
;============================================================================
; FUN_PRG7__c452 (size 49)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c452:
        bne LAB_PRG7__c457
        jsr FUN_PRG7__cb93
LAB_PRG7__c457:
        sty z:DAT_00a9
        tya
        bne LAB_PRG7__c46b
        bit z:GameModeFlags
        bpl LAB_PRG7__c46b
        ldx z:ActiveCharIdx
        lda #$00
        sta $87,X
        lda #$88
        jmp LAB_PRG7__d553
LAB_PRG7__c46b:
        lda #$00
        ldx #$03
LAB_PRG7__c46f:
        ldy z:DAT_007c,X
        beq LAB_PRG7__c476
        ora $C428,X
LAB_PRG7__c476:
        dex
        bpl LAB_PRG7__c46f
        sta z:ScrollDirFlags
        beq LAB_PRG7__c480
        jsr ScrollStepTick
LAB_PRG7__c480:
        jmp FUN_PRG7__d593
        rts


;============================================================================
; FUN_PRG7__c484
;============================================================================
; FUN_PRG7__c484 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c484:
        sty z:GameStateTablePtr
        lda z:DAT_00ae
        sec
        sbc #$18
        lda z:DAT_00b0
        sbc #$00
        bcs LAB_PRG7__c494
        jmp LAB_PRG7__d62e
LAB_PRG7__c494:
        lda z:GameStateTablePtr
        jsr FUN_PRG7__c502
        jsr CalcTargetDiffX
        cmp #$70
        bcs LAB_PRG7__c4c1
        sty z:DAT_007e
        rts


;============================================================================
; FUN_PRG7__c4a3
;============================================================================
; FUN_PRG7__c4a3 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c4a3:
        sty z:GameStateTablePtr
        lda z:DAT_00ae
        sec
        sbc #$E8
        lda z:DAT_00b0
        sbc z:ScrollXLimit
        bcc LAB_PRG7__c4b3
        jmp LAB_PRG7__d61d
LAB_PRG7__c4b3:
        lda z:GameStateTablePtr
        jsr FUN_PRG7__c502
        jsr CalcTargetDiffX
        cmp #$90
        bcc LAB_PRG7__c4c1
        sty z:DAT_007f
LAB_PRG7__c4c1:
        rts


;============================================================================
; FUN_PRG7__c4c2
;============================================================================
; FUN_PRG7__c4c2 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c4c2:
        sty z:GameStateTablePtr
        lda z:DAT_00b4
        bpl LAB_PRG7__c4cd
        jsr FUN_PRG7__d5e6
        bcs LAB_PRG7__c4c1
LAB_PRG7__c4cd:
        lda z:GameStateTablePtr
        jsr FUN_PRG7__c51c
        jsr CalcTargetDiffY
        cmp #$70
        bcs LAB_PRG7__c4c1
        sty z:DAT_007c
        rts


;============================================================================
; FUN_PRG7__c4dc
;============================================================================
; FUN_PRG7__c4dc (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c4dc:
        sty z:GameStateTablePtr
        lda z:DAT_00b4
        cmp z:DAT_0070
        bne LAB_PRG7__c4ef
        lda z:DAT_00b2
        cmp #$50
        bcc LAB_PRG7__c4ef
        jsr FUN_PRG7__d5fe
        bcs LAB_PRG7__c4c1
LAB_PRG7__c4ef:
        lda z:GameStateTablePtr
        jsr FUN_PRG7__c51c
        jsr CalcTargetDiffY
        cmp #$A0
        bcc LAB_PRG7__c4c1
        lda z:DAT_00b4
        bmi LAB_PRG7__c501
        sty z:DAT_007d
LAB_PRG7__c501:
        rts


;============================================================================
; FUN_PRG7__c502
;============================================================================
; FUN_PRG7__c502 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c502:
        bpl LAB_PRG7__c510
        clc
        adc z:DAT_00ae
        sta z:DAT_00ae
        lda z:DAT_00b0
        adc #$FF
        sta z:DAT_00b0
        rts
LAB_PRG7__c510:
        clc
        adc z:DAT_00ae
        sta z:DAT_00ae
        lda z:DAT_00b0
        adc #$00
        sta z:DAT_00b0
        rts


;============================================================================
; FUN_PRG7__c51c
;============================================================================
; FUN_PRG7__c51c (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c51c:
        bpl LAB_PRG7__c52a
        clc
        adc z:DAT_00b2
        bcs LAB_PRG7__c527
        dec z:DAT_00b4
        adc #$F0
LAB_PRG7__c527:
        sta z:DAT_00b2
        rts
LAB_PRG7__c52a:
        clc
        adc z:DAT_00b2
        bcs LAB_PRG7__c533
        cmp #$F0
        bcc LAB_PRG7__c538
LAB_PRG7__c533:
        inc z:DAT_00b4
        clc
        adc #$10
LAB_PRG7__c538:
        sta z:DAT_00b2
        rts


;============================================================================
; CalcTargetDiffX
;============================================================================
; CalcTargetDiffX (size 6)
;
; return $AE - $2F（target X-current X），D8A6 store to $AA
;
;============================================================================

CalcTargetDiffX:
        lda z:DAT_00ae
        sec
        sbc z:DAT_002f
        rts


;============================================================================
; CalcTargetDiffY
;============================================================================
; CalcTargetDiffY (size 10)
;
; return $B2 - $33（target Y-current Y， $10 ），D8A6 store to $AB
;
;============================================================================

CalcTargetDiffY:
        lda z:DAT_00b2
        sec
        sbc z:DAT_0033
        bcs LAB_PRG7__c54a
        adc #$F0
LAB_PRG7__c54a:
        rts


;============================================================================
; FUN_PRG7__c54b
;============================================================================
; FUN_PRG7__c54b (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c54b:
        lda z:DAT_00b7
        bmi LAB_PRG7__c568
        lda z:DAT_00b6
        lsr
        bne LAB_PRG7__c557
        jmp FUN_PRG7__c7d7
LAB_PRG7__c557:
        jsr DispatchByBitMask
        .word LAB_PRG7__c9d3
        .word FUN_PRG7__c7d7
        .word FUN_PRG7__c7d7
        .word FUN_PRG7__c7bd
        .word LAB_PRG7__caff
        .word LAB_PRG7__cb24
        .word FUN_PRG7__c7d7
LAB_PRG7__c568:
        jsr DispatchByBitMask
        .word FUN_PRG7__c642
        .word LAB_PRG7__c57b
        .word FUN_PRG7__c71a
        .word FUN_PRG7__c740
        .word LAB_PRG7__c813
        .word FUN_PRG7__c5ce
        .word FUN_PRG7__c6e6
        .word FUN_PRG7__c7d7
LAB_PRG7__c57b:
        lda z:DAT_00b6
        and #$02
        beq FUN_PRG7__c584
        jmp LAB_PRG7__c9d3


;============================================================================
; FUN_PRG7__c584
;============================================================================
; FUN_PRG7__c584 (size 74)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c584:
        lda a:DAT_0394
        cmp #$02
        bcs LAB_PRG7__c58e
        ldy #$1A
        rts
LAB_PRG7__c58e:
        lda z:DAT_00bc
        bne LAB_PRG7__c59b
        lda a:DAT_0394
        bmi LAB_PRG7__c5a3
        beq LAB_PRG7__c5bf
        bpl LAB_PRG7__c5c2
LAB_PRG7__c59b:
        dec z:DAT_00bc
        bne LAB_PRG7__c5af
        lda z:DAT_00a7
        bne LAB_PRG7__c5c2
LAB_PRG7__c5a3:
        lda a:DAT_034c
        bne LAB_PRG7__c5ac
        lda #$00
        sta z:DAT_00b7
LAB_PRG7__c5ac:
        ldy #$0F
        rts
LAB_PRG7__c5af:
        lda z:DAT_003d
        and #$03
        lsr
        bcc LAB_PRG7__c5bf
        lsr
        bcc LAB_PRG7__c5bd
        inc z:DAT_00ae
        bne LAB_PRG7__c5bf
LAB_PRG7__c5bd:
        dec z:DAT_00ae
LAB_PRG7__c5bf:
        ldy #$0E
        rts
LAB_PRG7__c5c2:
        lda a:DAT_034c
        bne LAB_PRG7__c5cb
        lda #$00
        sta z:DAT_00b7
LAB_PRG7__c5cb:
        ldy #$05
        rts


;============================================================================
; FUN_PRG7__c5ce
;============================================================================
; FUN_PRG7__c5ce (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c5ce:
        lda z:Joy1Edge
        and #$01
        beq FUN_PRG7__c5f9
        lda #$2D
        sta a:DAT_0447
        lda z:DAT_00ae
        sta a:DAT_0467
        lda z:DAT_00b0
        sta a:DAT_046f
        lda z:DAT_00b2
        sta a:DAT_0477
        lda z:DAT_00b4
        sta a:DAT_047f
        lda #$1E
        sta a:DAT_04bf
        lda #$00
        sta z:DAT_00b7
        jmp FUN_PRG7__c98d


;============================================================================
; FUN_PRG7__c5f9
;============================================================================
; FUN_PRG7__c5f9 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c5f9:
        ldy #$1C
        rts


;============================================================================
; FUN_PRG7__c5fc
;============================================================================
; FUN_PRG7__c5fc (size 70)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c5fc:
        lda a:DAT_023b
        bmi LAB_PRG7__c630
        ldx z:ScriptOffset
        lda z:SceneId
        beq LAB_PRG7__c632
        cmp #$03
        bne LAB_PRG7__c630
        cpx #$07
        bne LAB_PRG7__c630
        lda z:DAT_00ae
        sec
        sbc #$40
        lda z:DAT_00b0
        sbc #$01
        bcc LAB_PRG7__c630
        lda z:DAT_00ae
        sec
        sbc #$C0
        lda z:DAT_00b0
        sbc #$03
        bcc LAB_PRG7__c640
LAB_PRG7__c625:
        lda a:DAT_023b
        ora #$02
        sta a:DAT_023b
        jsr PlaySceneMusic
LAB_PRG7__c630:
        clc
        rts
LAB_PRG7__c632:
        cpx #$0F
        bne LAB_PRG7__c630
        lda z:DAT_00b0
        cmp #$01
        bcc LAB_PRG7__c630
        cmp #$03
        bcs LAB_PRG7__c625
LAB_PRG7__c640:
        sec
        rts


;============================================================================
; FUN_PRG7__c642
;============================================================================
; FUN_PRG7__c642 (size 45)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c642:
        lda z:DAT_0040
        bne LAB_PRG7__c65b
        jsr FUN_PRG7__c5fc
        bcs FUN_PRG7__c66f
        lda a:DAT_023b
        and #$02
        beq LAB_PRG7__c661
        lda #$81
        sta a:DAT_023b
        lda #$1E
        sta z:DAT_0040
LAB_PRG7__c65b:
        cmp #$01
        bne LAB_PRG7__c66c
        lda #$80
LAB_PRG7__c661:
        sta a:DAT_023b
        lda #$00
        sta z:DAT_00bd
        sta z:DAT_00b6
        sta z:DAT_00b7
LAB_PRG7__c66c:
        ldy #$1A
        rts


;============================================================================
; FUN_PRG7__c66f
;============================================================================
; FUN_PRG7__c66f (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c66f:
        lda z:Joy1State
        and #$01
        beq FUN_PRG7__c67e
        lda #$00
        sta z:DAT_00b7
        sta z:DAT_00bd
        jmp FUN_PRG7__c98d


;============================================================================
; FUN_PRG7__c67e
;============================================================================
; FUN_PRG7__c67e (size 57)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c67e:
        dec z:DAT_00b8
        bne LAB_PRG7__c6ad
        ldy #$FF
        lda z:DAT_00a7
        cmp #$02
        bcs LAB_PRG7__c690
        iny
        cmp #$00
        bne LAB_PRG7__c690
        iny
LAB_PRG7__c690:
        sty z:DAT_00bd
        tya
        clc
        adc a:DAT_0311
        sta a:DAT_0311
        bmi LAB_PRG7__c6aa
        cmp #$05
        bcc LAB_PRG7__c6aa
        lda #$00
        sta a:DAT_0311
        ldx #$D4
        jsr CallBankedRoutine
LAB_PRG7__c6aa:
        jsr FUN_PRG7__c6da
LAB_PRG7__c6ad:
        ldy z:DAT_00bd
        bmi FUN_PRG7__c6b7
        jsr FUN_PRG7__c4a3
        jmp LAB_PRG7__c6ba


;============================================================================
; FUN_PRG7__c6b7
;============================================================================
; FUN_PRG7__c6b7 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c6b7:
        jsr FUN_PRG7__c484
LAB_PRG7__c6ba:
        lda z:FrameCounterLo
        and #$0C
        lsr
        lsr
        tax
        ldy $C404,X
        rts


;============================================================================
; FUN_PRG7__c6c5
;============================================================================
; FUN_PRG7__c6c5 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c6c5:
        lda #$0B
        cmp z:DAT_00fd
        beq LAB_PRG7__c6ce
        jsr JmpTbl_PlayMusicByNum
LAB_PRG7__c6ce:
        lda #$00
        sta z:DAT_00bd
        sta z:DAT_00b6
        lda #$81
        sta z:DAT_00b7
        ldy #$1A


;============================================================================
; FUN_PRG7__c6da
;============================================================================
; FUN_PRG7__c6da (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c6da:
        lda #$1E
        sta z:DAT_00b8
        ldx z:ActiveCharIdx
        lda $C440,X
        sta z:DAT_00a7
        rts


;============================================================================
; FUN_PRG7__c6e6
;============================================================================
; FUN_PRG7__c6e6 (size 52)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c6e6:
        lda z:DAT_0040
        bne LAB_PRG7__c6f0
        jsr JmpTbl_Unk_D5BE
        jmp LAB_PRG7__c710
LAB_PRG7__c6f0:
        bit a:DAT_020a
        bpl LAB_PRG7__c706
        cmp #$16
        beq LAB_PRG7__c701
        cmp #$10
        bne LAB_PRG7__c706
        lda #$01
        bne LAB_PRG7__c703
LAB_PRG7__c701:
        lda #$00
LAB_PRG7__c703:
        jsr FUN_PRG7__d566
LAB_PRG7__c706:
        bit a:DAT_020a
        bvs LAB_PRG7__c710
        ldy #$FF
        jsr FUN_PRG7__c4c2
LAB_PRG7__c710:
        ldy #$06
        lda z:DAT_003d
        and #$08
        bne LAB_PRG7__c719
        iny
LAB_PRG7__c719:
        rts


;============================================================================
; FUN_PRG7__c71a
;============================================================================
; FUN_PRG7__c71a (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c71a:
        lda z:DAT_0040
        bne LAB_PRG7__c735
        lda z:DAT_00b7
        and #$7B
        sta z:DAT_00b7
        jmp LAB_PRG7__c735


;============================================================================
; FUN_PRG7__c727
;============================================================================
; FUN_PRG7__c727 (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c727:
        lda #$01
        bne LAB_PRG7__c72d


;============================================================================
; FUN_PRG7__c72b
;============================================================================
; FUN_PRG7__c72b (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c72b:
        lda #$02
LAB_PRG7__c72d:
        sta z:DAT_0040
        lda z:DAT_00b7
        ora #$84
        sta z:DAT_00b7
LAB_PRG7__c735:
        ldy #$17
        lda z:DAT_00b6
        and #$10
        bne LAB_PRG7__c73f
        ldy #$09
LAB_PRG7__c73f:
        rts


;============================================================================
; FUN_PRG7__c740
;============================================================================
; FUN_PRG7__c740 (size 76)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c740:
        lda z:Joy1State
        and #$20
        bne LAB_PRG7__c74a
        dec z:DAT_00bc
        bne LAB_PRG7__c750
LAB_PRG7__c74a:
        jsr FUN_PRG7__c79c
        jmp LAB_PRG7__c9bc
LAB_PRG7__c750:
        lda z:DAT_00a7
        bne LAB_PRG7__c773
        lda #$47
        jsr FUN_PRG7__ebf7
        jsr FUN_PRG7__c79c
        lda #$04
        sta z:DAT_00bb
        lda #$00
        sta z:DAT_00bc
        sta z:DAT_00b9
        sta z:DAT_00bd
        lda #$80
        sta z:DAT_00ba
        lda #$03
        sta z:DAT_0043
        jmp LAB_PRG7__c9d3
LAB_PRG7__c773:
        inc z:DAT_00b8
        lda z:DAT_00b8
        cmp #$0C
        bcc LAB_PRG7__c77f
        lda #$00
        sta z:DAT_00b8
LAB_PRG7__c77f:
        lsr
        tax
        cmp #$03
        bcc FUN_PRG7__c78c
        lda z:DAT_00b6
        and #$FE
        jmp LAB_PRG7__c790


;============================================================================
; FUN_PRG7__c78c
;============================================================================
; FUN_PRG7__c78c (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c78c:
        lda z:DAT_00b6
        ora #$01
LAB_PRG7__c790:
        sta z:DAT_00b6
        ldy $C796,X
        rts
DAT_PRG7__c796:
        .byte $13
        .byte $13, $14, $14, $13, $13


;============================================================================
; FUN_PRG7__c79c
;============================================================================
; FUN_PRG7__c79c (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c79c:
        lda z:DAT_00b7
        and #$77
        sta z:DAT_00b7
        rts


;============================================================================
; FUN_PRG7__c7a3
;============================================================================
; FUN_PRG7__c7a3 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c7a3:
        lda z:DAT_00b7
        ora #$88
        sta z:DAT_00b7
        ldx z:ActiveCharIdx
        lda $C43C,X
        sta z:DAT_00a7
        lda #$3C
        sta z:DAT_00bc
        lda #$00
        sta z:DAT_00b8
        ldx #$00
        jmp FUN_PRG7__c78c


;============================================================================
; FUN_PRG7__c7bd
;============================================================================
; FUN_PRG7__c7bd (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c7bd:
        lda z:DAT_0040
        beq LAB_PRG7__c7c4
        jmp LAB_PRG7__c735
LAB_PRG7__c7c4:
        lda z:DAT_00b6
        and #$60
        beq FUN_PRG7__c7d7
        jsr FUN_PRG7__cb4f
        lda z:DAT_0041
        bne LAB_PRG7__c7d4
        jsr FUN_PRG7__cb66
LAB_PRG7__c7d4:
        ldy #$18
        rts


;============================================================================
; FUN_PRG7__c7d7
;============================================================================
; FUN_PRG7__c7d7 (size 284)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c7d7:
        jsr FUN_PRG7__c5fc
        bcc LAB_PRG7__c7df
        jmp FUN_PRG7__c6c5
LAB_PRG7__c7df:
        lda z:DAT_00b6
        and #$7F
        sta z:DAT_00b6
        lda #$00
        jsr FUN_PRG7__ddc6
        sta a:DAT_0239
        beq LAB_PRG7__c841
        cmp #$03
        beq LAB_PRG7__c82b
        cmp #$05
        beq LAB_PRG7__c809
        cmp #$04
        bne LAB_PRG7__c803
        lda #$01
        jsr JmpTbl_Unk_DACE_PRG72
        jmp LAB_PRG7__c841
LAB_PRG7__c803:
        jsr FUN_PRG7__d577
        jmp FUN_PRG7__c9b2
LAB_PRG7__c809:
        lda z:ScriptOffset
        cmp #$15
        bne LAB_PRG7__c841
        lda #$90
        sta z:DAT_00b7
LAB_PRG7__c813:
        ldy #$FC
        jsr FUN_PRG7__c4c2
        lda #$FC
        clc
        adc a:DAT_0477
        bcs LAB_PRG7__c825
        dec a:DAT_047f
        adc #$F0
LAB_PRG7__c825:
        sta a:DAT_0477
        ldy #$1A
        rts
LAB_PRG7__c82b:
        lda z:DAT_00b6
        and #$10
        bne LAB_PRG7__c841
        lda #$10
        ora z:DAT_00b6
        sta z:DAT_00b6
        ldx #$D6
        jsr CallBankedRoutine
        lda #$56
        jsr FUN_PRG7__ebf7
LAB_PRG7__c841:
        lda z:Joy1Edge
        and #$01
        beq LAB_PRG7__c85e
        lda z:Joy1State
        and #$20
        bne LAB_PRG7__c850
        jmp FUN_PRG7__c98d
LAB_PRG7__c850:
        lda a:DAT_0239
        cmp #$05
        beq LAB_PRG7__c85b
        cmp #$02
        bne LAB_PRG7__c85e
LAB_PRG7__c85b:
        jmp LAB_PRG7__c9bc
LAB_PRG7__c85e:
        lda z:Joy1State
        and #$20
        bne LAB_PRG7__c896
        ldy #$1A
        lda z:DAT_00b6
        and #$10
        beq LAB_PRG7__c86e
        ldy #$17
LAB_PRG7__c86e:
        lda z:DAT_00b6
        and #$08
        bne LAB_PRG7__c895
        lda a:PaletteMailbox0
        beq LAB_PRG7__c879
LAB_PRG7__c879:
        lda z:Joy1State
        and #$C0
        beq LAB_PRG7__c882
        jmp LAB_PRG7__c8af
LAB_PRG7__c882:
        lda z:Joy1State
        and #$10
        beq LAB_PRG7__c895
        jsr FUN_PRG7__c966
        ldy #$1A
        lda z:DAT_00b6
        and #$10
        beq LAB_PRG7__c895
        ldy #$17
LAB_PRG7__c895:
        rts
LAB_PRG7__c896:
        ldy #$04
        lda z:DAT_00b6
        ora #$80
        sta z:DAT_00b6
        lda z:DAT_00b6
        and #$10
        beq LAB_PRG7__c8a6
        ldy #$18
LAB_PRG7__c8a6:
        lda z:DAT_00b6
        and #$08
        bne LAB_PRG7__c895
        jmp FUN_PRG7__cb77
LAB_PRG7__c8af:
        bmi LAB_PRG7__c8e2
        lda z:DAT_00b6
        ror
        bcs LAB_PRG7__c8bc
        inc z:DAT_00b6
        lda #$00
        sta z:DAT_00bd
LAB_PRG7__c8bc:
        jsr FUN_PRG7__c907
LAB_PRG7__c8bf:
        jsr FUN_PRG7__c948
        lda z:DAT_003d
        and #$03
        bne LAB_PRG7__c8d0
        inc z:DAT_00b8
        lda z:DAT_00b8
        and #$03
        sta z:DAT_00b8
LAB_PRG7__c8d0:
        lda z:DAT_00b6
        and #$10
        beq LAB_PRG7__c8d9
        ldy #$17
        rts
LAB_PRG7__c8d9:
        lda z:DAT_00b8
        and #$03
        tax
        ldy $C400,X
        rts
LAB_PRG7__c8e2:
        lda z:DAT_00b6
        ror
        bcc LAB_PRG7__c8ed
        dec z:DAT_00b6
        lda #$00
        sta z:DAT_00bd
LAB_PRG7__c8ed:
        jsr FUN_PRG7__c919
        jmp LAB_PRG7__c8bf


;============================================================================
; FUN_PRG7__c8f3
;============================================================================
; FUN_PRG7__c8f3 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c8f3:
        lda z:DAT_003d
        and #$03
        bne LAB_PRG7__c906
        ldx z:ActiveCharIdx
        ldy $C434,X
        inc z:DAT_00bd
        cpy z:DAT_00bd
        bcs LAB_PRG7__c906
        sty z:DAT_00bd
LAB_PRG7__c906:
        rts


;============================================================================
; FUN_PRG7__c907
;============================================================================
; FUN_PRG7__c907 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c907:
        lda #$FF
        jsr FUN_PRG7__dda1
        lda #$F4
        jsr FUN_PRG7__f260
        cmp #$01
        beq LAB_PRG7__c976
        lda #$40
        bne LAB_PRG7__c934


;============================================================================
; FUN_PRG7__c919
;============================================================================
; FUN_PRG7__c919 (size 52)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c919:
        lda #$FF
        jsr FUN_PRG7__dda1
        lda #$0C
        jsr FUN_PRG7__f24f
        cmp #$01
        bne LAB_PRG7__c932
        lda a:DAT_0253
        beq LAB_PRG7__c976
        lda z:DAT_00b0
        cmp #$08
        bne LAB_PRG7__c976
LAB_PRG7__c932:
        lda #$80
LAB_PRG7__c934:
        sta z:DAT_00d4
        jsr FUN_PRG7__c958
        bit z:DAT_00d4
        bpl LAB_PRG7__c940
        jmp FUN_PRG7__c4a3
LAB_PRG7__c940:
        tya
        eor #$FF
        tay
        iny
        jmp FUN_PRG7__c484


;============================================================================
; FUN_PRG7__c948
;============================================================================
; FUN_PRG7__c948 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c948:
        ldx z:ActiveCharIdx
        ldy $C434,X
        lda z:DAT_00b6
        and #$10
        beq LAB_PRG7__c955
        ldy #$01
LAB_PRG7__c955:
        sty z:DAT_00bd
        rts


;============================================================================
; FUN_PRG7__c958
;============================================================================
; FUN_PRG7__c958 (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c958:
        lda z:DAT_00bd


;============================================================================
; JmpTbl_Unk_C95A
;============================================================================
; JmpTbl_Unk_C95A (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_C95A:
        lsr
        tay
        bcc LAB_PRG7__c965
        lda #$01
        and z:DAT_003d
        beq LAB_PRG7__c965
        iny
LAB_PRG7__c965:
        rts


;============================================================================
; FUN_PRG7__c966
;============================================================================
; FUN_PRG7__c966 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c966:
        jsr FUN_PRG7__d6a0
        bcc LAB_PRG7__c975
        lda z:DAT_00b7
        ora #$C0
        sta z:DAT_00b7
        lda #$18
        sta z:DAT_0040
LAB_PRG7__c975:
        rts
LAB_PRG7__c976:
        lda #$01
        sta z:DAT_00bd
        rts


;============================================================================
; FUN_PRG7__c97b
;============================================================================
; FUN_PRG7__c97b (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c97b:
        lda #$00
        sta z:DAT_00ba
        lda z:DAT_00b6
        and #$E1
        ora #$02
        sta z:DAT_00b6
        lda #$47
        jsr FUN_PRG7__ebf7
        rts


;============================================================================
; FUN_PRG7__c98d
;============================================================================
; FUN_PRG7__c98d (size 37)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c98d:
        lda z:Joy1State
        and #$C0
        sta z:DAT_00b9
        ldx #$00
        lda z:SceneId
        beq LAB_PRG7__c99d
        cmp #$03
        bne LAB_PRG7__c9a3
LAB_PRG7__c99d:
        lda z:ScrollYLimit
        beq LAB_PRG7__c9a3
        ldx #$80
LAB_PRG7__c9a3:
        stx z:DAT_00bc
        jsr FUN_PRG7__c97b
        ldx z:ActiveCharIdx
        ldy $C42C,X
        sty z:DAT_00bb
        jmp FUN_PRG7__c727


;============================================================================
; FUN_PRG7__c9b2
;============================================================================
; FUN_PRG7__c9b2 (size 413)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__c9b2:
        lda z:DAT_00b6
        ror
        lda #$80
        bcc LAB_PRG7__c9c2
        lsr
        bne LAB_PRG7__c9c2
LAB_PRG7__c9bc:
        lda #$05
        sta z:DAT_0040
        lda #$00
LAB_PRG7__c9c2:
        sta z:DAT_00b9
        lda #$00
        sta z:DAT_00bd
        lda #$1A
        sta z:DAT_00bb
        lda #$00
        sta z:DAT_00bc
        jsr FUN_PRG7__c97b
LAB_PRG7__c9d3:
        lda z:DAT_00bb
        cmp #$18
        bcs LAB_PRG7__c9f5
        lda z:DAT_00ba
        bne LAB_PRG7__c9f3
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG7__c9f3
        lda z:Joy1State
        and #$01
        bne LAB_PRG7__c9f5
        inc z:DAT_00ba
        lda #$14
        cmp z:DAT_00bb
        bcc LAB_PRG7__c9f3
        sta z:DAT_00bb
LAB_PRG7__c9f3:
        inc z:DAT_00bb
LAB_PRG7__c9f5:
        lda z:DAT_00b9
        beq LAB_PRG7__c9fd
        bmi LAB_PRG7__ca22
        bpl LAB_PRG7__ca07
LAB_PRG7__c9fd:
        lda z:DAT_00b6
        and #$01
        beq LAB_PRG7__ca1e
        bit z:Joy1State
        bvc LAB_PRG7__ca39
LAB_PRG7__ca07:
        jsr FUN_PRG7__c907
        lda z:DAT_00bb
        cmp #$2F
        bcs LAB_PRG7__ca39
        lda z:Joy1State
        and #$C0
        beq LAB_PRG7__ca3c
        bmi LAB_PRG7__ca39
        jsr FUN_PRG7__c8f3
        jmp LAB_PRG7__ca3c
LAB_PRG7__ca1e:
        bit z:Joy1State
        bpl LAB_PRG7__ca39
LAB_PRG7__ca22:
        jsr FUN_PRG7__c919
        lda z:DAT_00bb
        cmp #$2F
        bcs LAB_PRG7__ca39
        lda z:Joy1State
        and #$C0
        beq LAB_PRG7__ca3c
        bpl LAB_PRG7__ca39
        jsr FUN_PRG7__c8f3
        jmp LAB_PRG7__ca3c
LAB_PRG7__ca39:
        jsr FUN_PRG7__cb86
LAB_PRG7__ca3c:
        ldx z:DAT_00bb
        ldy $C040,X
        bpl LAB_PRG7__ca5e
        sty z:DAT_00cf
        lda #$D0
        jsr FUN_PRG7__dda1
        lda #$08
        jsr FUN_PRG7__f197
        cmp #$01
        bne LAB_PRG7__ca56
        jmp LAB_PRG7__cae5
LAB_PRG7__ca56:
        ldy z:DAT_00cf
        jsr FUN_PRG7__c4c2
        jmp LAB_PRG7__cae9
LAB_PRG7__ca5e:
        jsr FUN_PRG7__c4dc
        lda z:DAT_0040
        beq LAB_PRG7__ca68
        jmp LAB_PRG7__cae9
LAB_PRG7__ca68:
        lda #$00
        jsr FUN_PRG7__ddc6
        beq LAB_PRG7__caac
        cmp #$05
        beq LAB_PRG7__cab2
        cmp #$04
        beq LAB_PRG7__ca94
        cmp #$03
        beq LAB_PRG7__ca9c
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG7__cae9
        lda a:DAT_0239
        cmp #$05
        bne LAB_PRG7__ca88
LAB_PRG7__ca88:
        lda z:DAT_00bc
        beq LAB_PRG7__cae9
        jsr FUN_PRG7__ddd5
        bne LAB_PRG7__cae9
        jmp FUN_PRG7__c7a3
LAB_PRG7__ca94:
        lda #$18
        jsr JmpTbl_Unk_DACE_PRG72
        jmp LAB_PRG7__caac
LAB_PRG7__ca9c:
        ldx #$D6
        jsr CallBankedRoutine
        lda #$56
        jsr FUN_PRG7__ebf7
        lda z:DAT_00b6
        ora #$10
        sta z:DAT_00b6
LAB_PRG7__caac:
        lda z:DAT_00b2
        and #$F8
        sta z:DAT_00b2
LAB_PRG7__cab2:
        lda z:DAT_00b6
        and #$FD
        sta z:DAT_00b6
        jsr FUN_PRG7__c5fc
        bcc LAB_PRG7__cac0
        jmp FUN_PRG7__c6c5
LAB_PRG7__cac0:
        lda a:DAT_023b
        and #$02
        beq LAB_PRG7__cacc
        lda #$80
        sta a:DAT_023b
LAB_PRG7__cacc:
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG7__cad5
        jsr FUN_PRG7__c72b
LAB_PRG7__cad5:
        bit z:DAT_00b6
        bvc LAB_PRG7__cae9
        lda #$20
        sta z:DAT_0041
        lda #$5D
        jsr FUN_PRG7__ebf7
        jmp LAB_PRG7__cb24
LAB_PRG7__cae5:
        lda #$18
        sta z:DAT_00bb
LAB_PRG7__cae9:
        inc z:DAT_00bb
        lda #$2F
        cmp z:DAT_00bb
        bcs LAB_PRG7__caf3
        sta z:DAT_00bb
LAB_PRG7__caf3:
        ldy #$03
        lda z:DAT_00b6
        and #$40
        beq LAB_PRG7__cb4e
        ldy #$1A
        bne LAB_PRG7__cb4e
LAB_PRG7__caff:
        dec z:DAT_00be
        bne LAB_PRG7__cb0c
        lda z:DAT_00b6
        and #$DF
        sta z:DAT_00b6
        ldy #$01
        rts
LAB_PRG7__cb0c:
        lda z:DAT_00be
        cmp #$08
        bcc LAB_PRG7__cb1f
        bit z:DAT_00b9
        bmi LAB_PRG7__cb1c
        jsr FUN_PRG7__c907
        jmp LAB_PRG7__cb1f
LAB_PRG7__cb1c:
        jsr FUN_PRG7__c919
LAB_PRG7__cb1f:
        ldy #$01
        jmp FUN_PRG7__cb4f
LAB_PRG7__cb24:
        jsr FUN_PRG7__cb4f
        lda z:DAT_0041
        cmp #$04
        bne LAB_PRG7__cb3c
        lda z:DAT_0053
        bpl LAB_PRG7__cb39
        lda #$1E
        sta z:DAT_0052
        lda #$00
        sta z:DAT_0053
LAB_PRG7__cb39:
        jsr FUN_PRG7__cb66
LAB_PRG7__cb3c:
        ldy #$18
        lda z:DAT_00b6
        and #$10
        bne LAB_PRG7__cb4e
        ldy #$05
        lda z:DAT_0041
        cmp #$04
        bcs LAB_PRG7__cb4e
        ldy #$04
LAB_PRG7__cb4e:
        rts


;============================================================================
; FUN_PRG7__cb4f
;============================================================================
; FUN_PRG7__cb4f (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cb4f:
        lda a:DAT_0221
        beq LAB_PRG7__cb65
        dec a:DAT_0221
        ldx z:ActiveCharIdx
        lda $87,X
        beq LAB_PRG7__cb6d
        dec $87,X
        lda $87,X
        cmp #$30
        beq LAB_PRG7__cb6d
LAB_PRG7__cb65:
        rts


;============================================================================
; FUN_PRG7__cb66
;============================================================================
; FUN_PRG7__cb66 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cb66:
        ldx z:ActiveCharIdx
        lda $87,X
        beq LAB_PRG7__cb6d
        rts
LAB_PRG7__cb6d:
        lda #$00
        sta a:DAT_0221
        lda #$88
        jmp LAB_PRG7__d553


;============================================================================
; FUN_PRG7__cb77
;============================================================================
; FUN_PRG7__cb77 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cb77:
        lda z:DAT_00b6
        and #$FE
        bit z:Joy1State
        bmi LAB_PRG7__cb83
        bvc LAB_PRG7__cb85
        ora #$01
LAB_PRG7__cb83:
        sta z:DAT_00b6
LAB_PRG7__cb85:
        rts


;============================================================================
; FUN_PRG7__cb86
;============================================================================
; FUN_PRG7__cb86 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cb86:
        lda z:DAT_003d
        and #$01
        bne LAB_PRG7__cb92
        dec z:DAT_00bd
        bpl LAB_PRG7__cb92
        inc z:DAT_00bd
LAB_PRG7__cb92:
        rts


;============================================================================
; FUN_PRG7__cb93
;============================================================================
; FUN_PRG7__cb93 (size 37)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cb93:
        lda z:DAT_0043
        bne LAB_PRG7__cbaf
        lda z:DAT_00b7
        bne LAB_PRG7__cbae
        lda z:Joy1Edge
        and #$02
        beq LAB_PRG7__cbae
        jsr FUN_PRG7__cbb8
        lda #$0C
        sta z:DAT_0043
        lda z:DAT_00b6
        ora #$08
        sta z:DAT_00b6
LAB_PRG7__cbae:
        rts
LAB_PRG7__cbaf:
        lda z:DAT_00b6
        and #$08
        beq LAB_PRG7__cbae
        ldy z:DAT_00a9
        rts


;============================================================================
; FUN_PRG7__cbb8
;============================================================================
; FUN_PRG7__cbb8 (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cbb8:
        lda z:DAT_00b6
        and #$90
        bne LAB_PRG7__cbcc
        ldy #$1B
        lda z:DAT_00b6
        and #$02
        bne LAB_PRG7__cbd9
        lda z:Joy1State
        and #$10
        bne LAB_PRG7__cbd9
LAB_PRG7__cbcc:
        ldx z:DAT_00a9
        lda $C408,X
        bmi LAB_PRG7__cbae
        tay
        lda #$54
        jmp FUN_PRG7__ebf7
LAB_PRG7__cbd9:
        lda #$53
        jmp FUN_PRG7__ebf7
DAT_PRG7__cbde:
        .byte $02, $01, $03, $01


;============================================================================
; FUN_PRG7__cbe2
;============================================================================
; FUN_PRG7__cbe2 (size 53)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cbe2:
        jsr FUN_PRG7__cffa
        lda z:DAT_0043
        bne LAB_PRG7__cc11
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG7__cc11
        lda z:DAT_00b7
        and #$BF
        bne LAB_PRG7__cc11
        lda z:Joy1Edge
        and #$02
        beq LAB_PRG7__cc11
        lda #$0C
        sta z:DAT_0043
        lda z:DAT_00b6
        ora #$08
        sta z:DAT_00b6
        lda z:ActiveCharIdx
        beq LAB_PRG7__cc0d
        bit z:DAT_00b7
        bvs LAB_PRG7__cc11
LAB_PRG7__cc0d:
        lda #$00
        sta z:DAT_00be
LAB_PRG7__cc11:
        jsr FUN_PRG7__cc17
        jmp LAB_PRG7__c457


;============================================================================
; FUN_PRG7__cc17
;============================================================================
; FUN_PRG7__cc17 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cc17:
        lda z:ActiveCharIdx
        jsr DispatchTableCall
        .word LAB_PRG7__cc2c
        .word LAB_PRG7__cc65
        .word LAB_PRG7__cc7f
        .word LAB_PRG7__cc99
        .word LAB_PRG7__ccb5
        .word LAB_PRG7__cccf
        .word LAB_PRG7__cce9
        .word LAB_PRG7__cd03
LAB_PRG7__cc2c:
        lda a:DAT_02b0
        bne LAB_PRG7__cc4b
        tya
        jsr DispatchTableCall
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__cd52
        .word FUN_PRG7__cd69
        .word FUN_PRG7__cd6c
        .word FUN_PRG7__cd6f
        .word FUN_PRG7__cd4f
        .word FUN_PRG7__cd9d
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__cd69
        .word FUN_PRG7__cda0
        .word LAB_PRG7__cd49
LAB_PRG7__cc4b:
        tya
        jsr DispatchTableCall
        .word FUN_PRG7__cda3
        .word FUN_PRG7__cda6
        .word FUN_PRG7__cdaf
        .word FUN_PRG7__cdb2
        .word FUN_PRG7__cdb5
        .word FUN_PRG7__cd4f
        .word FUN_PRG7__cd9d
        .word FUN_PRG7__cda3
        .word FUN_PRG7__cdaf
        .word FUN_PRG7__cdd1
        .word LAB_PRG7__cd49
LAB_PRG7__cc65:
        tya
        jsr DispatchTableCall
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__cd52
        .word FUN_PRG7__cd69
        .word FUN_PRG7__cd6c
        .word FUN_PRG7__cdd4
        .word FUN_PRG7__cdea
        .word FUN_PRG7__cdf7
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__cd69
        .word FUN_PRG7__cdfa
        .word LAB_PRG7__cd49
LAB_PRG7__cc7f:
        tya
        jsr DispatchTableCall
        .word FUN_PRG7__cdfd
        .word FUN_PRG7__cdfd
        .word FUN_PRG7__ce0a
        .word FUN_PRG7__ce0d
        .word FUN_PRG7__ce17
        .word LAB_PRG7__ce34
        .word FUN_PRG7__ce41
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__ce0a
        .word FUN_PRG7__ce44
        .word LAB_PRG7__cd49
LAB_PRG7__cc99:
        tya
        jsr DispatchTableCall
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__cd52
        .word FUN_PRG7__cd69
        .word FUN_PRG7__cd6c
        .word FUN_PRG7__ce47
        .word FUN_PRG7__ce7b
        .word FUN_PRG7__ce8d
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__ce90
        .word FUN_PRG7__cea4
        .word LAB_PRG7__cd49
        .word FUN_PRG7__ceb3
LAB_PRG7__ccb5:
        tya
        jsr DispatchTableCall
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__cd52
        .word FUN_PRG7__cd69
        .word FUN_PRG7__cd6c
        .word FUN_PRG7__cec8
        .word FUN_PRG7__cd4f
        .word LAB_PRG7__ced2
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__ced5
        .word LAB_PRG7__cee3
        .word LAB_PRG7__cd49
LAB_PRG7__cccf:
        tya
        jsr DispatchTableCall
        .word FUN_PRG7__ceea
        .word FUN_PRG7__cef6
        .word FUN_PRG7__cf18
        .word LAB_PRG7__cf1b
        .word FUN_PRG7__cf1e
        .word FUN_PRG7__cd4f
        .word FUN_PRG7__cf36
        .word LAB_PRG7__cd4c
        .word FUN_PRG7__cf18
        .word FUN_PRG7__cf39
        .word LAB_PRG7__cd49
LAB_PRG7__cce9:
        tya
        jsr DispatchTableCall
        .word LAB_PRG7__cf3c
        .word thunk_FUN_PRG7__cd52
        .word FUN_PRG7__cf42
        .word LAB_PRG7__cf45
        .word FUN_PRG7__cf48
        .word FUN_PRG7__cd4f
        .word FUN_PRG7__cf60
        .word LAB_PRG7__cf3c
        .word FUN_PRG7__cf42
        .word FUN_PRG7__cf63
        .word LAB_PRG7__cd49
LAB_PRG7__cd03:
        tya
        jsr DispatchTableCall
        .word FUN_PRG7__cf66
        .word FUN_PRG7__cd4f
        .word FUN_PRG7__cf71
        .word FUN_PRG7__cd4f
        .word FUN_PRG7__cf8b
        .word FUN_PRG7__cd4f
        .word LAB_PRG7__cfa4
        .word FUN_PRG7__cf66
        .word LAB_PRG7__cfa7
        .word FUN_PRG7__cfbb
        .word LAB_PRG7__cd49


;============================================================================
; FUN_PRG7__cd1d
;============================================================================
; FUN_PRG7__cd1d (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd1d:
        lda z:DAT_00be
        bne LAB_PRG7__cd24
        jmp FUN_PRG7__cd2b
LAB_PRG7__cd24:
        rts


;============================================================================
; FUN_PRG7__cd25
;============================================================================
; FUN_PRG7__cd25 (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd25:
        lda #$01
        sta z:DAT_00bf


;============================================================================
; FUN_PRG7__cd29
;============================================================================
; FUN_PRG7__cd29 (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd29:
        inc z:DAT_00be


;============================================================================
; FUN_PRG7__cd2b
;============================================================================
; FUN_PRG7__cd2b (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd2b:
        lda #$54
        jmp FUN_PRG7__ebf7


;============================================================================
; FUN_PRG7__cd30
;============================================================================
; FUN_PRG7__cd30 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd30:
        lda z:DAT_00be
        bne LAB_PRG7__cd37
        jsr FUN_PRG7__cd3e
LAB_PRG7__cd37:
        rts


;============================================================================
; FUN_PRG7__cd38
;============================================================================
; FUN_PRG7__cd38 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd38:
        lda #$01
        sta z:DAT_00bf
        inc z:DAT_00be


;============================================================================
; FUN_PRG7__cd3e
;============================================================================
; FUN_PRG7__cd3e (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd3e:
        lda #$53
        jmp FUN_PRG7__ebf7
DAT_PRG7__cd43:
        .byte $07
DAT_PRG7__cd44:
        .byte $07, $08, $08, $09, $09
LAB_PRG7__cd49:
        ldy #$00
        rts
LAB_PRG7__cd4c:
        ldy #$01
        rts


;============================================================================
; FUN_PRG7__cd4f
;============================================================================
; FUN_PRG7__cd4f (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd4f:
        ldy z:DAT_00a9
        rts


;============================================================================
; FUN_PRG7__cd52
;============================================================================
; FUN_PRG7__cd52 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd52:
        lda z:DAT_003d
        and #$03
        bne LAB_PRG7__cd60
        inc z:DAT_00b8
        lda z:DAT_00b8
        and #$03
        sta z:DAT_00b8
LAB_PRG7__cd60:
        lda z:DAT_00b8
        and #$03
        tax
        ldy $CBDE,X
        rts


;============================================================================
; FUN_PRG7__cd69
;============================================================================
; FUN_PRG7__cd69 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd69:
        ldy #$05
        rts


;============================================================================
; FUN_PRG7__cd6c
;============================================================================
; FUN_PRG7__cd6c (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd6c:
        ldy #$04
        rts


;============================================================================
; FUN_PRG7__cd6f
;============================================================================
; FUN_PRG7__cd6f (size 46)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd6f:
        lda z:DAT_00be
        bne LAB_PRG7__cd8b
        inc z:DAT_00be
        lda #$01
        sta z:DAT_00bf
        lda #$65
        jsr FUN_PRG7__ebf7
        bit z:DAT_00b7
        bvs LAB_PRG7__cd91
        lda a:DAT_0354
        beq LAB_PRG7__cd91
        ldy #$06
        sty z:DAT_00a9
LAB_PRG7__cd8b:
        ldy z:DAT_00a9
        cpy #$06
        beq LAB_PRG7__cd9c
LAB_PRG7__cd91:
        ldx z:DAT_00be
        inc z:DAT_00be
        cpx #$06
        bcs LAB_PRG7__cd9c
        ldy $CD43,X
LAB_PRG7__cd9c:
        rts


;============================================================================
; FUN_PRG7__cd9d
;============================================================================
; FUN_PRG7__cd9d (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cd9d:
        ldy #$0A
        rts


;============================================================================
; FUN_PRG7__cda0
;============================================================================
; FUN_PRG7__cda0 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cda0:
        ldy #$0B
        rts


;============================================================================
; FUN_PRG7__cda3
;============================================================================
; FUN_PRG7__cda3 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cda3:
        ldy #$0C
        rts


;============================================================================
; FUN_PRG7__cda6
;============================================================================
; FUN_PRG7__cda6 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cda6:
        jsr FUN_PRG7__cd52
        tya
        clc
        adc #$0B
        tay
        rts


;============================================================================
; FUN_PRG7__cdaf
;============================================================================
; FUN_PRG7__cdaf (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdaf:
        ldy #$10
        rts


;============================================================================
; FUN_PRG7__cdb2
;============================================================================
; FUN_PRG7__cdb2 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdb2:
        ldy #$0F
        rts


;============================================================================
; FUN_PRG7__cdb5
;============================================================================
; FUN_PRG7__cdb5 (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdb5:
        ldy z:DAT_00a9
        lda z:DAT_00be
        bne LAB_PRG7__cdd0
        jsr FUN_PRG7__cd25
        jsr JmpTbl_Unk_DD44
        ldy #$12
        lda a:DAT_0204
        cmp #$1E
        bcc LAB_PRG7__cdd0
        cmp #$28
        bcs LAB_PRG7__cdd0
        ldy #$11
LAB_PRG7__cdd0:
        rts


;============================================================================
; FUN_PRG7__cdd1
;============================================================================
; FUN_PRG7__cdd1 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdd1:
        ldy #$14
        rts


;============================================================================
; FUN_PRG7__cdd4
;============================================================================
; FUN_PRG7__cdd4 (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdd4:
        jsr FUN_PRG7__cd1d
        ldy #$06
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$02
        bcc LAB_PRG7__cde9
        bne LAB_PRG7__cde7
        lda #$01
        sta z:DAT_00bf
LAB_PRG7__cde7:
        ldy #$07
LAB_PRG7__cde9:
        rts


;============================================================================
; FUN_PRG7__cdea
;============================================================================
; FUN_PRG7__cdea (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdea:
        lda #$01
        sta z:DAT_00bf
        jsr FUN_PRG7__cd52
        tya
        clc
        adc #$07
        tay
        rts


;============================================================================
; FUN_PRG7__cdf7
;============================================================================
; FUN_PRG7__cdf7 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdf7:
        ldy #$0B
        rts


;============================================================================
; FUN_PRG7__cdfa
;============================================================================
; FUN_PRG7__cdfa (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdfa:
        ldy #$0C
        rts


;============================================================================
; FUN_PRG7__cdfd
;============================================================================
; FUN_PRG7__cdfd (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cdfd:
        lda z:DAT_00be
        inc z:DAT_00be
        ldy #$01
        and #$04
        bne LAB_PRG7__ce09
        ldy #$02
LAB_PRG7__ce09:
        rts


;============================================================================
; FUN_PRG7__ce0a
;============================================================================
; FUN_PRG7__ce0a (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce0a:
        ldy #$04
        rts


;============================================================================
; FUN_PRG7__ce0d
;============================================================================
; FUN_PRG7__ce0d (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce0d:
        ldy #$03
        rts
DAT_PRG7__ce10:
        .byte $05, $06, $05, $07, $07, $07, $07


;============================================================================
; FUN_PRG7__ce17
;============================================================================
; FUN_PRG7__ce17 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce17:
        lda z:DAT_00be
        inc z:DAT_00be
        lsr
        tax
        ldy $CE10,X
        cpx #$01
        beq LAB_PRG7__ce28
        cpx #$03
        bne LAB_PRG7__ce2f
LAB_PRG7__ce28:
        jsr FUN_PRG7__cd2b
        lda #$01
        sta z:DAT_00bf
LAB_PRG7__ce2f:
        rts


;============================================================================
; FUN_PRG7__ce30
;============================================================================
; FUN_PRG7__ce30 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce30:
        ora z:TileDefPtr
        ora z:TileDefPtrHi
LAB_PRG7__ce34:
        lda z:FrameCounterLo
        lsr
        lsr
        and #$03
        tax
        ldy $CE30,X
        jmp LAB_PRG7__ce28


;============================================================================
; FUN_PRG7__ce41
;============================================================================
; FUN_PRG7__ce41 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce41:
        ldy #$08
        rts


;============================================================================
; FUN_PRG7__ce44
;============================================================================
; FUN_PRG7__ce44 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce44:
        ldy #$09
        rts


;============================================================================
; FUN_PRG7__ce47
;============================================================================
; FUN_PRG7__ce47 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce47:
        jsr FUN_PRG7__cd1d
        ldy #$07
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$02
        bcc LAB_PRG7__ce5a
        ldy #$08
        lda #$01
        sta z:DAT_00bf
LAB_PRG7__ce5a:
        rts
DAT_PRG7__ce5b:
        .byte $09, $09, $09, $0A, $09, $0A, $09, $0A
        .byte $0E, $0A, $0E, $0A, $0E, $0A, $0E, $0A
        .byte $0A, $0E, $0A, $0E, $0A, $0E, $0A, $0E
        .byte $0A, $0E, $0A, $0E, $0A, $0E, $0A, $0E


;============================================================================
; FUN_PRG7__ce7b
;============================================================================
; FUN_PRG7__ce7b (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce7b:
        lda #$01
        sta z:DAT_00bf
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$20
        bcs FUN_PRG7__cec1
        lsr
        tax
        ldy $CE5B,X
        rts


;============================================================================
; FUN_PRG7__ce8d
;============================================================================
; FUN_PRG7__ce8d (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce8d:
        ldy #$0F
        rts


;============================================================================
; FUN_PRG7__ce90
;============================================================================
; FUN_PRG7__ce90 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ce90:
        jsr FUN_PRG7__cd30
        lda #$01
        sta z:DAT_00bf
        ldy #$05
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$02
        bcc LAB_PRG7__cea3
        ldy #$06
LAB_PRG7__cea3:
        rts


;============================================================================
; FUN_PRG7__cea4
;============================================================================
; FUN_PRG7__cea4 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cea4:
        ldy #$10
        rts
DAT_PRG7__cea7:
        .byte $04, $0B, $0B, $0C, $0C, $04, $0B, $0B
        .byte $0C, $0C, $04, $01


;============================================================================
; FUN_PRG7__ceb3
;============================================================================
; FUN_PRG7__ceb3 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ceb3:
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$16
        bcs FUN_PRG7__cec1
        lsr
        tax
        ldy $CEA7,X
        rts


;============================================================================
; FUN_PRG7__cec1
;============================================================================
; FUN_PRG7__cec1 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cec1:
        lda #$00
        sta z:DAT_00b7
        ldy #$04
        rts


;============================================================================
; FUN_PRG7__cec8
;============================================================================
; FUN_PRG7__cec8 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cec8:
        lda z:DAT_00be
        bne LAB_PRG7__cecf
        jsr FUN_PRG7__cd25
LAB_PRG7__cecf:
        ldy #$06
        rts
LAB_PRG7__ced2:
        ldy #$08
        rts


;============================================================================
; FUN_PRG7__ced5
;============================================================================
; FUN_PRG7__ced5 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ced5:
        lda z:DAT_00be
        bne LAB_PRG7__cedc
        jsr FUN_PRG7__cd29
LAB_PRG7__cedc:
        lda #$01
        sta z:DAT_00bf
        ldy #$07
        rts
LAB_PRG7__cee3:
        ldy #$09
        rts
DAT_PRG7__cee6:
        .byte $01, $02, $03, $04


;============================================================================
; FUN_PRG7__ceea
;============================================================================
; FUN_PRG7__ceea (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ceea:
        lda z:FrameCounterLo
        and #$06
        lsr
        tax
        ldy $CEE6,X
        jmp LAB_PRG7__cf0c


;============================================================================
; FUN_PRG7__cef6
;============================================================================
; FUN_PRG7__cef6 (size 34)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cef6:
        jsr FUN_PRG7__cd52
        dey
        tya
        asl
        asl
        sta z:GameStateTablePtr
        lda z:FrameCounterLo
        and #$06
        lsr
        tax
        lda $CEE6,X
        clc
        adc z:GameStateTablePtr
        tay
LAB_PRG7__cf0c:
        lda z:FrameCounterLo
        and #$07
        bne LAB_PRG7__cf17
        lda #$3E
        jsr FUN_PRG7__ebf7
LAB_PRG7__cf17:
        rts


;============================================================================
; FUN_PRG7__cf18
;============================================================================
; FUN_PRG7__cf18 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf18:
        ldy #$0D
        rts
LAB_PRG7__cf1b:
        ldy #$0E
        rts


;============================================================================
; FUN_PRG7__cf1e
;============================================================================
; FUN_PRG7__cf1e (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf1e:
        jsr FUN_PRG7__cd1d
        ldy #$10
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$02
        bcc LAB_PRG7__cf35
        cmp #$04
        bcs LAB_PRG7__cf33
        lda #$01
        sta z:DAT_00bf
LAB_PRG7__cf33:
        ldy #$0F
LAB_PRG7__cf35:
        rts


;============================================================================
; FUN_PRG7__cf36
;============================================================================
; FUN_PRG7__cf36 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf36:
        ldy #$11
        rts


;============================================================================
; FUN_PRG7__cf39
;============================================================================
; FUN_PRG7__cf39 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf39:
        ldy #$12
        rts
LAB_PRG7__cf3c:
        ldy #$01
        rts


;============================================================================
; thunk_FUN_PRG7__cd52
;============================================================================
; thunk_FUN_PRG7__cd52 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

thunk_FUN_PRG7__cd52:
        jmp FUN_PRG7__cd52


;============================================================================
; FUN_PRG7__cf42
;============================================================================
; FUN_PRG7__cf42 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf42:
        ldy #$05
        rts
LAB_PRG7__cf45:
        ldy #$04
        rts


;============================================================================
; FUN_PRG7__cf48
;============================================================================
; FUN_PRG7__cf48 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf48:
        jsr FUN_PRG7__cd1d
        ldy #$09
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$02
        bcc LAB_PRG7__cf5f
        cmp #$04
        bcs LAB_PRG7__cf5d
        lda #$01
        sta z:DAT_00bf
LAB_PRG7__cf5d:
        ldy #$08
LAB_PRG7__cf5f:
        rts


;============================================================================
; FUN_PRG7__cf60
;============================================================================
; FUN_PRG7__cf60 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf60:
        ldy #$0A
        rts


;============================================================================
; FUN_PRG7__cf63
;============================================================================
; FUN_PRG7__cf63 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf63:
        ldy #$0B
        rts


;============================================================================
; FUN_PRG7__cf66
;============================================================================
; FUN_PRG7__cf66 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf66:
        ldy #$02
        lda z:FrameCounterLo
        and #$04
        bne LAB_PRG7__cf70
        ldy #$02
LAB_PRG7__cf70:
        rts


;============================================================================
; FUN_PRG7__cf71
;============================================================================
; FUN_PRG7__cf71 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf71:
        lda z:FrameCounterLo
        and #$06
        lsr
        tax
        ldy $CF83,X
        lda z:DAT_00b9
        ror
        bcc LAB_PRG7__cf82
        ldy $CF87,X
LAB_PRG7__cf82:
        rts
DAT_PRG7__cf83:
        .byte $03, $04, $0B, $0C
DAT_PRG7__cf87:
        .byte $0C, $0B, $04, $03


;============================================================================
; FUN_PRG7__cf8b
;============================================================================
; FUN_PRG7__cf8b (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cf8b:
        lda #$01
        sta z:DAT_00bf
        lda z:DAT_00be
        bne LAB_PRG7__cf99
        inc z:DAT_00be
        lda #$0C
        sta z:DAT_0043
LAB_PRG7__cf99:
        ldy #$05
        lda z:FrameCounterLo
        and #$02
        bne LAB_PRG7__cfa3
        ldy #$06
LAB_PRG7__cfa3:
        rts
LAB_PRG7__cfa4:
        ldy #$09
        rts
LAB_PRG7__cfa7:
        jsr FUN_PRG7__cd30
        lda #$01
        sta z:DAT_00bf
        ldy #$07
        lda z:DAT_00be
        inc z:DAT_00be
        cmp #$02
        bcc LAB_PRG7__cfba
        ldy #$08
LAB_PRG7__cfba:
        rts


;============================================================================
; FUN_PRG7__cfbb
;============================================================================
; FUN_PRG7__cfbb (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cfbb:
        ldy #$0A
        rts


;============================================================================
; FUN_PRG7__cfbe
;============================================================================
; FUN_PRG7__cfbe (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cfbe:
        sty z:GameStateTablePtr
        lda z:DAT_00b2
        sec
        sbc #$10
        lda z:DAT_00b4
        sbc #$00
        bcc LAB_PRG7__cfd9
        lda z:GameStateTablePtr
        jsr FUN_PRG7__c51c
        jsr CalcTargetDiffY
LAB_PRG7__cfd3:
        cmp #$90
        bcs LAB_PRG7__cfd9
        sty z:DAT_007c
LAB_PRG7__cfd9:
        rts


;============================================================================
; FUN_PRG7__cfda
;============================================================================
; FUN_PRG7__cfda (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cfda:
        sty z:GameStateTablePtr
        lda z:DAT_00b2
        sec
        sbc #$E8
        lda z:DAT_00b4
        sbc z:ScrollXLimit
        bcs LAB_PRG7__cfd9
        lda z:GameStateTablePtr
        jsr FUN_PRG7__c51c
        jsr CalcTargetDiffY
        cmp #$90
        bcc LAB_PRG7__cfd9
        lda z:DAT_00b4
        bmi LAB_PRG7__cff9
        sty z:DAT_007d
LAB_PRG7__cff9:
        rts


;============================================================================
; FUN_PRG7__cffa
;============================================================================
; FUN_PRG7__cffa (size 53)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__cffa:
        bit z:DAT_00b7
        bvs LAB_PRG7__d03f
        bmi LAB_PRG7__d019
LAB_PRG7__d000:
        lda z:DAT_00b6
        lsr
        bne LAB_PRG7__d008
        jmp FUN_PRG7__d0a6
LAB_PRG7__d008:
        jsr DispatchByBitMask
        .word LAB_PRG7__d284
        .word FUN_PRG7__d0a6
        .word FUN_PRG7__d0a6
        .word FUN_PRG7__d0a6
        .word FUN_PRG7__d36b
        .word FUN_PRG7__d38a
        .word FUN_PRG7__d0a6
LAB_PRG7__d019:
        lda z:DAT_00b7
        jsr DispatchByBitMask


;============================================================================
; FUN_PRG7__d01e
;============================================================================
; FUN_PRG7__d01e (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d01e:
        ldx z:DAT_00d0
        ldx z:DAT_00d0
        adc ($D1),Y
        ldx z:DAT_00d0
        rol a:DAT_96d0
        .byte $D0, $3F   ; BNE -> $D06A (data region)
        bne LAB_PRG7__cfd3
        .byte $D0, $A9   ; BNE -> $CFD8 (data region)
        php
        sta z:DAT_00bd
        jsr FUN_PRG7__d07e
        ldx z:ActiveCharIdx
        lda $C434,X
        sta z:DAT_00bd
        ldy #$0B
        rts
LAB_PRG7__d03f:
        lda z:ActiveCharIdx
        jsr DispatchTableCall
        .word FUN_PRG7__d054
        .word FUN_PRG7__d069
        .word FUN_PRG7__d088
        .word LAB_PRG7__d093
        .word FUN_PRG7__d0a6
        .word FUN_PRG7__d0a6
        .word FUN_PRG7__d0a6
        .word FUN_PRG7__d0a6


;============================================================================
; FUN_PRG7__d054
;============================================================================
; FUN_PRG7__d054 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d054:
        lda z:DAT_0053
        bpl LAB_PRG7__d062
        lda #$00
        sta z:DAT_00b7
        lda z:DAT_00b6
        and #$01
        sta z:DAT_00b6
LAB_PRG7__d062:
        bit z:DAT_00b7
        bmi LAB_PRG7__d019
        jmp LAB_PRG7__d000


;============================================================================
; FUN_PRG7__d069
;============================================================================
; FUN_PRG7__d069 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d069:
        inc z:DAT_00be
        lda z:DAT_00be
        cmp #$20
        bcc LAB_PRG7__d074
        jsr FUN_PRG7__d1cf
LAB_PRG7__d074:
        lda #$07
        sta z:DAT_00bd
        jsr FUN_PRG7__d07e
        ldy #$05
        rts


;============================================================================
; FUN_PRG7__d07e
;============================================================================
; FUN_PRG7__d07e (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d07e:
        bit z:DAT_00b9
        bvc LAB_PRG7__d085
        jmp FUN_PRG7__d121
LAB_PRG7__d085:
        jmp FUN_PRG7__d131


;============================================================================
; FUN_PRG7__d088
;============================================================================
; FUN_PRG7__d088 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d088:
        lda z:DAT_0043
        bne LAB_PRG7__d090
        lda #$00
        sta z:DAT_00b7
LAB_PRG7__d090:
        ldy #$05
        rts
LAB_PRG7__d093:
        ldy #$05
        rts


;============================================================================
; FUN_PRG7__d096
;============================================================================
; FUN_PRG7__d096 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d096:
        lda z:Joy1Edge
        and #$01
        beq LAB_PRG7__d0a3
        lda #$00
        sta z:DAT_00b7
        jmp FUN_PRG7__d26a
LAB_PRG7__d0a3:
        ldy #$09
        rts


;============================================================================
; FUN_PRG7__d0a6
;============================================================================
; FUN_PRG7__d0a6 (size 87)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d0a6:
        lda z:DAT_00b6
        and #$7F
        sta z:DAT_00b6
        lda #$00
        jsr FUN_PRG7__ddeb
        beq LAB_PRG7__d0cd
        cmp #$03
        beq LAB_PRG7__d0ba
        ldy #$0A
        rts
LAB_PRG7__d0ba:
        lda z:ActiveCharIdx
        bne LAB_PRG7__d0c2
        bit z:DAT_00b7
        bvs LAB_PRG7__d0cd
LAB_PRG7__d0c2:
        lda z:FrameCounterLo
        and #$06
        bne LAB_PRG7__d0cd
        lda #$01
        jsr JmpTbl_Unk_DACE_PRG72
LAB_PRG7__d0cd:
        lda z:Joy1Edge
        and #$01
        beq LAB_PRG7__d0d6
        jmp FUN_PRG7__d26a
LAB_PRG7__d0d6:
        ldy #$04
        lda z:DAT_00b6
        and #$08
        bne LAB_PRG7__d0fc
        ldy #$00
        lda z:Joy1State
        and #$F0
        beq LAB_PRG7__d0fc
        sta z:DAT_00b9
        jsr FUN_PRG7__c948
        jsr JmpTbl_Unk_DD6E
        lda z:ActiveCharIdx
        cmp #$07
        bne LAB_PRG7__d0f7
        ldy #$00
        rts
LAB_PRG7__d0f7:
        jsr FUN_PRG7__d0fd
        ldy #$01
LAB_PRG7__d0fc:
        rts


;============================================================================
; FUN_PRG7__d0fd
;============================================================================
; FUN_PRG7__d0fd (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d0fd:
        lda z:DAT_00b9
        bmi FUN_PRG7__d131
        rol
        bmi FUN_PRG7__d121
        rol
        bmi FUN_PRG7__d114


;============================================================================
; FUN_PRG7__d107
;============================================================================
; FUN_PRG7__d107 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d107:
        lda #$FA
        jsr FUN_PRG7__dda1
        jsr GetTileCollision
        cmp #$01
        bne LAB_PRG7__d140
        rts


;============================================================================
; FUN_PRG7__d114
;============================================================================
; FUN_PRG7__d114 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d114:
        lda #$06
        jsr FUN_PRG7__ddac
        jsr GetTileCollision
        cmp #$01
        bne LAB_PRG7__d140
        rts


;============================================================================
; FUN_PRG7__d121
;============================================================================
; FUN_PRG7__d121 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d121:
        jsr FUN_PRG7__ddb4
        jsr JmpTbl_Unk_DDBD
        lda #$F4
        jsr FUN_PRG7__f260
        cmp #$01
        bne LAB_PRG7__d140
LAB_PRG7__d130:
        rts


;============================================================================
; FUN_PRG7__d131
;============================================================================
; FUN_PRG7__d131 (size 64)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d131:
        jsr FUN_PRG7__ddb4
        jsr JmpTbl_Unk_DDBD
        lda #$0C
        jsr FUN_PRG7__f24f
        cmp #$01
        beq LAB_PRG7__d130
LAB_PRG7__d140:
        lda z:DAT_00b9
        and #$C0
        bne LAB_PRG7__d15f
        ldx z:DAT_00bd
        lda $C330,X
        jsr JmpTbl_Unk_C95A
        lda z:DAT_00b9
        and #$10
        bne LAB_PRG7__d157
        jmp FUN_PRG7__cfda
LAB_PRG7__d157:
        tya
        eor #$FF
        tay
        iny
        jmp FUN_PRG7__cfbe
LAB_PRG7__d15f:
        jsr FUN_PRG7__c958
        bit z:DAT_00b9
        bpl LAB_PRG7__d169
        jmp FUN_PRG7__c4a3
LAB_PRG7__d169:
        tya
        eor #$FF
        tay
        iny
        jmp FUN_PRG7__c484


;============================================================================
; FUN_PRG7__d171
;============================================================================
; FUN_PRG7__d171 (size 65)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d171:
        lda z:DAT_0040
        bne LAB_PRG7__d18f
        lda z:DAT_00b7
        and #$7B
        sta z:DAT_00b7
        jmp LAB_PRG7__d18c


;============================================================================
; FUN_PRG7__d17e
;============================================================================
; FUN_PRG7__d17e (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d17e:
        lda #$02
        bne LAB_PRG7__d184
LAB_PRG7__d182:
        lda #$02
LAB_PRG7__d184:
        sta z:DAT_0040
        lda z:DAT_00b7
        ora #$84
        sta z:DAT_00b7
LAB_PRG7__d18c:
        ldy #$03
        rts
LAB_PRG7__d18f:
        bit z:DAT_00b7
        bvs LAB_PRG7__d18c
        lda z:DAT_00b6
        and #$02
        beq LAB_PRG7__d18c
        lda z:Joy1State
        and #$01
        beq LAB_PRG7__d18c
        lda z:Joy1Edge
        and #$02
        beq LAB_PRG7__d18c
        ldx z:ActiveCharIdx
        cpx #$04
        bcs LAB_PRG7__d18c
        lda $87,X
        sec
        sbc $D1CB,X
        bcc LAB_PRG7__d18c
        beq LAB_PRG7__d18c
        sta $87,X
        lda z:DAT_00b7
        ora #$40
        sta z:DAT_00b7
        lda z:ActiveCharIdx
        tax
        jsr DispatchTableCall
        .word FUN_PRG7__d1d6
        .word FUN_PRG7__d1f2
        .word FUN_PRG7__d212
        .word FUN_PRG7__d223
DAT_PRG7__d1cb:
        .byte $10, $08, $10, $10


;============================================================================
; FUN_PRG7__d1cf
;============================================================================
; FUN_PRG7__d1cf (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d1cf:
        lda z:DAT_00b7
        and #$BF
        sta z:DAT_00b7
        rts


;============================================================================
; FUN_PRG7__d1d6
;============================================================================
; FUN_PRG7__d1d6 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d1d6:
        lda z:DAT_009f
        sec
        sbc #$06
        asl
        tax
        lda $D1EA,X
        sta z:DAT_0052
        lda $D1EB,X
        sta z:DAT_0053
        ldy #$05
        rts
DAT_PRG7__d1ea:
        .byte $F0
DAT_PRG7__d1eb:
        .byte $00, $2C, $01, $68, $01, $A4, $01


;============================================================================
; FUN_PRG7__d1f2
;============================================================================
; FUN_PRG7__d1f2 (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d1f2:
        lda #$00
        sta z:DAT_00be
        lda #$40
        sta z:DAT_00b7
        lda z:DAT_00b6
        and #$FD
        sta z:DAT_00b6
        ror
        lda #$80
        bcc LAB_PRG7__d206
        lsr
LAB_PRG7__d206:
        sta z:DAT_00b9
        ldx z:ActiveCharIdx
        lda $C434,X
        sta z:DAT_00bd
        ldy #$01
        rts


;============================================================================
; FUN_PRG7__d212
;============================================================================
; FUN_PRG7__d212 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d212:
        lda #$60
        sta z:DAT_0043
LAB_PRG7__d216:
        lda #$40
        sta z:DAT_00b7
        lda z:DAT_00b6
        and #$FD
        sta z:DAT_00b6
        ldy #$05
        rts


;============================================================================
; FUN_PRG7__d223
;============================================================================
; FUN_PRG7__d223 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d223:
        lda #$00
        sta z:DAT_00be
        jmp LAB_PRG7__d216


;============================================================================
; FUN_PRG7__d22a
;============================================================================
; FUN_PRG7__d22a (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d22a:
        lda z:Joy1State
        and #$F0
        sta z:DAT_00b9
        lda z:ActiveCharIdx
        cmp #$03
        beq LAB_PRG7__d23a
        cmp #$07
        bne LAB_PRG7__d24c
LAB_PRG7__d23a:
        bit z:DAT_00b9
        bmi LAB_PRG7__d247
        bvc LAB_PRG7__d24c
        lda z:DAT_00b6
        ror
        bcc LAB_PRG7__d24e
        bcs LAB_PRG7__d24c
LAB_PRG7__d247:
        lda z:DAT_00b6
        ror
        bcs LAB_PRG7__d24d
LAB_PRG7__d24c:
        clc
LAB_PRG7__d24d:
        rts
LAB_PRG7__d24e:
        sec
        rts
LAB_PRG7__d250:
        lda z:ActiveCharIdx
        cmp #$07
        beq LAB_PRG7__d261
        lda #$90
        sta z:DAT_00b7
        lda #$00
        sta z:DAT_00be
        ldy #$0B
        rts
LAB_PRG7__d261:
        lda #$01
        ora z:DAT_00b9
        sta z:DAT_00b9
        jmp LAB_PRG7__d26f


;============================================================================
; FUN_PRG7__d26a
;============================================================================
; FUN_PRG7__d26a (size 257)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d26a:
        jsr FUN_PRG7__d22a
        bcs LAB_PRG7__d250
LAB_PRG7__d26f:
        jsr FUN_PRG7__c97b
        ldx z:ActiveCharIdx
        ldy $C42C,X
        sty z:DAT_00bb
        sty z:DAT_00ad
        lda z:ActiveCharIdx
        cmp #$07
        beq LAB_PRG7__d284
        jmp FUN_PRG7__d17e
LAB_PRG7__d284:
        lda z:DAT_00bb
        cmp #$18
        bcs LAB_PRG7__d2a4
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG7__d2a2
        lda z:Joy1State
        and #$01
        bne LAB_PRG7__d2a4
        inc z:DAT_00ba
        lda #$2F
        sec
        sbc z:DAT_00bb
        sta z:DAT_00bb
        jmp LAB_PRG7__d2a4
LAB_PRG7__d2a2:
        inc z:DAT_00bb
LAB_PRG7__d2a4:
        inc z:DAT_00bb
        lda #$2F
        cmp z:DAT_00bb
        bcs LAB_PRG7__d2ae
        sta z:DAT_00bb
LAB_PRG7__d2ae:
        lda z:DAT_00bb
        cmp #$2F
        bcs LAB_PRG7__d322
        lda z:DAT_00b9
        bmi LAB_PRG7__d2dc
        rol
        bmi LAB_PRG7__d2cb
        rol
        bmi LAB_PRG7__d2e9
        rol
        bmi LAB_PRG7__d2f8
        lda z:DAT_00b6
        and #$01
        beq LAB_PRG7__d2d8
        bit z:Joy1State
        bvc LAB_PRG7__d30b
LAB_PRG7__d2cb:
        jsr FUN_PRG7__d121
        lda z:Joy1State
        and #$C0
        beq LAB_PRG7__d30e
        bmi LAB_PRG7__d30b
        bpl LAB_PRG7__d305
LAB_PRG7__d2d8:
        bit z:Joy1State
        bpl LAB_PRG7__d30b
LAB_PRG7__d2dc:
        jsr FUN_PRG7__d131
        lda z:Joy1State
        and #$C0
        beq LAB_PRG7__d30e
        bpl LAB_PRG7__d30b
        bmi LAB_PRG7__d305
LAB_PRG7__d2e9:
        jsr FUN_PRG7__d114
        lda z:Joy1State
        and #$30
        beq LAB_PRG7__d30e
        cmp #$20
        bne LAB_PRG7__d30b
        beq LAB_PRG7__d305
LAB_PRG7__d2f8:
        jsr FUN_PRG7__d107
        lda z:Joy1State
        and #$30
        beq LAB_PRG7__d30e
        cmp #$10
        bne LAB_PRG7__d30b
LAB_PRG7__d305:
        jsr FUN_PRG7__c8f3
        jmp LAB_PRG7__d30e
LAB_PRG7__d30b:
        jsr FUN_PRG7__cb86
LAB_PRG7__d30e:
        lda z:DAT_00bb
        cmp #$18
        bcc LAB_PRG7__d319
        lda #$2F
        sec
        sbc z:DAT_00bb
LAB_PRG7__d319:
        sec
        sbc z:DAT_00ad
        sta z:DAT_00ac
        beq LAB_PRG7__d322
        bcs LAB_PRG7__d360
LAB_PRG7__d322:
        lda #$00
        sta z:DAT_00ac
        lda #$00
        jsr FUN_PRG7__ddeb
        beq LAB_PRG7__d334
        cmp #$03
        beq LAB_PRG7__d334
        ldy #$0A
        rts
LAB_PRG7__d334:
        lda z:DAT_00b6
        and #$FD
        sta z:DAT_00b6
        and #$60
        bne LAB_PRG7__d341
        jmp LAB_PRG7__d182
LAB_PRG7__d341:
        bit z:DAT_00b6
        bvc LAB_PRG7__d360
        lda z:ActiveCharIdx
        bne LAB_PRG7__d354
        lda a:DAT_02b0
        bne LAB_PRG7__d354
        inc a:DAT_02b0
        jsr FUN_PRG7__d3a5
LAB_PRG7__d354:
        lda #$20
        sta z:DAT_0041
        lda #$5D
        jsr FUN_PRG7__ebf7
        jmp FUN_PRG7__d38a
LAB_PRG7__d360:
        ldy #$08
        lda z:DAT_00b6
        and #$08
        bne LAB_PRG7__d36a
        ldy #$02
LAB_PRG7__d36a:
        rts


;============================================================================
; FUN_PRG7__d36b
;============================================================================
; FUN_PRG7__d36b (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d36b:
        dec z:DAT_00be
        bne LAB_PRG7__d378
        lda z:DAT_00b6
        and #$DF
        sta z:DAT_00b6
        ldy #$07
        rts
LAB_PRG7__d378:
        lda z:DAT_00be
        cmp #$08
        bcc LAB_PRG7__d384
        jsr FUN_PRG7__d0fd
        ldy #$07
        rts
LAB_PRG7__d384:
        jsr FUN_PRG7__cb4f
        ldy #$07
        rts


;============================================================================
; FUN_PRG7__d38a
;============================================================================
; FUN_PRG7__d38a (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d38a:
        jsr FUN_PRG7__cb4f
        lda z:DAT_0041
        cmp #$04
        bne LAB_PRG7__d3a2
        lda z:DAT_0053
        bpl LAB_PRG7__d39f
        lda #$1E
        sta z:DAT_0052
        lda #$00
        sta z:DAT_0053
LAB_PRG7__d39f:
        jsr FUN_PRG7__cb66
LAB_PRG7__d3a2:
        ldy #$06
        rts


;============================================================================
; FUN_PRG7__d3a5
;============================================================================
; FUN_PRG7__d3a5 (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d3a5:
        lda z:DAT_00ae
        sta a:DAT_0467
        lda z:DAT_00b0
        sta a:DAT_046f
        lda z:DAT_00b2
        sta a:DAT_0477
        lda z:DAT_00b4
        sta a:DAT_047f
        lda #$30
        sta a:PaletteMailbox2
        lda #$80
        sta a:DAT_043f
        lda #$01
        sta a:DAT_0447
        rts


;============================================================================
; FUN_PRG7__d3c9
;============================================================================
; FUN_PRG7__d3c9 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d3c9:
        pha
        jsr FUN_PRG7__e6bb
        sta z:GameStateTablePtr
        pla
        and #$1F
        lsr
        lsr
        lsr
        lsr
        sta z:GameStateTablePtrHi
        lda #$06


;============================================================================
; FUN_PRG7__d3da
;============================================================================
; FUN_PRG7__d3da (size 53)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d3da:
        sta z:DispatchTargetPtrHi
        lda z:GameStateTablePtr
        beq LAB_PRG7__d3ee
        lda #$10
LAB_PRG7__d3e2:
        sta $0520,X
        inx
        dec z:DispatchTargetPtrHi
        beq LAB_PRG7__d406
        dec z:GameStateTablePtr
        bne LAB_PRG7__d3e2
LAB_PRG7__d3ee:
        lda z:GameStateTablePtrHi
        beq LAB_PRG7__d3fc
        ora #$10
        sta $0520,X
        inx
        dec z:DispatchTargetPtrHi
        beq LAB_PRG7__d406
LAB_PRG7__d3fc:
        lda #$12
LAB_PRG7__d3fe:
        sta $0520,X
        inx
        dec z:DispatchTargetPtrHi
        bne LAB_PRG7__d3fe
LAB_PRG7__d406:
        stx z:PpuCmdLength
        lda #$00
        sta $0520,X
        clc
        rts


;============================================================================
; FUN_PRG7__d40f
;============================================================================
; FUN_PRG7__d40f (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d40f:
        ldx #$07
LAB_PRG7__d411:
        lda z:DAT_002f,X
        sta $0140,X
        lda #$00
        sta z:DAT_002f,X
        dex
        bpl LAB_PRG7__d411
        ldx #$09
LAB_PRG7__d41f:
        lda z:DAT_00ae,X
        sta $0148,X
        dex
        bpl LAB_PRG7__d41f
        rts


;============================================================================
; LoadRoundDefaults
;============================================================================
; LoadRoundDefaults (size 20)
;
; $0140-$0147→$2F-$36、$0148-$0151→$AE-$B7， SyncPrevParams（）
;
;============================================================================

LoadRoundDefaults:
        ldx #$07
LAB_PRG7__d42a:
        lda $0140,X
        sta z:DAT_002f,X
        dex
        bpl LAB_PRG7__d42a
        ldx #$09
LAB_PRG7__d434:
        lda $0148,X
        sta z:DAT_00ae,X
        dex
        bpl LAB_PRG7__d434


;============================================================================
; SyncPrevParams
;============================================================================
; SyncPrevParams (size 33)
;
; Scroll params prev=cur：$30=$2F $32=$31 $34=$33 $36=$35 $AF=$AE $B1=$B0 $B3=$B2 $B5=$B4
;
;============================================================================

SyncPrevParams:
        lda z:DAT_002f
        sta z:DAT_0030
        lda z:DAT_0031
        sta z:DAT_0032
        lda z:DAT_0033
        sta z:DAT_0034
        lda z:DAT_0035
        sta z:DAT_0036
        lda z:DAT_00ae
        sta z:DAT_00af
        lda z:DAT_00b0
        sta z:DAT_00b1
        lda z:DAT_00b2
        sta z:DAT_00b3
        lda z:DAT_00b4
        sta z:DAT_00b5
        rts


;============================================================================
; JmpTbl_Unk_D45D
;============================================================================
; JmpTbl_Unk_D45D (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_D45D:
        lda a:DAT_02af


;============================================================================
; JmpTbl_ApplyPalettePreset
;============================================================================
; JmpTbl_ApplyPalettePreset (size 33)
;
; Palette preset command executor： ROM 3 bytespalette（for player/scene special color group）。
;
; INPUTS:
;     Condition: $C8.7=0 when set；bank=$80 → $80AA 。
;
;============================================================================

JmpTbl_ApplyPalettePreset:
        bit z:GameModeFlags
        bmi LAB_PRG7__d480
        asl
        asl
        asl
        tay
        lda $C101,Y
        asl
        asl
        tax
        lda $C102,Y
        sta $0511,X
        lda $C103,Y
        sta $0512,X
        lda $C104,Y
        sta $0513,X
LAB_PRG7__d480:
        rts


;============================================================================
; StepPaletteFade
;============================================================================
; StepPaletteFade (size 91)
;
; fade instep(every 4 frames)：$0500+X toward target($010A+X)±$10；$235.7=fade direction；
; when counter expires $57=$235 request screen switchandvia DispatchGameState jump
;
;============================================================================

StepPaletteFade:
        dec a:FadeStepCounter
        lda a:FadeStepCounter
        and #$03
        bne LAB_PRG7__d4b5
        lda a:FadeStepCounter
        lsr
        lsr
        tay
        ldx #$1F
        lda a:FadeTargetState
        bmi LAB_PRG7__d4b6
LAB_PRG7__d498:
        lda $0500,X
        cmp $010A,X
        beq LAB_PRG7__d4b2
        cpy #$03
        bne LAB_PRG7__d4ac
        lda $010A,X
        and #$0F
        jmp LAB_PRG7__d4af
LAB_PRG7__d4ac:
        clc
        adc #$10
LAB_PRG7__d4af:
        sta $0500,X
LAB_PRG7__d4b2:
        dex
        bpl LAB_PRG7__d498
LAB_PRG7__d4b5:
        rts
LAB_PRG7__d4b6:
        lda $0500,X
        cmp #$0F
        beq LAB_PRG7__d4ca
        lda $0500,X
        sec
        sbc #$10
        bpl LAB_PRG7__d4c7
        lda #$0F
LAB_PRG7__d4c7:
        sta $0500,X
LAB_PRG7__d4ca:
        dex
        bpl LAB_PRG7__d4b6
        lda a:FadeStepCounter
        bne LAB_PRG7__d50f
        lda a:FadeTargetState
        sta z:MainLoopState
        and #$0F
        jsr DispatchTableCall
        .word LAB_PRG7__d50f
        .word LAB_PRG7__d50f
        .word FUN_PRG7__d510
        .word LAB_PRG7__d514
        .word FUN_PRG7__d4fc
        .word FUN_PRG7__d4fc
        .word FUN_PRG7__d4fc
        .word LAB_PRG7__d50f
        .word LAB_PRG7__d518
        .word FUN_PRG7__d53b
        .word LAB_PRG7__d51c
        .word LAB_PRG7__d520
        .word LAB_PRG7__d50f
        .word LAB_PRG7__d50f
        .word LAB_PRG7__d524
        .word LAB_PRG7__d50f


;============================================================================
; FUN_PRG7__d4fc
;============================================================================
; FUN_PRG7__d4fc (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d4fc:
        lda z:NmiState
        and #$F0
        cmp #$40
        bne LAB_PRG7__d50f
        jsr FUN_PRG7__d40f
        ldx a:DAT_021f
        lda $D544,X
        sta z:NmiState
LAB_PRG7__d50f:
        rts


;============================================================================
; FUN_PRG7__d510
;============================================================================
; FUN_PRG7__d510 (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d510:
        lda #$20
        bne LAB_PRG7__d526
LAB_PRG7__d514:
        lda #$30
        bne LAB_PRG7__d526
LAB_PRG7__d518:
        lda #$80
        bne LAB_PRG7__d526
LAB_PRG7__d51c:
        lda #$A0
        bne LAB_PRG7__d526
LAB_PRG7__d520:
        lda #$B0
        bne LAB_PRG7__d526
LAB_PRG7__d524:
        lda #$E0
LAB_PRG7__d526:
        sta z:GameStateTablePtr
        lda z:NmiState
        and #$F0
        cmp z:GameStateTablePtr
        beq LAB_PRG7__d50f
        lda z:GameStateTablePtr
        sta z:NmiState
        lda #$00
        sta z:PhaseIndex
        jmp FUN_PRG7__d40f


;============================================================================
; FUN_PRG7__d53b
;============================================================================
; FUN_PRG7__d53b (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d53b:
        lda #$90
        cmp z:NmiState
        bcc LAB_PRG7__d543
        sta z:NmiState
LAB_PRG7__d543:
        rts
DAT_PRG7__d544:
        .byte $70, $60, $50


;============================================================================
; InitPaletteFade
;============================================================================
; InitPaletteFade (size 22)
;
; $0500-$051F all $0F(black)；$235=0；$236=$10
;
;============================================================================

InitPaletteFade:
        ldx #$1F
        lda #$0F
LAB_PRG7__d54b:
        sta $0500,X
        dex
        bpl LAB_PRG7__d54b
        lda #$00
LAB_PRG7__d553:
        sta a:FadeTargetState
        lda #$10
        sta a:FadeStepCounter
        sec
        rts


;============================================================================
; FUN_PRG7__d55d
;============================================================================
; FUN_PRG7__d55d (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d55d:
        ldx z:ActiveCharIdx


;============================================================================
; FUN_PRG7__d55f
;============================================================================
; FUN_PRG7__d55f (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d55f:
        lda $C0E2,X
        sta a:DAT_0503
        rts


;============================================================================
; FUN_PRG7__d566
;============================================================================
; FUN_PRG7__d566 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d566:
        pha
        lda #$36
        sta z:GameStateTablePtr
        lda #$D7
        sta z:GameStateTablePtrHi
        lda #$02
        sta z:AudioMode
        pla
        jmp FUN_PRG7__e72d


;============================================================================
; FUN_PRG7__d577
;============================================================================
; FUN_PRG7__d577 (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d577:
        lda z:SceneId
        cmp #$03
        bne LAB_PRG7__d592
        lda z:ScriptOffset
        cmp #$05
        bne LAB_PRG7__d592
        lda z:DAT_00b0
        cmp #$01
        beq LAB_PRG7__d58d
        cmp #$03
        bne LAB_PRG7__d592
LAB_PRG7__d58d:
        lda #$02
        jmp FUN_PRG7__d566
LAB_PRG7__d592:
        rts


;============================================================================
; FUN_PRG7__d593
;============================================================================
; FUN_PRG7__d593 (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d593:
        lda a:DAT_023b
        bmi LAB_PRG7__d5bd
        jsr GetSceneDataPtr
        ldy z:ScriptOffset
        lda ($14),Y
        and #$20
        beq LAB_PRG7__d5bd
        lda z:DAT_003d
        and #$03
        bne LAB_PRG7__d5bd
        lda a:DAT_050d
        pha
        lda a:DAT_050e
        sta a:DAT_050d
        lda a:DAT_050f
        sta a:DAT_050e
        pla
        sta a:DAT_050f
LAB_PRG7__d5bd:
        rts


;============================================================================
; JmpTbl_Unk_D5BE
;============================================================================
; JmpTbl_Unk_D5BE (size 40)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_D5BE:
        lda a:DAT_0209
        and #$1F
        sta z:ScriptOffset
        ldx #$8A
        lda a:DAT_0209
        bmi LAB_PRG7__d5db
        ldx #$8B
        rol
        bmi LAB_PRG7__d5df
        ldx #$81
        rol
        bpl LAB_PRG7__d5db
        jsr FUN_PRG7__d9d6
        ldx #$83
LAB_PRG7__d5db:
        txa
        jmp LAB_PRG7__d553
LAB_PRG7__d5df:
        lda #$01
        sta a:DAT_023a
        bne LAB_PRG7__d5db


;============================================================================
; FUN_PRG7__d5e6
;============================================================================
; FUN_PRG7__d5e6 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d5e6:
        jsr FUN_PRG7__d661
        ldy z:ScriptOffset
        lda ($00),Y
        and #$40
        bne LAB_PRG7__d5fc
        jsr FUN_PRG7__d673
        ldy #$00
        lda ($02),Y
        cmp z:DAT_00b0
        beq LAB_PRG7__d650
LAB_PRG7__d5fc:
        clc
        rts


;============================================================================
; FUN_PRG7__d5fe
;============================================================================
; FUN_PRG7__d5fe (size 99)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d5fe:
        jsr FUN_PRG7__d661
        ldy z:ScriptOffset
        lda ($00),Y
        bmi LAB_PRG7__d5fc
        and #$40
        beq LAB_PRG7__d5fc
        jsr FUN_PRG7__d673
        ldy #$00
LAB_PRG7__d610:
        lda ($02),Y
        bmi LAB_PRG7__d5fc
        cmp z:DAT_00b0
        beq LAB_PRG7__d650
        iny
        iny
        iny
        bne LAB_PRG7__d610
LAB_PRG7__d61d:
        bit z:GameModeFlags
        bmi LAB_PRG7__d5fc
        jsr FUN_PRG7__d684
        ldy z:ScriptOffset
        lda ($00),Y
        and #$40
        bne LAB_PRG7__d5fc
        beq LAB_PRG7__d63d
LAB_PRG7__d62e:
        bit z:GameModeFlags
        bmi LAB_PRG7__d5fc
        jsr FUN_PRG7__d684
        ldy z:ScriptOffset
        lda ($00),Y
        and #$40
        beq LAB_PRG7__d5fc
LAB_PRG7__d63d:
        lda ($00),Y
        bmi LAB_PRG7__d5fc
        and #$1F
        sta z:DAT_0000
        asl
        clc
        adc z:DAT_0000
        tay
        lda ($02),Y
        cmp z:DAT_00b4
        bne LAB_PRG7__d5fc
LAB_PRG7__d650:
        iny
        lda ($02),Y
        sta a:ScriptPosMirror
        iny
        lda ($02),Y
        sta a:DAT_0209
        jsr JmpTbl_Unk_D5BE
        sec
        rts


;============================================================================
; FUN_PRG7__d661
;============================================================================
; FUN_PRG7__d661 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d661:
        jsr FUN_PRG7__d72a
        lda z:SceneId
        asl
        tay
        lda $80B8,Y
        sta z:DAT_0000
        lda $80B9,Y
        sta z:DAT_0001
        rts


;============================================================================
; FUN_PRG7__d673
;============================================================================
; FUN_PRG7__d673 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d673:
        lda ($00),Y
        and #$1F
        asl
        tay
        lda $80E0,Y
        sta z:DAT_0002
        lda $80E1,Y
        sta z:DAT_0003
        rts


;============================================================================
; FUN_PRG7__d684
;============================================================================
; FUN_PRG7__d684 (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d684:
        jsr FUN_PRG7__d72a
        lda z:SceneId
        asl
        tay
        lda $80C0,Y
        sta z:DAT_0000
        lda $80C1,Y
        sta z:DAT_0001
        lda $80C8,Y
        sta z:DAT_0002
        lda $80C9,Y
        sta z:DAT_0003
        rts


;============================================================================
; FUN_PRG7__d6a0
;============================================================================
; FUN_PRG7__d6a0 (size 138)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d6a0:
        bit z:GameModeFlags
        bpl LAB_PRG7__d6a7
        jmp LAB_PRG7__d728
LAB_PRG7__d6a7:
        jsr FUN_PRG7__d72a
        lda z:SceneId
        asl
        tax
        lda $80B0,X
        sta z:GameStateTablePtr
        lda $80B1,X
        sta z:GameStateTablePtrHi
        lda z:ScriptOffset
        asl
        tay
        lda ($14),Y
        sta z:DAT_0000
        iny
        lda ($14),Y
        sta z:DAT_0001
        ldy #$00
LAB_PRG7__d6c7:
        lda ($00),Y
        bmi LAB_PRG7__d728
        tax
        iny
        lda ($00),Y
        and #$0F
        cmp z:DAT_00b0
        bne LAB_PRG7__d721
        lda ($00),Y
        lsr
        lsr
        lsr
        lsr
        and #$0F
        cmp z:DAT_00b4
        bne LAB_PRG7__d721
        iny
        lda ($00),Y
        iny
        cmp z:DAT_00b2
        bne LAB_PRG7__d723
        lda ($00),Y
        sec
        sbc z:DAT_00ae
        bcs LAB_PRG7__d6f3
        jsr FUN_PRG7__e6b5
LAB_PRG7__d6f3:
        cmp #$10
        bcs LAB_PRG7__d723
        cpx #$02
        beq LAB_PRG7__d6ff
        cpx #$0C
        bne LAB_PRG7__d704
LAB_PRG7__d6ff:
        lda a:DAT_0259
        bpl LAB_PRG7__d728
LAB_PRG7__d704:
        lda $020B,X
        bmi LAB_PRG7__d70e
        beq LAB_PRG7__d728
        dec $020B,X
LAB_PRG7__d70e:
        iny
        lda ($00),Y
        sta a:DAT_020a
        and #$3F
        sta a:ScriptPosMirror
        iny
        lda ($00),Y
        sta a:DAT_0209
        sec
        rts
LAB_PRG7__d721:
        iny
        iny
LAB_PRG7__d723:
        iny
        iny
        iny
        bne LAB_PRG7__d6c7
LAB_PRG7__d728:
        clc
        rts


;============================================================================
; FUN_PRG7__d72a
;============================================================================
; FUN_PRG7__d72a (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d72a:
        lda #$02
        bne LAB_PRG7__d730


;============================================================================
; FUN_PRG7__d72e
;============================================================================
; FUN_PRG7__d72e (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d72e:
        lda #$05
LAB_PRG7__d730:
        sta a:TargetPrgBank
        jmp RestorePrgBank
        .byte $CC, $21, $48, $D7, $04, $0A, $CE, $21
        .byte $70, $D7, $02, $0A, $0F, $23, $84, $D7
        .byte $04, $06, $00, $00, $B4, $B5, $00, $00
        .byte $B7, $03, $00, $00, $B7, $03, $00, $00
        .byte $B7, $03, $00, $00, $B7, $C9, $00, $00
        .byte $B7, $CA, $00, $00, $B7, $03, $00, $00
        .byte $B7, $03, $00, $00, $B7, $03, $75, $75
        .byte $B7, $03, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $75, $75, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $03, $01
DAT_PRG7__d7a6:
        .byte $02
DAT_PRG7__d7a7:
        .byte $02, $03, $03, $02, $02, $02, $03
DAT_PRG7__d7ae:
        .byte $01
DAT_PRG7__d7af:
        .byte $02, $02, $01, $01, $02, $06, $03
DAT_PRG7__d7b6:
        .byte $05
DAT_PRG7__d7b7:
        .byte $02, $01, $01, $01, $01
DAT_PRG7__d7bc:
        .byte $06, $04, $05, $05, $06, $06, $05, $05
DAT_PRG7__d7c4:
        .byte $05, $06, $04, $05, $06, $04, $04, $05
DAT_PRG7__d7cc:
        .byte $09, $06, $08, $05, $00, $00, $00, $00
        .byte $80, $01, $01, $01, $01, $01, $01, $01
        .byte $01, $01, $01
DAT_PRG7__d7df:
        .byte $01
DAT_PRG7__d7e0:
        .byte $80
DAT_PRG7__d7e1:
        .byte $00, $02, $01, $00, $00, $02, $00, $02
        .byte $02, $01, $02, $01, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $01, $02, $00
DAT_PRG7__d7f9:
        .byte $12, $0C, $06, $06, $0C, $0C, $12, $12
        .byte $12, $0C, $06, $06, $06, $06, $06, $0C
        .byte $06, $06, $06, $06, $06, $0C, $06, $0C
DAT_PRG7__d811:
        .byte $15
DAT_PRG7__d812:
        .byte $14, $0C, $03, $04, $0A, $15, $09, $02
        .byte $05, $09, $16, $0A, $01, $06, $16, $17
        .byte $0B, $00, $07, $08


;============================================================================
; InitGameStateVars
;============================================================================
; InitGameStateVars (size 62)
;
; clear($56/$57/$22/$73/$520etc)；$4017=$40 disable APU frame IRQ；$00A8=$C0；
; SelectIrqHandler；audio channel init values←$D7A4/$D7AC/$D7B4；$242/$24Aclear
;
;============================================================================

InitGameStateVars:
        lda #$00
        sta z:MainLoopCond1
        sta a:DMC_FREQ
        sta z:SceneMusicEnable
        sta z:MainLoopState
        sta z:GameStatusFlags
        sta z:DAT_002f
        sta z:DAT_0031
        sta z:DAT_0033
        sta z:DAT_0035
        sta z:PhaseIndex
        sta z:BankSwitchCritical
        sta z:PpuCmdLength
        sta a:PpuCmdStream
        sta z:PpuUpdateMode
        sta z:AudioMode
        sta z:SplitModeSelect
        sta a:DAT_021f
        sta a:FadeStepCounter
        sta z:DAT_0081
        sta a:DAT_0253
        sta a:DAT_02b0
        lda #$40
        sta a:JOY2
        lda #$C0
        sta z:DAT_00a8
        jsr SelectIrqHandler


;============================================================================
; JmpTbl_InitScreenFull
;============================================================================
; JmpTbl_InitScreenFull (size 50)
;
; full screen initialization（PRG6 state routines / E12B Called）：clear PPU 、palette upload flag、PPU update mode。
;
;============================================================================

JmpTbl_InitScreenFull:
        lda #$00
        sta z:ActiveCharIdx
        sta a:ScriptPosMirror
        sta a:DAT_0220
        sta a:DAT_0221
        lda #$0F
        sta z:DAT_0080
        ldx #$03
LAB_PRG7__d877:
        lda #$C0
        sta $87,X
        lda $D7A4,X
        sta $8F,X
        lda $D7AC,X
        sta $97,X
        lda $D7B4,X
        sta z:DAT_009f,X
        lda #$00
        sta $0242,X
        sta $024A,X
        dex
        bpl LAB_PRG7__d877
        rts


;============================================================================
; SelectIrqHandler
;============================================================================
; SelectIrqHandler (size 16)
;
; $0037=4(defaultIRQ=tick)；ROM $D7D4 13bytes→$020B
;
;============================================================================

SelectIrqHandler:
        lda #$04
        sta z:IrqHandlerSelect
        ldx #$0C
LAB_PRG7__d89c:
        lda $D7D4,X
        sta $020B,X
        dex
        bpl LAB_PRG7__d89c
        rts


;============================================================================
; LoadSceneScrollSetup
;============================================================================
; LoadSceneScrollSetup (size 112)
;
; Loads scroll parameters from PRG0 scene table based on SceneId.
; Sets current/target X/Y scroll and computes differences.
;
; INPUTS:
;     SceneId ($60), ScriptPosMirror ($208)
;
; OUTPUTS:
;     $2F/$31 = current X, $33/$35 = current Y
;     $AE/$B0 = target X, $B2/$B4 = target Y (bit7=flag)
;     $AA/$AB = target differences
;
; CALLS:
;     RestorePrgBank, SyncPrevParams, CalcTargetDiffX, CalcTargetDiffY
;
; XREFS:
;     RunGameFrame
;
; SEE ALSO:
;     docs/GameScene.md §3.2
;============================================================================

LoadSceneScrollSetup:
        lda #$00
        sta a:TargetPrgBank
        jsr RestorePrgBank
        lda a:DAT_80aa
        sta z:DispatchTargetPtr
        lda a:DAT_80ab
        sta z:DispatchTargetPtrHi
        lda z:SceneId
        asl
        tax
        lda $80AC,X
        sta z:GameStateTablePtr
        lda $80AD,X
        sta z:GameStateTablePtrHi
        ldy a:ScriptPosMirror
        ldx #$00
        lda ($14),Y
        bpl LAB_PRG7__d8d0
        inx
LAB_PRG7__d8d0:
        stx z:DAT_00b6
        and #$7F
        sta z:DispatchArg
        asl
        asl
        adc z:DispatchArg
        tay
        lda #$00
        sta z:DAT_002f
        lda ($16),Y
        and #$0F
        sta z:DAT_0031
        sta z:DAT_00b0
        lda ($16),Y
        jsr GetHighNibble
        sta z:DAT_0035
        iny
        lda ($16),Y
        sta z:DAT_0033
        iny
        lda ($16),Y
        sta z:DAT_00b4
        iny
        lda ($16),Y
        sta z:DAT_00ae
        iny
        lda ($16),Y
        sta z:DAT_00b2
        lda #$00
        sta z:DAT_00ac
        sta z:DAT_00ad
        jsr SyncPrevParams
        jsr CalcTargetDiffX
        sta z:TargetDiffX
        jsr CalcTargetDiffY
        sta z:TargetDiffY
        rts


;============================================================================
; ResetFrameScratch
;============================================================================
; ResetFrameScratch (size 58)
;
; every frameclear。
;
;============================================================================

ResetFrameScratch:
        lda #$00
        sta z:SplitModeSelect
        sta z:NmiState
        sta a:DAT_023b
        sta z:DAT_00bf
        ldx #$B7
        lda #$00
LAB_PRG7__d925:
        sta z:DAT_0000,X
        inx
        cpx #$C0
        bne LAB_PRG7__d925
        sta z:DAT_007e
        sta z:DAT_007f
        sta z:DAT_007c
        sta z:DAT_007d
        sta z:DAT_0040
        sta z:DAT_0041
        sta z:DAT_0042
        sta z:DAT_0043
        sta z:DAT_0044
        sta z:DAT_0045
        sta z:DAT_0046
        sta z:DAT_0047
        ldx #$48
        lda #$FF
LAB_PRG7__d948:
        sta z:DAT_0000,X
        inx
        cpx #$54
        bne LAB_PRG7__d948
        rts


;============================================================================
; ResetFrameTimersApu
;============================================================================
; ResetFrameTimersApu (size 17)
;
; /clear：$3D=0、FrameCounterLo=0、ScrollDirFlags($6A)=0、IrqHandlerSelect=0、$0209=0、SND_CHN($4015)=0。
;
;============================================================================

ResetFrameTimersApu:
        lda #$00
        sta z:DAT_003d
        sta z:FrameCounterLo
        sta z:ScrollDirFlags
        sta z:IrqHandlerSelect
        sta a:DAT_0209
        sta a:SND_CHN
        rts


;============================================================================
; EndFrameClearFlags
;============================================================================
; EndFrameClearFlags (size 25)
;
; end of frameclear：GameStatusFlags($58) preserve bit7()clearrest、MainLoopState=0、PpuCmdLength($74)=0、PpuCmdStream($520)=0、PpuUpdateMode=0、AudioMode=0、NmiReentryLock=0、$0223=0。
;
;============================================================================

EndFrameClearFlags:
        lda z:GameStatusFlags
        and #$80
        sta z:GameStatusFlags
        lda #$00
        sta z:MainLoopState
        sta z:PpuCmdLength
        sta a:PpuCmdStream
        sta z:PpuUpdateMode
        sta z:AudioMode
        sta z:NmiReentryLock
        sta a:DAT_0223
        rts


;============================================================================
; LoadRoundLayout
;============================================================================
; LoadRoundLayout (size 92)
;
; SelectSceneBank thenfrom PRG0 $8090[$C9](or$DF/$E0)fetch，
; 8bytes×ScriptOffset<<3：bounds $6C/$6D/$6F/$70/$71， $62/$63(map chunk table)、$64/$65(palette)、$66/$67(CHRgroup)
;
;============================================================================

LoadRoundLayout:
        ldx #$00
        stx z:DAT_006e
        stx z:LayoutIndex
        jsr SelectSceneBank
        bit z:GameModeFlags
        bpl LAB_PRG7__d993
        ldy z:RoundNumber
        lda $D7F9,Y
        tax
        stx z:LayoutIndex
        ldy #$00
        beq LAB_PRG7__d999
LAB_PRG7__d993:
        lda z:ScriptOffset
        asl
        asl
        asl
        tay
LAB_PRG7__d999:
        lda $8090,X
        sta z:GameStateTablePtr
        lda $8091,X
        sta z:GameStateTablePtrHi
        lda ($14),Y
        sta z:ScrollMapW
        sta z:ScrollXLimit
        dec z:ScrollXLimit
        iny
        lda ($14),Y
        sta z:ScrollMapH
        tax
        dex
        stx z:DAT_0070
        dex
        stx z:ScrollYLimit
        iny
        lda ($14),Y
        sta z:RoundLayoutPtr
        iny
        lda ($14),Y
        sta z:RoundLayoutPtrHi
        iny
        lda ($14),Y
        sta z:RoundPalettePtr
        iny
        lda ($14),Y
        sta z:RoundPalettePtrHi
        iny
        lda ($14),Y
        sta z:RoundChrPtr
        iny
        lda ($14),Y
        sta z:RoundChrPtrHi
        rts


;============================================================================
; FUN_PRG7__d9d6
;============================================================================
; FUN_PRG7__d9d6 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__d9d6:
        lda z:SceneId
        asl
        asl
        clc
        adc z:SceneId
        tax
        stx z:DAT_0010
        lda z:ScriptOffset
        sec
        sbc $D811,X
        clc
        adc z:DAT_0010
        tax
        ldy $D812,X
        sty z:RoundNumber
        lda $D7E1,Y
        sta z:SceneBankAlt
        rts


;============================================================================
; SelectSceneBank
;============================================================================
; SelectSceneBank (size 14)
;
; TargetPrgBank=SceneId($60，$C8.7 =$E0) → RestorePrgBank： PRG to $8000
;
;============================================================================

SelectSceneBank:
        lda z:SceneId
        bit z:GameModeFlags
        bpl LAB_PRG7__d9fd
        lda z:SceneBankAlt
LAB_PRG7__d9fd:
        sta a:TargetPrgBank
        jmp RestorePrgBank


;============================================================================
; JmpTbl_LoadRoundUiColors
;============================================================================
; JmpTbl_LoadRoundUiColors (size 35)
;
; by $C9*3 from $C340 3to $519/$51A/$51E and $123/$124/$128
;
;============================================================================

JmpTbl_LoadRoundUiColors:
        lda z:RoundNumber
        asl
        clc
        adc z:RoundNumber
        tax
        lda $C340,X
        sta a:DAT_0519
        sta a:DAT_0123
        lda $C341,X
        sta a:DAT_051a
        sta a:DAT_0124
        lda $C342,X
        sta a:DAT_051e
        sta a:DAT_0128
        rts
DAT_PRG7__da26:
        .byte $80, $00, $00, $00, $01, $80, $80, $80
        .byte $05, $02, $00, $80, $80, $80, $80, $80
        .byte $00, $00, $00, $03, $03, $01, $80, $04
        .byte $80, $04, $00, $00, $04, $80, $04, $04
        .byte $07, $07, $80, $80, $08, $08, $80, $80
        .byte $80, $80, $09, $09, $00, $80, $80, $80
DAT_PRG7__da56:
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $0A, $80, $0B, $80, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $80, $0C, $80, $80
        .byte $80, $0C, $80, $0D, $80, $80, $0C, $80
        .byte $0E, $0F, $80, $11, $11, $11, $80, $80
        .byte $80, $80, $80, $80, $0D, $10, $80, $80
DAT_PRG7__da86:
        .byte $FE
DAT_PRG7__da87:
        .byte $F0
DAT_PRG7__da88:
        .byte $30
DAT_PRG7__da89:
        .byte $06, $FE, $F0, $20, $06, $FE, $F0, $28
        .byte $06, $00, $F0, $20, $08, $FE, $00, $18
        .byte $06, $FE, $F4, $30, $06, $FE, $F0, $30
        .byte $06, $FE, $F0, $30, $06, $00, $00, $20
        .byte $08, $00, $00, $68, $0C, $18, $D5, $08
        .byte $04, $18, $D0, $08, $04, $18, $E0, $08
        .byte $04, $18, $E0, $08, $06, $F9, $BE, $12
        .byte $07, $20, $E0, $08, $0C, $14, $D0, $10
        .byte $04, $00, $00, $20, $08

; ----- JmpTbl_Unk_DACE_PRG72 (size 48) -----
JmpTbl_Unk_DACE_PRG72:
        pha
        ldx z:ActiveCharIdx
        lda $97,X
        sta z:DispatchTargetPtrHi
        pla
        jsr JmpTbl_Unk_DD0D
        tay
        sta a:DAT_0221
        lda $87,X
        beq LAB_PRG7__daee
LAB_PRG7__dae1:
        dec $87,X
        lda $87,X
        beq LAB_PRG7__daf4
        cmp #$30
        beq LAB_PRG7__daf4
        dey
        bne LAB_PRG7__dae1
LAB_PRG7__daee:
        lda #$00
        sta a:DAT_0221
        rts
LAB_PRG7__daf4:
        lda #$00
        sta a:DAT_0221
        lda #$88
        jmp LAB_PRG7__d553


;============================================================================
; JmpTbl_Unk_DAFE
;============================================================================
; JmpTbl_Unk_DAFE (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DAFE:
        sta a:DAT_0241
        lda z:DAT_0051
        bpl LAB_PRG7__db1a
        lda z:DAT_0043
        cmp #$0A
        bcc LAB_PRG7__db1a
        ldy z:DAT_00a9
        lda $DA56,Y
        bmi LAB_PRG7__db1a
        jsr FUN_PRG7__db8b
        jsr JmpTbl_Unk_DCB7
        bcs LAB_PRG7__db1c
LAB_PRG7__db1a:
        clc
        rts
LAB_PRG7__db1c:
        lda a:DAT_0241
        cmp #$18
        bcc JmpTbl_Unk_DB24
        rts


;============================================================================
; JmpTbl_Unk_DB24
;============================================================================
; JmpTbl_Unk_DB24 (size 48)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DB24:
        txa
        pha
        ldx z:ActiveCharIdx
        lda a:DAT_0241
        cmp #$18
        bcc LAB_PRG7__db34
        lda a:DAT_030e
        bne LAB_PRG7__db3d
LAB_PRG7__db34:
        asl
        asl
        asl
        tay
        lda $C106,Y
        beq LAB_PRG7__db50
LAB_PRG7__db3d:
        clc
        adc $024A,X
        sta $024A,X
        sec
        sbc $C078,X
        bmi LAB_PRG7__db50
        sta $024A,X
        jsr JmpTbl_Unk_DB54
LAB_PRG7__db50:
        pla
        tax
        sec
        rts


;============================================================================
; JmpTbl_Unk_DB54
;============================================================================
; JmpTbl_Unk_DB54 (size 46)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DB54:
        lda #$3B
        jsr FUN_PRG7__ebf7
        ldx z:ActiveCharIdx
JmpTbl_Unk_DB5B:
        lda $0242,X
        eor #$01
        sta $0242,X
        beq LAB_PRG7__db78
        lda $8F,X
        cmp $D7BC,X
        bcs LAB_PRG7__db6e
        inc $8F,X
LAB_PRG7__db6e:
        lda z:DAT_009f,X
        cmp $D7CC,X
        bcs LAB_PRG7__db81
        inc z:DAT_009f,X
        rts
LAB_PRG7__db78:
        lda $97,X
        cmp $D7C4,X
        bcs LAB_PRG7__db81
        inc $97,X
LAB_PRG7__db81:
        rts


;============================================================================
; JmpTbl_Unk_DB82
;============================================================================
; JmpTbl_Unk_DB82 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DB82:
        ldy z:DAT_00a9
        lda $DA26,Y
        bpl FUN_PRG7__db8b
        clc
        rts


;============================================================================
; FUN_PRG7__db8b
;============================================================================
; FUN_PRG7__db8b (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__db8b:
        asl
        asl
        tay
        lda $DA86,Y
        pha
        lda z:DAT_00b6
        ror
        bcc LAB_PRG7__db9c
        pla
        jsr FUN_PRG7__e6b5
        pha
LAB_PRG7__db9c:
        pla
        clc
        adc z:TargetDiffX
        sta z:DAT_00c5
        lda $DA87,Y
        clc
        adc z:TargetDiffY
        sta z:DAT_00c4
        lda $DA88,Y
        sta z:DAT_00c6
        lda $DA89,Y
        sta z:DAT_00c7
        sec
        rts


;============================================================================
; JmpTbl_Unk_DBB6
;============================================================================
; JmpTbl_Unk_DBB6 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DBB6:
        lda a:DAT_0329
        ror
        lda #$80
        bcc LAB_PRG7__dbbf
        lsr
LAB_PRG7__dbbf:
        sta z:DAT_0082
        lda #$0B
        cmp z:DAT_0047
        bcs JmpTbl_Unk_DBC8
        rts


;============================================================================
; JmpTbl_Unk_DBC8
;============================================================================
; JmpTbl_Unk_DBC8 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DBC8:
        ldy a:DAT_0319
        lda $DA56,Y
        jmp LAB_PRG7__dbdb


;============================================================================
; JmpTbl_Unk_DBD1
;============================================================================
; JmpTbl_Unk_DBD1 (size 60)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DBD1:
        lda z:DAT_0051
        bpl LAB_PRG7__dbdd
        ldy a:DAT_0319
        lda $DA26,Y
LAB_PRG7__dbdb:
        bpl LAB_PRG7__dbdf
LAB_PRG7__dbdd:
        clc
        rts
LAB_PRG7__dbdf:
        asl
        asl
        tay
        lda $DA86,Y
        pha
        lda a:DAT_0329
        ror
        bcc LAB_PRG7__dbf1
        pla
        jsr FUN_PRG7__e6b5
        pha
LAB_PRG7__dbf1:
        pla
        clc
        adc a:DAT_031b
        sta z:DAT_00c1
        lda $DA87,Y
        clc
        adc a:DAT_031d
        sta z:DAT_00c0
        lda $DA88,Y
        sta z:DAT_00c2
        lda $DA89,Y
        sta z:DAT_00c3
        sec
        rts


;============================================================================
; JmpTbl_Unk_DC0D
;============================================================================
; JmpTbl_Unk_DC0D (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DC0D:
        sta a:DAT_023f
        jsr FUN_PRG7__dc9b
        bcs JmpTbl_Unk_DC16
        rts


;============================================================================
; JmpTbl_Unk_DC16
;============================================================================
; JmpTbl_Unk_DC16 (size 129)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DC16:
        lda z:DAT_0082
        sta z:DAT_00b9
        lda #$08
        sta z:DAT_00bd
        lda #$00
        sta z:DAT_00b7
        sta a:DAT_0311
        ldy z:ActiveCharIdx
        lda $0097,Y
        sta z:DispatchTargetPtrHi
        lda a:DAT_023f
        jsr JmpTbl_Unk_DD0D
        sta a:DAT_0221
        cmp #$10
        bcs LAB_PRG7__dc6d
        inc z:DAT_0083
        lda z:DAT_0083
        cmp #$03
        bcs LAB_PRG7__dc6d
        ldy z:ActiveCharIdx
        lda $0087,Y
        sec
        sbc a:DAT_0221
        beq LAB_PRG7__dc6d
        bcc LAB_PRG7__dc6d
        sta z:GameStateTablePtr
        lda #$30
        cmp $0087,Y
        bcs LAB_PRG7__dc5f
        lda z:GameStateTablePtr
        cmp #$30
        beq LAB_PRG7__dc6d
        bcc LAB_PRG7__dc6d
LAB_PRG7__dc5f:
        lda z:DAT_00b6
        and #$01
        ora #$20
        sta z:DAT_00b6
        lda #$10
        sta z:DAT_00be
        sec
        rts
LAB_PRG7__dc6d:
        lda #$00
        sta z:DAT_0083
        sta z:DAT_00ba
        lda z:DAT_00b6
        and #$01
        ora #$42
        sta z:DAT_00b6
        bit z:GameModeFlags
        bpl LAB_PRG7__dc8f
        lda a:DAT_0221
        sec
        sbc #$10
        lsr
        lsr
        and #$03
        tax
        lda $DC97,X
        bne LAB_PRG7__dc91
LAB_PRG7__dc8f:
        lda #$0C
LAB_PRG7__dc91:
        sta z:DAT_00bb
        sta z:DAT_00ad
        sec
        rts
DAT_PRG7__dc97:
        .byte $12, $10
DAT_PRG7__dc99:
        .byte $0E, $0C


;============================================================================
; FUN_PRG7__dc9b
;============================================================================
; FUN_PRG7__dc9b (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__dc9b:
        lda z:DAT_0053
        bpl LAB_PRG7__dcb5
        lda z:GameStatusFlags
        bmi LAB_PRG7__dcb5
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG7__dcb5
        bit z:DAT_00b7
        bvs LAB_PRG7__dcb5
        jsr JmpTbl_Unk_DB82
        bcc LAB_PRG7__dcb5
        jmp JmpTbl_Unk_DCB7
LAB_PRG7__dcb5:
        clc
        rts


;============================================================================
; JmpTbl_Unk_DCB7
;============================================================================
; JmpTbl_Unk_DCB7 (size 45)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DCB7:
        lda z:DAT_00c0
        sec
        sbc z:DAT_00c4
        bcs LAB_PRG7__dcc7
        jsr FUN_PRG7__e6b5
        cmp z:DAT_00c6
        bcs LAB_PRG7__dce2
        bcc LAB_PRG7__dccb
LAB_PRG7__dcc7:
        cmp z:DAT_00c2
        bcs LAB_PRG7__dce2
LAB_PRG7__dccb:
        lda z:DAT_00c3
        clc
        adc z:DAT_00c7
        sta z:GameStateTablePtr
        lda z:DAT_00c1
        sec
        sbc z:DAT_00c5
        bcs LAB_PRG7__dcdc
        jsr FUN_PRG7__e6b5
LAB_PRG7__dcdc:
        cmp z:GameStateTablePtr
        bcs LAB_PRG7__dce2
        sec
        rts
LAB_PRG7__dce2:
        clc
        rts


;============================================================================
; FUN_PRG7__dce4
;============================================================================
; FUN_PRG7__dce4 (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__dce4:
        lda z:SnapPosXLo
        sec
        sbc z:DAT_002f
        sta z:DAT_0003
        lda z:SnapPosXHi
        sbc z:DAT_0031
        bne LAB_PRG7__dd0b
        lda z:SnapPosYLo
        cmp z:DAT_0033
        bcs LAB_PRG7__dcfe
        sec
        sbc #$10
        bcs LAB_PRG7__dcfe
        dec z:SnapPosYHi
LAB_PRG7__dcfe:
        sec
        sbc z:DAT_0033
        sta z:DAT_0000
        lda z:SnapPosYHi
        sbc z:DAT_0035
        bne LAB_PRG7__dd0b
        clc
        rts
LAB_PRG7__dd0b:
        sec
        rts


;============================================================================
; JmpTbl_Unk_DD0D
;============================================================================
; JmpTbl_Unk_DD0D (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DD0D:
        sta z:GameStateTablePtrHi
        lda #$00
        sta z:DispatchTargetPtr
        ldy #$07
LAB_PRG7__dd15:
        asl z:GameStateTablePtrHi
        rol z:DispatchTargetPtr
        lda z:DispatchTargetPtr
        sec
        sbc z:DispatchTargetPtrHi
        bcc LAB_PRG7__dd24
        sta z:DispatchTargetPtr
        inc z:GameStateTablePtrHi
LAB_PRG7__dd24:
        dey
        bpl LAB_PRG7__dd15
        inc z:GameStateTablePtrHi
        lda z:GameStateTablePtrHi
        rts


;============================================================================
; FUN_PRG7__dd2c
;============================================================================
; FUN_PRG7__dd2c (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__dd2c:
        ldy #$00
        jsr JmpTbl_Unk_DD44
        bcc LAB_PRG7__dd35
        ldy #$04
LAB_PRG7__dd35:
        lda z:DAT_00b6
        ror
        bcc LAB_PRG7__dd3c
        iny
        iny
LAB_PRG7__dd3c:
        lda a:DAT_0329
        ror
        bcc LAB_PRG7__dd43
        iny
LAB_PRG7__dd43:
        rts


;============================================================================
; JmpTbl_Unk_DD44
;============================================================================
; JmpTbl_Unk_DD44 (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DD44:
        lda z:DAT_00ae
        sec
        sbc a:DAT_0321
        sta a:DAT_0204
        lda z:DAT_00b0
        sbc a:DAT_0323
        sta a:DAT_0205
        bcs LAB_PRG7__dd61
        lda a:DAT_0204
        jsr FUN_PRG7__e6b5
        sta a:DAT_0204
        clc
LAB_PRG7__dd61:
        rts


;============================================================================
; JmpTbl_Unk_DD62
;============================================================================
; JmpTbl_Unk_DD62 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DD62:
        jsr JmpTbl_Unk_DD44
        lda #$80
        bcc LAB_PRG7__dd6a
        lsr
LAB_PRG7__dd6a:
        sta a:DAT_032f
        rts


;============================================================================
; JmpTbl_Unk_DD6E
;============================================================================
; JmpTbl_Unk_DD6E (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DD6E:
        ldy #$00
        jsr JmpTbl_Unk_DD44
        bcc LAB_PRG7__dd77
        ldy #$01
LAB_PRG7__dd77:
        sty z:AttrStep
        lda z:DAT_00b6
        and #$FE
        ora z:AttrStep
        sta z:DAT_00b6
        rts


;============================================================================
; FUN_PRG7__dd82
;============================================================================
; FUN_PRG7__dd82 (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__dd82:
        bpl JmpTbl_ScrollHelper


;============================================================================
; JmpTbl_AddToScrollPtrY
;============================================================================
; JmpTbl_AddToScrollPtrY (size 12)
;
; $7A/$7B += param（16；param=$F8 i.e. -8=move up one row）
;
;============================================================================

JmpTbl_AddToScrollPtrY:
        clc
        adc z:SnapPosYLo
        bcs LAB_PRG7__dd8d
        dec z:SnapPosYHi
        adc #$F0
LAB_PRG7__dd8d:
        sta z:SnapPosYLo
        rts


;============================================================================
; JmpTbl_ScrollHelper
;============================================================================
; JmpTbl_ScrollHelper (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_ScrollHelper:
        clc
        adc z:SnapPosYLo
        bcs LAB_PRG7__dd99
        cmp #$F0
        bcc LAB_PRG7__dd9e
LAB_PRG7__dd99:
        inc z:SnapPosYHi
        clc
        adc #$10
LAB_PRG7__dd9e:
        sta z:SnapPosYLo
        rts


;============================================================================
; FUN_PRG7__dda1
;============================================================================
; FUN_PRG7__dda1 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__dda1:
        pha
        jsr JmpTbl_Unk_DDBD
        pla
        jsr JmpTbl_AddToScrollPtrY
        jmp FUN_PRG7__ddb4


;============================================================================
; FUN_PRG7__ddac
;============================================================================
; FUN_PRG7__ddac (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ddac:
        pha
        jsr JmpTbl_Unk_DDBD
        pla
        jsr JmpTbl_ScrollHelper


;============================================================================
; FUN_PRG7__ddb4
;============================================================================
; FUN_PRG7__ddb4 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ddb4:
        lda z:DAT_00ae
        sta z:SnapPosXLo
        lda z:DAT_00b0
        sta z:SnapPosXHi
        rts


;============================================================================
; JmpTbl_Unk_DDBD
;============================================================================
; JmpTbl_Unk_DDBD (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_DDBD:
        lda z:DAT_00b2
        sta z:SnapPosYLo
        lda z:DAT_00b4
        sta z:SnapPosYHi
        rts


;============================================================================
; FUN_PRG7__ddc6
;============================================================================
; FUN_PRG7__ddc6 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ddc6:
        jsr FUN_PRG7__ddac
        lda #$04
        jsr FUN_PRG7__f197
        cmp #$01
        beq LAB_PRG7__ddd4
        cmp #$02
LAB_PRG7__ddd4:
        rts


;============================================================================
; FUN_PRG7__ddd5
;============================================================================
; FUN_PRG7__ddd5 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ddd5:
        lda #$D8
        jsr FUN_PRG7__dda1
        jsr GetTileCollision
        cmp #$02
        rts
        jsr FUN_PRG7__dda1
        lda #$04
        jsr FUN_PRG7__f197
        cmp #$03
        rts


;============================================================================
; FUN_PRG7__ddeb
;============================================================================
; FUN_PRG7__ddeb (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ddeb:
        jsr FUN_PRG7__ddac
        jsr GetTileCollision
        cmp #$02
        rts
        lda #$30
        sta a:PaletteMailbox2
        lda z:DAT_00ae
        sta a:DAT_0467
        lda z:DAT_00b0
        sta a:DAT_046f
        lda z:DAT_00b2
        sta a:DAT_0477
        lda z:DAT_00b4
        sta a:DAT_047f
        lda z:DAT_00b9
        sta a:DAT_049f
        lda #$00
        sta a:DAT_04bf
        lda #$80
        sta a:DAT_043f
        rts
; ===== CN: in-battle SELECT menu (8x8 font), NMI hook at $DE1D (79 bytes + 1 pad) =====
; Called from VBlankHandler in place of "jsr RestorePpuCtrlScroll" (ends with
; jmp RestorePpuCtrlScroll), i.e. AFTER UpdatePpuFrame and before the scroll is restored
; and SetChrBanks runs; the scroll is restored afterwards by the original code and
; MapperConfigReg is written back ($02) by SetChrBanks, so only NT B ($03) is set here.
; The menu text cells of name table B (rows 24/26/28, cols 15-23: 27 cells) are rewritten
; with the 8x8 Chinese tile numbers on EVERY NMI while SplitModeSelect is 3 (the menu, also
; during the status / member screens), and with the original kana tile numbers once it
; leaves 3 (the same cells show the calligraphy logo in battle).
; Rewriting every frame is deliberate: the game redraws the HUD/logo cells (the $44/$55...
; stream in PRG6) whenever the dialogue window opens, WITHOUT going through the
; PpuUpdateMode path, so an edge-triggered "already patched" flag left the original logo
; tiles on screen (garbled menu) e.g. after choosing "send yell".  CnMenuPatched ($0134)
; only tracks "cells currently patched" for the close/restore pass; CnMenuCellCtr ($0135)
; is the cell counter.  X/Y/A are saved by VBlankHandler.
; ($0140-$0147 must stay the game's round/scroll backup - see CnScriptInit.)
CnMenuNmi:
        lda     z:SplitModeSelect   ; C = SELECT menu open (3 is the highest split mode)
        cmp     #$03
        bcc     @close
        lda     #$01
        sta     CnMenuPatched
        ldy     #$00                ; Y = index into CnMenuCn
@write:
        lda     #$03
        sta     a:MapperConfigReg   ; name table B
        lda     a:PPUSTATUS         ; reset the PPU address latch
        ldx     #$00                ; row
@row:
        lda     #$2B                ; full address per row (the latch toggles on every write)
        sta     a:PPUADDR
        lda     CnMenuRowLo,x
        sta     a:PPUADDR
        lda     #$09
        sta     CnMenuCellCtr
@cell:
        lda     CnMenuCn,y
        sta     a:PPUDATA
        iny
        dec     CnMenuCellCtr
        bne     @cell
        inx
        cpx     #$03
        bne     @row
@out:
        jmp     RestorePpuCtrlScroll
@close:
        lda     CnMenuPatched
        beq     @out                ; never patched
        dec     CnMenuPatched       ; 1 -> 0
        ldy     #$1B                ; Y = CnMenuOrg - CnMenuCn (27)
        jmp     @write
        .res 11, $00                ; pad $DE65-$DE6F (hook body 72 B) so $DE70-$DE71 keep the original bytes
        .byte $11, $11              ; $DE70-$DE71 (original data)
; ===== CN: note a full PPU update (10 bytes at $DE72, called from UpdatePpuFrame) =====
; PpuUpdateMode<>0 paths redraw whole screens (HUD + menu kana cells).  Clearing CnMenuPatched makes
; CnMenuNmi re-patch the cells in the same NMI (after UpdatePpuFrame) while the menu is open.
CnPpuUpdateNote:
        pha
        lda     #$00
        sta     CnMenuPatched
        pla
        jmp     SetChrBanks
        .res 1, $00                 ; pad to $DE7D
        .byte $00, $00, $00, $00, $00, $00, $00, $11
        .byte $11, $11, $11, $11, $11, $11, $11, $11
        .byte $11, $11, $11, $11, $11, $11, $11, $11
        .byte $11, $11, $11, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $11
        .byte $11, $11, $11, $11, $11, $11, $11, $00
; ===== CN: SELECT menu cell tables (generated, 57 bytes at $DEB5) =====
        .include "gen/PRG7_menu_cn.asm"
        .res 7, $00
        .byte $00, $44, $44, $11, $11, $22, $00, $22
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $11, $11, $11, $11, $00
; ===== CN: SetChrBanks hook (60 bytes at $DF0D) =====
; SetChrBanks (every NMI, and from the main loop via $C212) replaced its BG0/BG1 copies with
; jsr CnShadowBanks01: when the shadow bank set is the kana font ($0E/$0D = rows 1/3/11 of
; $A881, i.e. full-screen text layouts: battle windows 1/2, menus), BG0/BG1 become the
; script's font blocks (table indexed by CnScriptId $0133) so that text renders Chinese.
; EXCEPTION: split mode 2 with the dialogue window in the LOWER half (cursor high byte
; $0227=$22, layouts 0/3 base $222B).  There the window text is drawn with the split
; banks ($0137/$0138 = script blocks) and the upper half still shows the original kana
; UI - the member-change popup "かわる / つづける" at NT rows 8/10 is fixed kana tiles
; ($09/$2F/$2C/$3B/$15/$0C).  Remapping the shadow there made that popup render as
; Chinese glyph fragments.  Layouts 1/2 ($204B/$20A7) draw the window in the upper
; half and still need the Chinese blocks.
CnShadowBanks01:
        txa
        pha
        tya
        pha
        lda a:ChrBankShadow1
        ldx a:ChrBankShadow0
        cpx #$0E
        bne @write
        cmp #$0D
        bne @write
        ; Only the kana layout can reach here; now decide whether the upper half
        ; must show Chinese text (layouts 1/2) or keep the kana UI (layout 0/3).
        lda z:SplitModeSelect
        cmp #$02
        bne @map
        lda a:DAT_0227
        cmp #$22
        beq @popup
@map:
        ldy CnScriptId
        lda CnFontBankTableBG1,y
        ldx CnFontBankTable,y
@write:
        stx a:MapperChrBank0
        sta a:MapperChrBank1
        pla
        tay
        pla
        tax
        rts
@popup:
        lda #$0D                    ; BG1: original kana block (upper half only has the popup)
        ldx #CnPopupBank            ; BG0: kana copy + 8x8 换/人/继/续
        jmp @write                  ; $DF0D-$DF46 (58 B)
        .res 6, $00               ; pad to $DF4C, then the original filler lines resume
        .byte $00, $00, $00, $00, $00, $00, $00, $11
        .byte $11, $11, $11, $11, $11, $00, $00, $00
; ===== CN: per-script font block tables (generated, 108 bytes at $DF5D) + CnChrSetup =====
; Included at $DF5D (original: $00 filler, up to $DFFF).  The script id in CnScriptId ($0133) is
; set by CnScriptInit (PRG6 $BF75) when a dialogue starts.
;  CnChrSetup      (IRQ, dialogue split handler $E5A8): BG0/BG1 of the split region
;                  ($0137/$0138) = the script's font blocks, or the 8x8 menu block while
;                  SplitModeSelect = 3 (in-battle SELECT menu).
;  CnShadowBanks01 ($DF0D, SetChrBanks every NMI): shadow $0E/$0D -> script font blocks.
;  CnMenuNmi       ($DE1D, VBlankHandler after UpdatePpuFrame): rewrites/restores the NT B menu
;                  cells; CnPpuUpdateNote ($DE72) re-arms it when a full PPU update runs.
        .include "gen/PRG7_fontbank_cn.asm"
CnChrSetup:
        lda     z:SplitModeSelect   ; in-battle SELECT menu (split mode 3)?
        cmp     #$03
        bne     @script
        lda     #CnMenuBank         ; 8x8 menu font block on BG0 and BG1
        sta     $0137
        sta     $0138
        rts
@script:
        ldy CnScriptId
        lda z:SplitModeSelect
        cmp #$02
        bne @set
        ; Split 2: the current window is either in the upper half (layouts 1/2, base
        ; $204B/$20A7) or in the lower half (layouts 0/3, base $222B).  The OTHER half
        ; still shows the previous message, which was drawn with the previous script's
        ; blocks.  Map those here so the leftover text does not turn into garbage.
        lda a:DAT_022a
        and #$03
        beq @set
        cmp #$03
        beq @set
        ldy CnPrevScriptId
@set:
        lda CnFontBankTable,y
        sta $0137
        lda CnFontBankTableBG1,y
        sta $0138
        rts
        .res 4, $00               ; CnChrSetup is 51 bytes: $DFC9 + 51 = $DFFC, pad to $E000

;============================================================================
; Reset
;============================================================================
; Reset (size 86)
;
; Power-on/reset initialization: disable interrupts, clear RAM,
; initialize PPU/audio/game state, set initial PRG bank and
; main loop state, then enter main loop.
;
; INPUTS:
;     None (triggered by RESET vector)
;
; OUTPUTS:
;     None (enters main loop after init)
;
; CALLS:
;     RestorePrgBank - switch PRG bank
;     InitPlayerName - initialize player name
;     ClearSoundQueue - clear sound queue
;     InitGameStateVars - initialize game state
;     SelectIrqHandler - select IRQ handler
;     InitPaletteFade - initialize palette fade
;     UploadPalette - upload palette
;
; XREFS:
;     RESET_VECTOR ($FFFC)
;     GameStateJumpTable[12/13] (soft reset)
;
; SEE ALSO:
;     docs/Analysis.md §2.1
;============================================================================

Reset:
        sei
        cld
        lda #$00
        sta a:PPUCTRL
        sta a:PPUMASK
        sta a:MapperIrqControl
LAB_PRG7__e00d:
        lda a:PPUSTATUS
        bpl LAB_PRG7__e00d
LAB_PRG7__e012:
        lda a:PPUSTATUS
        bpl LAB_PRG7__e012
        ldx #$FF
        txs
        lda #$00
        tax
LAB_PRG7__e01d:
        sta z:DAT_0000,X
        sta $0200,X
        sta $0300,X
        sta $0400,X
        sta $0500,X
        sta $0600,X
        sta $0700,X
        inx
        bne LAB_PRG7__e01d
        lda #$06
        sta a:TargetPrgBank
        jsr RestorePrgBank
        jsr InitPlayerName
        jsr ClearSoundQueue
        lda #$08
        sta z:PpuCtrlShadow
        jsr InitGameStateVars
        lda #$8F
        sta z:MainLoopState
        jsr InitPaletteFade
        jsr UploadPalette
        jmp LAB_PRG7__e09a


;============================================================================
; RunGameFrame
;============================================================================
; RunGameFrame (size 85)
;
; Main game frame routine. Loads scene scroll setup, processes battle
; logic (far call to PRG1), loads round layout, draws scene, configures
; IRQ split, and enables display.
;
; INPUTS:
;     Called from GameState1_GameFrame or GameState0_ScriptScene
;
; OUTPUTS:
;     None (returns to main loop)
;
; CALLS:
;     LoadSceneScrollSetup - load scroll params from PRG0
;     ResetFrameScratch - clear per-frame workspace
;     CallBankedRoutine X=$D0 - PRG1 battle logic
;     LoadRoundLayout - load bounds/pointers
;     InitSceneScrollDraw - initial scene draw
;     ResetFrameTimersApu - clear timers
;     PlaySceneMusic - BGM select (if $5A)
;     ActivateSplitMode - IRQ split config
;     EndFrameClearFlags - clear frame flags
;     ResetOamShadow - hide sprites
;     SetChrBanks - CHR bank switch
;     StartSpriteDma - OAM DMA
;     RestorePpuCtrlScroll - restore scroll
;     EnableNmi - NMI on
;
; XREFS:
;     GameState1_GameFrame
;     GameState0_ScriptScene
;
; SEE ALSO:
;     docs/Analysis.md §3.2, docs/GameScene.md §3.3
;============================================================================

RunGameFrame:
        jsr LoadSceneScrollSetup
        jsr ResetFrameScratch
        ldx #$D0
        jsr CallBankedRoutine
LAB_PRG7__e061:
        jsr LoadRoundLayout
        jsr InitSceneScrollDraw
        jsr ResetFrameTimersApu
        bit z:SceneMusicEnable
        bvs LAB_PRG7__e071
        jsr PlaySceneMusic
LAB_PRG7__e071:
        jsr ActivateSplitMode
        jsr EndFrameClearFlags
        jsr ResetOamShadow
        jsr SetChrBanks
        jsr StartSpriteDma
        jsr RestorePpuCtrlScroll
        jsr EnableNmi
        lda #$1E
        sta a:PPUMASK
LAB_PRG7__e08b:
        jsr NextRandom
        lda z:MainLoopCond1
        bpl LAB_PRG7__e09a
        lda z:MainLoopCond2
        bpl LAB_PRG7__e08b
        lda #$81
        sta z:MainLoopState
LAB_PRG7__e09a:
        lda z:MainLoopState
        bpl LAB_PRG7__e08b
        jsr ClearSoundQueue
        jsr DisablePpu
        lda z:MainLoopState
        and #$0F
        jsr DispatchTableCall
GameStateJumpTable:
        .word GameState0_ScriptScene
        .word GameState1_GameFrame
        .word GameState2
        .word GameState3
        .word GameState4
        .word GameState5
        .word GameState6
        .word GameState7
        .word GameState8
        .word GameState10
        .word GameState11
        .word $E111
        .word Reset
        .word Reset
        .word GameState14
        .word GameState15


;============================================================================
; GameState0_ScriptScene
;============================================================================
; GameState0_ScriptScene (size 6)
;
; Behavior: RunSceneScript → RunGameFrame（cutscene ）。
;
;============================================================================

GameState0_ScriptScene:
        jsr RunSceneScript
        jmp RunGameFrame


;============================================================================
; GameState1_GameFrame
;============================================================================
; GameState1_GameFrame (size 3)
;
;============================================================================

GameState1_GameFrame:
        jmp RunGameFrame


;============================================================================
; GameState2
;============================================================================
; GameState2 (size 4)
;
; X=$32 → CallBankedRoutine → PRG6 $A59E：ApiDispatchPhase($D1) ；
; 0: PlayMusic(6)、SplitModeSelect=1、9519 full screen initialization、94d0(0) CHRgroup$0C()、94e3(9) palette9、ApiStartFadeIn。
;
;============================================================================

GameState2:
        ldx #$32
        bne GameStateCommon


;============================================================================
; GameState3
;============================================================================
; GameState3 (size 4)
;
; X=$2A → PRG6 $A2CD：ApiDispatchPhase 0-3（$A2DA/$A310/$A316/$A35E）：
; SplitMode=1、$C8=$80、 CHR1/palette2、by $C0A8[$C9] fetch。
;
;============================================================================

GameState3:
        ldx #$2A
        bne GameStateCommon


;============================================================================
; GameState4
;============================================================================
; GameState4 (size 4)
;
; X=$10 → PRG6 $8A5F：9519 、94d0($D1+3) CHRgroup、94e3(2)、ApiStartFadeIn、ApiDispatchPhase。
;
;============================================================================

GameState4:
        ldx #$10
        bne GameStateCommon


;============================================================================
; GameState5
;============================================================================
; GameState5 (size 4)
;
; X=$02 → PRG6 $8467：ApiStartMusic($0C)、94d0(2) CHRgroup2、94e3(1) palette1、
; 8805 by 4 （$87+X，<0x31）+ $AE49 $0400/$0414 。
;
;============================================================================

GameState5:
        ldx #$02
        bne GameStateCommon


;============================================================================
; GameState6
;============================================================================
; GameState6 (size 2)
;
; $E0E6：$5A≠0 → $38=3、clear $59/$57、LoadRoundDefaults($D428)、JMP $A4E1；
;
;============================================================================

GameState6:
        ldx #$00


;============================================================================
; GameStateCommon
;============================================================================
; GameStateCommon (size 6)
;
; INPUTS:
;     Behavior: $5A≠0 → $38=3、clear $59/$57、LoadRoundDefaults($D428) → $A4E1（$5A=/）；
;     JSR CallBankedRoutine(X) → far call PRG6 → $A4E1。
;     entry: X → FarCallTable $FEF0[X] → PRG6 。
;
;============================================================================

GameStateCommon:
        jsr CallBankedRoutine
        jmp LAB_PRG7__e071


;============================================================================
; GameState7
;============================================================================
; GameState7 (size 20)
;
; X=$12 → → PRG6 $8552（: $C8.7=1/$E0 、$D7F9[$C9] 、SplitMode=1、CHRgroup3/palette1）；
; PRG6 $5A≠0 to: $38=3、clear $59/$57、LoadRoundDefaults、JMP $A4E1；
; $5A=0 RunSceneScript → $A4E1。
;
;============================================================================

GameState7:
        lda z:SceneMusicEnable
        beq LAB_PRG7__e0f2
        lda #$03
LAB_PRG7__e0f2:
        sta z:SplitModeSelect
        lda #$00
        sta z:NmiState
        sta z:MainLoopState
        jsr LoadRoundDefaults
        jmp LAB_PRG7__e061


;============================================================================
; GameState8
;============================================================================
; GameState8 (size 5)
;
; LDA #0; STA $0221（clear），then X=$12 and9（→ PRG6 $8552）。
;
;============================================================================

GameState8:
        lda #$00
        sta a:DAT_0221


;============================================================================
; GameState9
;============================================================================
; GameState9 (size 4)
;
;============================================================================

GameState9:
        ldx #$12
        bne GameStateCommon


;============================================================================
; GameState10
;============================================================================
; GameState10 (size 4)
;
;============================================================================

GameState10:
        ldx #$16
        bne GameStateCommon


;============================================================================
; GameState11
;============================================================================
; GameState11 (size 8)
;
;============================================================================

GameState11:
        ldx #$22
        bne GameStateCommon
        ldx #$26
        bne GameStateCommon


;============================================================================
; GameState14
;============================================================================
; GameState14 (size 4)
;
; X=$1E → PRG6 $9C47：0: ApiStartMusic(7)、FUN_c28a(7)、$D864、9E33(SceneId )、SplitMode=2；
;
;============================================================================

GameState14:
        ldx #$1E
        bne GameStateCommon


;============================================================================
; GameState15
;============================================================================
; GameState15 (size 4)
;
; X=$1C → PRG6 $987B：==== 0: ApiStartMusic(7)、FUN_c28a(7)、9E33、SplitMode=2；
; then $37=3、94d0(8) CHRgroup8、94e3(7) palette7、950C($0C) → $14/$15=$AFE5 。
; $9995 $8F（）。
;
;============================================================================

GameState15:
        ldx #$1C
        bne GameStateCommon


;============================================================================
; RunSceneScript
;============================================================================
; RunSceneScript (size 47)
;
; 0 。
;
; OUTPUTS:
;     Behavior: GetSceneDataPtr($E14C，$E198[$60])→$14；（bytes 4 ，7=；$68→$0208 /）；PlaySceneMusic($E15B) by $E194 select BGM。
;
;============================================================================

RunSceneScript:
        jsr GetSceneDataPtr
        ldy z:ScriptOffset
LAB_PRG7__e122:
        lda ($14),Y
        bpl LAB_PRG7__e140
        asl
        bpl LAB_PRG7__e12c
        iny
        bne LAB_PRG7__e122
LAB_PRG7__e12c:
        inc z:SceneId
        ldx z:SceneId
        cpx #$04
        bcc LAB_PRG7__e136
        ldx #$00
LAB_PRG7__e136:
        stx z:SceneId
        stx a:DAT_0109
        jsr JmpTbl_InitScreenFull
        lda #$00
LAB_PRG7__e140:
        and #$1F
        sta z:ScriptOffset
        sta a:ScriptPosMirror
        ldx #$00
        stx z:GameModeFlags
        rts


;============================================================================
; GetSceneDataPtr
;============================================================================
; GetSceneDataPtr (size 15)
;
; $14/$15 = ScenePtrTable($E198)[$60*2] ——
;
;============================================================================

GetSceneDataPtr:
        lda z:SceneId
        asl
        tax
        lda $E198,X
        sta z:GameStateTablePtr
        lda $E199,X
        sta z:GameStateTablePtrHi
        rts


;============================================================================
; PlaySceneMusic
;============================================================================
; PlaySceneMusic (size 57)
;
; 0 select BGM （PlayMusicByNum $EC60）。
;
; OUTPUTS:
;     song number: 0/3→1、1→5($E16B)、2→2($E17B)；$C9.7 →13($E18B)。
;
;============================================================================

PlaySceneMusic:
        bit z:GameModeFlags
        bmi LAB_PRG7__e18d
        lda z:SceneId
        cmp #$01
        bne LAB_PRG7__e174
        lda z:ScriptOffset
        cmp #$07
        bcc LAB_PRG7__e185
        cmp #$0A
        bcs LAB_PRG7__e185
LAB_PRG7__e16f:
        lda #$05
        jmp JmpTbl_PlayMusicByNum
LAB_PRG7__e174:
        cmp #$02
        bne LAB_PRG7__e185
        lda z:ScriptOffset
        cmp #$02
        bcc LAB_PRG7__e185
        cmp #$09
        bcs LAB_PRG7__e185
        lsr
        bcc LAB_PRG7__e16f
LAB_PRG7__e185:
        ldx z:SceneId
        lda $E194,X
        jmp JmpTbl_PlayMusicByNum
LAB_PRG7__e18d:
        ldx z:RoundNumber
        lda #$0D
        jmp JmpTbl_PlayMusicByNum
SceneSongTable:
        .word $0201
        .word $0103
ScenePtrTable:
        .byte $A0
ScenePtrTable_1:
        .byte $E1
        .word $E1B9
        .word $E1C7
        .word $E1D4
        .byte $01, $02, $03, $04, $05, $06, $07, $08
        .byte $09, $0A, $0B, $0C, $0D, $0E, $0F, $30
        .byte $11, $12, $13, $14, $80, $80, $80, $80
        .byte $80, $01, $02, $03, $04, $05, $06, $07
        .byte $08, $09, $80, $80, $80, $80, $80, $01
        .byte $02, $03, $04, $05, $06, $07, $08, $80
        .byte $80, $80, $80, $80, $01, $02, $03, $04
        .byte $05, $06, $07, $28, $09, $0A, $0B, $0C
        .byte $0D, $0E, $0F, $10, $11, $12, $13, $14
        .byte $15, $80, $80, $80, $80, $80, $80


;============================================================================
; VBlankHandler
;============================================================================
; VBlankHandler (size 75)
;
; NMI/VBlank interrupt handler. Saves registers, re-enables mapper IRQ,
; checks critical section flags ($22/$21), then processes: OAM DMA,
; PPU update (command stream), scroll restore, CHR banks, controllers,
; game tick, frame counter.
;
; INPUTS:
;     NMI trigger every frame
;
; OUTPUTS:
;     RTI (returns from interrupt)
;
; CALLS:
;     StartSpriteDma - OAM DMA
;     UpdatePpuFrame - PPU command stream
;     RestorePpuCtrlScroll - restore $2000/$2005
;     ApplyPrgAndChrBanks - CHR + PRG banks
;     PollControllers - joypad poll
;     NmiGameTick - game logic tick
;
; XREFS:
;     NMI_VECTOR ($FFFA)
;
; SEE ALSO:
;     docs/Analysis.md §2.2
;============================================================================

VBlankHandler:
        pha
        txa
        pha
        tya
        pha
        lda z:JumpViaPtr
        pha
        lda z:JumpViaPtrHi
        pha
        lda #$01
        sta a:MapperIrqControl
        lda z:BankSwitchCritical
        bne LAB_PRG7__e237
        lda z:NmiReentryLock
        bne LAB_PRG7__e231
        inc z:NmiReentryLock
        jsr StartSpriteDma
        jsr UpdatePpuFrame
        jsr CnMenuNmi                ; CN: menu cell hook, ends with jmp RestorePpuCtrlScroll
        jsr ApplyPrgAndChrBanks
        jsr PollControllers
        jsr NmiGameTick
        inc z:FrameCounterLo
        bne LAB_PRG7__e221
        inc z:FrameCounterHi
LAB_PRG7__e221:
        lda #$00
        sta z:NmiReentryLock
LAB_PRG7__e225:
        pla
        sta z:JumpViaPtrHi
        pla
        sta z:JumpViaPtr
        pla
        tay
        pla
        tax
        pla
        rti
LAB_PRG7__e231:
        jsr SetChrBanks
        jsr RestorePpuCtrlScroll
LAB_PRG7__e237:
        jmp LAB_PRG7__e225


;============================================================================
; NmiGameTick
;============================================================================
; NmiGameTick (size 16)
;
; every frame：$236==0(None)→$59>>4 via DispatchGameState ； StepPaletteFade
;
;============================================================================

NmiGameTick:
        lda a:FadeStepCounter
        bne LAB_PRG7__e267
        lda z:NmiState
        jsr GetHighNibble
        jsr DispatchTableCall
        .word LAB_PRG7__e28e
        .word JmpTbl_IrqSplitHandler
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e973
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26d
        .word FUN_PRG7__e26a
LAB_PRG7__e267:
        jmp StepPaletteFade


;============================================================================
; FUN_PRG7__e26a
;============================================================================
; FUN_PRG7__e26a (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e26a:
        jsr FUN_PRG7__e377


;============================================================================
; FUN_PRG7__e26d
;============================================================================
; FUN_PRG7__e26d (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e26d:
        jsr ResetOamShadow
        lda z:NmiState
        jsr GetHighNibble
        tax
        lda $E27E,X
        asl
        tax
        jmp CallBankedRoutine
DAT_PRG7__e27e:
        .byte $00, $00, $1A, $16, $00, $05, $04, $07
        .byte $0A, $0C, $12, $14, $00, $00, $10, $0D
LAB_PRG7__e28e:
        lda z:NmiState
        jsr DispatchTableCall
        .word FUN_PRG7__e2a3
        .word FUN_PRG7__e2c2
        .word FUN_PRG7__e2e3
        .word FUN_PRG7__e313
        .word FUN_PRG7__e2a3
        .word FUN_PRG7__e2a3
        .word FUN_PRG7__e2a3
        .word FUN_PRG7__e2a3


;============================================================================
; FUN_PRG7__e2a3
;============================================================================
; FUN_PRG7__e2a3 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e2a3:
        bit z:SceneMusicEnable
        bvs LAB_PRG7__e2ad
        jsr ResetOamShadow
        jmp FUN_PRG7__e32f
LAB_PRG7__e2ad:
        ldx #$14
        lda $C0E2,X
        sta a:DAT_0503
        sta a:DAT_010d
        lda #$41
        sta z:NmiState
        jsr FUN_PRG7__f5b7
        jmp FUN_PRG7__f2c2


;============================================================================
; FUN_PRG7__e2c2
;============================================================================
; FUN_PRG7__e2c2 (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e2c2:
        lda #$0F
        sta a:DAT_0510
        ldx z:RoundNumber
        cpx #$08
        bne LAB_PRG7__e2ec
        inc z:NmiState
        lda #$36
        sta a:DAT_0222
        ldx #$30
        jsr CallBankedRoutine
        lda #$80
        sta a:DAT_013f
        ldx z:RoundNumber
        jmp FUN_PRG7__e302


;============================================================================
; FUN_PRG7__e2e3
;============================================================================
; FUN_PRG7__e2e3 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e2e3:
        lda a:DAT_0223
        bne LAB_PRG7__e312
        lda #$03
        bne LAB_PRG7__e2ee
LAB_PRG7__e2ec:
        lda #$03
LAB_PRG7__e2ee:
        sta z:NmiState
        ldx #$36
        jsr CallBankedRoutine
        lda #$2D
        sta a:DAT_0222
        ldx #$30
        jsr CallBankedRoutine
        jmp LAB_PRG7__e309


;============================================================================
; FUN_PRG7__e302
;============================================================================
; FUN_PRG7__e302 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e302:
        stx z:DAT_0010
        ldx #$2E
        jsr CallBankedRoutine
LAB_PRG7__e309:
        lda #$00
        sta a:DAT_013f
        lda #$02
        sta z:SplitModeSelect
LAB_PRG7__e312:
        rts


;============================================================================
; FUN_PRG7__e313
;============================================================================
; FUN_PRG7__e313 (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e313:
        lda a:DAT_0223
        bne LAB_PRG7__e312
        lda z:RoundNumber
        cmp #$08
        beq LAB_PRG7__e32a
        lda #$34
        sta z:NmiState
        lda #$02
        sta z:PhaseIndex
        lda #$83
        bne LAB_PRG7__e32c
LAB_PRG7__e32a:
        lda #$82
LAB_PRG7__e32c:
        jmp LAB_PRG7__d553


;============================================================================
; FUN_PRG7__e32f
;============================================================================
; FUN_PRG7__e32f (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e32f:
        lda z:FrameCounterLo
        and #$01
        bne LAB_PRG7__e34a
        jsr FUN_PRG7__c444
        jsr FUN_PRG7__f5b7
        jsr FUN_PRG7__f2c2
        jsr FUN_PRG7__e377
        jsr FUN_PRG7__e3ad
        jsr FUN_PRG7__e92a
        jmp FUN_PRG7__e8f4
LAB_PRG7__e34a:
        ldx #$D2
        jsr CallBankedRoutine
        jsr FUN_PRG7__e358
        jsr FUN_PRG7__f61e
        jmp FUN_PRG7__f2c2


;============================================================================
; FUN_PRG7__e358
;============================================================================
; FUN_PRG7__e358 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e358:
        lda #$00
        sta a:DAT_0308
        lda a:PaletteMailbox0
        jsr FUN_PRG7__e36c
        lda a:PaletteMailbox1
        jsr FUN_PRG7__e36c
        lda a:PaletteMailbox2


;============================================================================
; FUN_PRG7__e36c
;============================================================================
; FUN_PRG7__e36c (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e36c:
        bne LAB_PRG7__e36f
        rts
LAB_PRG7__e36f:
        clc
        adc #$30
        asl
        tax
        jmp CallBankedRoutine


;============================================================================
; FUN_PRG7__e377
;============================================================================
; FUN_PRG7__e377 (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e377:
        ldx #$00
LAB_PRG7__e379:
        lda z:DAT_0049,X
        bmi LAB_PRG7__e38c
        dec z:DAT_0048,X
        lda z:DAT_0048,X
        cmp #$FF
        bne LAB_PRG7__e38c
        dec z:DAT_0049,X
        bpl LAB_PRG7__e38c
        jsr FUN_PRG7__e393
LAB_PRG7__e38c:
        inx
        inx
        cpx #$0C
        bne LAB_PRG7__e379
        rts


;============================================================================
; FUN_PRG7__e393
;============================================================================
; FUN_PRG7__e393 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e393:
        lda $E3A0,X
        sta z:GameStateTablePtr
        lda $E3A1,X
        sta z:GameStateTablePtrHi
        jmp ($14)
DAT_PRG7__e3a0:
        .byte $AC
DAT_PRG7__e3a1:
        .byte $E3, $AC, $E3, $AC, $E3, $AC, $E3, $AC
        .byte $E3, $AC, $E3, $60


;============================================================================
; FUN_PRG7__e3ad
;============================================================================
; FUN_PRG7__e3ad (size 146)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e3ad:
        lda z:DAT_0044
        beq LAB_PRG7__e3b3
        dec z:DAT_0044
LAB_PRG7__e3b3:
        lda z:DAT_0045
        beq LAB_PRG7__e3c3
        dec z:DAT_0045
        bne LAB_PRG7__e3c3
        lda a:DAT_0329
        and #$BF
        sta a:DAT_0329
LAB_PRG7__e3c3:
        lda z:DAT_0046
        beq LAB_PRG7__e3da
        dec z:DAT_0046
        bne LAB_PRG7__e3da
        lda a:PaletteMailbox0
        cmp #$1A
        beq LAB_PRG7__e3da
        lda a:DAT_0329
        and #$7F
        sta a:DAT_0329
LAB_PRG7__e3da:
        lda z:DAT_0047
        beq LAB_PRG7__e411
        cmp #$06
        bne LAB_PRG7__e3ea
        lda a:DAT_0329
        and #$F7
        sta a:DAT_0329
LAB_PRG7__e3ea:
        dec z:DAT_0047
        bne LAB_PRG7__e411
        lda a:DAT_0329
        and #$7F
        sta a:DAT_0329
        lda a:PaletteMailbox0
        cmp #$1A
        beq LAB_PRG7__e407
        cmp #$1B
        bne LAB_PRG7__e411
        jsr FUN_PRG7__e440
        jmp LAB_PRG7__e411
LAB_PRG7__e407:
        lda #$03
        sta a:DAT_0337
        lda #$C0
        sta a:DAT_032b
LAB_PRG7__e411:
        lda z:DAT_0040
        beq LAB_PRG7__e417
        dec z:DAT_0040
LAB_PRG7__e417:
        lda z:DAT_0041
        beq LAB_PRG7__e425
        dec z:DAT_0041
        bne LAB_PRG7__e425
        lda z:DAT_00b6
        and #$BF
        sta z:DAT_00b6
LAB_PRG7__e425:
        lda z:DAT_0042
        beq LAB_PRG7__e42b
        dec z:DAT_0042
LAB_PRG7__e42b:
        lda z:DAT_0043
        beq LAB_PRG7__e43d
        cmp #$06
        bne LAB_PRG7__e439
        lda z:DAT_00b6
        and #$F7
        sta z:DAT_00b6
LAB_PRG7__e439:
        dec z:DAT_0043
        bne LAB_PRG7__e43d
LAB_PRG7__e43d:
        inc z:DAT_003d


;============================================================================
; JmpTbl_IrqSplitHandler
;============================================================================
; JmpTbl_IrqSplitHandler (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_IrqSplitHandler:
        rts


;============================================================================
; FUN_PRG7__e440
;============================================================================
; FUN_PRG7__e440 (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e440:
        lda a:DAT_0329
        ror
        lda #$80
        bcs LAB_PRG7__e449
        lsr
LAB_PRG7__e449:
        sta a:DAT_032f
        lda #$07
        sta a:DAT_0335
        lda #$14
        sta a:DAT_0333
        lda #$00
        sta a:DAT_0339
        lda a:DAT_0329
        and #$01
        ora #$02
        sta a:DAT_0329
        rts
IrqReloadTable:
        .byte $00
IrqReloadTable_1:
        .byte $59
        .word $0000
        .word $22F0
        .word $3500
        .word $25F8
        .word $31F0
        .word $4200
        .word $0000
        .byte $00, $59, $00, $00
IrqSplitAddrTable:
        .byte $20
IrqSplitAddrTable_1:
        .byte $00
        .word $0021
        .word $0022
        .word $E022


;============================================================================
; IrqHandler
;============================================================================
; IrqHandler (size 35)
;
; Mapper 16 FCG-3 IRQ handler. Dispatches to split-screen handlers
; based on $37 (IrqHandlerSelect). Default mode 4 = music tick,
; modes 0-3 = raster splits for status bar/dialogue box.
;
; INPUTS:
;     Mapper IRQ trigger (counter-based)
;
; OUTPUTS:
;     RTI
;
; CALLS:
;     IrqDispatchJump (indirect via $39)
;
; XREFS:
;     IRQ_VECTOR ($FFFE)
;
; SEE ALSO:
;     docs/Analysis.md §2.3
;============================================================================

IrqHandler:
        pha
        txa
        pha
        tya
        pha
        lda z:BankSwitchCritical
        bne LAB_PRG7__e4a2
        lda z:IrqHandlerSelect
        asl
        tax
        lda $E4A8,X
        sta z:IrqTargetPtr
        lda $E4A9,X
        sta z:IrqTargetPtrHi
        jsr IrqDispatchJump
LAB_PRG7__e49c:
        pla
        tay
        pla
        tax
        pla
        rti
LAB_PRG7__e4a2:
        jmp LAB_PRG7__e49c


;============================================================================
; IrqDispatchJump
;============================================================================
; IrqDispatchJump (size 3)
;
; JMP ($0039)：IRQ/split screen
;
;============================================================================

IrqDispatchJump:
        jmp ($39)
IrqJumpTable:
        .byte $B2
IrqJumpTable_1:
        .byte $E4
        .word IrqSplitHandler1
        .word IrqSplitHandler2
        .word IrqSplitHandler3
        .word IrqSplitHandler4


;============================================================================
; IrqSplitHandler0
;============================================================================
; IrqSplitHandler0 (size 46)
;
; by$38fetch IrqSplitAddrTable($E47A) PPU$2006，$2005=0（/axissplit screen），thenfar call PRG6
;
;============================================================================

IrqSplitHandler0:
        lda z:SplitModeSelect
        asl
        tax
        lda a:PPUSTATUS
        lda $E47A,X
        sta a:PPUADDR
        lda $E47B,X
        sta a:PPUADDR
        lda #$00
        sta a:PPUSCROLL
        jsr ApplySplitChrBanks
        jsr ReprogramMapperIrq
        jsr FUN_PRG7__e585
        ldx #$06
        jsr CallBankedRoutine
        ldx #$04
        jsr CallBankedRoutine
        jmp LAB_PRG7__e564


;============================================================================
; IrqSplitHandler1
;============================================================================
; IrqSplitHandler1 (size 45)
;
; $3B；$2006=$2000/$E0xx（nametable ）
;
;============================================================================

IrqSplitHandler1:
        lda z:SplitDelayCounter
        bne LAB_PRG7__e508
        inc z:SplitDelayCounter
        lda a:PPUSTATUS
        lda #$20
        sta a:PPUADDR
        lda #$E0
        sta a:PPUADDR
        lda #$00
        sta a:PPUSCROLL
        lda #$10
        sta a:MapperChrBank3
        ldx #$06
LAB_PRG7__e4ff:
        jsr FUN_PRG7__e56e
        lda #$01
        sta a:MapperIrqControl
        rts
LAB_PRG7__e508:
        dec z:SplitDelayCounter
        jmp IrqSplitHandler0


;============================================================================
; IrqSplitHandler2
;============================================================================
; IrqSplitHandler2 (size 64)
;
; $3B；$2006=$2100；by$594CHR bank2/3=$16/$17or$12/$13； IrqSplitHandler1
;
;============================================================================

IrqSplitHandler2:
        lda z:SplitDelayCounter
        bne LAB_PRG7__e508
        inc z:SplitDelayCounter
        lda a:PPUSTATUS
        lda #$21
        sta a:PPUADDR
        lda #$00
        sta a:PPUADDR
        sta a:PPUSCROLL
        lda z:NmiState
        and #$F0
        cmp #$30
        beq LAB_PRG7__e53e
        cmp #$B0
        beq LAB_PRG7__e53e
        lda #$16
        sta a:MapperChrBank2
        lda #$17
        sta a:MapperChrBank3
        ldx #$0A
        jmp LAB_PRG7__e4ff
LAB_PRG7__e53e:
        lda #$12
        sta a:MapperChrBank0
        lda #$13
        sta a:MapperChrBank1
        ldx #$0A
        jmp LAB_PRG7__e4ff


;============================================================================
; IrqSplitHandler3
;============================================================================
; IrqSplitHandler3 (size 20)
;
; CHR bank4/5/6=$75；ReprogramMapperIrq + $E585 + tick
;
;============================================================================

IrqSplitHandler3:
        lda #$75
        sta a:MapperChrBank4
        sta a:MapperChrBank5
        sta a:MapperChrBank6
        jsr ReprogramMapperIrq
        jsr FUN_PRG7__e585
        jmp LAB_PRG7__e564


;============================================================================
; IrqSplitHandler4
;============================================================================
; IrqSplitHandler4 (size 8)
;
; defaultHandle($37=4)：ReprogramMapperIrq→CallBankedRoutine X=$4A→PRG3::$B944 tick
;
;============================================================================

IrqSplitHandler4:
        jsr ReprogramMapperIrq
LAB_PRG7__e564:
        ldx #$4A
        jmp CallBankedRoutine


;============================================================================
; ReprogramMapperIrq
;============================================================================
; ReprogramMapperIrq (size 5)
;
; X=$37*4；$7EFA=0(IRQ)；IrqReloadTable($E466)load→$7EFB/$7EFC
;
;============================================================================

ReprogramMapperIrq:
        lda z:IrqHandlerSelect
        asl
        asl
        tax


;============================================================================
; FUN_PRG7__e56e
;============================================================================
; FUN_PRG7__e56e (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e56e:
        lda #$00
        sta a:MapperIrqControl
        lda $E466,X
        sta a:MapperIrqCountLow
        lda $E467,X
        sta a:MapperIrqCountHigh
        rts


;============================================================================
; ActivateSplitMode
;============================================================================
; ActivateSplitMode (size 5)
;
; every frame IRQ split screen。
;
; OUTPUTS:
;     Behavior: ①ReprogramMapperIrq —— by $37 from IrqReloadTable($E466) load IRQ ；②by $38 from SplitModePtrTable($E59B) fetchHandle → $39 → IrqDispatchJump（）。
;     See: docs/Analysis.md §2.3/§4.7
;
;============================================================================

ActivateSplitMode:
        lda z:IrqHandlerSelect
        jsr ReprogramMapperIrq


;============================================================================
; FUN_PRG7__e585
;============================================================================
; FUN_PRG7__e585 (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e585:
        lda #$72
        sta a:DAT_013b
        lda z:SplitModeSelect
        asl
        tax
        lda $E59B,X
        sta z:IrqTargetPtr
        lda $E59C,X
        sta z:IrqTargetPtrHi
        jmp IrqDispatchJump
SplitModePtrTable:
        .byte $B3
SplitModePtrTable_1:
        .byte $E5
        .word JmpTbl_IrqSplitHandler
        .word $E5F2                     ; split2: dialogue -> $E5F2: jsr $E5A8 + portrait bank
        .word $E5A3                     ; split3: $E5A3 -> $0139=$0A, falls into $E5A8
        .byte $A9, $0A, $8D, $39, $01   ; $E5A3: lda #$0A / sta $0139
        jsr CnChrSetup                  ; $E5A8: CN font blocks (was lda #$0E/sta $0137/lda #$0D/sta $0138)
        .byte $EA, $EA, $EA, $EA, $EA, $EA, $EA
        .byte $60                       ; $E5B2: rts
        .byte $A9, $0B, $8D, $37, $01, $20, $DA, $E5
        .byte $A0, $0C, $A9, $3A, $24, $C8, $10, $10
        .byte $88, $A6, $C9, $BD, $A8, $C0, $E0, $04
        .byte $90, $06, $C8, $E0, $05, $D0, $01, $C8
        .byte $8D, $3A, $01, $8C, $38, $01, $60, $A5
        .byte $84, $4A, $8D, $39, $01, $60, $A5, $85
        .byte $4A, $8D, $39, $01, $60, $A5, $C9, $4A
        .byte $18, $69, $02, $8D, $39, $01, $60, $20
        .byte $A8, $E5, $AE, $3F, $01, $F0, $E0, $30
        .byte $EC, $E0, $40, $F0, $E1, $8E, $39, $01
        .byte $60


;============================================================================
; EnableNmi
;============================================================================
; EnableNmi (size 18)
;
; CLI；$2E|=$80；$2000（NMI）。E60B：SEI；$2E&=$7F
;
;============================================================================

EnableNmi:
        cli
        lda z:PpuCtrlShadow
        ora #$80
        bne LAB_PRG7__e610
DisableNmi:
        sei
        lda z:PpuCtrlShadow
        and #$7F
LAB_PRG7__e610:
        sta z:PpuCtrlShadow
        sta a:PPUCTRL
        rts


;============================================================================
; FUN_PRG7__e616
;============================================================================
; FUN_PRG7__e616 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e616:
        lda #$1E
        bne LAB_PRG7__e61c
        lda #$00
LAB_PRG7__e61c:
        sta a:PPUMASK
        rts


;============================================================================
; DisablePpu
;============================================================================
; DisablePpu (size 10)
;
; $2000=0；$2001=0
;
;============================================================================

DisablePpu:
        sei
        lda #$00
        sta a:PPUCTRL
        sta a:PPUMASK
        rts


;============================================================================
; FUN_PRG7__e62a
;============================================================================
; FUN_PRG7__e62a (size 50)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e62a:
        lda #$00
        sta z:GameStateTablePtr
        sta z:GameStateTablePtrHi
        lda a:PPUSTATUS
        lda #$20
        sta a:PPUADDR
        lda #$00
        sta a:PPUADDR
        tay
        ldx #$03
        lda z:GameStateTablePtr
LAB_PRG7__e642:
        sta a:PPUDATA
        iny
        bne LAB_PRG7__e642
        dex
        bne LAB_PRG7__e642
LAB_PRG7__e64b:
        sta a:PPUDATA
        iny
        cpy #$C0
        bcc LAB_PRG7__e64b
        lda z:GameStateTablePtrHi
LAB_PRG7__e655:
        sta a:PPUDATA
        iny
        bne LAB_PRG7__e655
        rts


;============================================================================
; ResetOamShadow
;============================================================================
; ResetOamShadow (size 18)
;
; $5C=0；$0200 Y=$F0（），
;
;============================================================================

ResetOamShadow:
        ldx #$00
        stx z:OamIndex
        lda #$F0
LAB_PRG7__e662:
        sta $0700,X
        inx
        inx
        inx
        inx
        bne LAB_PRG7__e662
        stx z:DAT_005e
        rts


;============================================================================
; UploadPalette
;============================================================================
; UploadPalette (size 38)
;
; $2006=$20；32bytes $0500-$051F → $3F00-$3F1F
;
;============================================================================

UploadPalette:
        lda #$3F
        sta a:PPUADDR
        lda #$00
        sta a:PPUADDR
        ldx #$20
        tay
LAB_PRG7__e67b:
        lda $0500,Y
        sta a:PPUDATA
        iny
        dex
        bne LAB_PRG7__e67b
        lda #$3F
        sta a:PPUADDR
        stx a:PPUADDR
        stx a:PPUADDR
        stx a:PPUADDR
        rts


;============================================================================
; RestorePpuCtrlScroll
;============================================================================
; RestorePpuCtrlScroll (size 19)
;
; $2000=$2E()；$2005=$33
;
;============================================================================

RestorePpuCtrlScroll:
        lda a:PPUSTATUS
        lda z:PpuCtrlShadow
        sta a:PPUCTRL
        lda z:DAT_002f
        sta a:PPUSCROLL
        lda z:DAT_0033
        sta a:PPUSCROLL
        rts


;============================================================================
; StartSpriteDma
;============================================================================
; StartSpriteDma (size 14)
;
; $2003=0(OAMADDR)；$4014=$07 → OAM $0700-$07FF
;
;============================================================================

StartSpriteDma:
        lda a:PPUSTATUS
        lda #$00
        sta a:OAMADDR
        lda #$07
        sta a:OAMDMA
        rts


;============================================================================
; FUN_PRG7__e6b5
;============================================================================
; FUN_PRG7__e6b5 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e6b5:
        eor #$FF
        clc
        adc #$01
        rts


;============================================================================
; FUN_PRG7__e6bb
;============================================================================
; FUN_PRG7__e6bb (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e6bb:
        lsr


;============================================================================
; GetHighNibble
;============================================================================
; GetHighNibble (size 5)
;
;============================================================================

GetHighNibble:
        lsr
        lsr
        lsr
        lsr
        rts


;============================================================================
; NextRandom
;============================================================================
; NextRandom (size 13)
;
; RNG：$54 = $54*5 + $13（etcCalled）
;
;============================================================================

NextRandom:
        lda z:RngState
        asl
        asl
        clc
        adc z:RngState
        clc
        adc #$13
        sta z:RngState
        rts


;============================================================================
; TextRowWriter
;============================================================================
; TextRowWriter (size 26)
;
; Text row writer: reads 6-byte text descriptor, writes multiple rows
; of tiles to PPU. Used for dialogue text, title, and background text.
;
; INPUTS:
;     $14/$15 (GameStateTablePtr): descriptor table base
;     A (param): descriptor index (0-based)
;
; OUTPUTS:
;     None (writes PPU $2006/$2007)
;
; CALLS:
;     ReadTextDescriptor - read 6-byte descriptor to $00-$05
;     WriteTextRow - write single row of tiles
;
; XREFS:
;     Called via $C216 (JMP $E6E8) by banked code
;
; SEE ALSO:
;     docs/TextSystem.md §3.1
;============================================================================

TextRowWriter:
        jsr ReadTextDescriptor
        ldy #$00
LAB_PRG7__e6d3:
        jsr WriteTextRow
        lda z:DAT_0000
        clc
        adc #$20
        sta z:DAT_0000
        lda z:DAT_0001
        adc #$00
        sta z:DAT_0001
        dec z:AttrStep
        bne LAB_PRG7__e6d3
        rts


;============================================================================
; FUN_PRG7__e6e8
;============================================================================
; FUN_PRG7__e6e8 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e6e8:
        jsr ReadTextDescriptor
        ldy #$00
LAB_PRG7__e6ed:
        jsr WriteTextRow
        lda z:DAT_0000
        clc
        adc #$08
        sta z:DAT_0000
        lda z:DAT_0001
        adc #$00
        sta z:DAT_0001
        dec z:AttrStep
        bne LAB_PRG7__e6ed
        rts


;============================================================================
; WriteTextRow
;============================================================================
; WriteTextRow (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

WriteTextRow:
        lda z:DAT_0001
        sta a:PPUADDR
        lda z:DAT_0000
        sta a:PPUADDR
        ldx z:DAT_0004
LAB_PRG7__e70e:
        lda ($02),Y
        sta a:PPUDATA
        iny
        dex
        bne LAB_PRG7__e70e
        rts


;============================================================================
; ReadTextDescriptor
;============================================================================
; ReadTextDescriptor (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

ReadTextDescriptor:
        asl
        sta z:DispatchTargetPtr
        asl
        clc
        adc z:DispatchTargetPtr
        tay
        ldx #$00
LAB_PRG7__e722:
        lda ($14),Y
        sta z:DAT_0000,X
        iny
        inx
        cpx #$06
        bne LAB_PRG7__e722
        rts


;============================================================================
; FUN_PRG7__e72d
;============================================================================
; FUN_PRG7__e72d (size 65)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e72d:
        jsr ReadTextDescriptor
        ldx z:PpuCmdLength
        ldy #$00
LAB_PRG7__e734:
        lda z:DAT_0004
        sta $0520,X
        inx
        lda z:DAT_0001
        sta $0520,X
        inx
        lda z:DAT_0000
        sta $0520,X
        inx
        lda z:DAT_0004
        sta z:DispatchTargetPtr
LAB_PRG7__e74a:
        lda ($02),Y
        sta $0520,X
        inx
        iny
        dec z:DispatchTargetPtr
        bne LAB_PRG7__e74a
        lda z:DAT_0000
        clc
        adc #$20
        sta z:DAT_0000
        lda z:DAT_0001
        adc #$00
        sta z:DAT_0001
        dec z:AttrStep
        bne LAB_PRG7__e734
        lda #$00
        sta $0520,X
        stx z:PpuCmdLength
        rts


;============================================================================
; DispatchByBitMask
;============================================================================
; DispatchByBitMask (size 14)
;
; and DispatchTableCall ： A ****index。
;
; OUTPUTS:
;     Behavior: A to p， = table[p*2]；A=0 fetch table[1]。
;     : index = 2 * position_of_lowest_set_bit(A)。
;     : DispatchTableCall A index（table[A*2]），E76E A index。
;     :
;     STY $18 / TAY / BEQ $E780 / LDY #$01
;     ROR / BCS $E781 / INY / INY / BNE $E775
;     STY $18 / ASL / TAY / INY
;     PLA / STA $14 / PLA / STA $15
;     LDA ($14),Y / STA $16 / INY / LDA ($14),Y / STA $17
;     LDY $18 / JMP ($0016)
;
;============================================================================

DispatchByBitMask:
        sty z:DispatchArg
        tay
        beq LAB_PRG7__e780
        ldy #$01
LAB_PRG7__e775:
        ror
        bcs LAB_PRG7__e781
        iny
        iny
        bne LAB_PRG7__e775


;============================================================================
; DispatchTableCall
;============================================================================
; DispatchTableCall (size 25)
;
; Generic table-index indirect call dispatcher. Not just for GameState!
; Reads function pointer from inline table after call site, jumps to it.
;
; INPUTS:
;     A = table index (0..N-1); inline .word table follows call site
;
; OUTPUTS:
;     None (JMP to target)
;
; CALLS:
;     None (indirect jump via $16)
;
; XREFS:
;     MainLoopState dispatch ($E0AB table)
;     ApiDispatchPhase ($C209) - 90+ calls in PRG6
;     NMI fade dispatch (D481 via $235&0F)
;
; SEE ALSO:
;     docs/Analysis.md §3.1
;============================================================================

DispatchTableCall:
        sty z:DispatchArg
        asl
        tay
LAB_PRG7__e780:
        iny
LAB_PRG7__e781:
        pla
        sta z:GameStateTablePtr
        pla
        sta z:GameStateTablePtrHi
        lda ($14),Y
        sta z:DispatchTargetPtr
        iny
        lda ($14),Y
        sta z:DispatchTargetPtrHi
        ldy z:DispatchArg
        jmp ($16)


;============================================================================
; PollControllers
;============================================================================
; PollControllers (size 32)
;
; ：$B7&$0B→UpdateJoypadEdges；； ShiftReadJoyPads + ($25/$28)
;
;============================================================================

PollControllers:
        lda z:NmiState
        bne UpdateJoypadEdges
        lda z:DAT_00b7
        and #$0B
        beq LAB_PRG7__e7af
        jsr UpdateJoypadEdges
        lda z:Joy1Edge
        and #$02
        beq LAB_PRG7__e7f5
        lda z:DAT_00a7
        beq LAB_PRG7__e7f5
        dec z:DAT_00a7
        rts
LAB_PRG7__e7af:
        lda z:FrameCounterLo
        and #$01
        bne LAB_PRG7__e7f5


;============================================================================
; UpdateJoypadEdges
;============================================================================
; UpdateJoypadEdges (size 32)
;
; $24/$27←$23/$26；ShiftReadJoyPads or$4016/$4017； $25=(^)&(P1)，$28(P2)
;
;============================================================================

UpdateJoypadEdges:
        lda z:Joy1State
        sta z:Joy1Prev
        lda z:Joy2State
        sta z:Joy2Prev
        lda z:MainLoopCond1
        bpl LAB_PRG7__e7e2


;============================================================================
; ShiftReadJoyPads
;============================================================================
; ShiftReadJoyPads (size 33)
;
; $4016=0()；loop 8 times：$23/26 ， $4016/$4017 bit0-1 bit7
;
;============================================================================

ShiftReadJoyPads:
        ldx #$01
        stx a:JOY1
        dex
        stx a:JOY1
        ldx #$08
LAB_PRG7__e7cc:
        lda a:JOY1
        and #$03
        cmp #$01
        ror z:Joy1State
        lda a:JOY2
        and #$03
        cmp #$01
        ror z:Joy2State
        dex
        bne LAB_PRG7__e7cc
        rts
LAB_PRG7__e7e2:
        jsr ShiftReadJoyPads
        lda z:Joy1State
        eor z:Joy1Prev
        and z:Joy1State
        sta z:Joy1Edge
        lda z:Joy2State
        eor z:Joy2Prev
        and z:Joy2State
        sta z:Joy2Edge
LAB_PRG7__e7f5:
        rts


;============================================================================
; InitPlayerName
;============================================================================
; InitPlayerName (size 26)
;
; default "Yoshikawa "($E804-$E80D) and $0100-$0109，（RAM）
;
;============================================================================

InitPlayerName:
        ldx #$08
LAB_PRG7__e7f8:
        lda $E804,X
        cmp $0100,X
        bne LAB_PRG7__e80e
        dex
        bpl LAB_PRG7__e7f8
        rts
DefaultPlayerName:
        .byte $59, $6F, $73, $68, $69, $6B, $61
DAT_PRG7__e80b:
        .byte $77
DAT_PRG7__e80c:
        .byte $61
DAT_PRG7__e80d:
        .byte $00
LAB_PRG7__e80e:
        ldx #$09
LAB_PRG7__e810:
        lda $E804,X
        sta $0100,X
        dex
        bpl LAB_PRG7__e810
        rts


;============================================================================
; CallBankedRoutine
;============================================================================
; CallBankedRoutine (size 64)
;
; Far-call trampoline: switches to target bank, reads function pointer from
; $8080+offset table, jumps to it, restores original bank on return.
;
; INPUTS:
;     X = FarCallTable index at $FEF0
;
; OUTPUTS:
;     None (preserves registers via stack)
;
; CALLS:
;     RestorePrgBank - switch to target bank
;     JumpViaPointer - indirect jump to function
;
; XREFS:
;     90+ JSR $C209 sites (PRG6 dispatch)
;     RunGameFrame
;
; SEE ALSO:
;     docs/Analysis.md §4.4
;============================================================================

CallBankedRoutine:
        bit FarCallFlags
        bmi LAB_PRG7__e836
        lda $FEF1,X
        cmp #$40
        bcc LAB_PRG7__e836
        sta z:JumpViaPtrHi
        lda $FEF0,X
        sta z:JumpViaPtr
        lda z:CurrentPrgBank
        pha
        jsr JumpViaPointer
CallBankedFixedTail:
        jmp RestorePrgBankAndPop
LAB_PRG7__e836:
        lda $FEF0,X
        sta z:FarCallOffset
        lda $FEF1,X
        sta a:TargetPrgBank
        lda z:CurrentPrgBank
        pha
        jsr RestorePrgBank
        ldx z:FarCallOffset
        lda $8080,X
        sta z:JumpViaPtr
        lda $8081,X
        sta z:JumpViaPtrHi
        jsr JumpViaPointer
RestorePrgBankAndPop:
        pla
        sta a:TargetPrgBank


;============================================================================
; RestorePrgBank
;============================================================================
; RestorePrgBank (size 13)
;
; Switches PRG bank at $8000-$BFFF to value in TargetPrgBank ($132).
; Protected by BankSwitchCritical ($22) flag.
;
; INPUTS:
;     TargetPrgBank ($132) = bank number 0-7
;
; OUTPUTS:
;     Mapper register $7EF8 = bank, $DE = bank mirror
;
; CALLS:
;     None
;
; XREFS:
;     Called by many routines
;
; SEE ALSO:
;     docs/Analysis.md §4.4
;============================================================================

RestorePrgBank:
        inc z:BankSwitchCritical
        lda a:TargetPrgBank
        sta z:CurrentPrgBank
        sta a:MapperPrgBank8000
        dec z:BankSwitchCritical
        rts


;============================================================================
; JumpViaPointer
;============================================================================
; JumpViaPointer (size 3)
;
; JMP ($001D) —— $1D/$1E
;
;============================================================================

JumpViaPointer:
        jmp ($1d)


;============================================================================
; FUN_PRG7__e86a
;============================================================================
; FUN_PRG7__e86a (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e86a:
        inc z:BankSwitchCritical
        lda $012A,X
        sta $D6,X
        sta $7EF0,X
        dec z:BankSwitchCritical
        rts


;============================================================================
; ApplyPrgAndChrBanks
;============================================================================
; ApplyPrgAndChrBanks (size 3)
;
; JSR RestorePrgBank；$7EF9=2；SetChrBanks
;
;============================================================================

ApplyPrgAndChrBanks:
        jsr RestorePrgBank


;============================================================================
; SetChrBanks
;============================================================================
; SetChrBanks (size 54)
;
; $7EF9=2()；CHR bank0-7($7EF0-$7EF7)← $12A-$131
;
;============================================================================

SetChrBanks:
        lda #$02
        sta a:MapperConfigReg
        jsr CnShadowBanks01            ; CN: was lda ChrBankShadow0/bank0 + ChrBankShadow1/bank1
        .byte $EA, $EA, $EA, $EA, $EA, $EA, $EA, $EA, $EA
        lda a:ChrBankShadow2
        sta a:MapperChrBank2
        lda a:ChrBankShadow3
        sta a:MapperChrBank3
        lda a:ChrBankShadow4
        sta a:MapperChrBank4
        lda a:ChrBankShadow5
        sta a:MapperChrBank5
        lda a:ChrBankShadow6
        sta a:MapperChrBank6
        lda a:ChrBankShadow7
        sta a:MapperChrBank7
        rts


;============================================================================
; ApplySplitChrBanks
;============================================================================
; ApplySplitChrBanks (size 53)
;
; IRQ split screenthen CHR group mapper（$7EF9=3 then CHR0-7 all）。
;
; OUTPUTS:
;     Called: E4C2(IrqSplitHandler0)。
;
;============================================================================

ApplySplitChrBanks:
        lda #$03
        sta a:MapperConfigReg
        lda a:DAT_0137
        sta a:MapperChrBank0
        lda a:DAT_0138
        sta a:MapperChrBank1
        lda a:DAT_0139
        sta a:MapperChrBank2
        lda a:DAT_013a
        sta a:MapperChrBank3
        lda a:DAT_013b
        ldx z:SplitModeSelect
        bne LAB_PRG7__e8d6
        lda #$75
LAB_PRG7__e8d6:
        sta a:MapperChrBank4
        lda #$75
        sta a:MapperChrBank5
        sta a:MapperChrBank6
        sta a:MapperChrBank7
        rts


;============================================================================
; FUN_PRG7__e8e5
;============================================================================
; FUN_PRG7__e8e5 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e8e5:
        jsr SetChrBanks
        jsr StartSpriteDma
        jsr RestorePpuCtrlScroll
        jsr EnableNmi
        jmp FUN_PRG7__e616


;============================================================================
; FUN_PRG7__e8f4
;============================================================================
; FUN_PRG7__e8f4 (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e8f4:
        bit FarCallFlags
        bmi LAB_PRG7__e911
        lda #$02
        and z:Joy2Edge
        bne LAB_PRG7__e90d
        lda #$10
        and z:Joy2Edge
        beq LAB_PRG7__e911
        lda #$08
        sta a:DAT_023f
        jmp JmpTbl_Unk_DC16
LAB_PRG7__e90d:
        lda #$80
        sta z:MainLoopState
LAB_PRG7__e911:
        rts


;============================================================================
; FUN_PRG7__e912
;============================================================================
; FUN_PRG7__e912 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e912:
        bit FarCallFlags
        bmi LAB_PRG7__e911
        lda z:Joy2State
        and #$40
        beq LAB_PRG7__e929
        lda z:Joy2Edge
        and #$01
        beq LAB_PRG7__e929
        lda z:GameStatusFlags
        eor #$80
        sta z:GameStatusFlags
LAB_PRG7__e929:
        rts


;============================================================================
; FUN_PRG7__e92a
;============================================================================
; FUN_PRG7__e92a (size 73)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e92a:
        lda z:Joy1Edge
        and #$04
        beq LAB_PRG7__e972
        lda z:DAT_00b6
        and #$FE
        bne LAB_PRG7__e972
        lda z:DAT_00b7
        and #$FF
        bne LAB_PRG7__e972
        lda a:PaletteMailbox0
        cmp #$07
        beq LAB_PRG7__e972
        lda a:DAT_0253
        bne LAB_PRG7__e972
        lda #$02
        sta z:SplitModeSelect
        lda #$0A
        sta a:DAT_013f
        ldx #$14
        jsr FUN_PRG7__d55f
        lda #$40
        sta z:SceneMusicEnable
        ora z:NmiState
        sta z:NmiState
        lda #$0F
        sta a:DAT_0510
        jsr ClearSoundQueue
        bit z:GameModeFlags
        bpl LAB_PRG7__e972
        lda a:DAT_021f
        and #$01
        sta a:DAT_021f
LAB_PRG7__e972:
        rts


;============================================================================
; FUN_PRG7__e973
;============================================================================
; FUN_PRG7__e973 (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__e973:
        jsr FUN_PRG7__e912
        lda z:SplitModeSelect
        cmp #$03
        bne LAB_PRG7__e972
        lda z:Joy1Edge
        and #$04
        beq LAB_PRG7__e972
        lda #$00
        sta z:SceneMusicEnable
        sta z:SplitModeSelect
        jsr FUN_PRG7__d55d
        lda z:FrameCounterLo
        and #$FE
        sta z:FrameCounterLo
        lda z:NmiState
        and #$B0
        sta z:NmiState
        lda z:DAT_00fd
        jmp JmpTbl_ApiStartMusic


;============================================================================
; UpdatePpuFrame
;============================================================================
; UpdatePpuFrame (size 223)
;
; PPU：$73==0: $74<$10→UploadPalette；$520!=0→$7EF9=$72 thenby$0520(,,)$2006/$2007；
; $73==1/2→UpdatePpuSplitMode/WritePpuAddrDataPair group；clear $74/$520/$73
;
;============================================================================

UpdatePpuFrame:
        lda z:PpuUpdateMode
        bne LAB_PRG7__e9f4
        lda z:PpuCmdLength
        cmp #$10
        bcs LAB_PRG7__e9a9
        jsr UploadPalette
LAB_PRG7__e9a9:
        ldy a:PpuCmdStream
        beq LAB_PRG7__e9ea
        lda z:AudioMode
        sta a:MapperConfigReg
        ldx #$00
        tya
LAB_PRG7__e9b6:
        php
        lda #$00
        plp
        bpl LAB_PRG7__e9be
        lda #$04
LAB_PRG7__e9be:
        ora z:PpuCtrlShadow
        sta a:PPUCTRL
        tya
        and #$7F
        tay
        inx
        lda $0520,X
        sta a:PPUADDR
        inx
        lda $0520,X
        sta a:PPUADDR
        inx
LAB_PRG7__e9d6:
        lda $0520,X
        sta a:PPUDATA
        inx
        dey
        bne LAB_PRG7__e9d6
        ldy $0520,X
        bne LAB_PRG7__e9b6
        lda z:PpuCtrlShadow
        sta a:PPUCTRL
LAB_PRG7__e9ea:
        lda #$00
        sta z:PpuCmdLength
        sta a:PpuCmdStream
        sta z:PpuUpdateMode
        rts
LAB_PRG7__e9f4:
        jsr CnPpuUpdateNote         ; CN: clears CnMenuPatched ($0134), then SetChrBanks
        lda z:PpuUpdateMode
        cmp #$01
        beq LAB_PRG7__ea1f
        cmp #$02
        beq LAB_PRG7__ea25
        jsr UpdatePpuSplitMode
        lda z:PpuCtrlShadow
        sta a:PPUCTRL
        ldx #$30
        jsr WritePpuAddrDataPair
        lda $0540,X
        sta a:PPUDATA
        lda $0541,X
        sta a:PPUDATA
        ldx #$52
        jmp LAB_PRG7__ea3d
LAB_PRG7__ea1f:
        jsr UpdatePpuSplitMode
        jmp LAB_PRG7__e9ea
LAB_PRG7__ea25:
        lda z:PpuCtrlShadow
        sta a:PPUCTRL
        ldx #$00
        jsr WritePpuAddrDataPair
        lda $0540,X
        sta a:PPUDATA
        lda $0541,X
        sta a:PPUDATA
        ldx #$22
LAB_PRG7__ea3d:
        lda #$23
        sta a:PPUADDR
        lda $0520,X
        sta a:PPUADDR
        lda $0521,X
        sta a:PPUDATA
        lda $0522,X
        sta a:PPUDATA
        lda $0523,X
        sta a:PPUDATA
        lda $0524,X
        sta a:PPUDATA
        lda $0525,X
        sta a:PPUDATA
        lda $0526,X
        sta a:PPUDATA
        lda $0527,X
        sta a:PPUDATA
        lda $0528,X
        sta a:PPUDATA
        jmp LAB_PRG7__e9ea


;============================================================================
; UpdatePpuSplitMode
;============================================================================
; UpdatePpuSplitMode (size 135)
;
; $2000=$2E|4；WritePpuAddrDataPair(0)；$2006=$054E,$2007=$054F
;
;============================================================================

UpdatePpuSplitMode:
        lda z:PpuCtrlShadow
        ora #$04
        sta a:PPUCTRL
        ldx #$00
        jsr WritePpuAddrDataPair
        ldy #$23
        sty a:PPUADDR
        lda a:DAT_0540
        sta a:PPUADDR
        lda a:DAT_0541
        sta a:PPUDATA
        sty a:PPUADDR
        lda a:DAT_0542
        sta a:PPUADDR
        lda a:DAT_0543
        sta a:PPUDATA
        sty a:PPUADDR
        lda a:DAT_0544
        sta a:PPUADDR
        lda a:DAT_0545
        sta a:PPUDATA
        sty a:PPUADDR
        lda a:DAT_0546
        sta a:PPUADDR
        lda a:DAT_0547
        sta a:PPUDATA
        sty a:PPUADDR
        lda a:DAT_0548
        sta a:PPUADDR
        lda a:DAT_0549
        sta a:PPUDATA
        sty a:PPUADDR
        lda a:DAT_054a
        sta a:PPUADDR
        lda a:DAT_054b
        sta a:PPUDATA
        sty a:PPUADDR
        lda a:DAT_054c
        sta a:PPUADDR
        lda a:DAT_054d
        sta a:PPUDATA
        sty a:PPUADDR
        lda a:DAT_054e
        sta a:PPUADDR
        lda a:DAT_054f
        sta a:PPUDATA
        rts


;============================================================================
; WritePpuAddrDataPair
;============================================================================
; WritePpuAddrDataPair (size 193)
;
; $2006=$0521+Y；$2007=$053F+Y（bytes PPU ）
;
;============================================================================

WritePpuAddrDataPair:
        lda $0520,X
        sta a:PPUADDR
        lda $0521,X
        sta a:PPUADDR
        lda $0522,X
        sta a:PPUDATA
        lda $0523,X
        sta a:PPUDATA
        lda $0524,X
        sta a:PPUDATA
        lda $0525,X
        sta a:PPUDATA
        lda $0526,X
        sta a:PPUDATA
        lda $0527,X
        sta a:PPUDATA
        lda $0528,X
        sta a:PPUDATA
        lda $0529,X
        sta a:PPUDATA
        lda $052A,X
        sta a:PPUDATA
        lda $052B,X
        sta a:PPUDATA
        lda $052C,X
        sta a:PPUDATA
        lda $052D,X
        sta a:PPUDATA
        lda $052E,X
        sta a:PPUDATA
        lda $052F,X
        sta a:PPUDATA
        lda $0530,X
        sta a:PPUDATA
        lda $0531,X
        sta a:PPUDATA
        lda $0532,X
        sta a:PPUDATA
        lda $0533,X
        sta a:PPUDATA
        lda $0534,X
        sta a:PPUDATA
        lda $0535,X
        sta a:PPUDATA
        lda $0536,X
        sta a:PPUDATA
        lda $0537,X
        sta a:PPUDATA
        lda $0538,X
        sta a:PPUDATA
        lda $0539,X
        sta a:PPUDATA
        lda $053A,X
        sta a:PPUDATA
        lda $053B,X
        sta a:PPUDATA
        lda $053C,X
        sta a:PPUDATA
        lda $053D,X
        sta a:PPUDATA
        lda $053E,X
        sta a:PPUDATA
        lda $053F,X
        sta a:PPUDATA
        rts


;============================================================================
; ClearSoundQueue
;============================================================================
; ClearSoundQueue (size 26)
;
; $4015=0()；$06AC/$06B0=0； $0600/$0615/.../$0693(8×0x15B) bytes=$FF()
;
;============================================================================

ClearSoundQueue:
        ldy #$00
        sty a:DAT_06b0
        sty a:SND_CHN
        sty a:DAT_06ac
LAB_PRG7__ebce:
        lda #$FF
        sta $0600,Y
        tya
        clc
        adc #$15
        tay
        cmp #$A8
        bne LAB_PRG7__ebce
        rts
        .byte $A0, $00, $8C, $B0, $06, $8C, $15, $40
        .byte $8C, $AC, $06, $A9, $FF, $99, $00, $06
        .byte $98, $18, $69, $15, $A8, $C9, $54, $D0
        .byte $F2, $60


;============================================================================
; FUN_PRG7__ebf7
;============================================================================
; FUN_PRG7__ebf7 (size 101)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ebf7:
        sta z:DAT_00fc
        tya
        pha
        txa
        pha
        inc z:BankSwitchCritical
        lda #$03
        sta a:MapperPrgBank8000
        dec z:BankSwitchCritical
        lda z:DAT_00fc
        ldy #$00
        sty z:DAT_00fe_1
        asl
        rol z:DAT_00fe_1
        asl
        rol z:DAT_00fe_1
        clc
        adc #$E0
        sta z:DAT_00fe
        lda #$80
        adc z:DAT_00fe_1
        sta z:DAT_00fe_1
        lda ($FE),Y
        tax
        lda $0600,X
        cmp #$FF
        beq LAB_PRG7__ec36
        lda $0601,X
        and #$03
        tay
        lda $EC5C,Y
        and a:DAT_06ac
        sta a:DAT_06ac
LAB_PRG7__ec36:
        ldy #$01
        lda ($FE),Y
        sta $0601,X
        iny
        lda ($FE),Y
        sta $0602,X
        iny
        lda ($FE),Y
        sta $0603,X
        lda #$00
        sta $0600,X
        inc z:BankSwitchCritical
        lda z:CurrentPrgBank
        sta a:MapperPrgBank8000
        dec z:BankSwitchCritical
        pla
        tax
        pla
        tay
        rts
DAT_PRG7__ec5c:
        .byte $0E, $0D, $0B, $07


;============================================================================
; JmpTbl_PlayMusicByNum
;============================================================================
; JmpTbl_PlayMusicByNum (size 38)
;
; Load track data into sound engine by song number：$FD=song number；bysong number<<2 from $EC86 fetch 4 track pointers，one by one EBF7 load。
;
; OUTPUTS:
;     Called: ApiPlayMusic(C28A)、PlaySceneMusic、state routines。
;
;============================================================================

JmpTbl_PlayMusicByNum:
        sta z:DAT_00fd
JmpTbl_ApiStartMusic:
        asl
        asl
        tay
        lda $EC86,Y
        bmi LAB_PRG7__ec85
        jsr FUN_PRG7__ebf7
        lda $EC87,Y
        bmi LAB_PRG7__ec85
        jsr FUN_PRG7__ebf7
        lda $EC88,Y
        bmi LAB_PRG7__ec85
        jsr FUN_PRG7__ebf7
        lda $EC89,Y
        bmi LAB_PRG7__ec85
        jsr FUN_PRG7__ebf7
LAB_PRG7__ec85:
        rts
DAT_PRG7__ec86:
        .byte $00
DAT_PRG7__ec87:
        .byte $01
DAT_PRG7__ec88:
        .byte $02
DAT_PRG7__ec89:
        .byte $03, $04, $05, $06, $07, $08, $09, $0A
        .byte $0B, $0C, $0D, $0E, $80, $0F, $10, $11
        .byte $12, $13, $14, $15, $16, $17, $18, $19
        .byte $1A, $1B, $1C, $1D, $1E, $1F, $20, $21
        .byte $22, $23, $24, $80, $80, $25, $26, $27
        .byte $28, $29, $2A, $2B, $2C, $2D, $2E, $2F
        .byte $80, $30, $31, $32, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $80


;============================================================================
; FUN_PRG7__ecc6
;============================================================================
; FUN_PRG7__ecc6 (size 138)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__ecc6:
        lda #$00
        sta z:DAT_006b
LAB_PRG7__ecca:
        sta z:DAT_0008
        sta z:DAT_0009
LAB_PRG7__ecce:
        lda z:DAT_0001
        asl
        tay
        lda ($04),Y
        sta z:DAT_000a
        iny
        lda ($04),Y
        sta z:DAT_000b
        ldx z:OamIndex
        cpx #$FF
        beq LAB_PRG7__ed43
        ldy #$00
LAB_PRG7__ece3:
        lda ($0A),Y
        cmp #$80
        beq LAB_PRG7__ed43
        lda #$00
        sta z:TileDefPtr
        lda ($0A),Y
        bpl LAB_PRG7__ecf3
        dec z:TileDefPtr
LAB_PRG7__ecf3:
        clc
        adc z:DAT_0000
        sta $0700,X
        lda z:TileDefPtr
        adc z:DAT_0008
        bne LAB_PRG7__ed46
        iny
        lda ($0A),Y
        ora z:DAT_006b
        sta $0701,X
        iny
        lda ($0A),Y
        eor z:DAT_0002
        sta $0702,X
        iny
        lda #$00
        sta z:TileDefPtr
        bit z:DAT_0002
        lda ($0A),Y
        bvc LAB_PRG7__ed1f
        lda #$F8
        sec
        sbc ($0A),Y
LAB_PRG7__ed1f:
        bpl LAB_PRG7__ed23
        dec z:TileDefPtr
LAB_PRG7__ed23:
        clc
        adc z:DAT_0003
        sta z:TileDefPtrHi
        sta $0703,X
        lda z:TileDefPtr
        adc z:DAT_0009
        bne LAB_PRG7__ed49
        lda z:TileDefPtrHi
        cmp #$F9
        bcs LAB_PRG7__ed49
        inx
        inx
        inx
        inx
        bne LAB_PRG7__ed40
        dex
        bne LAB_PRG7__ed43
LAB_PRG7__ed40:
        iny
        bne LAB_PRG7__ece3
LAB_PRG7__ed43:
        stx z:OamIndex
        rts
LAB_PRG7__ed46:
        iny
        iny
        iny
LAB_PRG7__ed49:
        lda #$F0
        sta $0700,X
        bne LAB_PRG7__ed40


;============================================================================
; ScrollStepTick
;============================================================================
; ScrollStepTick (size 118)
;
; Scroll step tick: one call = one X step then Y step. Checks direction
; flags ($6A), advances scroll position, draws new tiles.
;
; INPUTS:
;     ScrollDirFlags ($6A) bits 7-6 = X direction, bits 5-4 = Y direction
;     ScrollXLimit ($6D), ScrollYLimit ($71)
;
; OUTPUTS:
;     GameStatusFlags.6 set when Y reaches target
;     AudioMode = 2
;
; CALLS:
;     StepScrollX - X axis step
;     SnapshotScrollPos - save scroll position
;     AddToScrollPtrY - adjust Y pointer
;     DrawTileRow - draw new row
;
; XREFS:
;     InitSceneScrollDraw
;
; SEE ALSO:
;     docs/Analysis.md §4.6
;============================================================================

ScrollStepTick:
        ldx #$02
        stx z:AudioMode
        jsr StepScrollX
        lda z:ScrollDirFlags
        and #$30
        beq LAB_PRG7__edc5
        cmp #$10
        bne LAB_PRG7__ed88
LAB_PRG7__ed61:
        lda z:DAT_0033
        bne LAB_PRG7__ed69
        lda z:DAT_0035
        beq LAB_PRG7__ed83
LAB_PRG7__ed69:
        dec z:DAT_0033
        lda z:DAT_0033
        cmp #$FF
        bne LAB_PRG7__ed77
        lda #$EF
        sta z:DAT_0033
        dec z:DAT_0035
LAB_PRG7__ed77:
        lda z:DAT_0033
        and #$07
        bne LAB_PRG7__ed83
        jsr SnapshotScrollPos
        jsr DrawTileRow
LAB_PRG7__ed83:
        inc z:DAT_007c
        bne LAB_PRG7__ed61
        rts
LAB_PRG7__ed88:
        lda z:DAT_0033
        sec
        sbc #$40
        bne LAB_PRG7__eda0
        lda z:DAT_0035
        cmp z:ScrollYLimit
        bne LAB_PRG7__eda0
        lda #$00
        sta z:DAT_007d
        lda z:GameStatusFlags
        ora #$40
        sta z:GameStatusFlags
        rts
LAB_PRG7__eda0:
        inc z:DAT_0033
        lda z:DAT_0033
        cmp #$F0
        bne LAB_PRG7__edae
        lda #$00
        sta z:DAT_0033
        inc z:DAT_0035
LAB_PRG7__edae:
        lda z:DAT_0033
        and #$07
        bne LAB_PRG7__edc1
        jsr SnapshotScrollPos
        inc z:SnapPosYHi
        lda #$F8
        jsr JmpTbl_AddToScrollPtrY
        jsr DrawTileRow
LAB_PRG7__edc1:
        dec z:DAT_007d
        bne LAB_PRG7__ed88
LAB_PRG7__edc5:
        rts


;============================================================================
; StepScrollX
;============================================================================
; StepScrollX (size 94)
;
; X axisstep：direction $6A&$C0(bit7=)；every 8 pixels SnapshotScrollPos+DrawTileColumn；bounds $6D
;
;============================================================================

StepScrollX:
        lda z:ScrollDirFlags
        and #$C0
        beq LAB_PRG7__edc5
        bmi LAB_PRG7__edf1
LAB_PRG7__edce:
        lda z:DAT_002f
        bne LAB_PRG7__edd6
        lda z:DAT_0031
        beq LAB_PRG7__edec
LAB_PRG7__edd6:
        dec z:DAT_002f
        lda z:DAT_002f
        cmp #$FF
        bne LAB_PRG7__ede0
        dec z:DAT_0031
LAB_PRG7__ede0:
        lda z:DAT_002f
        and #$07
        bne LAB_PRG7__edec
        jsr SnapshotScrollPos
        jsr DrawTileColumn
LAB_PRG7__edec:
        inc z:DAT_007e
        bne LAB_PRG7__edce
        rts
LAB_PRG7__edf1:
        lda z:DAT_002f
        bne LAB_PRG7__edfb
        lda z:DAT_0031
        cmp z:ScrollXLimit
        bcs LAB_PRG7__ee1f
LAB_PRG7__edfb:
        inc z:DAT_002f
        bne LAB_PRG7__ee01
        inc z:DAT_0031
LAB_PRG7__ee01:
        lda z:DAT_002f
        and #$07
        bne LAB_PRG7__ee1f
        lda z:DAT_002f
        clc
        adc #$F8
        sta z:SnapPosXLo
        lda z:DAT_0031
        adc #$00
        sta z:SnapPosXHi
        lda z:DAT_0033
        sta z:SnapPosYLo
        lda z:DAT_0035
        sta z:SnapPosYHi
        jsr DrawTileColumn
LAB_PRG7__ee1f:
        dec z:DAT_007f
        bne LAB_PRG7__edf1
        rts


;============================================================================
; DrawTileColumn
;============================================================================
; DrawTileColumn (size 52)
;
; by X($78) calculate nametable column address($2000+$78>>3)，BuildTileColData+BuildAttrColData then QueueTileRowBytes($1E)+QueueAttrCol
;
;============================================================================

DrawTileColumn:
        lda #$20
        jsr QueuePpuByte
        lda z:SnapPosXLo
        lsr
        lsr
        lsr
        jsr QueuePpuByte
        lda #$01
        sta z:PpuUpdateMode
        ldy #$00
        lda z:SnapPosXLo
        and #$08
        beq LAB_PRG7__ee3e
        iny
LAB_PRG7__ee3e:
        sty z:DAT_0004
        jsr BuildTileColData
        inc z:SnapPosYHi
        lda #$00
        sta z:DAT_00d2
        sta z:TileBufWriteIdx
        jsr BuildAttrColData
        lda #$1E
        jsr QueueTileRowBytes
        dec z:SnapPosYHi
        jmp QueueAttrCol


;============================================================================
; BuildTileColData
;============================================================================
; BuildTileColData (size 29)
;
; by $7A>>3 fromfetch tile to $05A0（$11 step $10=16）
;
;============================================================================

BuildTileColData:
        lda z:SnapPosYLo
        lsr
        lsr
        lsr
        sta z:TileBufWriteIdx
        sta z:DAT_001c
        lda #$1E
        sec
        sbc z:DAT_001c
        sta z:DAT_001b
        and #$01
        sta z:DAT_00d2
        jsr GetMapChunkPtr
        jsr CalcMapChunkOffset
        jmp LAB_PRG7__ee83


;============================================================================
; BuildAttrColData
;============================================================================
; BuildAttrColData (size 64)
;
; （$11=GetHighNibble($78)，step $10）
;
;============================================================================

BuildAttrColData:
        lda z:DAT_001c
        beq LAB_PRG7__eeb4
        sta z:DAT_001b
        jsr GetMapChunkPtr
        lda z:SnapPosXLo
        jsr GetHighNibble
LAB_PRG7__ee83:
        sta z:MapChunkOffset
        ldx z:TileBufWriteIdx
        jsr GetTileDefPtr
        ldy z:DAT_0004
        lda z:DAT_00d2
        beq LAB_PRG7__ee97
        bne LAB_PRG7__eea1
LAB_PRG7__ee92:
        jsr GetTileDefPtr
        ldy z:DAT_0004
LAB_PRG7__ee97:
        lda ($06),Y
        sta $05A0,X
        inx
        dec z:DAT_001b
        beq LAB_PRG7__eeb4
LAB_PRG7__eea1:
        iny
        iny
        lda ($06),Y
        sta $05A0,X
        inx
        lda z:MapChunkOffset
        clc
        adc #$10
        sta z:MapChunkOffset
        dec z:DAT_001b
        bne LAB_PRG7__ee92
LAB_PRG7__eeb4:
        rts


;============================================================================
; DrawTileRow
;============================================================================
; DrawTileRow (size 63)
;
; by Y($7A) calculate nametable row address($2000/$2400)，BuildTileRow+BuildAttrRow then QueueTileRowBytes($20)+QueueAttrRow
;
;============================================================================

DrawTileRow:
        lda z:PpuUpdateMode
        ora #$02
        sta z:PpuUpdateMode
        lda z:SnapPosYLo
        rol
        rol
        rol
        and #$03
        ora #$20
        jsr QueuePpuByte
        lda z:SnapPosYLo
        and #$38
        asl
        asl
        jsr QueuePpuByte
        ldy #$00
        lda z:SnapPosYLo
        and #$08
        beq LAB_PRG7__eeda
        ldy #$02
LAB_PRG7__eeda:
        sty z:DAT_0004
        jsr BuildTileRow
        inc z:SnapPosXHi
        lda #$00
        sta z:DAT_00d2
        sta z:TileBufWriteIdx
        jsr BuildAttrRow
        lda #$20
        jsr QueueTileRowBytes
        dec z:SnapPosXHi
        jmp QueueAttrRow


;============================================================================
; BuildTileRow
;============================================================================
; BuildTileRow (size 29)
;
; by $78>>3/$7A>>3 fromfetch tile indexto $05A0（via $06 +0/+1 ）
;
;============================================================================

BuildTileRow:
        lda z:SnapPosXLo
        lsr
        lsr
        lsr
        sta z:TileBufWriteIdx
        sta z:DAT_001c
        lda #$20
        sec
        sbc z:DAT_001c
        sta z:DAT_001b
        and #$01
        sta z:DAT_00d2
        jsr GetMapChunkPtr
        jsr CalcMapChunkOffset
        jmp LAB_PRG7__ef1e


;============================================================================
; BuildAttrRow
;============================================================================
; BuildAttrRow (size 57)
;
; BuildTileRow fetchbytes（$11=$7A&$F0）
;
;============================================================================

BuildAttrRow:
        lda z:DAT_001c
        beq LAB_PRG7__eeb4
        sta z:DAT_001b
        jsr GetMapChunkPtr
        lda z:SnapPosYLo
        and #$F0
LAB_PRG7__ef1e:
        sta z:MapChunkOffset
        ldx z:TileBufWriteIdx
        jsr GetTileDefPtr
        ldy z:DAT_0004
        lda z:DAT_00d2
        beq LAB_PRG7__ef32
        bne LAB_PRG7__ef3c
LAB_PRG7__ef2d:
        jsr GetTileDefPtr
        ldy z:DAT_0004
LAB_PRG7__ef32:
        lda ($06),Y
        sta $05A0,X
        inx
        dec z:DAT_001b
        beq LAB_PRG7__ef49
LAB_PRG7__ef3c:
        iny
        lda ($06),Y
        sta $05A0,X
        inx
        inc z:MapChunkOffset
        dec z:DAT_001b
        bne LAB_PRG7__ef2d
LAB_PRG7__ef49:
        rts


;============================================================================
; QueueAttrCol
;============================================================================
; QueueAttrCol (size 72)
;
; column version QueueAttrRow：SetAttrMasks($CF/$3F or $F3/$FC)、$0005=8、MergeAttrColBits($78)、8bytes
;
;============================================================================

QueueAttrCol:
        ldy #$FC
        ldx #$CF
        lda z:SnapPosXLo
        and #$10
        beq LAB_PRG7__ef58
        ldy #$F3
        ldx #$3F
LAB_PRG7__ef58:
        jsr SetAttrMasks
        lda #$08
        sta z:AttrStep
        lda z:SnapPosYLo
        jsr MergeAttrColBits
        inc z:SnapPosYHi
        jsr FUN_PRG7__efab
        lda #$08
        sta z:DAT_001b
        ldx z:PpuCmdLength
        lda z:SnapPosXLo
        jsr FUN_PRG7__e6bb
        ora #$C0
LAB_PRG7__ef76:
        pha
        sta $0520,X
        inx
        and #$3F
        tay
        lda $05C0,Y
        sta $0520,X
        inx
        pla
        clc
        adc #$08
        dec z:DAT_001b
        bne LAB_PRG7__ef76
        stx z:PpuCmdLength
        jmp EndPpuCmdStream


;============================================================================
; MergeAttrColBits
;============================================================================
; MergeAttrColBits (size 25)
;
; by($0003/$0004/$0008/$0009，step$0005=8)and $05C0
;
;============================================================================

MergeAttrColBits:
        jsr GetHighNibble
        sta z:DAT_001c
        lda #$10
        sec
        sbc z:DAT_001c
        sta z:DAT_001b
        and #$01
        sta z:DAT_00d2
        jsr FUN_PRG7__f0bf
        jsr FUN_PRG7__f04b
        jmp LAB_PRG7__efbd


;============================================================================
; FUN_PRG7__efab
;============================================================================
; FUN_PRG7__efab (size 69)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__efab:
        lda z:DAT_001c
        beq LAB_PRG7__efef
        sta z:DAT_001b
        lda #$00
        sta z:DAT_00d2
        jsr FUN_PRG7__f0bf
        lda z:SnapPosXLo
        jsr FUN_PRG7__e6bb
LAB_PRG7__efbd:
        tay
        lda z:DAT_00d2
        bne LAB_PRG7__efd6
LAB_PRG7__efc2:
        lda $05C0,Y
        and z:DAT_0003
        sta z:DAT_0000
        lda ($06),Y
        and z:DAT_0004
        ora z:DAT_0000
        sta $05C0,Y
        dec z:DAT_001b
        beq LAB_PRG7__efef
LAB_PRG7__efd6:
        lda $05C0,Y
        and z:DAT_0008
        sta z:DAT_0000
        lda ($06),Y
        and z:DAT_0009
        ora z:DAT_0000
        sta $05C0,Y
        tya
        clc
        adc z:AttrStep
        tay
        dec z:DAT_001b
        bne LAB_PRG7__efc2
LAB_PRG7__efef:
        rts


;============================================================================
; QueueAttrRow
;============================================================================
; QueueAttrRow (size 69)
;
; SetAttrMasks($F3/$FC or $3F/$CF)+MergeAttrColBits+($7A>>2&$38|$C0)+8bytes→，EndPpuCmdStream
;
;============================================================================

QueueAttrRow:
        ldy #$FC
        ldx #$F3
        lda z:SnapPosYLo
        and #$10
        beq LAB_PRG7__effe
        ldy #$CF
        ldx #$3F
LAB_PRG7__effe:
        jsr SetAttrMasks
        lda #$01
        sta z:AttrStep
        lda z:SnapPosXLo
        jsr MergeAttrColBits
        inc z:SnapPosXHi
        jsr MergeAttrRowBits
        lda #$08
        sta z:DAT_001b
        ldx z:PpuCmdLength
        lda z:SnapPosYLo
        lsr
        lsr
        and #$38
        ora #$C0
        sta $0520,X
        and #$3F
        tay
        inx
LAB_PRG7__f024:
        lda $05C0,Y
        sta $0520,X
        inx
        iny
        dec z:DAT_001b
        bne LAB_PRG7__f024
        stx z:PpuCmdLength
        jmp EndPpuCmdStream


;============================================================================
; MergeAttrRowBits
;============================================================================
; MergeAttrRowBits (size 22)
;
; row versionand（$1C entry，index $7A>>2&$38）
;
;============================================================================

MergeAttrRowBits:
        lda z:DAT_001c
        beq LAB_PRG7__efef
        sta z:DAT_001b
        lda #$00
        sta z:DAT_00d2
        jsr FUN_PRG7__f0bf
        lda z:SnapPosYLo
        lsr
        lsr
        and #$38
        jmp LAB_PRG7__efbd


;============================================================================
; FUN_PRG7__f04b
;============================================================================
; FUN_PRG7__f04b (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f04b:
        lda z:SnapPosYLo
        lsr
        lsr
        and #$38
        sta z:DAT_0001
        lda z:SnapPosXLo
        jsr FUN_PRG7__e6bb
        clc
        adc z:DAT_0001
        rts


;============================================================================
; SetAttrMasks
;============================================================================
; SetAttrMasks (size 15)
;
; $0003/$0004=m2/~m2，$0008/$0009=m1/~m1 —— and
;
;============================================================================

SetAttrMasks:
        sty z:DAT_0003
        tya
        eor #$FF
        sta z:DAT_0004
        stx z:DAT_0008
        txa
        eor #$FF
        sta z:DAT_0009
        rts


;============================================================================
; QueuePpuByte
;============================================================================
; QueuePpuByte (size 8)
;
; PpuCmdStream[$74++] = byte
;
;============================================================================

QueuePpuByte:
        ldx z:PpuCmdLength
        sta $0520,X
        inc z:PpuCmdLength
        rts


;============================================================================
; EndPpuCmdStream
;============================================================================
; EndPpuCmdStream (size 8)
;
; PpuCmdStream[$74] = 0（command stream terminator）
;
;============================================================================

EndPpuCmdStream:
        lda #$00
        ldx z:PpuCmdLength
        sta $0520,X
        rts


;============================================================================
; QueueTileRowBytes
;============================================================================
; QueueTileRowBytes (size 21)
;
; $05A0 buffer's param bytes PpuCmdStream
;
;============================================================================

QueueTileRowBytes:
        sta z:DAT_0000
        ldx z:PpuCmdLength
        ldy #$00
LAB_PRG7__f081:
        lda $05A0,Y
        sta $0520,X
        inx
        iny
        dec z:DAT_0000
        bne LAB_PRG7__f081
        stx z:PpuCmdLength
        rts


;============================================================================
; GetTileDefPtr
;============================================================================
; GetTileDefPtr (size 30)
;
; $06/$07 = $8092[$DF] + tile*4 —— tile （4bytes：2 tile + 2 ）
;
;============================================================================

GetTileDefPtr:
        ldy z:MapChunkOffset
        lda #$00
        sta z:TileDefPtrHi
        lda ($76),Y
        asl
        rol z:TileDefPtrHi
        asl
        rol z:TileDefPtrHi
        clc
        ldy z:LayoutIndex
        adc $8092,Y
        sta z:TileDefPtr
        lda z:TileDefPtrHi
        adc $8093,Y
        sta z:TileDefPtrHi
        rts


;============================================================================
; SnapshotScrollPos
;============================================================================
; SnapshotScrollPos (size 17)
;
; $78/$79=$2F/$31(X) $7A/$7B=$33/$35(Y) —— for row/column drawing
;
;============================================================================

SnapshotScrollPos:
        lda z:DAT_002f
        sta z:SnapPosXLo
        lda z:DAT_0031
        sta z:SnapPosXHi
        lda z:DAT_0033
        sta z:SnapPosYLo
        lda z:DAT_0035
        sta z:SnapPosYHi
        rts


;============================================================================
; FUN_PRG7__f0bf
;============================================================================
; FUN_PRG7__f0bf (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f0bf:
        jsr FUN_PRG7__f0db
        lda $8000,Y
        sta z:TileDefPtr
        lda $8001,Y
        sta z:TileDefPtrHi
        rts


;============================================================================
; GetMapChunkPtr
;============================================================================
; GetMapChunkPtr (size 14)
;
; F0DB(switch map bank)then $76/$77 = PRG0 $8002[param,param+1] —— map chunk pointer
;
;============================================================================

GetMapChunkPtr:
        jsr FUN_PRG7__f0db
        lda $8002,Y
        sta z:MapChunkPtr
        lda $8003,Y
        sta z:MapChunkPtrHi
        rts


;============================================================================
; FUN_PRG7__f0db
;============================================================================
; FUN_PRG7__f0db (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f0db:
        jsr SelectSceneBank
        ldy z:SnapPosYHi
        lda #$00
LAB_PRG7__f0e2:
        dey
        bmi LAB_PRG7__f0ea
        clc
        adc z:ScrollMapW
        bne LAB_PRG7__f0e2
LAB_PRG7__f0ea:
        clc
        adc z:SnapPosXHi
        tay
        lda ($62),Y
        asl
        asl
        tay
        rts


;============================================================================
; CalcMapChunkOffset
;============================================================================
; CalcMapChunkOffset (size 15)
;
; $11 = ($7A&$F0) + GetHighNibble($78) —— offset
;
;============================================================================

CalcMapChunkOffset:
        lda z:SnapPosYLo
        and #$F0
        sta z:MapChunkOffset
        lda z:SnapPosXLo
        jsr GetHighNibble
        clc
        adc z:MapChunkOffset
        rts


;============================================================================
; ApplyScenePalette
;============================================================================
; ApplyScenePalette (size 37)
;
; SelectSceneBank；PaletteBuffer ← $64 pointer table32bytes；SetPaletteColor($C0E2[$84],3)；
; $C8 DA03+fetch $C0E6[$C9]；$0300-$0302 ApplyPalettePreset
;
;============================================================================

ApplyScenePalette:
        jsr SelectSceneBank
        ldy #$1F
LAB_PRG7__f108:
        lda ($64),Y
        sta $0500,Y
        dey
        bpl LAB_PRG7__f108
        ldy #$03
        ldx z:ActiveCharIdx
        lda $C0E2,X
        jsr SetPaletteColor
        lda z:GameModeFlags
        beq LAB_PRG7__f12b
        jsr JmpTbl_LoadRoundUiColors
        ldy #$0B
        ldx z:RoundNumber
        lda $C0E6,X


;============================================================================
; SetPaletteColor
;============================================================================
; SetPaletteColor (size 28)
;
; palette，andto PPU （if preset mailbox active）。
;
;============================================================================

SetPaletteColor:
        sta $0500,Y
LAB_PRG7__f12b:
        lda a:PaletteMailbox0
        beq LAB_PRG7__f133
        jsr JmpTbl_ApplyPalettePreset
LAB_PRG7__f133:
        lda a:PaletteMailbox1
        beq LAB_PRG7__f13b
        jsr JmpTbl_ApplyPalettePreset
LAB_PRG7__f13b:
        lda a:PaletteMailbox2
        beq LAB_PRG7__f143
        jsr JmpTbl_ApplyPalettePreset
LAB_PRG7__f143:
        rts


;============================================================================
; GetTileCollision
;============================================================================
; GetTileCollision (size 83)
;
; INPUTS:
;     Behavior: SelectSceneBank→fetchmap chunk pointer→CalcMapChunkOffset→ bit7。
;     Called: FarCallTable[$42] / $FF30 JMP [1]。
;
;============================================================================

GetTileCollision:
        txa
        pha
        lda z:SnapPosXHi
        bmi LAB_PRG7__f18f
        lda z:SnapPosYHi
        bmi LAB_PRG7__f18f
        jsr SelectSceneBank
        ldy z:LayoutIndex
        lda $8094,Y
        sta z:DAT_000e
        lda $8095,Y
        sta z:DAT_000e_1
        jsr GetMapChunkPtr
        jsr CalcMapChunkOffset
        tay
        lda ($76),Y
        bpl LAB_PRG7__f16a
        inc z:DAT_000e_1
LAB_PRG7__f16a:
        asl
        tay
        lda z:SnapPosYLo
        and #$08
        beq LAB_PRG7__f173
        iny
LAB_PRG7__f173:
        lda ($0E),Y
        sta z:DAT_000d
        lda z:SnapPosXLo
        and #$08
        beq LAB_PRG7__f185
        lsr z:DAT_000d
        lsr z:DAT_000d
        lsr z:DAT_000d
        lsr z:DAT_000d
LAB_PRG7__f185:
        pla
        tax
        lda z:DAT_000d
        and #$0F
        sta a:DAT_0239
        rts
LAB_PRG7__f18f:
        pla
        tax
        lda #$00
        sta a:DAT_0239
        rts


;============================================================================
; FUN_PRG7__f197
;============================================================================
; FUN_PRG7__f197 (size 146)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f197:
        sta a:DAT_0200
        lda a:DAT_0252
        bne LAB_PRG7__f1a2
        jmp LAB_PRG7__f223
LAB_PRG7__f1a2:
        ldx a:DAT_043a
LAB_PRG7__f1a5:
        lda $043F,X
        and #$40
        bne LAB_PRG7__f220
        lda $0477,X
        sec
        sbc z:DAT_00b2
        sta z:DAT_000a
        lda $047F,X
        sbc z:DAT_00b4
        bne LAB_PRG7__f220
        lda z:DAT_000a
        cmp #$12
        bcs LAB_PRG7__f220
        lda $0467,X
        sec
        sbc z:DAT_00ae
        sta z:DAT_000a
        lda $046F,X
        sbc z:DAT_00b0
        beq LAB_PRG7__f1d4
        cmp #$FF
        bne LAB_PRG7__f220
LAB_PRG7__f1d4:
        lda z:DAT_000a
        bpl LAB_PRG7__f1db
        jsr FUN_PRG7__e6b5
LAB_PRG7__f1db:
        cmp #$10
        bcs LAB_PRG7__f220
        lda z:ScriptOffset
        cmp #$0C
        beq LAB_PRG7__f1fd
        lda $0477,X
        sec
        sbc #$0E
        sta z:DAT_00b2
        lda $0487,X
        ror
        lda #$01
        bcc LAB_PRG7__f1f7
        lda #$FF
LAB_PRG7__f1f7:
        jsr FUN_PRG7__c502
        jmp LAB_PRG7__f21a
LAB_PRG7__f1fd:
        lda $0477,X
        sta z:SnapPosYLo
        lda $047F,X
        sta z:SnapPosYHi
        lda #$F2
        jsr JmpTbl_AddToScrollPtrY
        lda z:SnapPosYLo
        sta z:DAT_00b2
        lda z:SnapPosYHi
        sta z:DAT_00b4
        lda z:DAT_00b7
        and #$7B
        sta z:DAT_00b7
LAB_PRG7__f21a:
        lda #$05
        sta a:DAT_0239
        rts
LAB_PRG7__f220:
        dex
        bpl LAB_PRG7__f1a5
LAB_PRG7__f223:
        lda a:DAT_0200
        jmp LAB_PRG7__f22f


;============================================================================
; JmpTbl_Unk_F229
;============================================================================
; JmpTbl_Unk_F229 (size 35)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

JmpTbl_Unk_F229:
        lda a:DAT_023e
        sta a:DAT_0200
LAB_PRG7__f22f:
        jsr FUN_PRG7__f24f
        cmp #$01
        beq LAB_PRG7__f24b
        sta z:DAT_0001
        lda #$00
        sec
        sbc a:DAT_0200
        asl
        jsr FUN_PRG7__f260
        cmp #$01
        beq LAB_PRG7__f24b
        ora z:DAT_0001
        sta a:DAT_0239
LAB_PRG7__f24b:
        rts


;============================================================================
; AddToScrollPtrX
;============================================================================
; AddToScrollPtrX (size 3)
;
; INPUTS:
;     Behavior: 16 + GetTileCollision。
;     Called: FarCallTable[$46] / $FF30 JMP [3]。
;
;============================================================================

AddToScrollPtrX:
        lda a:DAT_023e


;============================================================================
; FUN_PRG7__f24f
;============================================================================
; FUN_PRG7__f24f (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f24f:
        clc
        adc z:SnapPosXLo
        sta z:SnapPosXLo
        lda z:SnapPosXHi
        adc #$00
        sta z:SnapPosXHi
        jmp GetTileCollision


;============================================================================
; SubFromScrollPtrX
;============================================================================
; SubFromScrollPtrX (size 3)
;
; INPUTS:
;     Behavior: 16 + GetTileCollision。
;     Called: FarCallTable[$44] / $FF30 JMP [2]。
;
;============================================================================

SubFromScrollPtrX:
        lda a:DAT_023e


;============================================================================
; FUN_PRG7__f260
;============================================================================
; FUN_PRG7__f260 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f260:
        clc
        adc z:SnapPosXLo
        sta z:SnapPosXLo
        lda z:SnapPosXHi
        adc #$FF
        sta z:SnapPosXHi
        jmp GetTileCollision


;============================================================================
; InitSceneScrollDraw
;============================================================================
; InitSceneScrollDraw (size 84)
;
; Scene scroll initial draw：far call $0C=InitScreenFull → ApplyScenePalette →
; CHRgroup ← $66 pointer table → PpuCtrlShadow=$08 → loop 8 times StepScrollY($6A=$40) draw initial view
;
;============================================================================

InitSceneScrollDraw:
        ldx #$0C
        jsr CallBankedRoutine
        jsr ApplyScenePalette
        lda a:PaletteMailbox1
        cmp #$05
        bne LAB_PRG7__f295
        lda #$20
        sta a:DAT_0519
        sta a:DAT_0123
        lda #$00
        sta a:DAT_051a
        sta a:DAT_0124
        lda #$0F
        sta a:DAT_051b
        sta a:DAT_0125
LAB_PRG7__f295:
        ldy #$07
LAB_PRG7__f297:
        lda ($66),Y
        sta $012A,Y
        dey
        bpl LAB_PRG7__f297
        inc z:DAT_0031
        lda #$08
        sta z:PpuCtrlShadow
        ldx #$00
LAB_PRG7__f2a7:
        txa
        pha
        lda #$FF
        sta z:DAT_007e
        lda #$40
        sta z:ScrollDirFlags
        jsr ScrollStepTick
        lda a:PpuCmdStream
        beq LAB_PRG7__f2bc
        jsr UpdatePpuFrame
LAB_PRG7__f2bc:
        pla
        tax
        dex
        bne LAB_PRG7__f2a7
        rts


;============================================================================
; FUN_PRG7__f2c2
;============================================================================
; FUN_PRG7__f2c2 (size 65)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f2c2:
        bit z:GameModeFlags
        bpl LAB_PRG7__f2c9
        jmp FUN_PRG7__f6ef
LAB_PRG7__f2c9:
        jsr FUN_PRG7__f9d1
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        lda a:PaletteMailbox0
        beq LAB_PRG7__f2e5
        asl
        asl
        asl
        tax
        lda $C107,X
        beq LAB_PRG7__f2e5
        jsr FUN_PRG7__f393
LAB_PRG7__f2e5:
        lda a:PaletteMailbox1
        beq LAB_PRG7__f2f6
        asl
        asl
        asl
        tax
        lda $C107,X
        beq LAB_PRG7__f2f6
        jsr FUN_PRG7__f48e
LAB_PRG7__f2f6:
        jsr UpdateCameraTarget
        jsr FUN_PRG7__f393
        jsr FUN_PRG7__f48e
        jsr FUN_PRG7__f524
        rts


;============================================================================
; FUN_PRG7__f303
;============================================================================
; FUN_PRG7__f303 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f303:
        lda a:DAT_023b
        ror
        bcs FUN_PRG7__f32d


;============================================================================
; FUN_PRG7__f309
;============================================================================
; FUN_PRG7__f309 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f309:
        lda z:Joy1State
        and #$C0
        beq LAB_PRG7__f32c


;============================================================================
; FUN_PRG7__f30f
;============================================================================
; FUN_PRG7__f30f (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f30f:
        lda z:DAT_00b6
        and #$EE
        bne LAB_PRG7__f32c
        lda z:DAT_00b7
        and #$60
        bne LAB_PRG7__f32c
        lda z:DAT_003d
        and #$0C
        lsr
LAB_PRG7__f320:
        lsr
        lsr
        bcc LAB_PRG7__f32c
        lsr
        bcc FUN_PRG7__f32a
        inc z:DAT_0000
        rts


;============================================================================
; FUN_PRG7__f32a
;============================================================================
; FUN_PRG7__f32a (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f32a:
        dec z:DAT_0000
LAB_PRG7__f32c:
        rts


;============================================================================
; FUN_PRG7__f32d
;============================================================================
; FUN_PRG7__f32d (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f32d:
        lda z:DAT_003d
        and #$03
        jmp LAB_PRG7__f320


;============================================================================
; UpdateCameraTarget
;============================================================================
; UpdateCameraTarget (size 78)
;
; INPUTS:
;     Behavior: RestorePrgBank→load→FUN_DCE4()。
;     Called: FarCallTable[$40] / $FF30 JMP [0]。
;
;============================================================================

UpdateCameraTarget:
        lda #$05
        sta a:TargetPrgBank
        jsr RestorePrgBank
        lda z:DAT_00ae
        sta z:SnapPosXLo
        lda z:DAT_00b0
        sta z:SnapPosXHi
        lda z:DAT_00b2
        sta z:SnapPosYLo
        lda z:DAT_00b4
        sta z:SnapPosYHi
        jsr FUN_PRG7__dce4
        bcc LAB_PRG7__f352
        rts
LAB_PRG7__f352:
        lda z:DAT_0003
        sta z:TargetDiffX
        lda z:DAT_0000
        sta z:TargetDiffY
        jsr FUN_PRG7__f303
        lda a:DAT_8042
        sta z:DAT_0004
        lda a:DAT_8043
        sta z:AttrStep
        ldx z:DAT_00a9
        ldy $8000,X
        bmi LAB_PRG7__f375
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
LAB_PRG7__f375:
        jsr FUN_PRG7__f382
        lda a:DAT_8040
        sta z:DAT_0004
        lda a:DAT_8041
        sta z:AttrStep


;============================================================================
; FUN_PRG7__f382
;============================================================================
; FUN_PRG7__f382 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f382:
        lda z:DAT_00a9
        sta z:DAT_0001
        lda z:DAT_00b6
        and #$01
        beq LAB_PRG7__f38e
        lda #$40
LAB_PRG7__f38e:
        sta z:DAT_0002
        jmp FUN_PRG7__ecc6


;============================================================================
; FUN_PRG7__f393
;============================================================================
; FUN_PRG7__f393 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f393:
        lda a:PaletteMailbox0
        bne FUN_PRG7__f399
LAB_PRG7__f398:
        rts


;============================================================================
; FUN_PRG7__f399
;============================================================================
; FUN_PRG7__f399 (size 80)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f399:
        lda a:DAT_0306
        bne LAB_PRG7__f398
        inc a:DAT_0306
        lda #$05
        sta a:TargetPrgBank
        jsr RestorePrgBank
        lda a:PaletteMailbox0
        cmp #$07
        bne LAB_PRG7__f3ba
        pha
        lda z:FrameCounterLo
        ror
        bcs LAB_PRG7__f3b9
        inc a:DAT_0319
LAB_PRG7__f3b9:
        pla
LAB_PRG7__f3ba:
        asl
        asl
        asl
        tay
        lda $C100,Y
        tay
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
        ldx z:OamIndex
        stx z:DAT_005d
        ldx #$00
        jsr FUN_PRG7__f3e9
        lda a:PaletteMailbox0
        cmp #$1D
        bne LAB_PRG7__f3e7
        ldx z:DAT_005d
        lda $0701,X
        cmp #$C0
        bne LAB_PRG7__f3e7
        lda #$C2
        sta $0701,X
LAB_PRG7__f3e7:
        ldx #$01


;============================================================================
; FUN_PRG7__f3e9
;============================================================================
; FUN_PRG7__f3e9 (size 146)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f3e9:
        lda $0317,X
        bpl LAB_PRG7__f398
        lda $0321,X
        sta z:SnapPosXLo
        lda $0323,X
        sta z:SnapPosXHi
        lda $0325,X
        sta z:SnapPosYLo
        lda $0327,X
        sta z:SnapPosYHi
        jsr FUN_PRG7__dce4
        bcs LAB_PRG7__f467
        lda z:DAT_0003
        sta $031B,X
        lda z:DAT_0000
        sta $031D,X
        lda a:DAT_032b
        and #$20
        beq LAB_PRG7__f432
        lda z:DAT_003d
        and #$06
        lsr
        lsr
        bcc LAB_PRG7__f432
        lsr
        bcc LAB_PRG7__f42c
        inc z:DAT_0000
        inc z:DAT_0000
        inc z:DAT_0000
        jmp LAB_PRG7__f432
LAB_PRG7__f42c:
        dec z:DAT_0000
        dec z:DAT_0000
        dec z:DAT_0000
LAB_PRG7__f432:
        lda a:ChrBankShadow6
        cmp #$6C
        beq LAB_PRG7__f470
        lda a:DAT_8044
        sta z:DAT_0004
        lda a:DAT_8045
        sta z:AttrStep
        txa
        pha
        jsr FUN_PRG7__f454
        pla
        tax
        lda a:DAT_8040
        sta z:DAT_0004
        lda a:DAT_8041
        sta z:AttrStep


;============================================================================
; FUN_PRG7__f454
;============================================================================
; FUN_PRG7__f454 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f454:
        lda $0319,X
        sta z:DAT_0001
        lda $0329,X
        and #$01
        beq LAB_PRG7__f462
        lda #$40
LAB_PRG7__f462:
        sta z:DAT_0002
        jmp FUN_PRG7__ecc6
LAB_PRG7__f467:
        lda $0317,X
        ora #$40
        sta $0317,X
        rts
LAB_PRG7__f470:
        lda a:DAT_8048
        sta z:DAT_0004
        lda a:DAT_8049
        sta z:AttrStep
        txa
        pha
        jsr FUN_PRG7__f454
        pla
        tax
        lda a:DAT_804a
        sta z:DAT_0004
        lda a:DAT_804b
        sta z:AttrStep
        jmp FUN_PRG7__f454


;============================================================================
; FUN_PRG7__f48e
;============================================================================
; FUN_PRG7__f48e (size 89)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f48e:
        lda a:PaletteMailbox1
        bne LAB_PRG7__f494
LAB_PRG7__f493:
        rts
LAB_PRG7__f494:
        lda a:DAT_0307
        bne LAB_PRG7__f493
        inc a:DAT_0307
        lda #$00
        sta a:TargetPrgBank
        jsr RestorePrgBank
        lda a:PaletteMailbox1
        asl
        asl
        asl
        tay
        lda $C100,Y
        bmi LAB_PRG7__f4b8
        tay
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
LAB_PRG7__f4b8:
        lda a:DAT_80a8
        sta z:DAT_0004
        lda a:DAT_80a9
        sta z:AttrStep
        ldx #$00
        jsr FUN_PRG7__f4e7
        ldx #$01
        jsr FUN_PRG7__f4e7
        ldx #$02
        jsr FUN_PRG7__f4e7
        ldx #$03
        jsr FUN_PRG7__f4e7
        ldx #$04
        jsr FUN_PRG7__f4e7
        ldx #$05
        jsr FUN_PRG7__f4e7
        ldx #$06
        jsr FUN_PRG7__f4e7
        ldx #$07


;============================================================================
; FUN_PRG7__f4e7
;============================================================================
; FUN_PRG7__f4e7 (size 61)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f4e7:
        lda $034C,X
        bpl LAB_PRG7__f493
        lda $0374,X
        sta z:SnapPosXLo
        lda $037C,X
        sta z:SnapPosXHi
        lda $0384,X
        sta z:SnapPosYLo
        lda $038C,X
        sta z:SnapPosYHi
        jsr FUN_PRG7__dce4
        bcs LAB_PRG7__f51b
        lda z:DAT_0003
        sta $035C,X
        lda z:DAT_0000
        sta $0364,X
        lda $0354,X
        sta z:DAT_0001
        lda #$00
        sta z:DAT_0002
        jmp FUN_PRG7__ecc6
LAB_PRG7__f51b:
        lda $034C,X
        ora #$40
        sta $034C,X
        rts


;============================================================================
; FUN_PRG7__f524
;============================================================================
; FUN_PRG7__f524 (size 81)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f524:
        lda a:PaletteMailbox2
        bne LAB_PRG7__f52a
LAB_PRG7__f529:
        rts
LAB_PRG7__f52a:
        lda #$00
        sta a:TargetPrgBank
        jsr RestorePrgBank
        lda a:PaletteMailbox2
        asl
        asl
        asl
        tay
        lda $C100,Y
        bmi LAB_PRG7__f546
        tay
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
LAB_PRG7__f546:
        lda a:DAT_80a8
        sta z:DAT_0004
        lda a:DAT_80a9
        sta z:AttrStep
        ldx #$00
        jsr FUN_PRG7__f575
        ldx #$01
        jsr FUN_PRG7__f575
        ldx #$02
        jsr FUN_PRG7__f575
        ldx #$03
        jsr FUN_PRG7__f575
        ldx #$04
        jsr FUN_PRG7__f575
        ldx #$05
        jsr FUN_PRG7__f575
        ldx #$06
        jsr FUN_PRG7__f575
        ldx #$07


;============================================================================
; FUN_PRG7__f575
;============================================================================
; FUN_PRG7__f575 (size 66)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f575:
        lda $043F,X
        bpl LAB_PRG7__f529
        lda $0447,X
        beq LAB_PRG7__f529
        lda $0467,X
        sta z:SnapPosXLo
        lda $046F,X
        sta z:SnapPosXHi
        lda $0477,X
        sta z:SnapPosYLo
        lda $047F,X
        sta z:SnapPosYHi
        jsr FUN_PRG7__dce4
        bcs LAB_PRG7__f5ae
        lda z:DAT_0003
        sta $044F,X
        lda z:DAT_0000
        sta $0457,X
        lda $0447,X
        sta z:DAT_0001
        lda #$00
        sta z:DAT_0002
        jmp FUN_PRG7__ecc6
LAB_PRG7__f5ae:
        lda $043F,X
        ora #$40
        sta $043F,X
        rts


;============================================================================
; FUN_PRG7__f5b7
;============================================================================
; FUN_PRG7__f5b7 (size 103)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f5b7:
        lda z:DAT_002f
        sta z:DAT_0000
        lda z:DAT_0030
        sta z:DAT_0001
        lda z:DAT_0032
        sta z:DAT_0008
        lda z:DAT_0033
        sta z:DAT_0002
        lda z:DAT_0034
        sta z:DAT_0003
        lda z:DAT_0036
        sta z:DAT_0009
        jsr FUN_PRG7__f687
        lda z:DAT_0000
        sta z:DAT_002f
        lda z:AttrStep
        sta z:DAT_0030
        lda z:DAT_0008
        sta z:DAT_0031
        lda z:DAT_0002
        sta z:DAT_0033
        lda z:TileDefPtrHi
        sta z:DAT_0034
        lda z:DAT_0009
        sta z:DAT_0035
        lda z:DAT_00ae
        sta z:DAT_0000
        lda z:DAT_00af
        sta z:DAT_0001
        lda z:DAT_00b1
        sta z:DAT_0008
        lda z:DAT_00b2
        sta z:DAT_0002
        lda z:DAT_00b3
        sta z:DAT_0003
        lda z:DAT_00b5
        sta z:DAT_0009
        jsr FUN_PRG7__f687
        lda z:DAT_0000
        sta z:DAT_00ae
        lda z:AttrStep
        sta z:DAT_00af
        lda z:DAT_0008
        sta z:DAT_00b0
        lda z:DAT_0002
        sta z:DAT_00b2
        lda z:TileDefPtrHi
        sta z:DAT_00b3
        lda z:DAT_0009
        sta z:DAT_00b4
        rts


;============================================================================
; FUN_PRG7__f61e
;============================================================================
; FUN_PRG7__f61e (size 105)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f61e:
        lda #$00
        sta z:DAT_00d2
        lda z:DAT_0030
        bpl LAB_PRG7__f628
        dec z:DAT_00d2
LAB_PRG7__f628:
        clc
        adc z:DAT_002f
        sta z:DAT_002f
        sta z:DAT_0030
        lda z:DAT_0031
        adc z:DAT_00d2
        sta z:DAT_0031
        sta z:DAT_0032
        lda z:DAT_0033
        sta z:DAT_0003
        lda z:DAT_0034
        sta z:TileDefPtr
        lda z:DAT_0035
        sta z:DAT_0009
        jsr FUN_PRG7__f6ce
        lda z:DAT_0002
        sta z:DAT_0033
        sta z:DAT_0034
        lda z:DAT_0009
        sta z:DAT_0035
        sta z:DAT_0036
        lda #$00
        sta z:DAT_00d2
        lda z:DAT_00af
        bpl LAB_PRG7__f65c
        dec z:DAT_00d2
LAB_PRG7__f65c:
        clc
        adc z:DAT_00ae
        sta z:DAT_00ae
        sta z:DAT_00af
        lda z:DAT_00b0
        adc z:DAT_00d2
        sta z:DAT_00b0
        sta z:DAT_00b1
        lda z:DAT_00b2
        sta z:DAT_0003
        lda z:DAT_00b3
        sta z:TileDefPtr
        lda z:DAT_00b4
        sta z:DAT_0009
        jsr FUN_PRG7__f6ce
        lda z:DAT_0002
        sta z:DAT_00b2
        sta z:DAT_00b3
        lda z:DAT_0009
        sta z:DAT_00b4
        sta z:DAT_00b5
        rts


;============================================================================
; FUN_PRG7__f687
;============================================================================
; FUN_PRG7__f687 (size 71)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f687:
        lda #$00
        sta z:DAT_00d2
        lda z:DAT_0000
        sec
        sbc z:DAT_0001
        bpl LAB_PRG7__f696
        dec z:DAT_00d2
        bmi LAB_PRG7__f699
LAB_PRG7__f696:
        clc
        bcc LAB_PRG7__f69a
LAB_PRG7__f699:
        sec
LAB_PRG7__f69a:
        ror
        sta z:DAT_0004
        sta z:AttrStep
        bcc LAB_PRG7__f6a3
        inc z:AttrStep
LAB_PRG7__f6a3:
        clc
        adc z:DAT_0001
        sta z:DAT_0000
        lda z:DAT_0008
        adc z:DAT_00d2
        sta z:DAT_0008
        lda z:DAT_0002
        sec
        sbc z:DAT_0003
        bmi LAB_PRG7__f6be
        cmp #$10
        bcc LAB_PRG7__f6bb
        sbc #$10
LAB_PRG7__f6bb:
        clc
        bcc LAB_PRG7__f6c5
LAB_PRG7__f6be:
        cmp #$F0
        bcs LAB_PRG7__f6c4
        adc #$10
LAB_PRG7__f6c4:
        sec
LAB_PRG7__f6c5:
        ror
        sta z:TileDefPtr
        sta z:TileDefPtrHi
        bcc FUN_PRG7__f6ce
        inc z:TileDefPtrHi


;============================================================================
; FUN_PRG7__f6ce
;============================================================================
; FUN_PRG7__f6ce (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f6ce:
        lda z:TileDefPtr
        bpl LAB_PRG7__f6de
        clc
        adc z:DAT_0003
        bcs LAB_PRG7__f6db
        dec z:DAT_0009
        adc #$F0
LAB_PRG7__f6db:
        sta z:DAT_0002
        rts
LAB_PRG7__f6de:
        clc
        adc z:DAT_0003
        bcs LAB_PRG7__f6e7
        cmp #$F0
        bcc LAB_PRG7__f6ec
LAB_PRG7__f6e7:
        inc z:DAT_0009
        clc
        adc #$10
LAB_PRG7__f6ec:
        sta z:DAT_0002
        rts


;============================================================================
; FUN_PRG7__f6ef
;============================================================================
; FUN_PRG7__f6ef (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f6ef:
        jsr FUN_PRG7__d72e
        jsr FUN_PRG7__f9d1
        jsr FUN_PRG7__f8bc
        jsr FUN_PRG7__f6fe
        jmp FUN_PRG7__fa0c


;============================================================================
; FUN_PRG7__f6fe
;============================================================================
; FUN_PRG7__f6fe (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f6fe:
        lda a:DAT_0306
        asl
        asl
        sta z:GameStateTablePtr
        lda a:DAT_0307
        asl
        clc
        adc a:DAT_0308
        clc
        adc z:GameStateTablePtr
        jsr DispatchTableCall
        .word FUN_PRG7__f723
        .word FUN_PRG7__f72d
        .word FUN_PRG7__f737
        .word FUN_PRG7__f755
        .word FUN_PRG7__f737
        .word FUN_PRG7__f741
        .word FUN_PRG7__f74b
        .word FUN_PRG7__f741


;============================================================================
; FUN_PRG7__f723
;============================================================================
; FUN_PRG7__f723 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f723:
        jsr FUN_PRG7__f916
        jsr FUN_PRG7__f75f
        jsr FUN_PRG7__f848
        rts


;============================================================================
; FUN_PRG7__f72d
;============================================================================
; FUN_PRG7__f72d (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f72d:
        jsr FUN_PRG7__f916
        jsr FUN_PRG7__f848
        jsr FUN_PRG7__f75f
        rts


;============================================================================
; FUN_PRG7__f737
;============================================================================
; FUN_PRG7__f737 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f737:
        jsr FUN_PRG7__f75f
        jsr FUN_PRG7__f916
        jsr FUN_PRG7__f848
        rts


;============================================================================
; FUN_PRG7__f741
;============================================================================
; FUN_PRG7__f741 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f741:
        jsr FUN_PRG7__f848
        jsr FUN_PRG7__f75f
        jsr FUN_PRG7__f916
        rts


;============================================================================
; FUN_PRG7__f74b
;============================================================================
; FUN_PRG7__f74b (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f74b:
        jsr FUN_PRG7__f75f
        jsr FUN_PRG7__f848
        jsr FUN_PRG7__f916
        rts


;============================================================================
; FUN_PRG7__f755
;============================================================================
; FUN_PRG7__f755 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f755:
        jsr FUN_PRG7__f848
        jsr FUN_PRG7__f916
        jsr FUN_PRG7__f75f
        rts


;============================================================================
; FUN_PRG7__f75f
;============================================================================
; FUN_PRG7__f75f (size 177)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f75f:
        lda #$00
        sta a:DAT_0314
        lda a:DAT_0321
        sta z:SnapPosXLo
        lda a:DAT_0323
        sta z:SnapPosXHi
        lda a:DAT_0325
        sta z:SnapPosYLo
        lda a:DAT_0327
        sta z:SnapPosYHi
        jsr FUN_PRG7__fae5
        jsr FUN_PRG7__dce4
        bcc LAB_PRG7__f784
        inc a:DAT_0314
        rts
LAB_PRG7__f784:
        lda z:DAT_0003
        sta a:DAT_031b
        lda z:DAT_0000
        sta a:DAT_031d
        lda z:DAT_0051
        bpl LAB_PRG7__f79d
        lda z:RoundNumber
        cmp #$01
        bne LAB_PRG7__f7a3
        lda a:DAT_0315
        beq LAB_PRG7__f7a3
LAB_PRG7__f79d:
        lda z:FrameCounterLo
        ror
        bcc LAB_PRG7__f7a3
        rts
LAB_PRG7__f7a3:
        lda z:RoundNumber
        clc
        adc #$04
        tax
        jsr FUN_PRG7__d72a
        lda a:DAT_0329
        and #$42
        cmp #$40
        bne LAB_PRG7__f7ba
        ldy $8120,X
        bne LAB_PRG7__f7bd
LAB_PRG7__f7ba:
        ldy $8100,X
LAB_PRG7__f7bd:
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
        jsr FUN_PRG7__fa93
        ldy a:DAT_0319
        sty z:DAT_0001
        lda a:DAT_0329
        and #$01
        beq LAB_PRG7__f7d5
        lda #$40
LAB_PRG7__f7d5:
        sta z:DAT_0002
        lda z:RoundNumber
        clc
        adc #$04
        jsr FUN_PRG7__fab5
        php
        lda a:DAT_0319
        asl
        sta z:MapChunkOffset
        asl
        tay
        plp
        beq LAB_PRG7__f7f4
        jsr FUN_PRG7__f825
        iny
        sty z:MapChunkOffset
        jsr FUN_PRG7__f810
LAB_PRG7__f7f4:
        ldy #$02
        jsr FUN_PRG7__faab
        ldy z:MapChunkOffset
        jsr FUN_PRG7__f825
        jsr FUN_PRG7__f810
        ldy #$04
        jsr FUN_PRG7__faab
        lda a:DAT_031d
        sta z:DAT_0000
        lda a:DAT_031b
        sta z:DAT_0003


;============================================================================
; FUN_PRG7__f810
;============================================================================
; FUN_PRG7__f810 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f810:
        lda #$00
        ldy z:RoundNumber
        cpy #$04
        bcc LAB_PRG7__f81c
        cpy #$0C
        bcc LAB_PRG7__f81e
LAB_PRG7__f81c:
        lda #$80
LAB_PRG7__f81e:
        sta z:DAT_006b
        lda #$00
        jmp LAB_PRG7__ecca


;============================================================================
; FUN_PRG7__f825
;============================================================================
; FUN_PRG7__f825 (size 35)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f825:
        jsr FUN_PRG7__d72a
        lda ($E3),Y
        clc
        adc a:DAT_031d
        sta z:DAT_0000
        iny
        lda a:DAT_0329
        ror
        lda ($E3),Y
        beq LAB_PRG7__f83e
        bcc LAB_PRG7__f83e
        jsr FUN_PRG7__e6b5
LAB_PRG7__f83e:
        clc
        adc a:DAT_031b
        sta z:DAT_0003
        jsr FUN_PRG7__d72e
        rts


;============================================================================
; FUN_PRG7__f848
;============================================================================
; FUN_PRG7__f848 (size 104)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f848:
        lda a:DAT_0394
        and #$62
        cmp #$40
        bne LAB_PRG7__f852
LAB_PRG7__f851:
        rts
LAB_PRG7__f852:
        lda a:DAT_0354
        beq LAB_PRG7__f851
        lda a:DAT_0374
        sta z:SnapPosXLo
        lda a:DAT_037c
        sta z:SnapPosXHi
        lda a:DAT_0384
        sta z:SnapPosYLo
        lda a:DAT_038c
        sta z:SnapPosYHi
        jsr FUN_PRG7__f8b0
        jsr FUN_PRG7__dce4
        bcs LAB_PRG7__f851
        lda z:DAT_0003
        sta a:DAT_035c
        lda z:DAT_0000
        sta a:DAT_0364
        jsr FUN_PRG7__d72a
        lda z:RoundNumber
        clc
        adc #$04
        tax
        ldy $8100,X
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
        jsr FUN_PRG7__d72e
        lda a:DAT_8046
        sta z:DAT_0004
        lda a:DAT_8047
        sta z:AttrStep
        lda a:DAT_0354
        sta z:DAT_0001
        lda a:DAT_0394
        and #$01
        beq LAB_PRG7__f8ab
        lda #$40
LAB_PRG7__f8ab:
        sta z:DAT_0002
        jmp FUN_PRG7__ecc6


;============================================================================
; FUN_PRG7__f8b0
;============================================================================
; FUN_PRG7__f8b0 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f8b0:
        lda a:DAT_036c
        asl
        asl
        asl
        jsr FUN_PRG7__e6b5
        jmp FUN_PRG7__dd82


;============================================================================
; FUN_PRG7__f8bc
;============================================================================
; FUN_PRG7__f8bc (size 90)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f8bc:
        lda a:PaletteMailbox2
        beq LAB_PRG7__f8e2
        lda a:DAT_0467
        sta z:SnapPosXLo
        lda a:DAT_046f
        sta z:SnapPosXHi
        lda a:DAT_0477
        sta z:SnapPosYLo
        lda a:DAT_047f
        sta z:SnapPosYHi
        jsr FUN_PRG7__dce4
        bcc LAB_PRG7__f8e3
        lda a:DAT_043f
        ora #$40
        sta a:DAT_043f
LAB_PRG7__f8e2:
        rts
LAB_PRG7__f8e3:
        jsr FUN_PRG7__d72e
        lda z:DAT_0003
        sta a:DAT_044f
        lda z:DAT_0000
        sta a:DAT_0457
        lda a:DAT_8046
        sta z:DAT_0004
        lda a:DAT_8047
        sta z:AttrStep
        ldy #$26
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
        lda a:DAT_0447
        sta z:DAT_0001
        lda a:DAT_0487
        and #$01
        beq LAB_PRG7__f911
        lda #$40
LAB_PRG7__f911:
        sta z:DAT_0002
        jmp FUN_PRG7__ecc6


;============================================================================
; FUN_PRG7__f916
;============================================================================
; FUN_PRG7__f916 (size 148)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f916:
        lda #$00
        sta a:DAT_02b1
        lda z:ActiveCharIdx
        bne LAB_PRG7__f92c
        bit z:DAT_00b7
        bvc LAB_PRG7__f92c
        lda z:FrameCounterLo
        ror
        bcs LAB_PRG7__f92c
        inc a:DAT_02b1
        rts
LAB_PRG7__f92c:
        lda z:DAT_00ae
        sta z:SnapPosXLo
        lda z:DAT_00b0
        sta z:SnapPosXHi
        lda z:DAT_00b2
        sta z:SnapPosYLo
        lda z:DAT_00b4
        sta z:SnapPosYHi
        jsr FUN_PRG7__fad0
        jsr FUN_PRG7__dce4
        bcc LAB_PRG7__f948
        inc a:DAT_02b1
        rts
LAB_PRG7__f948:
        lda z:ActiveCharIdx
        cmp #$02
        bne LAB_PRG7__f954
        jsr FUN_PRG7__f30f
        jmp LAB_PRG7__f957
LAB_PRG7__f954:
        jsr FUN_PRG7__f309
LAB_PRG7__f957:
        lda z:DAT_0003
        sta z:TargetDiffX
        lda z:DAT_0000
        sta z:TargetDiffY
        lda z:ActiveCharIdx
        jsr FUN_PRG7__fa6b
        ldy z:DAT_00a9
        sty z:DAT_0001
        lda z:DAT_00b6
        and #$01
        beq LAB_PRG7__f970
        lda #$40
LAB_PRG7__f970:
        sta z:DAT_0002
        lda z:ActiveCharIdx
        jsr FUN_PRG7__fab5
        php
        lda z:DAT_00a9
        asl
        sta z:MapChunkOffset
        asl
        tay
        plp
        beq LAB_PRG7__f990
        jsr FUN_PRG7__f9b1
        iny
        sty z:MapChunkOffset
        lda z:FrameCounterLo
        ror
        bcc LAB_PRG7__f990
        jsr FUN_PRG7__f9aa
LAB_PRG7__f990:
        ldy #$02
        jsr FUN_PRG7__faab
        ldy z:MapChunkOffset
        jsr FUN_PRG7__f9b1
        jsr FUN_PRG7__f9aa
        ldy #$04
        jsr FUN_PRG7__faab
        lda z:TargetDiffY
        sta z:DAT_0000
        lda z:TargetDiffX
        sta z:DAT_0003


;============================================================================
; FUN_PRG7__f9aa
;============================================================================
; FUN_PRG7__f9aa (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f9aa:
        lda #$00
        sta z:DAT_006b
        jmp LAB_PRG7__ecca


;============================================================================
; FUN_PRG7__f9b1
;============================================================================
; FUN_PRG7__f9b1 (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f9b1:
        jsr FUN_PRG7__d72a
        lda ($E3),Y
        clc
        adc z:TargetDiffY
        sta z:DAT_0000
        iny
        lda z:DAT_00b6
        ror
        lda ($E3),Y
        beq LAB_PRG7__f9c8
        bcc LAB_PRG7__f9c8
        jsr FUN_PRG7__e6b5
LAB_PRG7__f9c8:
        clc
        adc z:TargetDiffX
        sta z:DAT_0003
        jsr FUN_PRG7__d72e
        rts


;============================================================================
; FUN_PRG7__f9d1
;============================================================================
; FUN_PRG7__f9d1 (size 59)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__f9d1:
        lda a:DAT_04d7
        bne LAB_PRG7__f9d7
        rts
LAB_PRG7__f9d7:
        dec a:DAT_04d7
        jsr FUN_PRG7__d72e
        lda a:DAT_8046
        sta z:DAT_0004
        lda a:DAT_8047
        sta z:AttrStep
        lda a:DAT_04cf
        sta z:SnapPosXLo
        lda a:DAT_04d1
        sta z:SnapPosXHi
        lda a:DAT_04d3
        sta z:SnapPosYLo
        lda a:DAT_04d5
        sta z:SnapPosYHi
        jsr FUN_PRG7__dce4
        bcc LAB_PRG7__fa01
        rts
LAB_PRG7__fa01:
        lda #$00
        sta z:DAT_0002
        lda #$01
        sta z:DAT_0001
        jmp FUN_PRG7__ecc6


;============================================================================
; FUN_PRG7__fa0c
;============================================================================
; FUN_PRG7__fa0c (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fa0c:
        lda z:FrameCounterLo
        ror
        bcs FUN_PRG7__fa1e
        lda a:DAT_0314
        bne LAB_PRG7__fa1d
        lda a:DAT_0329
        and #$02
        bne FUN_PRG7__fa3c
LAB_PRG7__fa1d:
        rts


;============================================================================
; FUN_PRG7__fa1e
;============================================================================
; FUN_PRG7__fa1e (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fa1e:
        lda a:DAT_02b1
        bne LAB_PRG7__fa1d
        lda z:DAT_00b6
        and #$02
        beq LAB_PRG7__fa1d
        lda z:DAT_00ae
        sta z:SnapPosXLo
        lda z:DAT_00b0
        sta z:SnapPosXHi
        lda z:DAT_00b2
        sta z:SnapPosYLo
        lda z:DAT_00b4
        sta z:SnapPosYHi
        jmp LAB_PRG7__fa50


;============================================================================
; FUN_PRG7__fa3c
;============================================================================
; FUN_PRG7__fa3c (size 47)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fa3c:
        lda a:DAT_0321
        sta z:SnapPosXLo
        lda a:DAT_0323
        sta z:SnapPosXHi
        lda a:DAT_0325
        sta z:SnapPosYLo
        lda a:DAT_0327
        sta z:SnapPosYHi
LAB_PRG7__fa50:
        jsr FUN_PRG7__dce4
        bcs LAB_PRG7__fa1d
        jsr FUN_PRG7__d72e
        lda a:DAT_8046
        sta z:DAT_0004
        lda a:DAT_8047
        sta z:AttrStep
        lda #$00
        sta z:DAT_0002
        sta z:DAT_0001
        jmp FUN_PRG7__ecc6


;============================================================================
; FUN_PRG7__fa6b
;============================================================================
; FUN_PRG7__fa6b (size 40)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fa6b:
        pha
        jsr FUN_PRG7__d72a
        pla
        tax
        bne LAB_PRG7__fa7c
        lda a:DAT_02b0
        beq LAB_PRG7__fa7c
        ldy #$26
        bne LAB_PRG7__fa8c
LAB_PRG7__fa7c:
        lda z:DAT_00b6
        and #$42
        cmp #$40
        bne LAB_PRG7__fa89
        ldy $8120,X
        bne LAB_PRG7__fa8c
LAB_PRG7__fa89:
        ldy $8100,X
LAB_PRG7__fa8c:
        sty a:ChrBankShadow4
        iny
        sty a:ChrBankShadow5


;============================================================================
; FUN_PRG7__fa93
;============================================================================
; FUN_PRG7__fa93 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fa93:
        jsr FUN_PRG7__d72e
        txa
        asl
        sta z:GameStateTablePtr
        asl
        clc
        adc z:GameStateTablePtr
        clc
        adc #$50
        sta z:DAT_00e1
        lda #$00
        adc #$80
        sta z:DAT_00e1_1
        ldy #$00


;============================================================================
; FUN_PRG7__faab
;============================================================================
; FUN_PRG7__faab (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__faab:
        lda ($E1),Y
        sta z:DAT_0004
        iny
        lda ($E1),Y
        sta z:AttrStep
        rts


;============================================================================
; FUN_PRG7__fab5
;============================================================================
; FUN_PRG7__fab5 (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fab5:
        pha
        jsr FUN_PRG7__d72a
        pla
        asl
        tay
        lda $8140,Y
        sta z:DAT_00e3
        lda $8141,Y
        sta z:DAT_00e3_1
        ldy #$00
        lda ($E3),Y
        pha
        jsr FUN_PRG7__d72e
        pla
        rts


;============================================================================
; FUN_PRG7__fad0
;============================================================================
; FUN_PRG7__fad0 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fad0:
        lda z:DAT_00b6
        and #$02
        bne LAB_PRG7__fad7
        rts
LAB_PRG7__fad7:
        ldy z:DAT_00ad
        ldx z:DAT_00bb
        lda $C300,X
        sec
        sbc $C300,Y
        jmp FUN_PRG7__dd82


;============================================================================
; FUN_PRG7__fae5
;============================================================================
; FUN_PRG7__fae5 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG7__fae5:
        lda a:DAT_0329
        and #$02
        bne LAB_PRG7__faed
        rts
LAB_PRG7__faed:
        ldy a:DAT_0320
        ldx a:DAT_0333
        lda $C300,X
        sec
        sbc $C300,Y
        jmp FUN_PRG7__dd82
        .byte $1D, $48, $29, $0F, $0A, $9D, $13, $06
        .byte $9D, $14, $06, $68, $29, $70, $0D, $A9
        .byte $06, $09, $80, $9D, $01, $06, $C8, $4C
        .byte $16, $BA, $C9, $A4, $D0, $0C, $BD, $01
        .byte $06, $29, $03, $9D, $01, $06, $C8, $4C
        .byte $16, $BA, $C9, $AD, $D0, $26, $B1, $FE
        .byte $48, $A9, $00, $85, $FF, $BD, $00, $06
        .byte $0A, $26, $FF, $7D, $02, $06, $9D, $02
        .byte $06, $BD, $03, $06, $65, $FF, $9D, $03
        .byte $06, $A9, $00, $9D, $00, $06, $68, $D0
        .byte $10, $4C, $C2, $B9, $C9, $AE, $D0, $0D
        .byte $1E, $04, $06, $B1, $FE, $0A, $7E, $04
        .byte $06, $C8, $4C, $16, $BA, $C9, $AF, $D0
        .byte $12, $B1, $FE, $29, $0F, $9D, $05, $06
        .byte $BD, $04, $06, $29, $F0, $1D, $05, $06
        .byte $9D, $04, $06, $C8, $4C, $16, $BA, $8D
        .byte $AD, $06, $B1, $FE, $9D, $07, $06, $AD
        .byte $AD, $06, $2C, $AA, $06, $70, $73, $48
        .byte $29, $0F, $C9, $0C, $B0, $7A, $0A, $A8
        .byte $BD, $04, $06, $10, $05, $98, $18, $69
        .byte $18, $A8, $B9, $23, $BD, $8D, $AD, $06
        .byte $B9, $24, $BD, $8D, $AE, $06, $68, $4A
        .byte $4A, $4A, $4A, $F0, $0A, $A8, $4E, $AE
        .byte $06, $6E, $AD, $06, $88, $D0, $F7, $A9
        .byte $00, $9D, $0D, $06, $20, $1E, $BC, $B9
        .byte $53, $BD, $0D, $AC, $06, $8D, $AC, $06
        .byte $8D, $15, $40, $AD, $AE, $06, $48, $AD
        .byte $AD, $06, $48, $20, $49, $BC, $BD, $08
        .byte $06, $99, $01, $40, $68, $99, $02, $40
        .byte $C9, $02, $90, $08, $C9, $FE, $90, $06
        .byte $A9, $FD, $D0, $02, $A9, $02, $9D, $11
        .byte $06, $68, $29, $07, $09, $08, $99, $03
        .byte $40, $60, $C9, $10, $B0, $0B, $8D, $AD
        .byte $06, $A9, $00, $8D, $AE, $06, $F0, $AF
        .byte $68, $20, $1E, $BC, $B9, $57, $BD, $2D
        .byte $AC, $06, $8D, $15, $40, $8D, $AC, $06
        .byte $60, $AC, $A9, $06, $B9, $53, $BD, $2C
        .byte $A8, $06, $F0, $02, $68, $68, $60, $2C
        .byte $AA, $06, $30, $0C, $B1, $FE, $6A, $6A
        .byte $6A, $29, $C0, $8D, $AD, $06, $18, $60
        .byte $B1, $FE, $29, $7F, $8D, $AD, $06, $38
        .byte $60, $20, $1E, $BC, $C0, $02, $F0, $15
        .byte $BD, $0B, $06, $D0, $26, $BD, $06, $06
        .byte $29, $10, $0A, $1D, $06, $06, $AC, $AB
        .byte $06, $99, $00, $40, $60, $BD, $06, $06
        .byte $AC, $AB, $06, $8D, $08, $40, $60, $20
        .byte $1E, $BC, $C0, $02, $F0, $F8, $BD, $0B
        .byte $06, $F0, $F3, $0A, $0A, $0A, $0A, $48
        .byte $A9, $00, $8D, $AD, $06, $BD, $0D, $06
        .byte $A0, $03, $0A, $DD, $0C, $06, $90, $03
        .byte $FD, $0C, $06, $2E, $AD, $06, $88, $10
        .byte $F1, $68, $0D, $AD, $06, $A8, $BD, $06
        .byte $06, $29, $0F, $19, $CF, $BD, $A8, $BD
        .byte $06, $06, $29, $C0, $19, $6F, $BE, $AC
        .byte $AB, $06, $99, $00, $40, $60, $2C, $AA
        .byte $06, $30, $2E, $BD, $0E, $06, $F0, $29
        .byte $DE, $10, $06, $D0, $24, $BD, $0F, $06
        .byte $9D, $10, $06, $BD, $06, $06, $29, $1F
        .byte $8D, $AD, $06, $29, $10, $F0, $12, $BD
        .byte $0E, $06, $30, $0E, $DE, $0E, $06, $AD
        .byte $AD, $06, $C9, $1F, $F0, $03, $FE, $06
        .byte $06, $60, $FE, $0E, $06, $AD, $AD, $06
        .byte $C9, $10, $F0, $F5, $DE, $06, $06, $60
        .byte $20, $1E, $BC, $2C, $AA, $06, $70, $25
        .byte $BD, $14, $06, $D0, $20, $BD, $01, $06
        .byte $10, $1B, $29, $70, $8D, $AD, $06, $AD
        .byte $AF, $06, $29, $0F, $0D, $AD, $06, $A8
        .byte $B9, $5F, $BD, $18, $7D, $11, $06, $AC
        .byte $AB, $06, $99, $02, $40, $60, $AE, $06
        .byte $4E, $06, $F4, $05, $9E, $05, $4D, $05
        .byte $01, $05, $B9, $04, $75, $04, $35, $04
        .byte $F9, $03, $C0, $03, $8A, $03, $7E, $06
        .byte $21, $06, $C9, $05, $76, $05, $27, $05
        .byte $DD, $04, $96, $04, $55, $04, $17, $04
        .byte $DD, $03, $A5, $03, $71, $03, $01, $02
        .byte $04, $08, $0E, $0D, $0B, $07, $00, $01
        .byte $82, $43, $00, $00, $01, $01, $00, $00
        .byte $FF, $FF, $00, $00, $01, $01, $00, $00
        .byte $FF, $FF, $00, $00, $00, $00, $01, $01
        .byte $01, $01, $00, $00, $00, $00, $FF, $FF
        .byte $FF, $FF, $00, $01, $02, $01, $00, $FF
        .byte $FE, $FF, $00, $01, $02, $01, $00, $FF
        .byte $FE, $FF, $00, $00, $01, $01, $02, $02
        .byte $01, $01, $00, $00, $FF, $FF, $FE, $FE
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FE, $FE, $FE, $FE, $FE, $FE
        .byte $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE
        .byte $FE, $FE, $01, $01, $01, $01, $01, $01
        .byte $01, $01, $01, $01, $01, $01, $01, $01
        .byte $01, $01, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $F0, $E0, $D0, $C0, $B0, $A0
        .byte $90, $80, $70, $60, $50, $40, $30, $20
        .byte $10, $00, $00, $10, $20, $30, $40, $50
        .byte $60, $70, $80, $90, $A0, $B0, $C0, $D0
        .byte $E0, $F0, $F0, $E0, $D0, $C0, $B0, $A0
        .byte $90, $80, $80, $90, $A0, $B0, $C0, $D0
        .byte $E0, $F0, $80, $90, $A0, $B0, $C0, $D0
        .byte $E0, $F0, $F0, $E0, $D0, $C0, $B0, $A0
        .byte $90, $80, $F0, $D0, $B0, $90, $70, $50
        .byte $30, $10, $E0, $C0, $A0, $80, $60, $40
        .byte $20, $00, $F0, $E0, $D0, $C0, $C0, $D0
        .byte $E0, $D0, $C0, $A0, $80, $60, $40, $20
        .byte $10, $00, $F0, $D0, $B0, $90, $A0, $B0
        .byte $90, $70, $60, $50, $40, $30, $20, $10
        .byte $10, $00, $40, $40, $40, $40, $40, $40
        .byte $40, $60, $60, $70, $80, $A0, $C0, $F0
        .byte $B0, $80, $F0, $F0, $A0, $80, $F0, $F0
        .byte $A0, $80, $70, $70, $60, $60, $50, $50
        .byte $40, $20, $30, $30, $30, $30, $30, $30
        .byte $30, $30, $30, $30, $30, $30, $30, $30
        .byte $30, $30, $30, $30, $30, $30, $30, $30
        .byte $30, $30, $31, $31, $31, $31, $31, $31
        .byte $31, $31, $30, $30, $30, $30, $31, $31
        .byte $31, $31, $31, $31, $31, $31, $32, $32
        .byte $32, $32, $30, $30, $30, $31, $31, $31
        .byte $31, $31, $32, $32, $32, $32, $32, $33
        .byte $33, $33, $30, $30, $31, $31, $31, $31
        .byte $32, $32, $32, $32, $33, $33, $33, $33
        .byte $34, $34, $30, $30, $31, $31, $31, $32
        .byte $32, $32, $33, $33, $33, $34, $34, $34
        .byte $35, $35, $30, $30, $31, $31, $32, $32
        .byte $32, $33, $33, $34, $34, $34, $35, $35
        .byte $36, $36, $30, $30, $31, $31, $32, $32
        .byte $33, $33, $34, $34, $35, $35, $36, $36
        .byte $37, $37, $30
FarCallTable:
        .byte $00
FarCallTable_1:
        .byte $06
        .word $0602
        .word $0604
        .word $0606
        .word $0608
        .word $060A
        .word $060C
        .word $060E
        .word $0610
        .word $0612
        .word $0614
        .word $0616
        .word $0618
        .word $061A
        .word $061C
        .word $061E
        .word $0620
        .word $0622
        .word $0624
        .word $0626
        .word $0628
        .word $062A
        .word $062C
        .word $062E
        .word $0630
        .word $0632
        .word $0634
        .word $0636
        .word $0638
        .word $063A
        .word $063C
        .word $063E
Prg7F334JmpTable:
        .word $0700
        .word $0702
        .word $0704
        .word $0706
        .word $0708
        .word $0300
        .word $0200
        .word $070E
        .word $0710
        .word $0712
        .word $0714
        .word $0716
        .word $0718
        .word $071A
        .word $071C
        .word $071E
        .word $0400
        .word $0402
        .word $0404
        .word $0406
        .word $0408
        .word $040A
        .word $040C
        .word $040E
        .word $0410
        .word $0412
        .word $0414
        .word $0416
        .word $0418
        .word $041A
        .word $041C
        .word $041E
        .word $0420
        .word $0422
        .word $0424
        .word $0426
        .word $0428
        .word $042A
        .word $042C
        .word $042E
        .word $0430
        .word $0432
        .word $0434
        .word $0436
        .word $0438
        .word $043A
        .word $043C
        .word $043E
        .word $0440
        .word $0442
        .word $0444
        .word $0446
        .word $0448
        .word $044A
        .word $044C
        .word $044E
        .word $0450
        .word $0452
        .word $0454
        .word $0456
        .word $0458
        .word $045A
        .word $045C
        .word $045E
        .word $0460
        .word $0462
        .word $0464
        .word $0466
        .word $0468
        .word $046A
        .word $046C
        .word $046E
        .word $0100
        .word $0472
        .word $0474
        .word $0476
        .word $0102
        .word $0104
        .word $047C
        .word $047E
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
FarCallFlags:
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF
NMI:
        .word VBlankHandler
RES:
        .word Reset
IRQ:
        .word IrqHandler

