
;============================================================================
; Saki!! Otoko Juku (J).nes
;
; PRG4 ($8000 - $bfff) - switchable bank
;============================================================================

    .segment "PRG4"
    .reloc

        .byte $00, $C0, $00, $C0, $63, $89, $A3, $89
        .byte $93, $8A, $D3, $8A, $C3, $8B, $03, $8C
        .byte $F3, $8C, $33, $8D, $23, $8E, $63, $8E
        .byte $53, $8F, $93, $8F, $83, $90, $C3, $90
        .byte $B3, $91, $F3, $91, $E3, $92, $23, $93
        .byte $13, $94, $53, $94, $43, $95, $83, $95
        .byte $73, $96, $B3, $96, $A3, $97, $E3, $97
        .byte $D3, $98, $13, $99, $03, $9A, $43, $9A
        .byte $33, $9B, $73, $9B, $63, $9C, $A3, $9C
        .byte $93, $9D, $D3, $9D, $C3, $9E, $03, $9F
        .byte $F3, $9F, $33, $A0, $23, $A7, $63, $A7
        .byte $53, $A8, $93, $A8, $83, $A9, $C3, $A9
        .byte $B3, $AA, $F3, $AA, $E3, $AB, $23, $AC
        .byte $13, $AD, $53, $AD, $43, $AE, $83, $AE
        .byte $73, $AF, $B3, $AF, $A3, $B0, $E3, $B0
        .byte $D3, $B1, $13, $B2, $03, $B3, $43, $B3
Prg4FuncPtrTable:
        .word Prg4NullHandler
        .word FUN_PRG4__9e16
        .word FUN_PRG4__9ee3
        .word FUN_PRG4__9f4d
        .word FUN_PRG4__a085
        .word FUN_PRG4__a1c3
        .word Prg4NullHandler
        .word FUN_PRG4__a2bb
        .word FUN_PRG4__a361
        .word FUN_PRG4__a361
        .word Prg4NullHandler
        .word FUN_PRG4__9e25
        .word FUN_PRG4__a42e
        .word FUN_PRG4__a42e
        .word FUN_PRG4__a5a5
        .word FUN_PRG4__a714
        .word FUN_PRG4__a085
        .word FUN_PRG4__a085
        .word FUN_PRG4__a78e
        .word FUN_PRG4__a8e2
        .word FUN_PRG4__a9cd
        .word Prg4NullHandler
        .word FUN_PRG4__a9cd
        .word FUN_PRG4__abce
        .word FUN_PRG4__84fe
        .word FUN_PRG4__84fe
        .word FUN_PRG4__84fe
        .word FUN_PRG4__84fe
        .word FUN_PRG4__84f8
        .word FUN_PRG4__84fe
        .word FUN_PRG4__84fe
        .word FUN_PRG4__ac67
        .word FUN_PRG4__b688
        .word FUN_PRG4__b5d5
        .word FUN_PRG4__b3d2
        .word FUN_PRG4__b2cb
        .word FUN_PRG4__914f
        .word FUN_PRG4__947f
        .word FUN_PRG4__951d
        .word FUN_PRG4__96cb
        .word FUN_PRG4__b9f3
        .word FUN_PRG4__9289
        .word FUN_PRG4__b745
        .word FUN_PRG4__95a0
        .word FUN_PRG4__90cf
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word FUN_PRG4__be85
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word FUN_PRG4__9049
        .word Prg4NullHandler
        .word FUN_PRG4__8100
        .word FUN_PRG4__ac38
        .word FUN_PRG4__a30f
        .word Prg4NullHandler
        .word Prg4NullHandler
        .word Prg4NullHandler
        .word Prg4NullHandler


;============================================================================
; FUN_PRG4__8100
;============================================================================
; FUN_PRG4__8100 (size 72)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8100:
        lda #$00
        sta a:DAT_0252
        lda a:DAT_02a6
        beq LAB_PRG4__810d
        dec a:DAT_02a6
LAB_PRG4__810d:
        lda a:DAT_02a4
        beq LAB_PRG4__8149
        sta a:DAT_02a5
        ldx #$00
LAB_PRG4__8117:
        stx z:DAT_0010
        lda $0259,X
        beq LAB_PRG4__813c
        lda $025A,X
        beq LAB_PRG4__8128
        jsr ApiDispatchPhase_PRG4
        bcc LAB_PRG4__813c
LAB_PRG4__8128:
        jsr FUN_PRG4__818d
        cmp #$18
        bcc LAB_PRG4__8139
        lda a:PaletteMailbox0
        bne LAB_PRG4__813c
        lda a:DAT_02a6
        bne LAB_PRG4__813c
LAB_PRG4__8139:
        jsr FUN_PRG4__820c
LAB_PRG4__813c:
        dec a:DAT_02a5
        beq LAB_PRG4__8149
        lda z:DAT_0010
        clc
        adc #$07
        tax
        bne LAB_PRG4__8117
LAB_PRG4__8149:
        rts


;============================================================================
; ApiDispatchPhase_PRG4
;============================================================================
; ApiDispatchPhase_PRG4 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

ApiDispatchPhase_PRG4:
        jsr $C209
        .word FUN_PRG4__818b
        .word FUN_PRG4__8184
        .word FUN_PRG4__817d
        .word FUN_PRG4__817d
        .word FUN_PRG4__8176
        .word FUN_PRG4__816f
        .word FUN_PRG4__8168
        .word FUN_PRG4__815d


;============================================================================
; FUN_PRG4__815d
;============================================================================
; FUN_PRG4__815d (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__815d:
        lda a:DAT_023a
        bne LAB_PRG4__8166
        lda z:DAT_0035
        beq FUN_PRG4__818b
LAB_PRG4__8166:
        clc
        rts


;============================================================================
; FUN_PRG4__8168
;============================================================================
; FUN_PRG4__8168 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8168:
        lda a:DAT_0259
        bmi FUN_PRG4__818b
        clc
        rts


;============================================================================
; FUN_PRG4__816f
;============================================================================
; FUN_PRG4__816f (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__816f:
        lda a:DAT_0259
        beq FUN_PRG4__818b
        clc
        rts


;============================================================================
; FUN_PRG4__8176
;============================================================================
; FUN_PRG4__8176 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8176:
        lda a:DAT_0259
        bpl FUN_PRG4__818b
        clc
        rts


;============================================================================
; FUN_PRG4__817d
;============================================================================
; FUN_PRG4__817d (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__817d:
        lda a:DAT_0260
        beq FUN_PRG4__818b
        clc
        rts


;============================================================================
; FUN_PRG4__8184
;============================================================================
; FUN_PRG4__8184 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8184:
        lda a:PaletteMailbox1
        beq FUN_PRG4__818b
        clc
        rts


;============================================================================
; FUN_PRG4__818b
;============================================================================
; FUN_PRG4__818b (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__818b:
        sec
        rts


;============================================================================
; FUN_PRG4__818d
;============================================================================
; FUN_PRG4__818d (size 82)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__818d:
        lda $0254,X
        pha
        lsr
        lsr
        lsr
        lsr
        sta a:DAT_02a7
        pla
        and #$07
        sta a:DAT_02a8
        lda $0255,X
        pha
        and #$0F
        sta a:DAT_02a9
        pla
        and #$F0
        sta a:DAT_02aa
        lda $0256,X
        pha
        and #$0F
        sta a:DAT_02ab
        pla
        and #$F0
        sta a:DAT_02ac
        lda $0257,X
        pha
        and #$0F
        sta a:DAT_02ad
        pla
        and #$F0
        sta a:DAT_02ae
        bit z:GameModeFlags
        bmi LAB_PRG4__81d8
        lda $0258,X
        and #$1F
        sta a:DAT_02af
        rts
LAB_PRG4__81d8:
        lda $0258,X
        sta a:DAT_02af
        rts


;============================================================================
; FUN_PRG4__81df
;============================================================================
; FUN_PRG4__81df (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__81df:
        lda a:DAT_02a9
        cmp z:DAT_00b4
        bne LAB_PRG4__8209
        lda a:DAT_02ac
        sec
        sbc z:DAT_00ae
        lda a:DAT_02ab
        sbc z:DAT_00b0
        bcs LAB_PRG4__8209
        rts


;============================================================================
; FUN_PRG4__81f4
;============================================================================
; FUN_PRG4__81f4 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__81f4:
        lda a:DAT_02ab
        cmp z:DAT_00b0
        bne LAB_PRG4__8209
        lda a:DAT_02aa
        sec
        sbc z:DAT_00b2
        lda a:DAT_02a9
        sbc z:DAT_00b4
        bcs LAB_PRG4__8209
        rts
LAB_PRG4__8209:
        pla
        pla
        rts


;============================================================================
; FUN_PRG4__820c
;============================================================================
; FUN_PRG4__820c (size 195)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__820c:
        lda a:DAT_02a8
        bne LAB_PRG4__8214
        jmp LAB_PRG4__82c9
LAB_PRG4__8214:
        cmp #$01
        beq LAB_PRG4__8275
        cmp #$02
        bne LAB_PRG4__821f
        jmp LAB_PRG4__829f
LAB_PRG4__821f:
        cmp #$03
        beq LAB_PRG4__8226
        jmp LAB_PRG4__82c9
LAB_PRG4__8226:
        lda a:DAT_02a9
        cmp z:DAT_00b4
        bne LAB_PRG4__8274
        lda a:DAT_02ad
        bne LAB_PRG4__823d
        lda z:DAT_00ae
        and #$F0
        cmp a:DAT_02ac
        bne LAB_PRG4__8274
        beq LAB_PRG4__824f
LAB_PRG4__823d:
        jsr FUN_PRG4__81df
        lda a:DAT_02ad
        asl
        asl
        asl
        asl
        clc
        adc a:DAT_02ac
        cmp z:DAT_00ae
        bcc LAB_PRG4__8274
LAB_PRG4__824f:
        lda a:DAT_02ab
        cmp z:DAT_00b0
        bne LAB_PRG4__8274
        lda a:DAT_02ae
        bne LAB_PRG4__8266
        lda z:DAT_00b2
        and #$F0
        cmp a:DAT_02aa
        bne LAB_PRG4__8274
        beq LAB_PRG4__82c9
LAB_PRG4__8266:
        jsr FUN_PRG4__81f4
        lda a:DAT_02ae
        clc
        adc a:DAT_02aa
        cmp z:DAT_00b2
        bcs LAB_PRG4__82c9
LAB_PRG4__8274:
        rts
LAB_PRG4__8275:
        jsr FUN_PRG4__81df
        lda a:DAT_02ae
        bne LAB_PRG4__8282
        lda a:DAT_02ad
        beq LAB_PRG4__82c9
LAB_PRG4__8282:
        lda a:DAT_02ac
        clc
        adc a:DAT_02ae
        sta z:GameStateTablePtr
        lda a:DAT_02ab
        adc a:DAT_02ad
        sta z:GameStateTablePtrHi
        lda z:GameStateTablePtr
        sec
        sbc z:DAT_00ae
        lda z:GameStateTablePtrHi
        sbc z:DAT_00b0
        bcs LAB_PRG4__82c9
        rts
LAB_PRG4__829f:
        jsr FUN_PRG4__81f4
        lda a:DAT_02ae
        bne LAB_PRG4__82ac
        lda a:DAT_02ad
        beq LAB_PRG4__82c9
LAB_PRG4__82ac:
        lda a:DAT_02aa
        clc
        adc a:DAT_02ae
        sta z:GameStateTablePtr
        lda a:DAT_02a9
        adc a:DAT_02ad
        sta z:GameStateTablePtrHi
        lda z:GameStateTablePtr
        sec
        sbc z:DAT_00b2
        lda z:GameStateTablePtrHi
        sbc z:DAT_00b4
        bcs LAB_PRG4__82c9
        rts
LAB_PRG4__82c9:
        lda a:DAT_02af
        jsr $C209
        .word Prg4NullHandler
        .word FUN_PRG4__9d8b
        .word FUN_PRG4__9ea5
        .word LAB_PRG4__9f02
        .word FUN_PRG4__9feb
        .word FUN_PRG4__a177
        .word Prg4NullHandler
        .word FUN_PRG4__a280
        .word Prg4NullHandler
        .word Prg4NullHandler
        .word Prg4NullHandler
        .word FUN_PRG4__9d91
        .word Prg4NullHandler
        .word FUN_PRG4__a3be
        .word FUN_PRG4__a560
        .word FUN_PRG4__a6e4
        .word FUN_PRG4__9feb
        .word FUN_PRG4__9feb
        .word FUN_PRG4__a739
        .word FUN_PRG4__a7eb
        .word FUN_PRG4__a97c
        .word Prg4NullHandler
        .word LAB_PRG4__a990
        .word FUN_PRG4__ab37
        .word FUN_PRG4__8344
        .word FUN_PRG4__8344
        .word FUN_PRG4__8344
        .word FUN_PRG4__8344
        .word FUN_PRG4__8344
        .word FUN_PRG4__8344
        .word FUN_PRG4__8344
        .word Prg4NullHandler
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
        .word FUN_PRG4__9020
DAT_PRG4__833f:
        .byte $18, $18, $00, $18, $18


;============================================================================
; FUN_PRG4__8344
;============================================================================
; FUN_PRG4__8344 (size 123)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8344:
        ldx z:DAT_0010
        stx a:DAT_030f
        jsr FUN_PRG4__83bf
        jsr FUN_PRG4__ade5
        lda #$00
        sta a:DAT_0310
        sta a:DAT_0311
        sta a:DAT_0312
        sta a:DAT_032f
        sta a:DAT_031d
        sta a:DAT_031e
        sta a:DAT_0337
        sta a:DAT_0338
        sta a:DAT_0339
        sta a:DAT_032b
        lda a:DAT_0200
        ora #$02
        sta a:DAT_0329
        ldy a:DAT_02a7
        lda $833F,Y
        sta a:DAT_0333
        lda z:SnapPosXLo
        sta a:DAT_0321
        lda z:SnapPosXHi
        sta a:DAT_0323
        lda z:SnapPosYLo
        sta a:DAT_0325
        lda z:SnapPosYHi
        sta a:DAT_0327
        lda #$80
        sta a:DAT_0317
        ldx a:DAT_030f
        lda $0258,X
        and #$C0
        lsr
        lsr
        lsr
        lsr
        tay
        lda $C3C0,Y
        sta a:DAT_030a
        lda $C3C1,Y
        sta a:DAT_030b
        lda $C3C2,Y
        sta a:DAT_030c
        lda $C3C3,Y
        sta a:DAT_030e
        rts


;============================================================================
; FUN_PRG4__83bf
;============================================================================
; FUN_PRG4__83bf (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__83bf:
        lda z:ScrollXLimit
        cmp z:DAT_00b0
        bne LAB_PRG4__83cf
        lda #$00
        bit z:DAT_00ae
        bmi LAB_PRG4__83e1
        lda #$01
        bne LAB_PRG4__83e1
LAB_PRG4__83cf:
        lda a:DAT_02a7
        cmp #$03
        bcc LAB_PRG4__83db
        and #$01
        jmp LAB_PRG4__83e1
LAB_PRG4__83db:
        lda z:DAT_00b6
        and #$01
        eor #$01
LAB_PRG4__83e1:
        sta a:DAT_0200
        lda a:DAT_02a8
        jsr $C209
        .word FUN_PRG4__841a
        .word FUN_PRG4__8439
        .word FUN_PRG4__8486
        .word FUN_PRG4__844d
SUB_PRG4__83f2:
        ldy a:DAT_02a7
        beq LAB_PRG4__83fb
        cpy #$03
        bcc LAB_PRG4__8403
LAB_PRG4__83fb:
        jsr $C272
        lda #$FE
        jmp $C236
LAB_PRG4__8403:
        lda #$30
        cpy #$01
        beq LAB_PRG4__840b
        lda #$D0
LAB_PRG4__840b:
        jmp LAB_PRG4__b0b5


;============================================================================
; FUN_PRG4__840e
;============================================================================
; FUN_PRG4__840e (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__840e:
        lda #$F0
        ldy a:DAT_0200
        bne LAB_PRG4__8417
        lda #$10
LAB_PRG4__8417:
        jmp FUN_PRG4__b0c2


;============================================================================
; FUN_PRG4__841a
;============================================================================
; FUN_PRG4__841a (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__841a:
        jsr SUB_PRG4__83f2
        jsr FUN_PRG4__840e
        ldx #$42
        jsr $C22A
        lda a:DAT_0239
        beq LAB_PRG4__8461
        cmp #$02
        beq LAB_PRG4__8461
        lda a:DAT_0200
        eor #$01
        sta a:DAT_0200
        jmp FUN_PRG4__840e


;============================================================================
; FUN_PRG4__8439
;============================================================================
; FUN_PRG4__8439 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8439:
        lda a:DAT_02aa
        beq FUN_PRG4__8462
        lda a:DAT_02a7
        cmp #$02
        bne FUN_PRG4__844d
        jsr FUN_PRG4__844d
        lda #$50
        jmp $C233


;============================================================================
; FUN_PRG4__844d
;============================================================================
; FUN_PRG4__844d (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__844d:
        lda a:DAT_02aa
        sta z:SnapPosYLo
        lda a:DAT_02a9
        sta z:SnapPosYHi
        lda a:DAT_02ac
        sta z:SnapPosXLo
        lda a:DAT_02ab
        sta z:SnapPosXHi
LAB_PRG4__8461:
        rts


;============================================================================
; FUN_PRG4__8462
;============================================================================
; FUN_PRG4__8462 (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8462:
        jsr SUB_PRG4__83f2
        jsr FUN_PRG4__840e
        lda z:SnapPosXLo
        sec
        sbc a:DAT_02ac
        sta z:DAT_0000
        lda z:SnapPosXHi
        sbc a:DAT_02ab
        sta z:DAT_0001
        bcc FUN_PRG4__8486
        lda z:DAT_0000
        sec
        sbc a:DAT_02ae
        lda z:DAT_0001
        sbc a:DAT_02ad
        bcc LAB_PRG4__8461


;============================================================================
; FUN_PRG4__8486
;============================================================================
; FUN_PRG4__8486 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8486:
        pla
        pla
        rts


;============================================================================
; FUN_PRG4__8489
;============================================================================
; FUN_PRG4__8489 (size 65)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8489:
        lda a:DAT_0318
        beq LAB_PRG4__84c9
        lda z:DAT_0047
        cmp #$09
        bcs LAB_PRG4__84c9
        lda #$2E
        sta a:DAT_031a
        jsr FUN_PRG4__84ca
        bit a:DAT_0318
        bvs LAB_PRG4__84bd
        lda a:DAT_031c
        sta z:DAT_00c1
        lda a:DAT_031e
        sta z:DAT_00c0
        lda #$08
        sta z:DAT_00c2
        lda #$04
        sta z:DAT_00c3
        lda #$30
        jsr $C251
        bcc LAB_PRG4__84c9
        jsr FUN_PRG4__b09f
LAB_PRG4__84bd:
        lda z:RngState
        and #$0F
        sta a:DAT_0338
        lda #$00
        sta a:DAT_0318
LAB_PRG4__84c9:
        rts


;============================================================================
; FUN_PRG4__84ca
;============================================================================
; FUN_PRG4__84ca (size 42)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__84ca:
        lda a:DAT_032a
        ror
        bcc LAB_PRG4__84e2
        lda a:DAT_0322
        sec
        sbc #$07
        sta a:DAT_0322
        lda a:DAT_0324
        sbc #$00
        sta a:DAT_0324
        rts
LAB_PRG4__84e2:
        lda #$07
        clc
        adc a:DAT_0322
        sta a:DAT_0322
        lda a:DAT_0324
        adc #$00
        sta a:DAT_0324
        rts
DAT_PRG4__84f4:
        .byte $1A, $01, $1A, $02


;============================================================================
; FUN_PRG4__84f8
;============================================================================
; FUN_PRG4__84f8 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__84f8:
        jsr FUN_PRG4__84fe
        jmp FUN_PRG4__8489


;============================================================================
; FUN_PRG4__84fe
;============================================================================
; FUN_PRG4__84fe (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__84fe:
        jsr FUN_PRG4__8633
        lda a:DAT_0329
        and #$08
        beq LAB_PRG4__8561
        lda a:PaletteMailbox0
        sec
        sbc #$18
        jsr $C209
        .word FUN_PRG4__855d
        .word LAB_PRG4__8554
        .word LAB_PRG4__854b
        .word LAB_PRG4__8540
        .word LAB_PRG4__852a
        .word FUN_PRG4__851f
        .word FUN_PRG4__855d


;============================================================================
; FUN_PRG4__851f
;============================================================================
; FUN_PRG4__851f (size 62)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__851f:
        ldy #$20
        lda z:DAT_0047
        cmp #$09
        bcs LAB_PRG4__8561
        iny
        bne LAB_PRG4__8561
LAB_PRG4__852a:
        lda a:DAT_0312
        beq LAB_PRG4__8554
        lda z:DAT_0047
        cmp #$09
        bcc FUN_PRG4__855d
        ldy #$2F
        lda a:DAT_0329
        bmi LAB_PRG4__8561
        ldy #$1F
        bne LAB_PRG4__8561
LAB_PRG4__8540:
        lda a:DAT_0329
        and #$02
        beq FUN_PRG4__855d
        ldy #$2C
        bne LAB_PRG4__8561
LAB_PRG4__854b:
        lda a:DAT_0329
        bmi FUN_PRG4__855d
        ldy #$1B
        bne LAB_PRG4__8561
LAB_PRG4__8554:
        lda a:DAT_0329
        bmi FUN_PRG4__855d
        ldy #$2D
        bne LAB_PRG4__8561


;============================================================================
; FUN_PRG4__855d
;============================================================================
; FUN_PRG4__855d (size 152)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__855d:
        lda $C390,Y
        tay
LAB_PRG4__8561:
        sty a:DAT_0319
        bit a:DAT_0317
        bvc LAB_PRG4__85a0
        lda a:DAT_030a
        bne LAB_PRG4__8598
        lda a:PaletteMailbox0
        sta a:DAT_0241
        lda a:DAT_0317
        and #$10
        bne LAB_PRG4__857e
        jsr $C263
LAB_PRG4__857e:
        ldx a:DAT_030f
        lda $0259,X
        bmi LAB_PRG4__8598
        dec $0259,X
        bne LAB_PRG4__8598
        lda #$80
        sta $0259,X
        lda $0258,X
        ora #$C0
        sta $0258,X
LAB_PRG4__8598:
        lda #$2D
        sta a:DAT_02a6
        jmp FUN_PRG4__ae34
LAB_PRG4__85a0:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__85d4
        jsr $C248
        bcc LAB_PRG4__85b4
        lda a:PaletteMailbox0
        jsr $C24B
        bcs LAB_PRG4__85d5
LAB_PRG4__85b4:
        lda a:PaletteMailbox0
        cmp #$1C
        bne LAB_PRG4__85c0
        lda a:DAT_0312
        bne LAB_PRG4__85d4
LAB_PRG4__85c0:
        jsr $C24E
        bcc LAB_PRG4__85d4
        lda a:DAT_030b
        asl
        asl
        asl
        asl
        jsr $C251
        bcc LAB_PRG4__85d4
        jsr FUN_PRG4__b09f
LAB_PRG4__85d4:
        rts
LAB_PRG4__85d5:
        jsr FUN_PRG4__b067
        lda z:DAT_00b6
        ror
        lda #$80
        bcc LAB_PRG4__85e0
        lsr
LAB_PRG4__85e0:
        sta a:DAT_032f
        jsr FUN_PRG4__acd5
        lda a:DAT_0317
        and #$EF
        sta a:DAT_0317
        ldx z:ActiveCharIdx
        lda $8F,X
        asl
        asl
        asl


;============================================================================
; FUN_PRG4__85f5
;============================================================================
; FUN_PRG4__85f5 (size 62)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__85f5:
        jsr $C26F
        sta a:DAT_0310
        cmp #$10
        bcs LAB_PRG4__861c
        inc a:DAT_0311
        lda a:DAT_0311
        cmp #$03
        bcs LAB_PRG4__861c
        lda a:DAT_0310
        cmp a:DAT_030a
        bcs LAB_PRG4__861c
        lda #$20
        jsr FUN_PRG4__adf1
        lda #$10
        sta a:DAT_0337
        rts
LAB_PRG4__861c:
        lda #$00
        sta a:DAT_0311
        sta a:DAT_0339
        lda #$0C
        sta a:DAT_0333
        lda #$42
        jsr FUN_PRG4__adf1
        lda #$FF
        sta z:DAT_0049
        rts


;============================================================================
; FUN_PRG4__8633
;============================================================================
; FUN_PRG4__8633 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8633:
        ldx #$4C
        jsr $C22A
        lda a:DAT_032b
        bmi LAB_PRG4__8657
        lda a:DAT_0329
        lsr
        bne LAB_PRG4__8646
        jmp FUN_PRG4__86de
LAB_PRG4__8646:
        jsr $C242
        .word LAB_PRG4__884e
        .word FUN_PRG4__86de
        .word FUN_PRG4__86de
        .word FUN_PRG4__86c3
        .word FUN_PRG4__8911
        .word FUN_PRG4__8949
        .word FUN_PRG4__86de
LAB_PRG4__8657:
        jsr $C242
        .word FUN_PRG4__86de
        .word FUN_PRG4__86de
        .word FUN_PRG4__8698
        .word FUN_PRG4__872c
        .word FUN_PRG4__8722
        .word FUN_PRG4__866a
        .word FUN_PRG4__872c
        .word FUN_PRG4__86de


;============================================================================
; FUN_PRG4__866a
;============================================================================
; FUN_PRG4__866a (size 46)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__866a:
        lda z:DAT_00b6
        and #$62
        bne LAB_PRG4__8680
        lda a:DAT_0337
        bne LAB_PRG4__8680
        lda z:DAT_00b7
        and #$20
        bne LAB_PRG4__8680
        lda #$00
        sta a:DAT_032b
LAB_PRG4__8680:
        jsr $C254
        lda #$01
        bcc LAB_PRG4__8689
        lda #$00
LAB_PRG4__8689:
        sta z:AttrStep
        lda a:DAT_0329
        and #$FE
        ora z:AttrStep
        sta a:DAT_0329
        ldy #$1A
        rts


;============================================================================
; FUN_PRG4__8698
;============================================================================
; FUN_PRG4__8698 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8698:
        lda z:DAT_0044
        bne LAB_PRG4__86b7
        lda a:DAT_032b
        and #$7B
        sta a:DAT_032b
        jmp LAB_PRG4__86b7


;============================================================================
; FUN_PRG4__86a7
;============================================================================
; FUN_PRG4__86a7 (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__86a7:
        lda #$01
        bne LAB_PRG4__86ad


;============================================================================
; FUN_PRG4__86ab
;============================================================================
; FUN_PRG4__86ab (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__86ab:
        lda #$02
LAB_PRG4__86ad:
        sta z:DAT_0044
        lda a:DAT_032b
        ora #$84
        sta a:DAT_032b
LAB_PRG4__86b7:
        ldy #$17
        lda a:DAT_0329
        and #$10
        bne LAB_PRG4__86c2
        ldy #$09
LAB_PRG4__86c2:
        rts


;============================================================================
; FUN_PRG4__86c3
;============================================================================
; FUN_PRG4__86c3 (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__86c3:
        lda z:DAT_0044
        beq LAB_PRG4__86ca
        jmp LAB_PRG4__86b7
LAB_PRG4__86ca:
        lda a:DAT_0329
        and #$60
        beq FUN_PRG4__86de
        jsr FUN_PRG4__8938
        lda z:DAT_0045
        bne LAB_PRG4__86db
        jsr FUN_PRG4__897a
LAB_PRG4__86db:
        ldy #$18
        rts


;============================================================================
; FUN_PRG4__86de
;============================================================================
; FUN_PRG4__86de (size 52)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__86de:
        lda #$00
        jsr FUN_PRG4__ae42
        beq LAB_PRG4__8700
        cmp #$03
        beq FUN_PRG4__86f0
        cmp #$04
        beq LAB_PRG4__8700
        jmp FUN_PRG4__8838


;============================================================================
; FUN_PRG4__86f0
;============================================================================
; FUN_PRG4__86f0 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__86f0:
        lda a:DAT_0317
        ora #$40
        sta a:DAT_0317
        lda #$00
        sta a:DAT_030a
        ldy #$17
        rts
LAB_PRG4__8700:
        bit a:DAT_0329
        bmi LAB_PRG4__8716
        lda z:DAT_0047
        bne LAB_PRG4__8713
        lda a:DAT_0329
        and #$04
        bne LAB_PRG4__8713
        jmp LAB_PRG4__875b
LAB_PRG4__8713:
        ldy #$1A
        rts
LAB_PRG4__8716:
        ldy #$04
        lda a:DAT_0329
        and #$10
        beq LAB_PRG4__8721
        ldy #$18
LAB_PRG4__8721:
        rts


;============================================================================
; FUN_PRG4__8722
;============================================================================
; FUN_PRG4__8722 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8722:
        lda a:DAT_032b
        and #$40
        beq LAB_PRG4__8754
        ldy #$1A
        rts


;============================================================================
; FUN_PRG4__872c
;============================================================================
; FUN_PRG4__872c (size 120)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__872c:
        lda #$00
        jsr FUN_PRG4__ae42
        beq LAB_PRG4__8743
        cmp #$03
        beq FUN_PRG4__86f0
        cmp #$04
        beq LAB_PRG4__8743
        lda #$00
        sta a:DAT_032b
        jmp FUN_PRG4__8838
LAB_PRG4__8743:
        lda a:PaletteMailbox0
        cmp #$1A
        bne LAB_PRG4__8754
        lda a:DAT_0337
        bne LAB_PRG4__8754
        lda #$A0
        sta a:DAT_032b
LAB_PRG4__8754:
        lda a:DAT_032f
        bmi LAB_PRG4__87a4
        bpl LAB_PRG4__876a
LAB_PRG4__875b:
        lda a:DAT_0329
        ror
        bcc LAB_PRG4__879b
        lda a:DAT_0329
        ror
        bcs LAB_PRG4__876a
        inc a:DAT_0329
LAB_PRG4__876a:
        jsr FUN_PRG4__87aa
LAB_PRG4__876d:
        jsr FUN_PRG4__87f9
        lda z:DAT_003d
        and #$03
        bne LAB_PRG4__8781
        inc a:DAT_032d
        lda a:DAT_032d
        and #$03
        sta a:DAT_032d
LAB_PRG4__8781:
        lda a:DAT_0329
        and #$10
        beq LAB_PRG4__878b
        ldy #$17
        rts
LAB_PRG4__878b:
        lda a:DAT_032d
        and #$03
        tax
        ldy $84F4,X
        rts
LAB_PRG4__8795:
        lda #$00
        sta a:DAT_032b
        rts
LAB_PRG4__879b:
        lda a:DAT_0329
        ror
        bcc LAB_PRG4__87a4
        dec a:DAT_0329
LAB_PRG4__87a4:
        jsr FUN_PRG4__87c4
        jmp LAB_PRG4__876d


;============================================================================
; FUN_PRG4__87aa
;============================================================================
; FUN_PRG4__87aa (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__87aa:
        lda #$FF
        jsr FUN_PRG4__adfe
        lda #$F4
        sta a:DAT_023e
        ldx #$44
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__8795
        lda #$40
        bne LAB_PRG4__87dc


;============================================================================
; FUN_PRG4__87c4
;============================================================================
; FUN_PRG4__87c4 (size 53)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__87c4:
        lda #$FF
        jsr FUN_PRG4__adfe
        lda #$0C
        sta a:DAT_023e
        ldx #$46
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__8795
        lda #$80
LAB_PRG4__87dc:
        sta z:DAT_00d4
        lda a:DAT_0335
        lsr
        tay
        bcc LAB_PRG4__87ec
        lda #$01
        and z:DAT_003d
        beq LAB_PRG4__87ec
        iny
LAB_PRG4__87ec:
        bit z:DAT_00d4
        bmi LAB_PRG4__87f5
        tya
        eor #$FF
        tay
        iny
LAB_PRG4__87f5:
        tya
        jmp FUN_PRG4__aed5


;============================================================================
; FUN_PRG4__87f9
;============================================================================
; FUN_PRG4__87f9 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__87f9:
        lda z:DAT_003d
        and #$03
        bne LAB_PRG4__880c
        ldy #$07
        inc a:DAT_0335
        cpy a:DAT_0335
        bcs LAB_PRG4__880c
        sty a:DAT_0335
LAB_PRG4__880c:
        rts


;============================================================================
; FUN_PRG4__880d
;============================================================================
; FUN_PRG4__880d (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__880d:
        lda #$00
        sta a:DAT_0339
        lda a:DAT_0329
        and #$61
        ora #$02
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__881d
;============================================================================
; FUN_PRG4__881d (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__881d:
        lda #$00
        sta a:DAT_032f
        jsr FUN_PRG4__880d
        ldy #$10
        sty a:DAT_0333
        jmp FUN_PRG4__86a7


;============================================================================
; FUN_PRG4__882d
;============================================================================
; FUN_PRG4__882d (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__882d:
        lda a:DAT_0329
        ror
        lda #$80
        bcc LAB_PRG4__883e
        lsr
        bne LAB_PRG4__883e


;============================================================================
; FUN_PRG4__8838
;============================================================================
; FUN_PRG4__8838 (size 212)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8838:
        lda #$02
        sta z:DAT_0044
        lda #$00
LAB_PRG4__883e:
        sta a:DAT_032f
        lda #$00
        sta a:DAT_0335
        lda #$1A
        sta a:DAT_0333
        jsr FUN_PRG4__880d
LAB_PRG4__884e:
        lda a:DAT_0329
        and #$EF
        sta a:DAT_0329
        lda a:DAT_0333
        cmp #$18
        bcs LAB_PRG4__886f
        lda a:DAT_0339
        bne LAB_PRG4__886c
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__886c
        jmp LAB_PRG4__886f
LAB_PRG4__886c:
        inc a:DAT_0333
LAB_PRG4__886f:
        lda a:DAT_032f
        beq LAB_PRG4__8895
        bmi LAB_PRG4__8885
        bpl LAB_PRG4__8878
LAB_PRG4__8878:
        jsr FUN_PRG4__87aa
        lda a:DAT_0333
        cmp #$2F
        bcs LAB_PRG4__8892
        jmp LAB_PRG4__8895
LAB_PRG4__8885:
        jsr FUN_PRG4__87c4
        lda a:DAT_0333
        cmp #$2F
        bcs LAB_PRG4__8892
        jmp LAB_PRG4__8895
LAB_PRG4__8892:
        jsr FUN_PRG4__8988
LAB_PRG4__8895:
        ldx a:DAT_0333
        ldy $C040,X
        bpl LAB_PRG4__88a3
        jsr FUN_PRG4__af17
        jmp LAB_PRG4__88f3
LAB_PRG4__88a3:
        jsr FUN_PRG4__af27
        lda z:DAT_0044
        bne LAB_PRG4__88f3
        lda #$00
        jsr FUN_PRG4__ae42
        beq LAB_PRG4__88c6
        cmp #$04
        beq LAB_PRG4__88c6
        cmp #$03
        beq LAB_PRG4__88c3
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__88f3
        jmp LAB_PRG4__88f3
LAB_PRG4__88c3:
        jmp FUN_PRG4__86f0
LAB_PRG4__88c6:
        lda a:DAT_0325
        and #$F8
        sta a:DAT_0325
        lda a:DAT_0329
        and #$F5
        sta a:DAT_0329
        and #$60
        bne LAB_PRG4__88dd
        jsr FUN_PRG4__86ab
LAB_PRG4__88dd:
        bit a:DAT_0329
        bvc LAB_PRG4__88f3
        lda #$20
        sta z:DAT_0045
        lda #$5D
        jsr $C290
        jmp FUN_PRG4__8949
        .byte $A9, $18, $8D, $33, $03
LAB_PRG4__88f3:
        inc a:DAT_0333
        lda #$2F
        cmp a:DAT_0333
        bcs LAB_PRG4__8900
        sta a:DAT_0333
LAB_PRG4__8900:
        ldy #$03
        lda a:DAT_0329
        and #$40
        beq LAB_PRG4__8920
        lda #$00
        sta a:DAT_0337
        ldy #$1A
        rts


;============================================================================
; FUN_PRG4__8911
;============================================================================
; FUN_PRG4__8911 (size 39)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8911:
        lda a:DAT_0337
        bne LAB_PRG4__8921
        lda a:DAT_0329
        and #$DF
        sta a:DAT_0329
        ldy #$01
LAB_PRG4__8920:
        rts
LAB_PRG4__8921:
        lda a:DAT_0337
        cmp #$08
        bcc LAB_PRG4__8936
        bit a:DAT_032f
        bmi LAB_PRG4__8933
        jsr FUN_PRG4__87aa
        jmp LAB_PRG4__8936
LAB_PRG4__8933:
        jsr FUN_PRG4__87c4
LAB_PRG4__8936:
        ldy #$01


;============================================================================
; FUN_PRG4__8938
;============================================================================
; FUN_PRG4__8938 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8938:
        lda a:DAT_0310
        beq LAB_PRG4__8948
        dec a:DAT_0310
        lda a:DAT_030a
        beq LAB_PRG4__8948
        dec a:DAT_030a
LAB_PRG4__8948:
        rts


;============================================================================
; FUN_PRG4__8949
;============================================================================
; FUN_PRG4__8949 (size 49)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8949:
        jsr FUN_PRG4__8938
        lda z:DAT_0045
        cmp #$04
        bne LAB_PRG4__895d
        lda #$1E
        sta z:DAT_0050
        lda #$00
        sta z:DAT_0051
        jsr FUN_PRG4__897a
LAB_PRG4__895d:
        ldy #$18
        lda a:DAT_0329
        and #$10
        bne LAB_PRG4__8920
        ldy #$05
        lda z:DAT_0045
        cmp #$04
        bcs LAB_PRG4__8971
        ldy #$04
        rts
LAB_PRG4__8971:
        lda z:DAT_003d
        and #$01
        bne LAB_PRG4__8979
        ldy #$00
LAB_PRG4__8979:
        rts


;============================================================================
; FUN_PRG4__897a
;============================================================================
; FUN_PRG4__897a (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__897a:
        lda a:DAT_030a
        bne LAB_PRG4__8987
        lda a:DAT_0317
        ora #$40
        sta a:DAT_0317
LAB_PRG4__8987:
        rts


;============================================================================
; FUN_PRG4__8988
;============================================================================
; FUN_PRG4__8988 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8988:
        lda z:DAT_003d
        and #$03
        bne LAB_PRG4__8996
        dec a:DAT_0335
        bpl LAB_PRG4__8996
        inc a:DAT_0335
LAB_PRG4__8996:
        rts


;============================================================================
; FUN_PRG4__8997
;============================================================================
; FUN_PRG4__8997 (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8997:
        lda a:DAT_0394
        and #$62
        bne LAB_PRG4__89a6
        lda a:DAT_0329
        and #$08
        bne LAB_PRG4__89a6
        rts
LAB_PRG4__89a6:
        lda #$00
        sta a:DAT_06d7
        sta a:DAT_06d8
        jsr FUN_PRG4__89bb
        jsr FUN_PRG4__89cf
        sty a:DAT_0354
        jsr FUN_PRG4__8fa4
        rts


;============================================================================
; FUN_PRG4__89bb
;============================================================================
; FUN_PRG4__89bb (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__89bb:
        lda a:DAT_06d6
        bne LAB_PRG4__89c3
        jsr FUN_PRG4__89c4
LAB_PRG4__89c3:
        rts


;============================================================================
; FUN_PRG4__89c4
;============================================================================
; FUN_PRG4__89c4 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__89c4:
        lda #$02
        sta a:DAT_0394
        lda #$01
        sta a:DAT_06d6
        rts


;============================================================================
; FUN_PRG4__89cf
;============================================================================
; FUN_PRG4__89cf (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__89cf:
        lda a:DAT_0394
        beq LAB_PRG4__89eb
        lsr
        bne LAB_PRG4__89da
        jmp LAB_PRG4__89eb
LAB_PRG4__89da:
        jsr $C242
        .byte $23, $8A, $23, $8A, $23, $8A, $23, $8A
        .byte $F4, $89, $F4, $89, $23, $8A
LAB_PRG4__89eb:
        ldy #$00
        sty a:DAT_0394
        sty a:DAT_06d6
        rts


;============================================================================
; FUN_PRG4__89f4
;============================================================================
; FUN_PRG4__89f4 (size 47)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__89f4:
        lda #$90
        sta a:DAT_03ac
        lda #$08
        jsr FUN_PRG4__8f56
        jsr FUN_PRG4__8a64
        lda #$F0
        cmp a:DAT_035c
        bcc LAB_PRG4__8a12
        lda #$10
        cmp a:DAT_0364
        bcs LAB_PRG4__8a12
        jmp LAB_PRG4__8a22
LAB_PRG4__8a12:
        lda #$00
        sta a:DAT_0394
        sta a:DAT_06d6
        sta a:DAT_0354
        lda #$FF
        sta a:DAT_06da
LAB_PRG4__8a22:
        rts


;============================================================================
; FUN_PRG4__8a23
;============================================================================
; FUN_PRG4__8a23 (size 103)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8a23:
        lda a:DAT_06d6
        inc a:DAT_06d6
        cmp #$01
        beq LAB_PRG4__8a42
        cmp #$18
        beq LAB_PRG4__8a77
        bcc LAB_PRG4__8a6e
        cmp #$30
        bcc LAB_PRG4__8a6e
        lda #$00
        sta a:DAT_06d6
        sta a:DAT_0394
        ldy #$00
        rts
LAB_PRG4__8a42:
        lda #$3F
        jsr $C290
        lda a:DAT_0321
        sta a:DAT_0374
        lda a:DAT_0323
        sta a:DAT_037c
        lda a:DAT_0325
        sta a:DAT_0384
        lda a:DAT_0327
        sta a:DAT_038c
        lda #$06
        sta a:DAT_036c


;============================================================================
; FUN_PRG4__8a64
;============================================================================
; FUN_PRG4__8a64 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8a64:
        ldy #$13
        lda z:FrameCounterLo
        and #$02
        bne LAB_PRG4__8a6d
        iny
LAB_PRG4__8a6d:
        rts
LAB_PRG4__8a6e:
        lda #$06
        jsr FUN_PRG4__8f56
        jsr FUN_PRG4__8a64
        rts
LAB_PRG4__8a77:
        lda a:DAT_03ac
        eor #$FF
        and #$C0
        pha
        lda a:DAT_03ac
        eor #$FF
        and #$30
        sta a:DAT_03ac
        pla
        ora a:DAT_03ac
        sta a:DAT_03ac
        jsr FUN_PRG4__8a64
        rts


;============================================================================
; FUN_PRG4__8a94
;============================================================================
; FUN_PRG4__8a94 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8a94:
        lda #$00
        sta a:DAT_06d7
        sta a:DAT_06d8
        jsr FUN_PRG4__8aa9
        jsr FUN_PRG4__8ac9
        sty a:DAT_0354
        jsr FUN_PRG4__8fa4
        rts


;============================================================================
; FUN_PRG4__8aa9
;============================================================================
; FUN_PRG4__8aa9 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8aa9:
        lda a:DAT_06d6
        bne LAB_PRG4__8ab1
        jsr FUN_PRG4__8ab2
LAB_PRG4__8ab1:
        rts


;============================================================================
; FUN_PRG4__8ab2
;============================================================================
; FUN_PRG4__8ab2 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8ab2:
        lda a:DAT_0329
        and #$08
        beq LAB_PRG4__8ab1
        lda #$02
        sta a:DAT_0394
        lda #$01
        sta a:DAT_06d6
        lda #$62
        jsr $C290
        rts


;============================================================================
; FUN_PRG4__8ac9
;============================================================================
; FUN_PRG4__8ac9 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8ac9:
        lda a:DAT_0394
        beq LAB_PRG4__8ae5
        lsr
        bne LAB_PRG4__8ad4
        jmp LAB_PRG4__8ae5
LAB_PRG4__8ad4:
        jsr $C242
        .word FUN_PRG4__8aeb
        .word FUN_PRG4__8aeb
        .word FUN_PRG4__8aeb
        .word FUN_PRG4__8aeb
        .word FUN_PRG4__8ae8
        .word FUN_PRG4__8ae8
        .word FUN_PRG4__8aeb
LAB_PRG4__8ae5:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__8ae8
;============================================================================
; FUN_PRG4__8ae8 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8ae8:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__8aeb
;============================================================================
; FUN_PRG4__8aeb (size 91)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8aeb:
        lda a:DAT_06d6
        inc a:DAT_06d6
        cmp #$01
        beq LAB_PRG4__8b09
        cmp #$40
        bcc LAB_PRG4__8b51
        lda #$00
        sta a:DAT_06d6
        lda a:DAT_0394
        and #$FD
        sta a:DAT_0394
        ldy #$00
        rts
LAB_PRG4__8b09:
        lda a:DAT_0321
        sta a:DAT_0374
        lda a:DAT_0323
        sta a:DAT_037c
        lda a:DAT_0325
        sta a:DAT_0384
        lda a:DAT_0327
        sta a:DAT_038c
        lda #$06
        sta a:DAT_036c
        lda a:DAT_0329
        and #$01
        sta z:GameStateTablePtr
        lda a:DAT_0394
        and #$FE
        ora z:GameStateTablePtr
        sta a:DAT_0394
        lda a:DAT_032f
        sta a:DAT_03ac


;============================================================================
; FUN_PRG4__8b3d
;============================================================================
; FUN_PRG4__8b3d (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8b3d:
        lda a:DAT_03ac
        asl
        asl
        asl
        bcs LAB_PRG4__8b4b
        asl
        bcs LAB_PRG4__8b4e
        ldy #$06
        rts
LAB_PRG4__8b4b:
        ldy #$08
        rts
LAB_PRG4__8b4e:
        ldy #$07
        rts
LAB_PRG4__8b51:
        lda #$08
        jsr FUN_PRG4__8f56
        jsr FUN_PRG4__8b3d
        rts


;============================================================================
; FUN_PRG4__8b5a
;============================================================================
; FUN_PRG4__8b5a (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8b5a:
        lda #$00
        sta a:DAT_06d7
        sta a:DAT_06d8
        jsr FUN_PRG4__8b6f
        jsr FUN_PRG4__8ba9
        sty a:DAT_0354
        jsr FUN_PRG4__8fa4
        rts


;============================================================================
; FUN_PRG4__8b6f
;============================================================================
; FUN_PRG4__8b6f (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8b6f:
        lda a:DAT_06d6
        bne LAB_PRG4__8b77
        jsr FUN_PRG4__8b78
LAB_PRG4__8b77:
        rts


;============================================================================
; FUN_PRG4__8b78
;============================================================================
; FUN_PRG4__8b78 (size 49)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8b78:
        lda a:DAT_032b
        and #$88
        cmp #$88
        beq LAB_PRG4__8b98
        lda a:DAT_032b
        and #$90
        cmp #$90
        beq LAB_PRG4__8ba3
        lda a:DAT_0394
        and #$F9
        sta a:DAT_0394
        ldy #$00
        sty a:DAT_0354
        rts
LAB_PRG4__8b98:
        lda #$02
        sta a:DAT_0394
        lda #$01
        sta a:DAT_06d6
        rts
LAB_PRG4__8ba3:
        lda #$04
        sta a:DAT_0394
        rts


;============================================================================
; FUN_PRG4__8ba9
;============================================================================
; FUN_PRG4__8ba9 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8ba9:
        lda a:DAT_0394
        lsr
        bne LAB_PRG4__8bb2
        jmp LAB_PRG4__8bc3
LAB_PRG4__8bb2:
        jsr $C242
        .word FUN_PRG4__8be0
        .word FUN_PRG4__8cc0
        .word FUN_PRG4__8be0
        .word FUN_PRG4__8be0
        .word FUN_PRG4__8bc9
        .word FUN_PRG4__8bc9
        .word FUN_PRG4__8be0
LAB_PRG4__8bc3:
        ldy #$00
        sty a:DAT_032b
        rts


;============================================================================
; FUN_PRG4__8bc9
;============================================================================
; FUN_PRG4__8bc9 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8bc9:
        lda #$00
        sta a:DAT_0394
        sta a:DAT_06d6
        sta a:DAT_032b
        tay
        lda a:DAT_06dc
        beq LAB_PRG4__8bdf
        dec a:DAT_06dc
        ldy #$00
LAB_PRG4__8bdf:
        rts


;============================================================================
; FUN_PRG4__8be0
;============================================================================
; FUN_PRG4__8be0 (size 113)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8be0:
        lda a:DAT_06d6
        inc a:DAT_06d6
        cmp #$01
        beq LAB_PRG4__8c01
        cmp #$40
        bcc LAB_PRG4__8c50
        lda #$00
        sta a:DAT_06d6
        lda a:DAT_0394
        and #$FD
        sta a:DAT_0394
        ldy #$00
        sty a:DAT_032b
        rts
LAB_PRG4__8c01:
        lda a:DAT_0321
        sta a:DAT_0374
        lda a:DAT_0323
        sta a:DAT_037c
        lda a:DAT_0325
        sta a:DAT_0384
        lda a:DAT_0327
        sta a:DAT_038c
        lda a:DAT_0329
        and #$01
        sta z:GameStateTablePtr
        lda a:DAT_0394
        ora z:GameStateTablePtr
        sta a:DAT_0394
        jsr FUN_PRG4__ad4d
        lda #$00
        bcs LAB_PRG4__8c31
        lda #$C0
LAB_PRG4__8c31:
        sta a:DAT_06da
        lda a:DAT_030a
        cmp #$80
        bcs FUN_PRG4__8c45
        lda z:RngState
        and #$03
        ora a:DAT_06da
        sta a:DAT_06da


;============================================================================
; FUN_PRG4__8c45
;============================================================================
; FUN_PRG4__8c45 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8c45:
        lda z:FrameCounterLo
        lsr
        lsr
        and #$03
        clc
        adc #$09
        tay
        rts
LAB_PRG4__8c50:
        jsr FUN_PRG4__8c5c
        lda #$06
        jsr FUN_PRG4__8f56
        jsr FUN_PRG4__8c45
        rts


;============================================================================
; FUN_PRG4__8c5c
;============================================================================
; FUN_PRG4__8c5c (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8c5c:
        lda a:DAT_06da
        and #$03
        asl
        asl
        asl
        asl
        sta z:GameStateTablePtr
        lda a:DAT_06d6
        lsr
        lsr
        clc
        adc z:GameStateTablePtr
        tay
        lda a:DAT_06da
        and #$F0
        sta z:GameStateTablePtr
        lda $8C80,Y
        eor z:GameStateTablePtr
        sta a:DAT_03ac
        rts
DAT_PRG4__8c80:
        .byte $90, $80, $80, $80, $80, $80, $80, $A0
        .byte $60, $40, $40, $40, $40, $40, $40, $50
        .byte $90, $90, $A0, $A0, $A0, $A0, $90, $90
        .byte $50, $50, $60, $60, $60, $60, $50, $50
        .byte $90, $90, $80, $80, $80, $80, $A0, $A0
        .byte $60, $60, $50, $50, $50, $50, $60, $60
        .byte $90, $A0, $A0, $90, $90, $A0, $A0, $90
        .byte $50, $60, $60, $50, $50, $60, $60, $50


;============================================================================
; FUN_PRG4__8cc0
;============================================================================
; FUN_PRG4__8cc0 (size 45)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8cc0:
        jsr FUN_PRG4__8cf5
        lda a:DAT_0325
        clc
        adc #$03
        sta a:DAT_0384
        lda a:DAT_0327
        adc #$00
        sta a:DAT_038c
        lda a:DAT_0329
        and #$01
        sta z:GameStateTablePtr
        lda a:DAT_0394
        ora z:GameStateTablePtr
        sta a:DAT_0394
        lda z:FrameCounterLo
        and #$07
        tay
        lda $8CED,Y
        tay
        rts
DAT_PRG4__8ced:
        .byte $22, $0E, $23, $0F, $24, $10, $21, $0D


;============================================================================
; FUN_PRG4__8cf5
;============================================================================
; FUN_PRG4__8cf5 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8cf5:
        lda a:DAT_0329
        and #$01
        beq FUN_PRG4__8d0e
        lda a:DAT_0321
        sec
        sbc #$20
        sta a:DAT_0374
        lda a:DAT_0323
        sbc #$00
        sta a:DAT_037c
        rts


;============================================================================
; FUN_PRG4__8d0e
;============================================================================
; FUN_PRG4__8d0e (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8d0e:
        lda a:DAT_0321
        clc
        adc #$20
        sta a:DAT_0374
        lda a:DAT_0323
        adc #$00
        sta a:DAT_037c
        rts


;============================================================================
; FUN_PRG4__8d20
;============================================================================
; FUN_PRG4__8d20 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8d20:
        lda #$00
        sta a:DAT_06d7
        sta a:DAT_06d8
        jsr FUN_PRG4__8d65
        jsr FUN_PRG4__8d8f
        sty a:DAT_0354
        jsr FUN_PRG4__8fa4
        jsr FUN_PRG4__8d38
        rts


;============================================================================
; FUN_PRG4__8d38
;============================================================================
; FUN_PRG4__8d38 (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8d38:
        ldy #$00
        lda a:DAT_06d6
        beq LAB_PRG4__8d45
        lda a:DAT_06d6
        and #$03
        tay
LAB_PRG4__8d45:
        lda $8D61,Y
        sta a:PaletteBuffer
        sta a:DAT_0504
        sta a:DAT_0508
        sta a:DAT_050c
        sta a:DAT_0510
        sta a:DAT_0514
        sta a:DAT_0518
        sta a:DAT_051c
        rts
DAT_PRG4__8d61:
        .byte $0F, $10, $20, $10


;============================================================================
; FUN_PRG4__8d65
;============================================================================
; FUN_PRG4__8d65 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8d65:
        lda a:DAT_06d6
        bne LAB_PRG4__8d6d
        jsr FUN_PRG4__8d6e
LAB_PRG4__8d6d:
        rts


;============================================================================
; FUN_PRG4__8d6e
;============================================================================
; FUN_PRG4__8d6e (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8d6e:
        lda z:FrameCounterHi
        and #$01
        beq LAB_PRG4__8d88
        lda z:FrameCounterLo
        cmp #$02
        bcc LAB_PRG4__8d89
        cmp #$80
        bcs LAB_PRG4__8d88
        lda #$03
        sta a:DAT_0394
        lda #$01
        sta a:DAT_06d6
LAB_PRG4__8d88:
        rts
LAB_PRG4__8d89:
        lda #$41
        jsr $C290
        rts


;============================================================================
; FUN_PRG4__8d8f
;============================================================================
; FUN_PRG4__8d8f (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8d8f:
        lda a:DAT_0394
        beq LAB_PRG4__8dab
        lsr
        bne LAB_PRG4__8d9a
        jmp LAB_PRG4__8dab
LAB_PRG4__8d9a:
        jsr $C242
        .word FUN_PRG4__8db1
        .word FUN_PRG4__8db1
        .word FUN_PRG4__8db1
        .word FUN_PRG4__8db1
        .word FUN_PRG4__8dae
        .word FUN_PRG4__8dae
        .word FUN_PRG4__8db1
LAB_PRG4__8dab:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__8dae
;============================================================================
; FUN_PRG4__8dae (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8dae:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__8db1
;============================================================================
; FUN_PRG4__8db1 (size 73)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8db1:
        lda a:DAT_06d6
        inc a:DAT_06d6
        cmp #$01
        beq LAB_PRG4__8dd7
        cmp #$06
        bcc LAB_PRG4__8df4
        cmp #$0C
        bcc LAB_PRG4__8df7
        cmp #$12
        bcc LAB_PRG4__8df4
        lda #$00
        sta a:DAT_06d6
        lda a:DAT_0394
        and #$FD
        sta a:DAT_0394
        ldy #$00
        rts
LAB_PRG4__8dd7:
        jsr FUN_PRG4__8dfa
        jsr FUN_PRG4__8e27
        lda #$00
        sta a:DAT_036c
        lda a:DAT_0329
        and #$01
        sta z:GameStateTablePtr
        lda a:DAT_0394
        ora z:GameStateTablePtr
        sta a:DAT_0394
        ldy #$11
        rts
LAB_PRG4__8df4:
        ldy #$11
        rts
LAB_PRG4__8df7:
        ldy #$12
        rts


;============================================================================
; FUN_PRG4__8dfa
;============================================================================
; FUN_PRG4__8dfa (size 45)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8dfa:
        lda z:RngState
        rol
        and #$7F
        sta z:GameStateTablePtr
        bcs LAB_PRG4__8e15
        lda a:DAT_0321
        sec
        sbc z:GameStateTablePtr
        sta a:DAT_0374
        lda a:DAT_0323
        sbc #$00
        sta a:DAT_037c
        rts
LAB_PRG4__8e15:
        lda a:DAT_0321
        clc
        adc z:GameStateTablePtr
        sta a:DAT_0374
        lda a:DAT_0323
        adc #$00
        sta a:DAT_037c
        rts


;============================================================================
; FUN_PRG4__8e27
;============================================================================
; FUN_PRG4__8e27 (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8e27:
        lda z:RngState
        rol
        and #$3F
        sta z:GameStateTablePtr
        bcs LAB_PRG4__8e40
        clc
        adc a:DAT_0325
        sta a:DAT_0384
        lda a:DAT_0327
        adc #$00
        sta a:DAT_038c
        rts
LAB_PRG4__8e40:
        lda a:DAT_0325
        sec
        sbc z:GameStateTablePtr
        sta a:DAT_0384
        lda a:DAT_0327
        sbc #$00
        sta a:DAT_038c
        rts


;============================================================================
; FUN_PRG4__8e52
;============================================================================
; FUN_PRG4__8e52 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8e52:
        lda #$00
        sta a:DAT_06d7
        sta a:DAT_06d8
        jsr FUN_PRG4__8e67
        jsr FUN_PRG4__8e7b
        sty a:DAT_0354
        jsr FUN_PRG4__8fa4
        rts


;============================================================================
; FUN_PRG4__8e67
;============================================================================
; FUN_PRG4__8e67 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8e67:
        lda a:DAT_06d6
        bne LAB_PRG4__8e6f
        jsr FUN_PRG4__8e70
LAB_PRG4__8e6f:
        rts


;============================================================================
; FUN_PRG4__8e70
;============================================================================
; FUN_PRG4__8e70 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8e70:
        lda #$03
        sta a:DAT_0394
        lda #$01
        sta a:DAT_06d6
        rts


;============================================================================
; FUN_PRG4__8e7b
;============================================================================
; FUN_PRG4__8e7b (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8e7b:
        lda a:DAT_0394
        beq LAB_PRG4__8e97
        lsr
        bne LAB_PRG4__8e86
        jmp LAB_PRG4__8e97
LAB_PRG4__8e86:
        jsr $C242
        .byte $AA, $8E, $AA, $8E, $AA, $8E, $AA, $8E
        .byte $9A, $8E, $9A, $8E, $AA, $8E
LAB_PRG4__8e97:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__8e9a
;============================================================================
; FUN_PRG4__8e9a (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8e9a:
        lda #$08
        sta a:DAT_06da
        lda #$00
        sta a:DAT_0394
        sta a:DAT_06d6
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__8eaa
;============================================================================
; FUN_PRG4__8eaa (size 167)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8eaa:
        lda a:DAT_06d6
        inc a:DAT_06d6
        cmp #$01
        beq LAB_PRG4__8ec8
        cmp #$40
        bcs LAB_PRG4__8ebb
        jmp LAB_PRG4__8f4b
LAB_PRG4__8ebb:
        inc a:DAT_06da
        lda #$00
        sta a:DAT_06d6
        sta a:DAT_0394
        tay
        rts
LAB_PRG4__8ec8:
        lda #$06
        sta a:DAT_036c
        lda #$3E
        jsr $C290
        lda z:RngState
        and #$03
        tax
        lda $8EE7,X
        sta a:DAT_03ac
        cmp #$40
        beq LAB_PRG4__8f0a
        cmp #$80
        beq LAB_PRG4__8eeb
        bne LAB_PRG4__8f2c
LAB_PRG4__8ee7:
        rti
        .byte $80, $20, $20
LAB_PRG4__8eeb:
        lda z:DAT_00b2
        sta a:DAT_0384
        lda z:DAT_00b4
        sta a:DAT_038c
        lda z:DAT_002f
        sta a:DAT_0374
        lda z:DAT_0031
        sta a:DAT_037c
        lda a:DAT_0394
        ora #$01
        sta a:DAT_0394
        ldy #$19
        rts
LAB_PRG4__8f0a:
        lda z:DAT_00b2
        sta a:DAT_0384
        lda z:DAT_00b4
        sta a:DAT_038c
        lda z:DAT_002f
        sta a:DAT_0374
        lda z:DAT_0031
        clc
        adc #$01
        sta a:DAT_037c
        lda a:DAT_0394
        and #$FE
        sta a:DAT_0394
        ldy #$19
        rts
LAB_PRG4__8f2c:
        lda z:DAT_00ae
        sta a:DAT_0374
        lda z:DAT_00b0
        sta a:DAT_037c
        lda z:DAT_0033
        sta a:DAT_0384
        lda z:DAT_0035
        sta a:DAT_038c
        lda a:DAT_0394
        and #$FE
        sta a:DAT_0394
        ldy #$1A
        rts
LAB_PRG4__8f4b:
        lda #$06
        jsr FUN_PRG4__8f56
        ldy a:DAT_0354
        rts


;============================================================================
; FUN_PRG4__8f54
;============================================================================
; FUN_PRG4__8f54 (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8f54:
        lda #$06


;============================================================================
; FUN_PRG4__8f56
;============================================================================
; FUN_PRG4__8f56 (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8f56:
        sta z:GameStateTablePtr
        lda a:DAT_03ac
        asl
        bcc LAB_PRG4__8f63
        pha
        jsr FUN_PRG4__8f7a
        pla
LAB_PRG4__8f63:
        asl
        bcc LAB_PRG4__8f6b
        pha
        jsr FUN_PRG4__8f82
        pla
LAB_PRG4__8f6b:
        asl
        bcc LAB_PRG4__8f73
        pha
        jsr FUN_PRG4__8f9c
        pla
LAB_PRG4__8f73:
        asl
        bcc LAB_PRG4__8f79
        jsr FUN_PRG4__8f8f
LAB_PRG4__8f79:
        rts


;============================================================================
; FUN_PRG4__8f7a
;============================================================================
; FUN_PRG4__8f7a (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8f7a:
        ldx #$00
        lda z:GameStateTablePtr
        jsr FUN_PRG4__afc4
        rts


;============================================================================
; FUN_PRG4__8f82
;============================================================================
; FUN_PRG4__8f82 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8f82:
        ldx #$00
        lda z:GameStateTablePtr
        eor #$FF
        clc
        adc #$01
        jsr FUN_PRG4__afb4
        rts


;============================================================================
; FUN_PRG4__8f8f
;============================================================================
; FUN_PRG4__8f8f (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8f8f:
        ldx #$00
        lda z:GameStateTablePtr
        eor #$FF
        clc
        adc #$01
        jsr FUN_PRG4__afd8
        rts


;============================================================================
; FUN_PRG4__8f9c
;============================================================================
; FUN_PRG4__8f9c (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8f9c:
        ldx #$00
        lda z:GameStateTablePtr
        jsr FUN_PRG4__afe7
        rts


;============================================================================
; FUN_PRG4__8fa4
;============================================================================
; FUN_PRG4__8fa4 (size 101)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__8fa4:
        lda a:DAT_0354
        bne LAB_PRG4__8faa
LAB_PRG4__8fa9:
        rts
LAB_PRG4__8faa:
        lda z:DAT_00b2
        sec
        sbc a:DAT_0384
        lda z:DAT_00b4
        sbc a:DAT_038c
        bcs LAB_PRG4__8fba
        inc a:DAT_0307
LAB_PRG4__8fba:
        lda a:DAT_0325
        sec
        sbc a:DAT_0384
        lda a:DAT_0327
        sbc a:DAT_038c
        bcs LAB_PRG4__8fcc
        inc a:DAT_0308
LAB_PRG4__8fcc:
        lda a:DAT_0394
        and #$60
        bne LAB_PRG4__8fa9
        jsr FUN_PRG4__b190
        bcc LAB_PRG4__8fe2
        jsr FUN_PRG4__9009
        bcc LAB_PRG4__8fe2
        jsr FUN_PRG4__b278
        bcs LAB_PRG4__8ff6
LAB_PRG4__8fe2:
        jsr FUN_PRG4__b173
        bcc LAB_PRG4__8fa9
        lda a:DAT_0340
        asl
        asl
        asl
        asl
        jsr FUN_PRG4__b1e3
        bcc LAB_PRG4__8fa9
        jmp FUN_PRG4__b09f
LAB_PRG4__8ff6:
        lda z:DAT_00b6
        ror
        lda #$80
        bcc LAB_PRG4__8ffe
        lsr
LAB_PRG4__8ffe:
        sta a:DAT_03ac
        lda #$20
        jsr FUN_PRG4__af5d
        jmp FUN_PRG4__b067


;============================================================================
; FUN_PRG4__9009
;============================================================================
; FUN_PRG4__9009 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9009:
        lda z:ActiveCharIdx
        beq LAB_PRG4__9013
        cmp #$02
        beq LAB_PRG4__901a
LAB_PRG4__9011:
        clc
        rts
LAB_PRG4__9013:
        lda a:DAT_02b0
        bne LAB_PRG4__9011
        sec
        rts
LAB_PRG4__901a:
        bit z:DAT_00b7
        bvc LAB_PRG4__9011
        sec
        rts


;============================================================================
; FUN_PRG4__9020
;============================================================================
; FUN_PRG4__9020 (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9020:
        ldx z:DAT_0010
        stx a:DAT_030f
        lda #$03
        sta a:DAT_0340
        lda a:DAT_02af
        sta a:PaletteMailbox0
        jsr FUN_PRG4__9d61
        jsr $C287
        ldx #$DA
        jsr $C22A
        lda #$10
        sta a:DAT_06df
        sta a:DAT_06de
        lda #$00
        sta a:DAT_06da
        rts


;============================================================================
; FUN_PRG4__9049
;============================================================================
; FUN_PRG4__9049 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9049:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__9066
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__9066
;============================================================================
; FUN_PRG4__9066 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9066:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__9088
        lda a:DAT_06d5
        bne LAB_PRG4__9085
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__9089
        tya
        jsr $C209
        .word FUN_PRG4__9148
        .word FUN_PRG4__9851
        .word FUN_PRG4__97fd
LAB_PRG4__9085:
        dec a:DAT_06d5
LAB_PRG4__9088:
        rts


;============================================================================
; FUN_PRG4__9089
;============================================================================
; FUN_PRG4__9089 (size 70)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9089:
        lda a:DAT_0207
        bne LAB_PRG4__90c9
        lda a:DAT_0205
        bne LAB_PRG4__90c9
        lda a:DAT_0206
        cmp a:DAT_06d2
        bcs LAB_PRG4__90c9
        lda a:DAT_06d3
        sec
        sbc a:DAT_06d4
        sta z:GameStateTablePtr
        lda a:DAT_0204
        cmp a:DAT_06d3
        bcs LAB_PRG4__90c9
        cmp z:GameStateTablePtr
        bcc LAB_PRG4__90cc
        lda z:DAT_00b6
        and #$08
        bne LAB_PRG4__90c3
        lda z:RngState
        and #$01
        bne LAB_PRG4__90c9
LAB_PRG4__90bc:
        lda z:DAT_0047
        bne LAB_PRG4__90c9
        ldy #$01
        rts
LAB_PRG4__90c3:
        lda z:FrameCounterLo
        and #$C0
        bne LAB_PRG4__90bc
LAB_PRG4__90c9:
        ldy #$00
        rts
LAB_PRG4__90cc:
        ldy #$02
        rts


;============================================================================
; FUN_PRG4__90cf
;============================================================================
; FUN_PRG4__90cf (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__90cf:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__90ec
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__90ec
;============================================================================
; FUN_PRG4__90ec (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__90ec:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__910e
        lda a:DAT_06d5
        bne LAB_PRG4__910b
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__910f
        tya
        jsr $C209
        .word FUN_PRG4__9148
        .word FUN_PRG4__9851
        .word FUN_PRG4__9836
LAB_PRG4__910b:
        dec a:DAT_06d5
LAB_PRG4__910e:
        rts


;============================================================================
; FUN_PRG4__910f
;============================================================================
; FUN_PRG4__910f (size 63)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__910f:
        lda a:DAT_0207
        bne LAB_PRG4__914c
        lda a:DAT_0205
        bne LAB_PRG4__914c
        lda a:DAT_0206
        cmp a:DAT_06d2
        bcs LAB_PRG4__914c
        lda a:DAT_06d3
        sec
        sbc a:DAT_06d4
        sta z:GameStateTablePtr
        lda a:DAT_0204
        cmp a:DAT_06d3
        bcs LAB_PRG4__914c
        cmp z:GameStateTablePtr
        bcc LAB_PRG4__9149
        lda z:DAT_00b6
        and #$08
        bne LAB_PRG4__9142
        lda z:RngState
        and #$20
        bne LAB_PRG4__914c
LAB_PRG4__9142:
        lda z:DAT_0047
        bne LAB_PRG4__914c
        ldy #$01


;============================================================================
; FUN_PRG4__9148
;============================================================================
; FUN_PRG4__9148 (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9148:
        rts
LAB_PRG4__9149:
        ldy #$02
        rts
LAB_PRG4__914c:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__914f
;============================================================================
; FUN_PRG4__914f (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__914f:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__91ea
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__916f
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__916f
;============================================================================
; FUN_PRG4__916f (size 112)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__916f:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__91b4
        lda a:DAT_030a
        cmp #$40
        bcs LAB_PRG4__91b4
        lda #$04
        sta a:DAT_030c
        inc a:DAT_06e0
        jsr FUN_PRG4__91df
        lda a:DAT_06e0
        and #$01
        beq LAB_PRG4__91ba
        lda a:DAT_0325
        sec
        sbc a:DAT_06de
        sta a:DAT_0325
        lda a:DAT_0327
        sbc #$00
        sta a:DAT_0327
        lda a:DAT_0321
        clc
        adc a:DAT_06df
        sta a:DAT_0321
        lda a:DAT_0323
        adc #$00
        sta a:DAT_0323
        rts
LAB_PRG4__91b4:
        lda #$00
        sta a:DAT_06e0
        rts
LAB_PRG4__91ba:
        lda a:DAT_0325
        clc
        adc a:DAT_06de
        sta a:DAT_0325
        lda a:DAT_0327
        adc #$00
        sta a:DAT_0327
        lda a:DAT_0321
        sec
        sbc a:DAT_06df
        sta a:DAT_0321
        lda a:DAT_0323
        sbc #$00
        sta a:DAT_0323
        rts


;============================================================================
; FUN_PRG4__91df
;============================================================================
; FUN_PRG4__91df (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__91df:
        lda #$10
        sta a:DAT_06df
        lda #$10
        sta a:DAT_06de
        rts


;============================================================================
; FUN_PRG4__91ea
;============================================================================
; FUN_PRG4__91ea (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__91ea:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__920e
        lda a:DAT_06d5
        bne LAB_PRG4__920b
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__920f
        tya
        jsr $C209
        .word FUN_PRG4__9148
        .word FUN_PRG4__987f
        .word FUN_PRG4__983e
        .word FUN_PRG4__98bf
LAB_PRG4__920b:
        dec a:DAT_06d5
LAB_PRG4__920e:
        rts


;============================================================================
; FUN_PRG4__920f
;============================================================================
; FUN_PRG4__920f (size 122)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__920f:
        lda a:DAT_0329
        and #$02
        bne LAB_PRG4__927a
        lda a:DAT_0321
        sec
        sbc #$80
        lda a:DAT_0323
        sbc #$00
        bcc LAB_PRG4__925d
        lda a:DAT_0321
        sec
        sbc #$70
        lda a:DAT_0323
        sbc #$01
        bcs LAB_PRG4__925d
        lda a:DAT_0207
        bne LAB_PRG4__927a
        lda a:DAT_0205
        bne LAB_PRG4__927a
        lda a:DAT_0206
        cmp a:DAT_06d2
        bcs LAB_PRG4__927a
        lda a:DAT_06d3
        sec
        sbc a:DAT_06d4
        sta z:GameStateTablePtr
        lda a:DAT_0204
        cmp a:DAT_06d3
        bcs LAB_PRG4__927a
        cmp z:GameStateTablePtr
        bcc LAB_PRG4__927d
        lda z:RngState
        and #$10
        beq LAB_PRG4__9286
LAB_PRG4__925d:
        lda z:DAT_00ae
        sec
        sbc a:DAT_0321
        lda z:DAT_00b0
        sbc a:DAT_0323
        bcs LAB_PRG4__9272
        lda a:DAT_0323
        beq LAB_PRG4__927a
        ldy #$03
        rts
LAB_PRG4__9272:
        lda a:DAT_0323
        bne LAB_PRG4__927a
        ldy #$03
        rts
LAB_PRG4__927a:
        ldy #$00
        rts
LAB_PRG4__927d:
        lda z:RngState
        and #$08
        bne LAB_PRG4__9286
        ldy #$01
        rts
LAB_PRG4__9286:
        ldy #$02
        rts


;============================================================================
; FUN_PRG4__9289
;============================================================================
; FUN_PRG4__9289 (size 42)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9289:
        lda #$04
        sta a:DAT_0335
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__92b3
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        lda a:DAT_06da
        bne LAB_PRG4__92b2
        jsr FUN_PRG4__8997
LAB_PRG4__92b2:
        rts


;============================================================================
; FUN_PRG4__92b3
;============================================================================
; FUN_PRG4__92b3 (size 40)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__92b3:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__92e8
        lda a:DAT_06d5
        bne LAB_PRG4__92e5
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        lda a:DAT_06da
        beq LAB_PRG4__92d0
        jsr FUN_PRG4__9374
        jmp LAB_PRG4__92d3
LAB_PRG4__92d0:
        jsr FUN_PRG4__92e9
LAB_PRG4__92d3:
        tya
        jsr $C209
        .word FUN_PRG4__941a
        .word FUN_PRG4__9425
        .word FUN_PRG4__942e
        .word FUN_PRG4__9442
        .word LAB_PRG4__946a
        .word FUN_PRG4__9476
        .word FUN_PRG4__945b
LAB_PRG4__92e5:
        dec a:DAT_06d5
LAB_PRG4__92e8:
        rts


;============================================================================
; FUN_PRG4__92e9
;============================================================================
; FUN_PRG4__92e9 (size 139)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__92e9:
        lda a:DAT_0394
        and #$02
        beq LAB_PRG4__92f3
        jmp FUN_PRG4__93bc
LAB_PRG4__92f3:
        lda #$04
        sta a:DAT_06d3
        lda #$54
        sta a:DAT_06d2
        lda a:DAT_0207
        beq LAB_PRG4__9305
        jmp FUN_PRG4__93b9
LAB_PRG4__9305:
        lda a:DAT_0205
        beq LAB_PRG4__930d
        jmp FUN_PRG4__93b9
LAB_PRG4__930d:
        lda a:DAT_0206
        cmp #$10
        bcs LAB_PRG4__9359
        lda a:DAT_0204
        cmp #$20
        bcs LAB_PRG4__9359
LAB_PRG4__931b:
        lda z:RngState
        and #$10
        beq LAB_PRG4__933d
        lda a:DAT_0325
        cmp #$90
        lda a:DAT_0327
        sbc #$01
        bcc LAB_PRG4__9335
        lda #$10
        sta a:DAT_032f
        jmp FUN_PRG4__9417
LAB_PRG4__9335:
        lda #$20
        sta a:DAT_032f
        jmp FUN_PRG4__9417
LAB_PRG4__933d:
        lda a:DAT_0321
        cmp z:DAT_00ae
        lda a:DAT_0323
        sbc z:DAT_00b0
        bcc LAB_PRG4__9351
        lda #$40
        sta a:DAT_032f
        jmp FUN_PRG4__9417
LAB_PRG4__9351:
        lda #$80
        sta a:DAT_032f
        jmp FUN_PRG4__9417
LAB_PRG4__9359:
        lda a:DAT_0206
        cmp #$30
        bcc LAB_PRG4__931b
        cmp #$60
        bcs FUN_PRG4__93b9
        lda a:DAT_0204
        cmp #$20
        bcs FUN_PRG4__93b9
        lda z:FrameCounterLo
        and #$2E
        bne FUN_PRG4__93bc
        jmp FUN_PRG4__93bf


;============================================================================
; FUN_PRG4__9374
;============================================================================
; FUN_PRG4__9374 (size 72)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9374:
        lda #$00
        sta a:DAT_0394
        sta a:DAT_06d6
        sta a:DAT_0354
        lda #$0C
        sta a:DAT_06d3
        sta a:DAT_06d2
        lda a:DAT_0207
        bne FUN_PRG4__93b9
        lda a:DAT_0205
        bne FUN_PRG4__93b9
        lda a:DAT_0206
        cmp #$10
        bcs FUN_PRG4__93b9
        lda a:DAT_0204
        cmp #$22
        bcs FUN_PRG4__93b9
        cmp #$10
        bcc LAB_PRG4__9411
        lda z:RngState
        and #$04
        beq LAB_PRG4__93b6
        lda a:DAT_030a
        cmp #$40
        bcc LAB_PRG4__93b6
        lda z:DAT_00b6
        and #$08
        bne LAB_PRG4__9411
LAB_PRG4__93b6:
        jmp FUN_PRG4__93bf


;============================================================================
; FUN_PRG4__93b9
;============================================================================
; FUN_PRG4__93b9 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__93b9:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__93bc
;============================================================================
; FUN_PRG4__93bc (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__93bc:
        ldy #$01
        rts


;============================================================================
; FUN_PRG4__93bf
;============================================================================
; FUN_PRG4__93bf (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__93bf:
        jsr FUN_PRG4__ad73
        stx a:DAT_03ac
        ldy #$02
        rts


;============================================================================
; FUN_PRG4__93c8
;============================================================================
; FUN_PRG4__93c8 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__93c8:
        jsr FUN_PRG4__ad4d
        stx a:DAT_03ac
        ldy #$02
        rts


;============================================================================
; FUN_PRG4__93d1
;============================================================================
; FUN_PRG4__93d1 (size 64)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__93d1:
        lda a:DAT_0204
        cmp #$14
        bcc FUN_PRG4__93bf
        sec
        lda a:DAT_0325
        sbc #$30
        lda a:DAT_0327
        sbc #$01
        bcc LAB_PRG4__93f5
        sec
        lda a:DAT_0325
        sbc #$C8
        lda a:DAT_0327
        sbc #$01
        bcs LAB_PRG4__93f5
        ldy #$03
        rts
LAB_PRG4__93f5:
        lda a:DAT_0325
        cmp #$90
        lda a:DAT_0327
        sbc #$01
        bcc LAB_PRG4__9409
        lda #$10
        sta a:DAT_032f
        jmp FUN_PRG4__9417
LAB_PRG4__9409:
        lda #$20
        sta a:DAT_032f
        jmp FUN_PRG4__9417
LAB_PRG4__9411:
        ldy #$04
        rts


;============================================================================
; FUN_PRG4__9414
;============================================================================
; FUN_PRG4__9414 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9414:
        ldy #$05
        rts


;============================================================================
; FUN_PRG4__9417
;============================================================================
; FUN_PRG4__9417 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9417:
        ldy #$06
        rts


;============================================================================
; FUN_PRG4__941a
;============================================================================
; FUN_PRG4__941a (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__941a:
        ldy #$00
        lda a:DAT_0329
        and #$FB
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__9425
;============================================================================
; FUN_PRG4__9425 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9425:
        lda a:DAT_0329
        ora #$04
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__942e
;============================================================================
; FUN_PRG4__942e (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__942e:
        lda z:DAT_0047
        bne LAB_PRG4__9441
        jmp FUN_PRG4__9644


;============================================================================
; FUN_PRG4__9435
;============================================================================
; FUN_PRG4__9435 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9435:
        lda #$0C
        sta z:DAT_0047
        lda a:DAT_0329
        ora #$08
        sta a:DAT_0329
LAB_PRG4__9441:
        rts


;============================================================================
; FUN_PRG4__9442
;============================================================================
; FUN_PRG4__9442 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9442:
        jsr FUN_PRG4__ad73
        txa
        eor #$30
        sta a:DAT_032f


;============================================================================
; FUN_PRG4__944b
;============================================================================
; FUN_PRG4__944b (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__944b:
        lda #$20
LAB_PRG4__944d:
        sta a:DAT_06d5
        lda a:DAT_0329
        ora #$80
        and #$FB
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__945b
;============================================================================
; FUN_PRG4__945b (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__945b:
        lda a:DAT_032f
        and #$30
        bne LAB_PRG4__9466
        lda #$10
        bne LAB_PRG4__944d
LAB_PRG4__9466:
        lda #$30
        bne LAB_PRG4__944d
LAB_PRG4__946a:
        jsr FUN_PRG4__ad4d
        txa
        eor #$C0
        sta a:DAT_032f
        jmp FUN_PRG4__944b


;============================================================================
; FUN_PRG4__9476
;============================================================================
; FUN_PRG4__9476 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9476:
        jsr FUN_PRG4__ad73
        stx a:DAT_032f
        jmp FUN_PRG4__944b


;============================================================================
; FUN_PRG4__947f
;============================================================================
; FUN_PRG4__947f (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__947f:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__949c
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__949c
;============================================================================
; FUN_PRG4__949c (size 51)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__949c:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__94c3
        lda a:DAT_06d5
        bne LAB_PRG4__94bf
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__94d9
        tya
        jsr $C209
        .word FUN_PRG4__9148
        .word FUN_PRG4__987f
        .word FUN_PRG4__983e
        .word FUN_PRG4__98bf
        .word FUN_PRG4__98f5
LAB_PRG4__94bf:
        dec a:DAT_06d5
LAB_PRG4__94c2:
        rts
LAB_PRG4__94c3:
        cmp #$20
        bne LAB_PRG4__94c2
        lda a:DAT_0329
        and #$DF
        sta a:DAT_0329
        lda a:DAT_0337
        cmp #$01
        bne LAB_PRG4__94c2
        jmp FUN_PRG4__98f5


;============================================================================
; FUN_PRG4__94d9
;============================================================================
; FUN_PRG4__94d9 (size 68)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__94d9:
        lda #$00
        sta a:DAT_032b
        lda a:DAT_0207
        bne LAB_PRG4__9517
        lda a:DAT_0205
        bne LAB_PRG4__9517
        lda a:DAT_0206
        cmp a:DAT_06d2
        bcs LAB_PRG4__9517
        lda a:DAT_06d3
        sec
        sbc a:DAT_06d4
        sta z:GameStateTablePtr
        lda a:DAT_0204
        cmp a:DAT_06d3
        bcs LAB_PRG4__9517
        cmp z:GameStateTablePtr
        bcc LAB_PRG4__9517
        lda z:RngState
        and #$10
        beq LAB_PRG4__951a
        lda z:FrameCounterLo
        cmp #$C0
        bcs LAB_PRG4__9514
        ldy #$01
        rts
LAB_PRG4__9514:
        ldy #$04
        rts
LAB_PRG4__9517:
        ldy #$00
        rts
LAB_PRG4__951a:
        ldy #$02
        rts


;============================================================================
; FUN_PRG4__951d
;============================================================================
; FUN_PRG4__951d (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__951d:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__953a
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__953a
;============================================================================
; FUN_PRG4__953a (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__953a:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__9560
        lda a:DAT_06d5
        bne LAB_PRG4__955d
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__9561
        tya
        jsr $C209
        .word FUN_PRG4__9148
        .word FUN_PRG4__987f
        .word FUN_PRG4__993c
        .word FUN_PRG4__98bf
        .word FUN_PRG4__9908
LAB_PRG4__955d:
        dec a:DAT_06d5
LAB_PRG4__9560:
        rts


;============================================================================
; FUN_PRG4__9561
;============================================================================
; FUN_PRG4__9561 (size 63)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9561:
        lda a:DAT_0207
        bne LAB_PRG4__9592
        lda a:DAT_0205
        bne LAB_PRG4__9592
        lda a:DAT_0206
        cmp #$10
        bcs LAB_PRG4__9592
        lda a:DAT_0204
        cmp #$20
        bcs LAB_PRG4__9586
        cmp #$10
        bcc LAB_PRG4__9598
        lda z:RngState
        and #$10
        beq LAB_PRG4__9595
        ldy #$01
        rts
LAB_PRG4__9586:
        lda a:DAT_0204
        and #$F8
        cmp #$60
        bne LAB_PRG4__9592
LAB_PRG4__958f:
        ldy #$04
        rts
LAB_PRG4__9592:
        ldy #$00
        rts
LAB_PRG4__9595:
        ldy #$02
        rts
LAB_PRG4__9598:
        lda z:RngState
        and #$08
        bne LAB_PRG4__958f
        beq LAB_PRG4__9595


;============================================================================
; FUN_PRG4__95a0
;============================================================================
; FUN_PRG4__95a0 (size 131)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__95a0:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        lda a:DAT_06da
        cmp #$08
        bcc LAB_PRG4__95db
        beq LAB_PRG4__95fc
        lda z:FrameCounterHi
        and #$01
        clc
        adc #$03
        sta a:DAT_0335
        lda z:DAT_00b6
        and #$02
        beq LAB_PRG4__95c6
        lda #$01
        sta a:DAT_0335
LAB_PRG4__95c6:
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__9623
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts
LAB_PRG4__95db:
        jsr FUN_PRG4__8e52
        lda #$00
        sta a:DAT_0319
        lda a:DAT_0374
        sta a:DAT_0321
        lda a:DAT_037c
        sta a:DAT_0323
        lda a:DAT_0384
        sta a:DAT_0325
        lda a:DAT_038c
        sta a:DAT_0327
        rts
LAB_PRG4__95fc:
        lda z:DAT_002f
        clc
        adc #$F0
        sta a:DAT_0321
        lda z:DAT_0031
        adc #$00
        sta a:DAT_0323
        lda z:DAT_00b2
        sta a:DAT_0325
        lda z:DAT_00b4
        sta a:DAT_0327
        lda #$00
        sta a:DAT_0329
        lda #$40
        sta a:DAT_032f
        inc a:DAT_06da
        rts


;============================================================================
; FUN_PRG4__9623
;============================================================================
; FUN_PRG4__9623 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9623:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__9653
        lda a:DAT_06d5
        bne LAB_PRG4__9650
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__9654
        tya
        jsr $C209
        .word FUN_PRG4__941a
        .word FUN_PRG4__942e
        .word FUN_PRG4__9442
        .word FUN_PRG4__944b


;============================================================================
; FUN_PRG4__9644
;============================================================================
; FUN_PRG4__9644 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9644:
        lda z:DAT_0047
        bne LAB_PRG4__9653
        lda #$3E
        jsr $C290
        jmp FUN_PRG4__9435
LAB_PRG4__9650:
        dec a:DAT_06d5
LAB_PRG4__9653:
        rts


;============================================================================
; FUN_PRG4__9654
;============================================================================
; FUN_PRG4__9654 (size 119)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9654:
        lda #$18
        sta a:DAT_06d3
        lda #$34
        sta a:DAT_06d2
        lda a:DAT_0207
        beq LAB_PRG4__9666
        jmp LAB_PRG4__967c
LAB_PRG4__9666:
        lda a:DAT_0205
        beq LAB_PRG4__966e
        jmp LAB_PRG4__967c
LAB_PRG4__966e:
        lda a:DAT_0206
        cmp #$28
        bcc LAB_PRG4__968f
        cmp #$38
        bcc LAB_PRG4__967f
        jmp LAB_PRG4__967c
LAB_PRG4__967c:
        ldy #$00
        rts
LAB_PRG4__967f:
        lda a:DAT_0204
        cmp #$08
        bcs LAB_PRG4__967c
        jsr FUN_PRG4__ad73
        stx a:DAT_032f
        ldy #$01
        rts
LAB_PRG4__968f:
        sec
        lda a:DAT_0325
        sbc #$EA
        lda a:DAT_0327
        sbc #$00
        bcc LAB_PRG4__96ac
        sec
        lda a:DAT_0325
        sbc #$C4
        lda a:DAT_0327
        sbc #$01
        bcs LAB_PRG4__96ac
        ldy #$02
        rts
LAB_PRG4__96ac:
        lda a:DAT_0325
        cmp #$6D
        lda a:DAT_0327
        sbc #$01
        bcc LAB_PRG4__96c0
        lda #$10
        sta a:DAT_032f
        jmp LAB_PRG4__96c8
LAB_PRG4__96c0:
        lda #$20
        sta a:DAT_032f
        jmp LAB_PRG4__96c8
LAB_PRG4__96c8:
        ldy #$03
        rts


;============================================================================
; FUN_PRG4__96cb
;============================================================================
; FUN_PRG4__96cb (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__96cb:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__96eb
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        jsr FUN_PRG4__8b5a
        rts


;============================================================================
; FUN_PRG4__96eb
;============================================================================
; FUN_PRG4__96eb (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__96eb:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__9713
        lda a:DAT_06d5
        bne LAB_PRG4__9710
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__9714
        tya
        jsr $C209
        .word FUN_PRG4__9148
        .word FUN_PRG4__987f
        .word FUN_PRG4__97ca
        .word FUN_PRG4__98bf
        .word FUN_PRG4__9779
        .word FUN_PRG4__97f4
LAB_PRG4__9710:
        dec a:DAT_06d5
LAB_PRG4__9713:
        rts


;============================================================================
; FUN_PRG4__9714
;============================================================================
; FUN_PRG4__9714 (size 98)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9714:
        lda a:DAT_0329
        and #$FB
        sta a:DAT_0329
        lda a:DAT_0207
        bne LAB_PRG4__976a
        lda a:DAT_0205
        bne LAB_PRG4__976a
        lda a:DAT_0206
        cmp #$20
        bcs LAB_PRG4__976a
        lda a:DAT_06dc
        cmp #$02
        bne LAB_PRG4__9741
        lda a:DAT_0204
        cmp #$80
        bcs LAB_PRG4__976a
        cmp #$30
        bcs LAB_PRG4__975f
        bcc LAB_PRG4__9773
LAB_PRG4__9741:
        lda a:DAT_06dc
        cmp #$01
        bne LAB_PRG4__9751
        lda a:DAT_0204
        cmp #$40
        bcs LAB_PRG4__976a
        bcc LAB_PRG4__975f
LAB_PRG4__9751:
        lda a:DAT_0204
        cmp #$28
        bcs LAB_PRG4__976a
        cmp #$18
        bcc LAB_PRG4__9773
        ldy #$01
        rts
LAB_PRG4__975f:
        lda a:DAT_06dc
        beq LAB_PRG4__976a
        lda z:RngState
        and #$20
        bne LAB_PRG4__976d
LAB_PRG4__976a:
        ldy #$00
        rts
LAB_PRG4__976d:
        jsr FUN_PRG4__97f4
        ldy #$04
        rts
LAB_PRG4__9773:
        ldy #$02
        rts


;============================================================================
; FUN_PRG4__9776
;============================================================================
; FUN_PRG4__9776 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9776:
        ldy #$05
        rts


;============================================================================
; FUN_PRG4__9779
;============================================================================
; FUN_PRG4__9779 (size 56)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9779:
        lda a:DAT_06dc
        beq LAB_PRG4__97b0
        cmp #$01
        beq LAB_PRG4__9799
        lda #$3E
        jsr $C290
        jsr FUN_PRG4__97b1
        lda #$0C
        sta z:DAT_0047
        lda #$88
        sta a:DAT_032b
        lda #$40
        sta a:DAT_06d5
        rts
LAB_PRG4__9799:
        lda #$3E
        jsr $C290
        jsr FUN_PRG4__97b1
        lda #$0C
        sta z:DAT_0047
        lda #$90
        sta a:DAT_032b
        lda #$20
        sta a:DAT_06d5
        rts
LAB_PRG4__97b0:
        rts


;============================================================================
; FUN_PRG4__97b1
;============================================================================
; FUN_PRG4__97b1 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__97b1:
        jsr FUN_PRG4__ad4d
        cpx #$80
        bne LAB_PRG4__97c1
        lda a:DAT_0329
        and #$FE
        sta a:DAT_0329
        rts
LAB_PRG4__97c1:
        lda a:DAT_0329
        ora #$01
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__97ca
;============================================================================
; FUN_PRG4__97ca (size 42)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__97ca:
        lda a:DAT_0321
        sec
        sbc #$B0
        lda a:DAT_0323
        sbc #$01
        bcs LAB_PRG4__97eb
        lda a:DAT_0321
        sec
        sbc #$50
        bcc LAB_PRG4__97eb
        jsr FUN_PRG4__ad4d
        txa
        eor #$C0
        sta a:DAT_032f
        jmp FUN_PRG4__944b
LAB_PRG4__97eb:
        jsr FUN_PRG4__ad4d
        stx a:DAT_032f
        jmp FUN_PRG4__944b


;============================================================================
; FUN_PRG4__97f4
;============================================================================
; FUN_PRG4__97f4 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__97f4:
        lda a:DAT_0329
        ora #$04
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__97fd
;============================================================================
; FUN_PRG4__97fd (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__97fd:
        jsr FUN_PRG4__980e
        lda #$20


;============================================================================
; FUN_PRG4__9802
;============================================================================
; FUN_PRG4__9802 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9802:
        sta a:DAT_06d5
        lda a:DAT_0329
        ora #$80
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__980e
;============================================================================
; FUN_PRG4__980e (size 40)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__980e:
        lda z:RngState
        and #$80
        beq LAB_PRG4__981d
        lda a:DAT_032f
        eor #$C0
        sta a:DAT_032f
        rts
LAB_PRG4__981d:
        lda a:DAT_0325
        sec
        sbc #$90
        lda a:DAT_0327
        sbc #$01
        bcc LAB_PRG4__9830
        lda #$10
        sta a:DAT_032f
        rts
LAB_PRG4__9830:
        lda #$20
        sta a:DAT_032f
        rts


;============================================================================
; FUN_PRG4__9836
;============================================================================
; FUN_PRG4__9836 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9836:
        jsr FUN_PRG4__980e
        lda #$10
        jmp FUN_PRG4__9802


;============================================================================
; FUN_PRG4__983e
;============================================================================
; FUN_PRG4__983e (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__983e:
        jsr FUN_PRG4__980e
        lda #$0A
        sta a:DAT_06d5
        lda a:DAT_0329
        and #$FD
        ora #$80
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__9851
;============================================================================
; FUN_PRG4__9851 (size 46)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9851:
        lda z:DAT_0047
        beq LAB_PRG4__9856
        rts
LAB_PRG4__9856:
        lda #$0C
        sta z:DAT_0047
        lda a:DAT_0329
        ora #$08
        sta a:DAT_0329
        ldy #$04
        ldx #$54
        lda z:DAT_00b2
        sec
        sbc a:DAT_0325
        lda z:DAT_00b4
        sbc a:DAT_0327
        bcc LAB_PRG4__9877
        ldy #$05
        ldx #$53
LAB_PRG4__9877:
        sty a:DAT_0319
        txa
        jsr $C290
        rts


;============================================================================
; FUN_PRG4__987f
;============================================================================
; FUN_PRG4__987f (size 64)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__987f:
        lda z:DAT_0047
        beq LAB_PRG4__9884
        rts
LAB_PRG4__9884:
        lda a:DAT_0329
        and #$08
        bne LAB_PRG4__98f4
        lda a:DAT_0329
        ora #$01
        sta a:DAT_0329
        lda z:DAT_00ae
        sec
        sbc a:DAT_0321
        lda z:DAT_00b0
        sbc a:DAT_0323
        bcc LAB_PRG4__98a8
        lda a:DAT_0329
        and #$FE
        sta a:DAT_0329
LAB_PRG4__98a8:
        lda #$0C
        sta z:DAT_0047
        lda a:DAT_0329
        ora #$08
        sta a:DAT_0329
        ldy #$04
        sty a:DAT_0319
        lda #$54
        jsr $C290
        rts


;============================================================================
; FUN_PRG4__98bf
;============================================================================
; FUN_PRG4__98bf (size 54)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__98bf:
        lda a:DAT_0329
        and #$02
        bne LAB_PRG4__98f4
        ldx #$80
        lda z:DAT_00ae
        sec
        sbc a:DAT_0321
        lda z:DAT_00b0
        sbc a:DAT_0323
        bcs LAB_PRG4__98d7
        ldx #$40
LAB_PRG4__98d7:
        stx a:DAT_032f
        lda #$04
        sta a:DAT_0333
        sta a:DAT_0320
        lda #$00
        sta a:DAT_0331
        lda a:DAT_0329
        ora #$02
        sta a:DAT_0329
        lda #$5F
        jsr $C290
LAB_PRG4__98f4:
        rts


;============================================================================
; FUN_PRG4__98f5
;============================================================================
; FUN_PRG4__98f5 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__98f5:
        lda #$70
        sta a:DAT_06d5
        lda a:DAT_032b
        ora #$81
        sta a:DAT_032b
        ldy #$05
        sty a:DAT_0319
        rts


;============================================================================
; FUN_PRG4__9908
;============================================================================
; FUN_PRG4__9908 (size 52)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9908:
        ldx #$80
        lda z:DAT_00ae
        sec
        sbc a:DAT_0321
        lda z:DAT_00b0
        sbc a:DAT_0323
        bcs LAB_PRG4__9919
        ldx #$40
LAB_PRG4__9919:
        stx a:DAT_032f
        lda #$04
        sta a:DAT_0333
        sta a:DAT_0320
        lda #$00
        sta a:DAT_0331
        lda a:DAT_0329
        ora #$02
        sta a:DAT_0329
        lda #$F0
        sta a:DAT_06d5
        lda #$47
        jsr $C290
        rts


;============================================================================
; FUN_PRG4__993c
;============================================================================
; FUN_PRG4__993c (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__993c:
        jsr FUN_PRG4__980e
        lda #$10
        jmp FUN_PRG4__9802


;============================================================================
; FUN_PRG4__9944
;============================================================================
; FUN_PRG4__9944 (size 175)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9944:
        jsr FUN_PRG4__ad17
        bcs LAB_PRG4__994c
        inc a:DAT_0306
LAB_PRG4__994c:
        ldy a:DAT_0319
        beq LAB_PRG4__9963
        bit a:DAT_0317
        bvc LAB_PRG4__996f
        lda a:DAT_0317
        and #$BF
        sta a:DAT_0317
        lda a:DAT_030a
        bne LAB_PRG4__996e
LAB_PRG4__9963:
        jsr FUN_PRG4__b0ce
        ldx a:DAT_030f
        dec $0259,X
        inc z:NmiState
LAB_PRG4__996e:
        rts
LAB_PRG4__996f:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__996e
        jsr FUN_PRG4__b0fc
        bcc LAB_PRG4__998a
        lda a:DAT_030b
        asl
        asl
        asl
        asl
        jsr FUN_PRG4__b207
        bcc LAB_PRG4__998a
        jmp FUN_PRG4__b09f
LAB_PRG4__998a:
        jsr FUN_PRG4__b11d
        bcc LAB_PRG4__996e
        jsr FUN_PRG4__b267
        bcs LAB_PRG4__9995
        rts
LAB_PRG4__9995:
        lda z:DAT_00b6
        ror
        lda #$80
        bcc LAB_PRG4__999d
        lsr
LAB_PRG4__999d:
        sta a:DAT_032f
        jsr FUN_PRG4__acda
        ldx z:ActiveCharIdx
        lda $8F,X
        cpx #$00
        beq LAB_PRG4__99ae
        clc
        adc #$02
LAB_PRG4__99ae:
        asl
        asl
        asl
        jsr $C26F
        sta a:DAT_0310
        jsr FUN_PRG4__9a31
        bcc LAB_PRG4__99cd
        jsr FUN_PRG4__99f3
        lda #$82
        sta a:DAT_032b
        lda #$06
        sta a:DAT_0333
        sta a:DAT_0320
        rts
LAB_PRG4__99cd:
        lda a:DAT_0310
        cmp #$10
        bcs FUN_PRG4__99f3
        inc a:DAT_0311
        lda a:DAT_0311
        cmp #$03
        bcs FUN_PRG4__99f3
        lda a:DAT_0310
        cmp a:DAT_030a
        bcs FUN_PRG4__99f3
        lda #$20
        jsr FUN_PRG4__adf1
        lda #$10
        sta a:DAT_0337
        jmp FUN_PRG4__b067


;============================================================================
; FUN_PRG4__99f3
;============================================================================
; FUN_PRG4__99f3 (size 45)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__99f3:
        lda #$00
        sta a:DAT_0311
        sta a:DAT_0339
        lda z:ActiveCharIdx
        cmp #$01
        bne LAB_PRG4__9a0c
        bit z:DAT_00b7
        bcc LAB_PRG4__9a0c
        ldx z:DAT_00a0
        lda $9A20,X
        bne LAB_PRG4__9a0e
LAB_PRG4__9a0c:
        lda #$0C
LAB_PRG4__9a0e:
        sta a:DAT_0333
        sta a:DAT_0320
        lda #$42
        jsr FUN_PRG4__adf1
        lda #$FF
        sta z:DAT_0049
        jmp FUN_PRG4__b067
DAT_PRG4__9a20:
        .byte $0C, $0C, $0C, $0C, $0B, $0A, $09, $08


;============================================================================
; FUN_PRG4__9a28
;============================================================================
; FUN_PRG4__9a28 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9a28:
        inc a:DAT_06d0
        bne LAB_PRG4__9a30
        inc a:DAT_06d1
LAB_PRG4__9a30:
        rts


;============================================================================
; FUN_PRG4__9a31
;============================================================================
; FUN_PRG4__9a31 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9a31:
        lda z:ActiveCharIdx
        cmp #$02
        beq LAB_PRG4__9a3d
        cmp #$03
        beq LAB_PRG4__9a3d
LAB_PRG4__9a3b:
        clc
        rts
LAB_PRG4__9a3d:
        bit z:DAT_00b7
        bvc LAB_PRG4__9a3b
        sec
        rts


;============================================================================
; FUN_PRG4__9a43
;============================================================================
; FUN_PRG4__9a43 (size 73)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9a43:
        lda a:DAT_032b
        bmi LAB_PRG4__9a62
        lda a:DAT_0329
        lsr
        bne LAB_PRG4__9a51
        jmp LAB_PRG4__9a8f
LAB_PRG4__9a51:
        jsr $C242
        .byte $C8, $9B, $8F, $9A, $8F, $9A, $8F, $9A
        .byte $84, $9C, $B2, $9C, $E6, $9C
LAB_PRG4__9a62:
        jsr $C242
        .byte $11, $9D, $75, $9A, $A6, $9B, $40, $9D
        .byte $52, $9D, $8F, $9A, $8F, $9A, $8F, $9A
        bit z:DAT_00b7
        bvs LAB_PRG4__9a81
        lda a:DAT_032b
        and #$7D
        sta a:DAT_032b
LAB_PRG4__9a81:
        lda z:FrameCounterLo
        and #$06
        bne LAB_PRG4__9a8c
        lda #$04
        sta a:DAT_04d7
LAB_PRG4__9a8c:
        ldy #$00
        rts
LAB_PRG4__9a8f:
        lda #$00
        jsr FUN_PRG4__ae59
        beq LAB_PRG4__9a99
        ldy #$0A
        rts
LAB_PRG4__9a99:
        lda z:DAT_0047
        bne LAB_PRG4__9aa7
        lda a:DAT_0329
        and #$04
        bne LAB_PRG4__9aaa
        jmp LAB_PRG4__9aad
LAB_PRG4__9aa7:
        ldy #$04
        rts
LAB_PRG4__9aaa:
        ldy #$00
        rts
LAB_PRG4__9aad:
        lda a:DAT_0329
        and #$10
        beq LAB_PRG4__9abe
        lda #$01
        sta z:DAT_0000
        jsr FUN_PRG4__9ad8
        ldy #$01
        rts
LAB_PRG4__9abe:
        jsr FUN_PRG4__9ac4
        ldy #$01
        rts


;============================================================================
; FUN_PRG4__9ac4
;============================================================================
; FUN_PRG4__9ac4 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ac4:
        lda #$00
        sta z:DAT_0000
        jsr FUN_PRG4__ad73
        lda a:DAT_0206
        cmp a:DAT_06d2
        bcc FUN_PRG4__9ad8
        stx a:DAT_032f
        inc z:DAT_0000


;============================================================================
; FUN_PRG4__9ad8
;============================================================================
; FUN_PRG4__9ad8 (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ad8:
        jsr FUN_PRG4__ad4d
        lda a:DAT_0204
        cmp a:DAT_06d3
        bcc LAB_PRG4__9aea
        lda z:DAT_0000
        bne LAB_PRG4__9aea
        stx a:DAT_032f
LAB_PRG4__9aea:
        lda #$00
        cpx #$80
        beq LAB_PRG4__9af2
        lda #$01
LAB_PRG4__9af2:
        sta z:AttrStep
        lda a:DAT_0329
        and #$FE
        ora z:AttrStep
        sta a:DAT_0329


;============================================================================
; FUN_PRG4__9afe
;============================================================================
; FUN_PRG4__9afe (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9afe:
        lda a:DAT_032f
        bmi FUN_PRG4__9b54
        rol
        bmi FUN_PRG4__9b37
        rol
        bmi FUN_PRG4__9b20


;============================================================================
; FUN_PRG4__9b09
;============================================================================
; FUN_PRG4__9b09 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9b09:
        lda #$FA
        jsr FUN_PRG4__adfe
        ldx #$42
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__9b53
        jsr FUN_PRG4__aeaf
        bcc LAB_PRG4__9b70
        rts


;============================================================================
; FUN_PRG4__9b20
;============================================================================
; FUN_PRG4__9b20 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9b20:
        lda #$06
        jsr FUN_PRG4__ae09
        ldx #$42
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__9b53
        jsr FUN_PRG4__aec2
        bcc LAB_PRG4__9b70
        rts


;============================================================================
; FUN_PRG4__9b37
;============================================================================
; FUN_PRG4__9b37 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9b37:
        jsr FUN_PRG4__ae11
        jsr FUN_PRG4__ae1c
        lda #$F4
        sta a:DAT_023e
        ldx #$44
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__9b53
        jsr FUN_PRG4__ae6b
        bcc LAB_PRG4__9b70
LAB_PRG4__9b53:
        rts


;============================================================================
; FUN_PRG4__9b54
;============================================================================
; FUN_PRG4__9b54 (size 82)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9b54:
        jsr FUN_PRG4__ae11
        jsr FUN_PRG4__ae1c
        lda #$0C
        sta a:DAT_023e
        ldx #$46
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__9b53
        jsr FUN_PRG4__ae8e
        bcs LAB_PRG4__9b53
LAB_PRG4__9b70:
        lda a:DAT_032f
        and #$C0
        bne LAB_PRG4__9b93
        ldx a:DAT_0335
        lda $C330,X
        jsr $C27B
        iny
        lda a:DAT_032f
        and #$10
        bne LAB_PRG4__9b8b
        jmp FUN_PRG4__af4f
LAB_PRG4__9b8b:
        tya
        eor #$FF
        tay
        iny
        jmp FUN_PRG4__af3e
LAB_PRG4__9b93:
        ldy a:DAT_0335
        bit a:DAT_032f
        bpl LAB_PRG4__9b9e
        jmp FUN_PRG4__aef6
LAB_PRG4__9b9e:
        tya
        eor #$FF
        tay
        iny
        jmp FUN_PRG4__aed8


;============================================================================
; FUN_PRG4__9ba6
;============================================================================
; FUN_PRG4__9ba6 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ba6:
        lda z:DAT_0044
        bne LAB_PRG4__9bc5
        lda a:DAT_032b
        and #$7B
        sta a:DAT_032b
        jmp LAB_PRG4__9bc5


;============================================================================
; FUN_PRG4__9bb5
;============================================================================
; FUN_PRG4__9bb5 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9bb5:
        lda #$01
        bne LAB_PRG4__9bbb
        lda #$02
LAB_PRG4__9bbb:
        sta z:DAT_0044
        lda a:DAT_032b
        ora #$84
        sta a:DAT_032b
LAB_PRG4__9bc5:
        ldy #$03
        rts


;============================================================================
; FUN_PRG4__9bc8
;============================================================================
; FUN_PRG4__9bc8 (size 188)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9bc8:
        lda a:DAT_0333
        cmp #$18
        bcs LAB_PRG4__9be1
        lda a:DAT_0339
        bne LAB_PRG4__9bde
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__9bde
        jmp LAB_PRG4__9be1
LAB_PRG4__9bde:
        inc a:DAT_0333
LAB_PRG4__9be1:
        inc a:DAT_0333
        lda a:DAT_0333
        cmp #$2F
        bcs LAB_PRG4__9c27
        lda a:DAT_032f
        bmi LAB_PRG4__9c02
        rol
        bmi LAB_PRG4__9bfc
        rol
        bmi LAB_PRG4__9c08
        rol
        bmi LAB_PRG4__9c0e
        jmp LAB_PRG4__9c11
LAB_PRG4__9bfc:
        jsr FUN_PRG4__9b37
        jmp LAB_PRG4__9c11
LAB_PRG4__9c02:
        jsr FUN_PRG4__9b54
        jmp LAB_PRG4__9c11
LAB_PRG4__9c08:
        jsr FUN_PRG4__9b20
        jmp LAB_PRG4__9c11
LAB_PRG4__9c0e:
        jsr FUN_PRG4__9b09
LAB_PRG4__9c11:
        lda a:DAT_0333
        cmp #$18
        bcc LAB_PRG4__9c1e
        lda #$2F
        sec
        sbc a:DAT_0333
LAB_PRG4__9c1e:
        sec
        sbc a:DAT_0320
        sta a:DAT_031f
        bne LAB_PRG4__9c66
LAB_PRG4__9c27:
        lda #$00
        sta a:DAT_031f
        lda #$00
        jsr FUN_PRG4__ae59
        beq LAB_PRG4__9c3e
        lda #$00
        sta a:DAT_0333
        sta a:DAT_06d5
        ldy #$0A
        rts
LAB_PRG4__9c3e:
        lda #$00
        sta a:DAT_0333
        sta a:DAT_06d5
        lda a:DAT_0329
        and #$FD
        sta a:DAT_0329
        and #$60
        bne LAB_PRG4__9c55
        jmp FUN_PRG4__9ba6
LAB_PRG4__9c55:
        bit a:DAT_0329
        bvc LAB_PRG4__9c66
        lda #$20
        sta z:DAT_0045
        lda #$5D
        jsr $C290
        jmp FUN_PRG4__9cb2
LAB_PRG4__9c66:
        lda #$2F
        cmp a:DAT_0333
        bcs LAB_PRG4__9c70
        sta a:DAT_0333
LAB_PRG4__9c70:
        ldy #$08
        lda a:DAT_0329
        and #$48
        cmp #$08
        beq LAB_PRG4__9c83
        ldy #$00
        cmp #$40
        beq LAB_PRG4__9c83
        ldy #$02
LAB_PRG4__9c83:
        rts


;============================================================================
; FUN_PRG4__9c84
;============================================================================
; FUN_PRG4__9c84 (size 34)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9c84:
        dec a:DAT_0337
        bne LAB_PRG4__9c9f
        lda a:DAT_0329
        and #$DF
        sta a:DAT_0329
        ldy #$07


;============================================================================
; FUN_PRG4__9c93
;============================================================================
; FUN_PRG4__9c93 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9c93:
        lda #$00
        sta a:DAT_0354
        sta a:DAT_0394
        sta a:DAT_06d6
        rts
LAB_PRG4__9c9f:
        lda a:DAT_0337
        cmp #$08
        bcc LAB_PRG4__9cac
        jsr FUN_PRG4__9afe
        ldy #$07
        rts
LAB_PRG4__9cac:
        jsr FUN_PRG4__8938
        ldy #$07
        rts


;============================================================================
; FUN_PRG4__9cb2
;============================================================================
; FUN_PRG4__9cb2 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9cb2:
        jsr FUN_PRG4__8938
        lda z:DAT_0045
        cmp #$04
        bne LAB_PRG4__9ccc
        jsr FUN_PRG4__9c93
        lda #$2D
        sta z:DAT_0050
        lda #$00
        sta z:DAT_0051
        jsr FUN_PRG4__9ccf
        jsr FUN_PRG4__897a
LAB_PRG4__9ccc:
        ldy #$06
        rts


;============================================================================
; FUN_PRG4__9ccf
;============================================================================
; FUN_PRG4__9ccf (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ccf:
        lda z:RoundNumber
        cmp #$05
        bne LAB_PRG4__9ce5
        lda a:DAT_030a
        cmp #$40
        bcc LAB_PRG4__9ce2
        lda z:RngState
        and #$40
        bne LAB_PRG4__9ce5
LAB_PRG4__9ce2:
        jsr FUN_PRG4__98f5
LAB_PRG4__9ce5:
        rts


;============================================================================
; FUN_PRG4__9ce6
;============================================================================
; FUN_PRG4__9ce6 (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ce6:
        lda a:DAT_06d5
        beq LAB_PRG4__9d03
        cmp #$08
        bcc LAB_PRG4__9d0e
        lda a:DAT_0335
        pha
        clc
        adc #$02
        sta a:DAT_0335
        jsr FUN_PRG4__9afe
        pla
        sta a:DAT_0335
        ldy #$01
        rts
LAB_PRG4__9d03:
        lda a:DAT_0329
        and #$7F
        sta a:DAT_0329
        ldy #$01
        rts
LAB_PRG4__9d0e:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__9d11
;============================================================================
; FUN_PRG4__9d11 (size 47)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d11:
        lda z:FrameCounterLo
        and #$0E
        bne LAB_PRG4__9d1c
        lda #$3E
        jsr $C290
LAB_PRG4__9d1c:
        lda a:DAT_030a
        cmp #$20
        bcs LAB_PRG4__9d3a
        lda a:DAT_0335
        pha
        lda a:DAT_0335
        clc
        adc #$02
        sta a:DAT_0335
        jsr FUN_PRG4__9ac4
        pla
        sta a:DAT_0335
        ldy #$05
        rts
LAB_PRG4__9d3a:
        jsr FUN_PRG4__9ac4
        ldy #$05
        rts


;============================================================================
; FUN_PRG4__9d40
;============================================================================
; FUN_PRG4__9d40 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d40:
        ldy #$04
        lda z:DAT_0047
        bne LAB_PRG4__9d4f
        lda a:DAT_032b
        and #$77
        sta a:DAT_032b
        rts
LAB_PRG4__9d4f:
        ldy #$04
        rts


;============================================================================
; FUN_PRG4__9d52
;============================================================================
; FUN_PRG4__9d52 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d52:
        ldy #$04
        lda z:DAT_0047
        bne LAB_PRG4__9d4f
        lda a:DAT_032b
        and #$6F
        sta a:DAT_032b
        rts


;============================================================================
; FUN_PRG4__9d61
;============================================================================
; FUN_PRG4__9d61 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d61:
        ldx #$01
        lda #$00
LAB_PRG4__9d65:
        sta $0317,X
        sta $0319,X
        dex
        bpl LAB_PRG4__9d65
        rts


;============================================================================
; FUN_PRG4__9d6f
;============================================================================
; FUN_PRG4__9d6f (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d6f:
        ldx #$07
        lda #$00
LAB_PRG4__9d73:
        sta $034C,X
        sta $0354,X
        dex
        bpl LAB_PRG4__9d73
        rts


;============================================================================
; FUN_PRG4__9d7d
;============================================================================
; FUN_PRG4__9d7d (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d7d:
        ldx #$07
        lda #$00
LAB_PRG4__9d81:
        sta $043F,X
        sta $0447,X
        dex
        bpl LAB_PRG4__9d81
        rts


;============================================================================
; FUN_PRG4__9d8b
;============================================================================
; FUN_PRG4__9d8b (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d8b:
        lda a:PaletteMailbox1
        beq LAB_PRG4__9daa
LAB_PRG4__9d90:
        rts


;============================================================================
; FUN_PRG4__9d91
;============================================================================
; FUN_PRG4__9d91 (size 42)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9d91:
        lda a:PaletteMailbox1
        bne LAB_PRG4__9d90
        lda z:DAT_00b6
        and #$08
        beq LAB_PRG4__9d90
        lda #$C0
        sta z:DAT_00a8
        lda #$63
        jsr $C290
        lda #$64
        jsr $C290
LAB_PRG4__9daa:
        jsr FUN_PRG4__af6a
        lda #$00
        sta a:DAT_039c
        ldx #$07
LAB_PRG4__9db4:
        jsr FUN_PRG4__9dbb
        dex
        bpl LAB_PRG4__9db4
        rts


;============================================================================
; FUN_PRG4__9dbb
;============================================================================
; FUN_PRG4__9dbb (size 51)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9dbb:
        txa
        sta $03BC,X
        asl
        asl
        asl
        asl
        sta $03A4,X
        lda $9DEE,X
        clc
        adc z:DAT_002f
        sta $0374,X
        lda #$00
        adc z:DAT_0031
        sta $037C,X
        lda z:DAT_0033
        sta $0384,X
        lda z:DAT_0035
        sta $038C,X
        lda #$02
        sta $03CC,X
        lda $034C,X
        and #$BF
        sta $034C,X
        rts
DAT_PRG4__9dee:
        .byte $30, $F0, $50, $D0, $70, $B0, $90, $E0
DAT_PRG4__9df6:
        .byte $0B, $0A, $09, $08, $07, $08, $09, $0A
DAT_PRG4__9dfe:
        .byte $02, $04, $04, $08, $04, $04, $02, $04
DAT_PRG4__9e06:
        .byte $1C, $1C, $1C, $1E, $1C, $1C, $1C, $1E
DAT_PRG4__9e0e:
        .byte $09, $09, $09, $0B, $09, $09, $09, $0B


;============================================================================
; FUN_PRG4__9e16
;============================================================================
; FUN_PRG4__9e16 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9e16:
        lda z:DAT_00b0
        cmp #$02
        bcc LAB_PRG4__9e30
LAB_PRG4__9e1c:
        ldx a:DAT_0344
        dec $0259,X
        jmp FUN_PRG4__af7b


;============================================================================
; FUN_PRG4__9e25
;============================================================================
; FUN_PRG4__9e25 (size 128)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9e25:
        lda a:PaletteMailbox0
        bne LAB_PRG4__9e1c
        lda z:DAT_00b0
        cmp #$09
        bne LAB_PRG4__9e1c
LAB_PRG4__9e30:
        ldx #$07
LAB_PRG4__9e32:
        lda $034C,X
        bmi LAB_PRG4__9e41
        dec $03A4,X
        bne LAB_PRG4__9e8f
        lda #$80
        sta $034C,X
LAB_PRG4__9e41:
        lda $034C,X
        and #$40
        beq LAB_PRG4__9e4b
        jsr FUN_PRG4__9dbb
LAB_PRG4__9e4b:
        dec $03CC,X
        bne LAB_PRG4__9e62
        inc $03BC,X
        lda $03BC,X
        and #$07
        sta $03BC,X
        tay
        lda $9DFE,Y
        sta $03CC,X
LAB_PRG4__9e62:
        ldy $03BC,X
        lda a:PaletteMailbox1
        cmp #$01
        beq LAB_PRG4__9e71
        lda $9E0E,Y
        bne LAB_PRG4__9e74
LAB_PRG4__9e71:
        lda $9E06,Y
LAB_PRG4__9e74:
        sta $0354,X
        lda $9DF6,Y
        asl
        tay
        lda a:PaletteMailbox1
        cmp #$01
        bne LAB_PRG4__9e93
        lda $C0C0,Y
        jsr FUN_PRG4__afb2
        lda $C0C1,Y
        jsr FUN_PRG4__afd6
LAB_PRG4__9e8f:
        dex
        bpl LAB_PRG4__9e32
        rts
LAB_PRG4__9e93:
        lda $C0C0,Y
        asl
        jsr FUN_PRG4__afb2
        lda $C0C1,Y
        asl
        jsr FUN_PRG4__afd6
        dex
        bpl LAB_PRG4__9e32
        rts


;============================================================================
; FUN_PRG4__9ea5
;============================================================================
; FUN_PRG4__9ea5 (size 62)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ea5:
        lda z:DAT_00b6
        and #$62
        bne LAB_PRG4__9ee2
        lda a:PaletteMailbox2
        beq LAB_PRG4__9ec0
        bit z:GameModeFlags
        bpl LAB_PRG4__9eb8
        lda z:DAT_00ac
        bne LAB_PRG4__9ee2
LAB_PRG4__9eb8:
        lda z:DAT_00b7
        and #$A0
        bne LAB_PRG4__9ee2
        beq LAB_PRG4__9ece
LAB_PRG4__9ec0:
        jsr FUN_PRG4__b00b
        lda #$80
        sta a:DAT_043f
        lda a:DAT_c115
        jsr $C25A
LAB_PRG4__9ece:
        lda z:DAT_00b6
        and #$01
        sta z:DAT_00b6
        lda #$A0
        sta z:DAT_00b7
        lda #$00
        sta a:DAT_0447
        lda #$5E
        jsr $C290
LAB_PRG4__9ee2:
        rts


;============================================================================
; FUN_PRG4__9ee3
;============================================================================
; FUN_PRG4__9ee3 (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ee3:
        bit z:GameModeFlags
        bmi FUN_PRG4__9ef9
        bit a:DAT_043f
        bvs LAB_PRG4__9ef6
        lda a:DAT_0447
        beq LAB_PRG4__9ee2
        dec a:DAT_04bf
        bne LAB_PRG4__9ee2
LAB_PRG4__9ef6:
        jmp FUN_PRG4__affd


;============================================================================
; FUN_PRG4__9ef9
;============================================================================
; FUN_PRG4__9ef9 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9ef9:
        lda z:DAT_00b7
        and #$A0
        cmp #$A0
        bne LAB_PRG4__9ef6
        rts
LAB_PRG4__9f02:
        lda a:PaletteMailbox1
        bne LAB_PRG4__9f44
        ldx z:DAT_0010
        dec $0259,X
        jsr FUN_PRG4__af6a
        lda #$01
        sta a:DAT_0354
        lda #$3C
        jsr $C290
        jsr FUN_PRG4__9f30
LAB_PRG4__9f1c:
        lda #$06
        sta a:DAT_03c4
        lda z:DAT_0033
        sta a:DAT_0384
        lda z:DAT_0035
        sta a:DAT_038c
        lda #$02
        jmp FUN_PRG4__afe7


;============================================================================
; FUN_PRG4__9f30
;============================================================================
; FUN_PRG4__9f30 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9f30:
        ldx #$00
        stx a:DAT_0394
        lda #$80
        sta a:DAT_034c
        lda z:DAT_00ae
        sta a:DAT_0374
        lda z:DAT_00b0
        sta a:DAT_037c
LAB_PRG4__9f44:
        rts
DAT_PRG4__9f45:
        .byte $00, $00, $00, $00, $05, $04, $03, $02


;============================================================================
; FUN_PRG4__9f4d
;============================================================================
; FUN_PRG4__9f4d (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9f4d:
        bit a:DAT_034c
        bvc FUN_PRG4__9f55
LAB_PRG4__9f52:
        jmp FUN_PRG4__af7b


;============================================================================
; FUN_PRG4__9f55
;============================================================================
; FUN_PRG4__9f55 (size 142)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9f55:
        bit a:DAT_0394
        bmi LAB_PRG4__9f67
        bvc LAB_PRG4__9f79
        dec a:DAT_03cc
        beq LAB_PRG4__9f52
        lda #$02
        sta a:DAT_0354
        rts
LAB_PRG4__9f67:
        dec a:DAT_03cc
        beq LAB_PRG4__9f52
        lda a:DAT_03cc
        lsr
        lsr
        tay
        lda $9F45,Y
        sta a:DAT_0354
        rts
LAB_PRG4__9f79:
        ldx #$00
        lda a:DAT_03c4
        jsr FUN_PRG4__afe7
        jsr FUN_PRG4__af9c
        jsr FUN_PRG4__afa7
        ldx #$42
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__9fd8
        lda a:DAT_035c
        sta z:DAT_00c1
        lda a:DAT_0364
        sta z:DAT_00c0
        lda #$08
        sta z:DAT_00c2
        lda #$04
        sta z:DAT_00c3
        lda a:PaletteMailbox1
        jsr $C24B
        bcc LAB_PRG4__9fe2
        lda #$68
        jsr $C290
        lda a:DAT_0374
        sta a:DAT_0375
        lda a:DAT_037c
        sta a:DAT_037d
        lda a:DAT_0384
        sta a:DAT_0385
        lda a:DAT_038c
        sta a:DAT_038d
        lda #$80
        sta a:DAT_034d
        lda #$06
        sta a:DAT_0355
        lda #$80
        bne LAB_PRG4__9fda
LAB_PRG4__9fd8:
        lda #$40
LAB_PRG4__9fda:
        sta a:DAT_0394
        lda #$20
        sta a:DAT_03cc
LAB_PRG4__9fe2:
        rts
DAT_PRG4__9fe3:
        .byte $08, $10, $18, $20, $28, $18, $1C, $20


;============================================================================
; FUN_PRG4__9feb
;============================================================================
; FUN_PRG4__9feb (size 80)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__9feb:
        lda a:PaletteMailbox1
        beq LAB_PRG4__9ff1
LAB_PRG4__9ff0:
        rts
LAB_PRG4__9ff1:
        lda a:DAT_0346
        beq LAB_PRG4__9ffb
        dec a:DAT_0346
        bne LAB_PRG4__9ff0
LAB_PRG4__9ffb:
        jsr FUN_PRG4__af6a
        lda #$3C
        jsr $C290
        jsr FUN_PRG4__a03b
        lda a:PaletteMailbox1
        cmp #$11
        beq LAB_PRG4__a030
        lda z:DAT_0033
        sta $0384,X
        lda z:DAT_0035
        sta $038C,X
        lda #$00
        sta $0364,X
        lda #$02
        jsr FUN_PRG4__afe7
        lda #$18
        ldy a:PaletteMailbox1
        cpy #$04
        beq LAB_PRG4__a02c
        lda #$23
LAB_PRG4__a02c:
        sta $0354,X
        rts
LAB_PRG4__a030:
        lda #$50
        sta $0384,X
        lda #$00
        sta $038C,X
        rts


;============================================================================
; FUN_PRG4__a03b
;============================================================================
; FUN_PRG4__a03b (size 65)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a03b:
        ldx #$00
        lda #$00
        sta $0364,X
        sta $0394,X
        lda #$06
        sta $03C4,X
        lda #$80
        sta $034C,X
        lda z:RngState
        lsr
        bcc LAB_PRG4__a055
        lsr
LAB_PRG4__a055:
        sta z:GameStateTablePtr
        lda z:RngState
        and #$10
        bne LAB_PRG4__a06c
        lda z:DAT_00ae
        clc
        adc z:GameStateTablePtr
        sta $0374,X
        lda z:DAT_00b0
        adc #$00
        jmp LAB_PRG4__a078
LAB_PRG4__a06c:
        lda z:DAT_00ae
        sec
        sbc z:GameStateTablePtr
        sta $0374,X
        lda z:DAT_00b0
        sbc #$00
LAB_PRG4__a078:
        sta $037C,X
        rts
DAT_PRG4__a07c:
        .byte $03
DAT_PRG4__a07d:
        .byte $0A
DAT_PRG4__a07e:
        .byte $05
DAT_PRG4__a07f:
        .byte $04
DAT_PRG4__a080:
        .byte $10
DAT_PRG4__a081:
        .byte $08
DAT_PRG4__a082:
        .byte $04
DAT_PRG4__a083:
        .byte $10
DAT_PRG4__a084:
        .byte $04


;============================================================================
; FUN_PRG4__a085
;============================================================================
; FUN_PRG4__a085 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a085:
        ldx #$00
        jsr FUN_PRG4__a097
        ldx #$00
LAB_PRG4__a08c:
        lda $0354,X
        bne LAB_PRG4__a0a5
        dex
        bpl LAB_PRG4__a08c
        jmp FUN_PRG4__af7b


;============================================================================
; FUN_PRG4__a097
;============================================================================
; FUN_PRG4__a097 (size 224)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a097:
        lda $034C,X
        beq LAB_PRG4__a0a5
        and #$40
        beq LAB_PRG4__a0a6
        lda #$00
        sta $0354,X
LAB_PRG4__a0a5:
        rts
LAB_PRG4__a0a6:
        lda $0394,X
        beq LAB_PRG4__a0c7
        dec $03CC,X
        beq LAB_PRG4__a0c1
        lda a:PaletteMailbox1
        cmp #$11
        bne LAB_PRG4__a0bd
        lda #$22
        sta $0354,X
        rts
LAB_PRG4__a0bd:
        inc $0354,X
        rts
LAB_PRG4__a0c1:
        lda #$C0
        sta $034C,X
        rts
LAB_PRG4__a0c7:
        lda $03C4,X
        jsr FUN_PRG4__afe7
        lda $038C,X
        cmp z:ScrollYLimit
        bcc LAB_PRG4__a0ea
        txa
        pha
        jsr FUN_PRG4__af9c
        jsr FUN_PRG4__afa7
        ldx #$42
        jsr $C22A
        pla
        tax
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__a142
LAB_PRG4__a0ea:
        ldy #$00
        lda a:PaletteMailbox1
        cmp #$04
        beq LAB_PRG4__a0fb
        ldy #$03
        cmp #$10
        beq LAB_PRG4__a0fb
        ldy #$06
LAB_PRG4__a0fb:
        lda $035C,X
        sta z:DAT_00c1
        lda $0364,X
        sec
        sbc $A07C,Y
        sta z:DAT_00c0
        lda $A07D,Y
        sta z:DAT_00c2
        lda $A07E,Y
        sta z:DAT_00c3
        lda a:PaletteMailbox1
        jsr $C24B
        bcs LAB_PRG4__a156
        lda z:TargetDiffX
        cmp z:DAT_00c1
        lda #$40
        bcc LAB_PRG4__a124
        asl
LAB_PRG4__a124:
        sta z:DAT_0082
        bit z:DAT_00b6
        bmi LAB_PRG4__a163
        asl
        asl
        asl
        tay
        sty z:MapChunkOffset
        lda $C105,Y
        jsr $C251
        bcs LAB_PRG4__a142
        ldy z:MapChunkOffset
        lda $C105,Y
        jsr FUN_PRG4__ac8b
        bcc LAB_PRG4__a163
LAB_PRG4__a142:
        lda #$69
        jsr $C290
        lda z:RngState
        and #$07
        tay
        lda $9FE3,Y
        sta a:DAT_0346
        lda #$80
        bne LAB_PRG4__a158
LAB_PRG4__a156:
        lda #$40
LAB_PRG4__a158:
        ora $0394,X
        sta $0394,X
        lda #$04
        sta $03CC,X
LAB_PRG4__a163:
        lda a:PaletteMailbox1
        cmp #$11
        bne LAB_PRG4__a176
        ldy #$20
        lda z:DAT_003d
        ror
        bcc LAB_PRG4__a172
        nop
LAB_PRG4__a172:
        tya
        sta $0354,X
LAB_PRG4__a176:
        rts


;============================================================================
; FUN_PRG4__a177
;============================================================================
; FUN_PRG4__a177 (size 72)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a177:
        lda a:PaletteMailbox1
        bne LAB_PRG4__a18e
        lda z:DAT_00b6
        and #$02
        beq LAB_PRG4__a18f
        lda #$00
        sta z:DAT_00b9
        lda #$1A
        cmp z:DAT_00bb
        bcc LAB_PRG4__a18e
        sta z:DAT_00bb
LAB_PRG4__a18e:
        rts
LAB_PRG4__a18f:
        lda #$82
        sta z:DAT_00b7
        lda #$00
        sta z:DAT_00b6
        jsr FUN_PRG4__af6a
        lda #$20
        sta a:DAT_0519
        lda #$00
        sta a:DAT_051a
        lda #$0F
        sta a:DAT_051b
        lda #$30
        sta a:DAT_03cc
        jsr FUN_PRG4__9f30
        lda z:DAT_00b2
        sec
        sbc #$50
        sta a:DAT_0384
        lda #$00
        sta a:DAT_038c
        rts
DAT_PRG4__a1bf:
        .byte $14, $0F, $19, $0A


;============================================================================
; FUN_PRG4__a1c3
;============================================================================
; FUN_PRG4__a1c3 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a1c3:
        jsr FUN_PRG4__a1d4
        bit a:DAT_034c
        bvc LAB_PRG4__a23b
        ldx a:DAT_0344
        dec $0259,X
        jmp FUN_PRG4__af7b


;============================================================================
; FUN_PRG4__a1d4
;============================================================================
; FUN_PRG4__a1d4 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a1d4:
        lda a:DAT_0394
        and #$7F
        jsr $C209
        .word FUN_PRG4__a1e8
        .word FUN_PRG4__a217
        .word FUN_PRG4__a23c
        .word FUN_PRG4__a250
        .word FUN_PRG4__a270
        .word FUN_PRG4__a279


;============================================================================
; FUN_PRG4__a1e8
;============================================================================
; FUN_PRG4__a1e8 (size 67)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a1e8:
        dec a:DAT_03cc
        beq LAB_PRG4__a200
        ldy #$00
        lda a:DAT_03cc
        cmp #$1C
        bcc LAB_PRG4__a1fc
        and #$04
        beq LAB_PRG4__a1fc
        ldy #$07
LAB_PRG4__a1fc:
        sty a:DAT_0354
        rts
LAB_PRG4__a200:
        lda #$20
        sta a:DAT_0519
        lda #$00
        sta a:DAT_051a
        lda #$0E
        sta a:DAT_0354
        inc a:DAT_0394
        ldx #$00
        jmp LAB_PRG4__9f1c


;============================================================================
; FUN_PRG4__a217
;============================================================================
; FUN_PRG4__a217 (size 37)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a217:
        ldx #$00
        lda #$08
        jsr FUN_PRG4__afe7
        lda #$A0
        cmp a:DAT_0384
        bcs LAB_PRG4__a23b
        sta a:DAT_0384
        inc a:DAT_0394
        ldx z:ActiveCharIdx
        lda $A1BF,X
        sta z:DAT_00a7
        lda #$5A
        sta z:DAT_00bc
        lda #$49
        jsr $C290
LAB_PRG4__a23b:
        rts


;============================================================================
; FUN_PRG4__a23c
;============================================================================
; FUN_PRG4__a23c (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a23c:
        lda z:DAT_00bc
        bne LAB_PRG4__a23b
        inc a:DAT_0394
        lda z:DAT_00a7
        bne LAB_PRG4__a23b
        jsr FUN_PRG4__ac38
        lda #$85
        sta a:DAT_0394
        rts


;============================================================================
; FUN_PRG4__a250
;============================================================================
; FUN_PRG4__a250 (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a250:
        ldx #$00
        lda a:DAT_03c4
        jsr FUN_PRG4__afe7
        lda #$D0
        cmp a:DAT_0384
        bcc LAB_PRG4__a23b
        sta a:DAT_0384
        inc a:DAT_0394
        lda #$10
        sta a:DAT_03cc
        lda a:DAT_c12d
        jmp $C25A


;============================================================================
; FUN_PRG4__a270
;============================================================================
; FUN_PRG4__a270 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a270:
        dec a:DAT_03cc
        bne LAB_PRG4__a23b
        inc a:DAT_0394
        rts


;============================================================================
; FUN_PRG4__a279
;============================================================================
; FUN_PRG4__a279 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a279:
        ldx #$00
        lda #$FE
        jmp FUN_PRG4__afd8


;============================================================================
; FUN_PRG4__a280
;============================================================================
; FUN_PRG4__a280 (size 59)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a280:
        lda a:PaletteMailbox0
        bne LAB_PRG4__a2ba
        ldx z:DAT_0010
        stx a:DAT_030f
        jsr FUN_PRG4__ade5
        lda #$00
        sta a:DAT_031d
        sta a:DAT_031b
        sta a:DAT_0329
        sta a:DAT_0311
        lda #$2A
        sta a:DAT_0319
        lda #$80
        sta a:DAT_032f
        sta a:DAT_0317
        sta a:DAT_0325
        lda z:DAT_002f
        sta a:DAT_0321
        lda z:DAT_0031
        sta a:DAT_0323
        lda z:DAT_0035
        sta a:DAT_0327
LAB_PRG4__a2ba:
        rts


;============================================================================
; FUN_PRG4__a2bb
;============================================================================
; FUN_PRG4__a2bb (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a2bb:
        jsr FUN_PRG4__a2cd
        lda a:DAT_023b
        bpl LAB_PRG4__a2cc
        ldx a:DAT_030f
        dec $0259,X
        jmp FUN_PRG4__ae34
LAB_PRG4__a2cc:
        rts


;============================================================================
; FUN_PRG4__a2cd
;============================================================================
; FUN_PRG4__a2cd (size 66)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a2cd:
        lda #$2A
        sta a:DAT_0319
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG4__a2cc
        lda z:DAT_003d
        and #$01
        beq LAB_PRG4__a2e3
        ldy #$01
        jsr FUN_PRG4__aef6
LAB_PRG4__a2e3:
        lda a:DAT_031b
        sta z:DAT_00c1
        lda a:DAT_031d
        clc
        adc #$40
        sta z:DAT_00c0
        lda #$80
        sta z:DAT_00c2
        lda #$0C
        sta z:DAT_00c3
        lda #$02
        sta z:DAT_0083
        lda #$80
        sta z:DAT_0082
        lda a:DAT_c13d
        jsr $C251
        bcs LAB_PRG4__a309
        rts
LAB_PRG4__a309:
        lda a:DAT_c13d
        jmp $C25A


;============================================================================
; FUN_PRG4__a30f
;============================================================================
; FUN_PRG4__a30f (size 82)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a30f:
        ldx #$08
        lda z:ScriptOffset
        cmp #$04
        beq LAB_PRG4__a322
        cmp #$05
        bne LAB_PRG4__a321
        lda z:DAT_00b0
        cmp #$03
        bcc LAB_PRG4__a322
LAB_PRG4__a321:
        inx
LAB_PRG4__a322:
        stx a:PaletteMailbox2
        jsr FUN_PRG4__9d7d
        lda #$08
        jsr $C269
        lda a:PaletteMailbox0
        cmp #$1C
        bne LAB_PRG4__a33f
        lda #$00
        sta a:PaletteMailbox0
        sta a:DAT_0317
        sta a:DAT_0319
LAB_PRG4__a33f:
        lda #$80
        sta a:DAT_043f
        lda #$00
        sta a:DAT_04af
        sta a:DAT_04bf
        lda a:ChrBankShadow6
        cmp #$64
        beq LAB_PRG4__a360
        cmp #$6A
        beq LAB_PRG4__a360
        ldy #$64
        sty a:ChrBankShadow6
        iny
        sty a:ChrBankShadow7
LAB_PRG4__a360:
        rts


;============================================================================
; FUN_PRG4__a361
;============================================================================
; FUN_PRG4__a361 (size 55)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a361:
        bit a:DAT_043f
        bvs LAB_PRG4__a395
        lda a:DAT_04bf
        bne LAB_PRG4__a390
        lda z:DAT_00b6
        and #$10
        bne FUN_PRG4__a398
        lda #$1E
        sta a:DAT_04bf
        lda z:DAT_00ae
        sta a:DAT_0467
        lda z:DAT_00b0
        sta a:DAT_046f
        lda z:DAT_00b2
        sta a:DAT_0477
        lda z:DAT_00b4
        sta a:DAT_047f
        lda #$0D
        sta a:DAT_0447
LAB_PRG4__a38f:
        rts
LAB_PRG4__a390:
        dec a:DAT_04bf
        bne LAB_PRG4__a38f
LAB_PRG4__a395:
        jmp FUN_PRG4__affd


;============================================================================
; FUN_PRG4__a398
;============================================================================
; FUN_PRG4__a398 (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a398:
        ldx z:DAT_00b6
        bpl LAB_PRG4__a39f
        inc a:DAT_04af
LAB_PRG4__a39f:
        inc a:DAT_04af
        lda a:DAT_04af
        cmp #$1E
        bcc LAB_PRG4__a38f
        lda #$00
        sta a:DAT_04af
        lda a:DAT_c145
        ldx a:PaletteMailbox2
        cpx #$08
        beq LAB_PRG4__a3bb
        lda a:DAT_c14d
LAB_PRG4__a3bb:
        jmp $C25A


;============================================================================
; FUN_PRG4__a3be
;============================================================================
; FUN_PRG4__a3be (size 48)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a3be:
        lda a:PaletteMailbox0
        beq LAB_PRG4__a3c4
        rts
LAB_PRG4__a3c4:
        ldx z:DAT_0010
        stx a:DAT_030f
        jsr FUN_PRG4__ade5
        lda #$00
        sta a:DAT_031d
        sta a:DAT_0329
        sta a:DAT_0333
        lda a:DAT_02aa
        sta a:DAT_0325
        lda a:DAT_02a9
        sta a:DAT_0327
        lda z:RngState
        and #$1F
        clc
        adc #$1E
        sta a:DAT_0337
        rts
DAT_PRG4__a3ee:
        .byte $08, $08, $08, $08, $08, $08, $08, $08
        .byte $08, $08, $08, $08, $08, $08, $08, $08
        .byte $08, $08, $08, $08, $FE, $FE, $FE, $FE
        .byte $FE, $FE, $FE, $FE, $00, $00, $00, $00
DAT_PRG4__a40e:
        .byte $10, $10, $10, $10, $10, $08, $08, $08
        .byte $08, $08, $08, $08, $08, $08, $08, $08
        .byte $F8, $F8, $F8, $F8, $F8, $F8, $F8, $F8
        .byte $FC, $FC, $FC, $FC, $00, $00, $00, $00


;============================================================================
; FUN_PRG4__a42e
;============================================================================
; FUN_PRG4__a42e (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a42e:
        lda a:DAT_0329
        jsr $C209
        .word FUN_PRG4__a43e
        .word FUN_PRG4__a477
        .word FUN_PRG4__a496
        .word FUN_PRG4__a4cc
        .word FUN_PRG4__a4f9


;============================================================================
; FUN_PRG4__a43e
;============================================================================
; FUN_PRG4__a43e (size 57)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a43e:
        dec a:DAT_0337
        bne LAB_PRG4__a476
        lda z:DAT_00ae
        clc
        adc #$40
        sta a:DAT_0321
        lda z:DAT_00b0
        adc #$00
        sta a:DAT_0323
        lda #$26
        sta a:DAT_0319
        lda #$80
        sta a:DAT_0317
        lda z:RngState
        and #$07
        cmp #$03
        bcc LAB_PRG4__a473
        lda z:RngState
        lsr
        lsr
        lsr
        lsr
        clc
        adc #$10
        sta a:DAT_0333
        inc a:DAT_0329
LAB_PRG4__a473:
        inc a:DAT_0329
LAB_PRG4__a476:
        rts


;============================================================================
; FUN_PRG4__a477
;============================================================================
; FUN_PRG4__a477 (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a477:
        bit a:DAT_0317
        bvc LAB_PRG4__a47f


;============================================================================
; thunk_FUN_PRG4__ae34
;============================================================================
; thunk_FUN_PRG4__ae34 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

thunk_FUN_PRG4__ae34:
        jmp FUN_PRG4__ae34
LAB_PRG4__a47f:
        jsr $C254
        bcs thunk_FUN_PRG4__ae34
LAB_PRG4__a484:
        lda z:FrameCounterLo
        and #$0C
        lsr
        lsr
        clc
        adc #$26
        sta a:DAT_0319
        lda #$4E
        jsr $C290
        rts


;============================================================================
; FUN_PRG4__a496
;============================================================================
; FUN_PRG4__a496 (size 54)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a496:
        bit a:DAT_0317
        bvs thunk_FUN_PRG4__ae34
        jsr $C254
        lda a:DAT_0204
        cmp a:DAT_0333
        bcs LAB_PRG4__a484
        lda #$1F
        sta a:DAT_0337
        lda z:RngState
        and #$06
        beq LAB_PRG4__a4b4
        inc a:DAT_0329
LAB_PRG4__a4b4:
        inc a:DAT_0329
        lda #$57
        jsr $C290
        lda #$22
        sta a:DAT_0319
        lda #$0C
        sta a:PaletteMailbox0
        sta a:DAT_02af
        jmp $C257


;============================================================================
; FUN_PRG4__a4cc
;============================================================================
; FUN_PRG4__a4cc (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a4cc:
        bit a:DAT_0317
        bvs thunk_FUN_PRG4__ae34
        lda a:DAT_0337
        bne FUN_PRG4__a4d9
        jmp thunk_FUN_PRG4__ae34


;============================================================================
; FUN_PRG4__a4d9
;============================================================================
; FUN_PRG4__a4d9 (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a4d9:
        dec a:DAT_0337
        ldx #$22
        cmp #$1E
        bcs LAB_PRG4__a4f5
        ldx #$00
        cmp #$1C
        bne LAB_PRG4__a4f5
        inc a:DAT_0329
        lda z:DAT_00ae
        sta a:DAT_0321
        lda z:DAT_00b0
        sta a:DAT_0323
LAB_PRG4__a4f5:
        stx a:DAT_0319
        rts


;============================================================================
; FUN_PRG4__a4f9
;============================================================================
; FUN_PRG4__a4f9 (size 87)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a4f9:
        bit a:DAT_0317
        bvs LAB_PRG4__a503
        lda a:DAT_0337
        bne LAB_PRG4__a506
LAB_PRG4__a503:
        jmp thunk_FUN_PRG4__ae34
LAB_PRG4__a506:
        dec a:DAT_0337
        tax
        ldy $A3EE,X
        lda z:ScriptOffset
        cmp #$02
        bne LAB_PRG4__a516
        ldy $A40E,X
LAB_PRG4__a516:
        tya
        jsr FUN_PRG4__af14
        lda #$22
        cpx #$1C
        bcs LAB_PRG4__a531
        lda #$23
        cpx #$14
        bcs LAB_PRG4__a531
        ldx #$24
        lda a:DAT_0337
        and #$04
        bne LAB_PRG4__a530
        inx
LAB_PRG4__a530:
        txa
LAB_PRG4__a531:
        sta a:DAT_0319
        jsr $C260
        bcc LAB_PRG4__a54f
        lda a:DAT_031b
        cmp z:TargetDiffX
        lda #$80
        bcc LAB_PRG4__a543
        lsr
LAB_PRG4__a543:
        sta z:DAT_0082
        lda #$02
        sta z:DAT_0083
        lda a:$C165
        jmp $C251
LAB_PRG4__a54f:
        rts
DAT_PRG4__a550:
        .byte $02, $04, $04, $04, $04, $04, $02, $00
        .byte $FE, $FC, $FC, $FC, $FC, $FC, $FE
DAT_PRG4__a55f:
        .byte $00


;============================================================================
; FUN_PRG4__a560
;============================================================================
; FUN_PRG4__a560 (size 69)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a560:
        lda a:PaletteMailbox0
        bne LAB_PRG4__a5a4
        lda a:DAT_02a6
        bne LAB_PRG4__a5a4
        jsr FUN_PRG4__ade5
        lda #$00
        sta a:DAT_031d
        lda #$80
        sta a:DAT_0317
        lda z:DAT_00b2
        sta a:DAT_0325
        lda z:DAT_00b4
        sta a:DAT_0327
        ldy #$E0
        jsr FUN_PRG4__af17
        lda z:RngState
        and #$07
        sta a:DAT_0329
        and #$01
        sta a:DAT_0200
        jsr FUN_PRG4__840e
        lda z:SnapPosXLo
        sta a:DAT_0321
        lda z:SnapPosXHi
        sta a:DAT_0323
        lda #$00
        sta a:DAT_0337
LAB_PRG4__a5a4:
        rts


;============================================================================
; FUN_PRG4__a5a5
;============================================================================
; FUN_PRG4__a5a5 (size 72)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a5a5:
        bit a:DAT_0317
        bvc LAB_PRG4__a5b6
        lda z:RngState
        and #$1F
        adc #$10
        sta a:DAT_02a6
        jmp FUN_PRG4__ae34
LAB_PRG4__a5b6:
        lda a:DAT_0329
        bmi LAB_PRG4__a5d5
        lda z:FrameCounterLo
        and #$0F
        bne LAB_PRG4__a5c6
        lda #$45
        jsr $C290
LAB_PRG4__a5c6:
        lda a:DAT_0329
        lsr
        jsr $C209
        .word FUN_PRG4__a68d
        .word FUN_PRG4__a66c
        .word FUN_PRG4__a5f5
        .word FUN_PRG4__a5f5
LAB_PRG4__a5d5:
        lda a:DAT_0337
        beq LAB_PRG4__a5e3
        dec a:DAT_0337
        lda #$32
        sta a:DAT_0319
        rts
LAB_PRG4__a5e3:
        ldy #$06
        jsr FUN_PRG4__af27
        ldy #$33
        lda z:FrameCounterLo
        and #$04
        beq LAB_PRG4__a5f1
        iny
LAB_PRG4__a5f1:
        sty a:DAT_0319
        rts


;============================================================================
; FUN_PRG4__a5f5
;============================================================================
; FUN_PRG4__a5f5 (size 119)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a5f5:
        lda a:DAT_0337
        bne LAB_PRG4__a637
        lda a:DAT_0329
        ror
        bcs LAB_PRG4__a608
        jsr $C254
        bcc LAB_PRG4__a60d
LAB_PRG4__a605:
        jmp FUN_PRG4__a68d
LAB_PRG4__a608:
        jsr $C254
        bcc LAB_PRG4__a605
LAB_PRG4__a60d:
        lda a:DAT_0204
        cmp #$40
        bcc LAB_PRG4__a605
        lda a:DAT_0329
        eor #$01
        sta a:DAT_0329
        lda a:DAT_031d
        clc
        adc #$20
        sec
        sbc z:TargetDiffY
        sta a:DAT_032f
        bpl LAB_PRG4__a62f
        eor #$FF
        tay
        iny
        tya
LAB_PRG4__a62f:
        lsr
        lsr
        sta a:DAT_0337
        inc a:DAT_0337
LAB_PRG4__a637:
        dec a:DAT_0337
        ldy #$FC
        bit a:DAT_032f
        bpl LAB_PRG4__a643
        ldy #$04
LAB_PRG4__a643:
        jsr FUN_PRG4__af14
        lda z:SceneId
        cmp #$01
        bne LAB_PRG4__a65d
        lda a:DAT_0327
        cmp #$03
        bcc LAB_PRG4__a65d
        lda #$02
        sta a:DAT_0327
        lda #$E0
        sta a:DAT_0325
LAB_PRG4__a65d:
        ldy #$30
        lda a:DAT_0337
        and #$02
        bne LAB_PRG4__a668
        ldy #$31
LAB_PRG4__a668:
        sty a:DAT_0319
        rts


;============================================================================
; FUN_PRG4__a66c
;============================================================================
; FUN_PRG4__a66c (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a66c:
        dec a:DAT_0337
        bpl LAB_PRG4__a676
        lda #$0F
        sta a:DAT_0337
LAB_PRG4__a676:
        lda #$30
        ldx a:DAT_0337
        cpx #$08
        bcc LAB_PRG4__a681
        lda #$31
LAB_PRG4__a681:
        sta a:DAT_0319
        ldy $A550,X
        jsr FUN_PRG4__af14
        jmp LAB_PRG4__a692


;============================================================================
; FUN_PRG4__a68d
;============================================================================
; FUN_PRG4__a68d (size 68)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a68d:
        lda #$30
        sta a:DAT_0319
LAB_PRG4__a692:
        ldy #$04
        lda a:DAT_0329
        ror
        bcc LAB_PRG4__a69c
        ldy #$FC
LAB_PRG4__a69c:
        jsr FUN_PRG4__aed5
        lda a:DAT_0329
        bmi LAB_PRG4__a6e3
        lda a:DAT_031d
        sta z:DAT_00c0
        lda a:DAT_031b
        sta z:DAT_00c1
        lda #$10
        sta z:DAT_00c2
        sta z:DAT_00c3
        lda a:PaletteMailbox0
        jsr $C24B
        bcs FUN_PRG4__a6d1
        lda a:DAT_0329
        ror
        lda #$80
        bcc LAB_PRG4__a6c5
        lsr
LAB_PRG4__a6c5:
        sta z:DAT_0082
        lda #$00
        sta z:DAT_0083
        lda a:$C175
        jmp $C251


;============================================================================
; FUN_PRG4__a6d1
;============================================================================
; FUN_PRG4__a6d1 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a6d1:
        lda #$46
        jsr $C290
        lda #$04
        sta a:DAT_0337
        lda a:DAT_0329
        ora #$80
        sta a:DAT_0329
LAB_PRG4__a6e3:
        rts


;============================================================================
; FUN_PRG4__a6e4
;============================================================================
; FUN_PRG4__a6e4 (size 48)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a6e4:
        lda a:PaletteMailbox1
        bne LAB_PRG4__a713
        jsr FUN_PRG4__af6a
        lda #$00
        sta a:DAT_0364
        lda #$80
        sta a:DAT_034c
        lda a:DAT_02aa
        sta a:DAT_0384
        lda a:DAT_02a9
        sta a:DAT_038c
        lda a:DAT_02ac
        sta a:DAT_0374
        lda a:DAT_02ab
        sta a:DAT_037c
        lda #$08
        sta a:DAT_0354
LAB_PRG4__a713:
        rts


;============================================================================
; FUN_PRG4__a714
;============================================================================
; FUN_PRG4__a714 (size 37)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a714:
        bit a:DAT_034c
        bvc LAB_PRG4__a71c
        jmp FUN_PRG4__af7b
LAB_PRG4__a71c:
        lda z:DAT_00b6
        and #$02
        bne LAB_PRG4__a713
        lda z:DAT_00b2
        cmp #$48
        bne LAB_PRG4__a713
        lda z:DAT_00b4
        bne LAB_PRG4__a713
        lda #$18
        sta a:ScriptPosMirror
        lda #$45
        sta a:DAT_0209
        jmp $C278


;============================================================================
; FUN_PRG4__a739
;============================================================================
; FUN_PRG4__a739 (size 82)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a739:
        lda a:PaletteMailbox1
        bne LAB_PRG4__a78a
        jsr FUN_PRG4__af6a
        lda #$00
        sta a:DAT_0364
        lda #$80
        sta a:DAT_034c
        lda z:RngState
        and #$03
        sta a:DAT_0394
        lda a:DAT_02aa
        sta a:DAT_0384
        lda a:DAT_02a9
        sta a:DAT_038c
        lda #$1E
        sta a:DAT_03cc
        bit z:RngState
        bmi LAB_PRG4__a779
        lda z:DAT_00ae
        and #$E0
        clc
        adc #$20
        sta a:DAT_0374
        lda z:DAT_00b0
        adc #$00
        sta a:DAT_037c
        rts
LAB_PRG4__a779:
        lda z:DAT_00ae
        and #$E0
        sec
        sbc #$20
        sta a:DAT_0374
        lda z:DAT_00b0
        sbc #$00
        sta a:DAT_037c
LAB_PRG4__a78a:
        rts
LAB_PRG4__a78b:
        jmp FUN_PRG4__af7b


;============================================================================
; FUN_PRG4__a78e
;============================================================================
; FUN_PRG4__a78e (size 96)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a78e:
        bit a:DAT_034c
        bvs LAB_PRG4__a78b
        dec a:DAT_03cc
        beq LAB_PRG4__a78b
        ldy #$00
        lda a:DAT_0394
        bne LAB_PRG4__a7e6
        ldy #$1F
        lda a:DAT_03cc
        cmp #$19
        bne LAB_PRG4__a7b0
        lda #$48
        jsr $C290
        jmp LAB_PRG4__a7e6
LAB_PRG4__a7b0:
        bcs LAB_PRG4__a7e6
        lda a:DAT_035c
        sta z:DAT_00c1
        lda a:DAT_0364
        sta z:DAT_00c0
        lda #$30
        sta z:DAT_00c2
        lda #$08
        sta z:DAT_00c3
        lda z:TargetDiffX
        cmp z:DAT_00c1
        lda #$40
        bcc LAB_PRG4__a7cd
        asl
LAB_PRG4__a7cd:
        sta z:DAT_0082
        lda a:$C195
        jsr $C251
        ldy #$27
        lda a:DAT_03cc
        cmp #$14
        bcs LAB_PRG4__a7e6
        iny
        lda z:FrameCounterLo
        and #$04
        bne LAB_PRG4__a7e6
        iny
LAB_PRG4__a7e6:
        tya
        sta a:DAT_0354
        rts


;============================================================================
; FUN_PRG4__a7eb
;============================================================================
; FUN_PRG4__a7eb (size 111)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a7eb:
        inc a:DAT_0252
        lda a:PaletteMailbox2
        bne LAB_PRG4__a859
        jsr FUN_PRG4__b00b
        ldy #$00
        lda z:ScriptOffset
        cmp #$06
        beq LAB_PRG4__a819
        ldy #$08
        cmp #$15
        beq LAB_PRG4__a819
        ldy #$02
        cmp #$0C
        bne LAB_PRG4__a819
        ldy #$04
        lda z:DAT_00b2
        sec
        sbc #$78
        lda z:DAT_00b4
        sbc #$03
        bcc LAB_PRG4__a819
        ldy #$06
LAB_PRG4__a819:
        ldx $A85A,Y
        stx a:DAT_043a
        lda $A85B,Y
        tay
LAB_PRG4__a823:
        lda $A864,Y
        sta $0467,X
        lda $A865,Y
        sta $046F,X
        lda $A866,Y
        sta $0477,X
        lda $A867,Y
        sta $047F,X
        lda $A868,Y
        sta $0487,X
        lda $A869,Y
        sta $04BF,X
        lda #$17
        sta $0447,X
        lda #$80
        sta $043F,X
        tya
        clc
        adc #$06
        tay
        dex
        bpl LAB_PRG4__a823
LAB_PRG4__a859:
        rts
DAT_PRG4__a85a:
        .byte $04
DAT_PRG4__a85b:
        .byte $00
DAT_PRG4__a85c:
        .byte $04
DAT_PRG4__a85d:
        .byte $12
DAT_PRG4__a85e:
        .byte $05
DAT_PRG4__a85f:
        .byte $30
DAT_PRG4__a860:
        .byte $05
DAT_PRG4__a861:
        .byte $54
DAT_PRG4__a862:
        .byte $00
DAT_PRG4__a863:
        .byte $78
DAT_PRG4__a864:
        .byte $30
DAT_PRG4__a865:
        .byte $01
DAT_PRG4__a866:
        .byte $A0
DAT_PRG4__a867:
        .byte $00
DAT_PRG4__a868:
        .byte $01
DAT_PRG4__a869:
        .byte $08, $80, $01, $90, $00, $00, $10, $E0
        .byte $01, $C0, $00, $00, $18
DAT_PRG4__a876:
        .byte $40
DAT_PRG4__a877:
        .byte $02
DAT_PRG4__a878:
        .byte $B0
DAT_PRG4__a879:
        .byte $00
DAT_PRG4__a87a:
        .byte $01
DAT_PRG4__a87b:
        .byte $08, $90, $02, $A0, $00, $00, $10, $F0
        .byte $02, $90, $00, $00, $18, $50, $03, $C0
        .byte $00, $01, $08, $B0, $03, $B0, $00, $00
        .byte $10
DAT_PRG4__a894:
        .byte $C0
DAT_PRG4__a895:
        .byte $00
DAT_PRG4__a896:
        .byte $30
DAT_PRG4__a897:
        .byte $01
DAT_PRG4__a898:
        .byte $80
DAT_PRG4__a899:
        .byte $08, $60, $00, $80, $01, $81, $10, $80
        .byte $00, $D0, $01, $80, $18, $A0, $00, $40
        .byte $02, $81, $08, $40, $00, $90, $02, $80
        .byte $10, $B0, $00, $D0, $02, $81, $18
DAT_PRG4__a8b8:
        .byte $C0
DAT_PRG4__a8b9:
        .byte $00
DAT_PRG4__a8ba:
        .byte $30
DAT_PRG4__a8bb:
        .byte $04
DAT_PRG4__a8bc:
        .byte $80
DAT_PRG4__a8bd:
        .byte $08
DAT_PRG4__a8be:
        .byte $60
DAT_PRG4__a8bf:
        .byte $00
DAT_PRG4__a8c0:
        .byte $80
DAT_PRG4__a8c1:
        .byte $04
DAT_PRG4__a8c2:
        .byte $81
DAT_PRG4__a8c3:
        .byte $10, $80, $00, $D0, $04, $80, $18, $A0
        .byte $00, $40, $05, $81, $08, $40, $00, $90
        .byte $05, $80, $10, $B0, $00, $D0, $05, $81
        .byte $18
DAT_PRG4__a8dc:
        .byte $80
DAT_PRG4__a8dd:
        .byte $00
DAT_PRG4__a8de:
        .byte $A0
DAT_PRG4__a8df:
        .byte $03
DAT_PRG4__a8e0:
        .byte $04
DAT_PRG4__a8e1:
        .byte $00


;============================================================================
; FUN_PRG4__a8e2
;============================================================================
; FUN_PRG4__a8e2 (size 86)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a8e2:
        lda a:DAT_0252
        bne LAB_PRG4__a8ea
        jmp FUN_PRG4__affd
LAB_PRG4__a8ea:
        ldx #$00
        lda z:ScriptOffset
        cmp #$15
        bne LAB_PRG4__a8f3
        rts
LAB_PRG4__a8f3:
        ldx #$04
        lda z:ScrollXLimit
        bne LAB_PRG4__a8fa
        inx
LAB_PRG4__a8fa:
        lda #$80
        sta $043F,X
        dec $04BF,X
        bpl LAB_PRG4__a911
        lda #$20
        sta $04BF,X
        lda $0487,X
        eor #$01
        sta $0487,X
LAB_PRG4__a911:
        lda $0487,X
        bmi LAB_PRG4__a927
        lda $0487,X
        ror
        lda #$01
        bcc LAB_PRG4__a920
        lda #$FF
LAB_PRG4__a920:
        jsr FUN_PRG4__b01c
        dex
        bpl LAB_PRG4__a8fa
        rts
LAB_PRG4__a927:
        lda $0487,X
        ror
        lda #$01
        bcc LAB_PRG4__a931
        lda #$FF
LAB_PRG4__a931:
        jsr FUN_PRG4__b040
        dex
        bpl LAB_PRG4__a8fa
        rts
        .byte $12, $13, $14, $15
DAT_PRG4__a93c:
        .byte $A0
DAT_PRG4__a93d:
        .byte $00
DAT_PRG4__a93e:
        .byte $40
DAT_PRG4__a93f:
        .byte $02
DAT_PRG4__a940:
        .byte $B8
DAT_PRG4__a941:
        .byte $03
DAT_PRG4__a942:
        .byte $E0
DAT_PRG4__a943:
        .byte $08
DAT_PRG4__a944:
        .byte $A0
DAT_PRG4__a945:
        .byte $00
DAT_PRG4__a946:
        .byte $E0
DAT_PRG4__a947:
        .byte $04, $5C, $22, $54, $A9, $04, $0A, $5C
        .byte $22, $00, $C0, $04, $0A, $F9, $FA, $F9
        .byte $FA, $C0, $C1, $C0, $C1, $B0, $B1, $B0
        .byte $B1, $C0, $C1, $C0, $C1, $B0, $B1, $B0
        .byte $B1, $C0, $C1, $C0, $C1, $B0, $B1, $B0
        .byte $B1, $C0, $C1, $C0, $C1, $B0, $B1, $B0
        .byte $B1, $C0, $C1, $C0, $C1


;============================================================================
; FUN_PRG4__a97c
;============================================================================
; FUN_PRG4__a97c (size 81)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a97c:
        lda a:PaletteMailbox1
        bne LAB_PRG4__a9cc
        jsr FUN_PRG4__af6a
        ldy #$00
        lda z:ScriptOffset
        cmp #$0A
        bne LAB_PRG4__a9a4
        ldy #$08
        bne LAB_PRG4__a9a4
LAB_PRG4__a990:
        lda a:PaletteMailbox1
        bne LAB_PRG4__a9cc
        jsr FUN_PRG4__af6a
        ldx z:DAT_0010
        stx a:DAT_0344
        lda #$16
        sta a:PaletteMailbox1
        ldy #$04
LAB_PRG4__a9a4:
        lda $A93C,Y
        sta a:DAT_0384
        lda $A93D,Y
        sta a:DAT_038c
        lda $A93E,Y
        sta a:DAT_0374
        lda $A93F,Y
        sta a:DAT_037c
        lda #$80
        sta a:DAT_034c
        lda #$00
        sta a:DAT_03cc
        sta a:DAT_0394
        sta a:DAT_0354
LAB_PRG4__a9cc:
        rts


;============================================================================
; FUN_PRG4__a9cd
;============================================================================
; FUN_PRG4__a9cd (size 68)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__a9cd:
        lda a:DAT_0394
        bpl LAB_PRG4__a9ea
        ldx a:DAT_0344
        dec $0259,X
        lda #$58
        jsr $C290
        lda #$59
        jsr $C290
        lda #$5A
        jsr $C290
        jmp FUN_PRG4__af7b
LAB_PRG4__a9ea:
        lda z:SceneId
        cmp #$01
        beq LAB_PRG4__aa00
        lda a:DAT_0394
        jsr $C209
        .word FUN_PRG4__aa94
        .word FUN_PRG4__aa94
        .word FUN_PRG4__aa8f
        .word FUN_PRG4__aa8f
        .word FUN_PRG4__aa6e
LAB_PRG4__aa00:
        bit a:DAT_034c
        bvc LAB_PRG4__aa15
        lda #$00
        sta a:DAT_0253
        lda #$01
        ldx a:DAT_0344
        sta $0259,X
        jmp FUN_PRG4__af7b
LAB_PRG4__aa15:
        lda a:DAT_0394
        jsr $C209
        .word FUN_PRG4__aa65
        .word FUN_PRG4__aa65
        .word FUN_PRG4__aa56
        .word FUN_PRG4__aa65
        .word FUN_PRG4__aa25


;============================================================================
; FUN_PRG4__aa25
;============================================================================
; FUN_PRG4__aa25 (size 49)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aa25:
        lda a:DAT_03cc
        beq LAB_PRG4__aa31
        cmp #$10
        beq LAB_PRG4__aa32
        dec a:DAT_03cc
LAB_PRG4__aa31:
        rts
LAB_PRG4__aa32:
        lda #$48
        sta z:GameStateTablePtr
        lda #$A9
        sta z:GameStateTablePtrHi
        lda #$02
        sta z:AudioMode
        lda #$00
        jsr $C224
        jsr FUN_PRG4__ab13
        lda #$13
        sta a:DAT_0354
        lda #$68
        jsr $C290
        inc a:DAT_0253
        jmp LAB_PRG4__aa6a


;============================================================================
; FUN_PRG4__aa56
;============================================================================
; FUN_PRG4__aa56 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aa56:
        lda a:DAT_03cc
        cmp #$03
        bne FUN_PRG4__aa65
        lda #$12
        sta a:DAT_0354
        jmp LAB_PRG4__aa6a


;============================================================================
; FUN_PRG4__aa65
;============================================================================
; FUN_PRG4__aa65 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aa65:
        lda a:DAT_03cc
        beq LAB_PRG4__aada
LAB_PRG4__aa6a:
        dec a:DAT_03cc
        rts


;============================================================================
; FUN_PRG4__aa6e
;============================================================================
; FUN_PRG4__aa6e (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aa6e:
        dec a:DAT_03cc
        beq LAB_PRG4__aa86
        lda #$11
        sta a:DAT_0354
        lda a:DAT_03cc
        cmp #$08
        bcs LAB_PRG4__aa8e
        ldx #$00
        lda #$06
        jmp FUN_PRG4__afe7
LAB_PRG4__aa86:
        lda a:DAT_0394
        ora #$80
        sta a:DAT_0394
LAB_PRG4__aa8e:
        rts


;============================================================================
; FUN_PRG4__aa8f
;============================================================================
; FUN_PRG4__aa8f (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aa8f:
        lda #$10
        sta a:DAT_0354


;============================================================================
; FUN_PRG4__aa94
;============================================================================
; FUN_PRG4__aa94 (size 117)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aa94:
        lda a:DAT_0374
        sec
        sbc z:DAT_00ae
        lda a:DAT_037c
        sbc z:DAT_00b0
        bcs LAB_PRG4__aaae
        lda a:DAT_0374
        sta z:DAT_00ae
        lda a:DAT_037c
        sta z:DAT_00b0
        jsr FUN_PRG4__ab09
LAB_PRG4__aaae:
        lda a:DAT_0317
        beq LAB_PRG4__aad1
        lda a:DAT_0374
        sec
        sbc a:DAT_0321
        lda a:DAT_037c
        sbc a:DAT_0323
        bcs LAB_PRG4__aad1
        lda a:DAT_0374
        sta a:DAT_0321
        lda a:DAT_037c
        sta a:DAT_0323
        jsr FUN_PRG4__ab09
LAB_PRG4__aad1:
        lda a:DAT_03cc
        beq LAB_PRG4__aada
        dec a:DAT_03cc
        rts
LAB_PRG4__aada:
        lda a:DAT_0364
        sta z:DAT_00c0
        lda a:DAT_035c
        clc
        adc #$10
        sta z:DAT_00c1
        lda #$08
        sta z:DAT_00c2
        lda #$10
        sta z:DAT_00c3
        lda a:PaletteMailbox1
        jsr $C24B
        bcc LAB_PRG4__ab08
        lda #$03
        inc a:DAT_0394
        ldy a:DAT_0394
        cpy #$04
        bne LAB_PRG4__ab05
        lda #$10
LAB_PRG4__ab05:
        sta a:DAT_03cc
LAB_PRG4__ab08:
        rts


;============================================================================
; FUN_PRG4__ab09
;============================================================================
; FUN_PRG4__ab09 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ab09:
        lda #$66
        jsr $C290
        lda #$67
        jmp $C290


;============================================================================
; FUN_PRG4__ab13
;============================================================================
; FUN_PRG4__ab13 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ab13:
        ldx z:PpuCmdLength
        ldy #$00
LAB_PRG4__ab17:
        lda $AB2B,Y
        sta $0520,X
        inx
        iny
        cpy #$0C
        bne LAB_PRG4__ab17
        lda #$00
        sta $0520,X
        stx z:PpuCmdLength
        rts
DAT_PRG4__ab2b:
        .byte $01
DAT_PRG4__ab2c:
        .byte $23
        .byte $E7, $AF, $01, $23, $EF, $AA, $01, $23
        .byte $F7, $AA


;============================================================================
; FUN_PRG4__ab37
;============================================================================
; FUN_PRG4__ab37 (size 111)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ab37:
        lda a:PaletteMailbox0
        bne LAB_PRG4__aba5
        lda a:PaletteMailbox1
        cmp #$16
        bne LAB_PRG4__ab4e
        ldx a:DAT_0344
        lda #$00
        sta $0259,X
        jsr FUN_PRG4__af7b
LAB_PRG4__ab4e:
        lda a:DAT_02a6
        bne LAB_PRG4__aba5
        lda z:RngState
        and #$03
        beq LAB_PRG4__ab5f
        lda #$06
        sta a:DAT_02a6
        rts
LAB_PRG4__ab5f:
        ldx z:DAT_0010
        stx a:DAT_030f
        jsr FUN_PRG4__ade5
        lda #$00
        sta a:DAT_031d
        lda #$01
        sta a:DAT_0329
        lda z:DAT_0033
        sta a:DAT_0325
        lda z:DAT_0035
        sta a:DAT_0327
        inc a:DAT_0327
        ldy #$C0
        jsr FUN_PRG4__af17
        lda z:RngState
        and #$3F
        clc
        adc #$30
        adc z:DAT_00ae
        sta a:DAT_0321
        lda z:DAT_00b0
        adc #$00
        sta a:DAT_0323
        lda #$0B
        sta a:DAT_0319
        lda #$80
        sta a:DAT_0317
        lda #$1F
        sta a:DAT_0337
LAB_PRG4__aba5:
        rts
DAT_PRG4__aba6:
        .byte $08, $08, $08, $08, $08, $08, $08, $08
        .byte $08, $08, $08, $08, $08, $08, $08, $08
        .byte $08, $04, $04, $00, $FC, $FC, $F8, $F8
        .byte $F8, $F8, $F8, $F8, $F8, $F8, $F8, $F8
LAB_PRG4__abc6:
        lda #$0F
        sta a:DAT_02a6
        jmp FUN_PRG4__ae34


;============================================================================
; FUN_PRG4__abce
;============================================================================
; FUN_PRG4__abce (size 114)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__abce:
        bit a:DAT_0317
        bvs LAB_PRG4__abc6
        lda a:DAT_0329
        bmi LAB_PRG4__ac27
        lda a:DAT_0337
        beq LAB_PRG4__abc6
        dec a:DAT_0337
        tax
        ldy $ABA6,X
        jsr FUN_PRG4__af14
        ldy #$FE
        jsr FUN_PRG4__aed8
        lda a:DAT_031d
        sta z:DAT_00c0
        lda a:DAT_031b
        sta z:DAT_00c1
        lda #$10
        sta z:DAT_00c2
        lda #$0C
        sta z:DAT_00c3
        lda a:PaletteMailbox0
        jsr $C24B
        bcs LAB_PRG4__ac1c
        lda a:DAT_031b
        cmp z:TargetDiffX
        lda #$80
        bcc LAB_PRG4__ac10
        lsr
LAB_PRG4__ac10:
        sta z:DAT_0082
        lda #$02
        sta z:DAT_0083
        lda a:$C1BD
        jmp $C251
LAB_PRG4__ac1c:
        lda #$80
        sta a:DAT_0329
        lda #$08
        sta a:DAT_0337
        rts
LAB_PRG4__ac27:
        dec a:DAT_0337
        beq LAB_PRG4__abc6
        lda z:FrameCounterLo
        and #$02
        beq LAB_PRG4__ac34
        lda #$0B
LAB_PRG4__ac34:
        sta a:DAT_0319
        rts


;============================================================================
; FUN_PRG4__ac38
;============================================================================
; FUN_PRG4__ac38 (size 47)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ac38:
        jsr FUN_PRG4__b00b
        lda #$1F
        sta a:PaletteMailbox2
        lda z:DAT_00ae
        sta a:DAT_0467
        lda z:DAT_00b0
        sta a:DAT_046f
        lda z:DAT_00b4
        sta a:DAT_047f
        lda #$0F
        sta a:DAT_0447
        lda #$80
        sta a:DAT_043f
        lda z:DAT_00b2
        sec
        sbc #$48
        sta a:DAT_0477
        lda #$1E
        sta a:DAT_04bf
        rts


;============================================================================
; FUN_PRG4__ac67
;============================================================================
; FUN_PRG4__ac67 (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ac67:
        lda a:PaletteMailbox1
        cmp #$05
        beq LAB_PRG4__ac75
        ldx #$00
        lda #$FF
        jsr FUN_PRG4__b040
LAB_PRG4__ac75:
        bit a:DAT_043f
        bvs LAB_PRG4__ac80
        dec a:DAT_04bf
        beq LAB_PRG4__ac80
        rts
LAB_PRG4__ac80:
        lda #$60
        jsr $C290
        jsr $C266
        jmp FUN_PRG4__affd


;============================================================================
; FUN_PRG4__ac8b
;============================================================================
; FUN_PRG4__ac8b (size 74)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ac8b:
        lda a:PaletteMailbox0
        beq LAB_PRG4__ac97
        lda a:DAT_0329
        and #$60
        beq LAB_PRG4__ac99
LAB_PRG4__ac97:
        clc
        rts
LAB_PRG4__ac99:
        sta a:DAT_023f
        lda z:DAT_00c1
        sta z:DAT_00c5
        lda z:DAT_00c0
        sta z:DAT_00c4
        lda z:DAT_00c2
        sta z:DAT_00c6
        lda z:DAT_00c3
        sta z:DAT_00c7
        jsr $C248
        bcc LAB_PRG4__ac97
        jsr $C26C
        bcc LAB_PRG4__ac97
        lda z:DAT_00c1
        cmp z:DAT_00c5
        lda #$80
        bcc LAB_PRG4__acbf
        lsr
LAB_PRG4__acbf:
        sta a:DAT_032f
        lda #$10
        ora a:DAT_0317
        sta a:DAT_0317
        jsr FUN_PRG4__acd5
        lda a:DAT_023f
        jsr FUN_PRG4__85f5
        sec
        rts


;============================================================================
; FUN_PRG4__acd5
;============================================================================
; FUN_PRG4__acd5 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__acd5:
        lda #$08
        sta a:DAT_0335


;============================================================================
; FUN_PRG4__acda
;============================================================================
; FUN_PRG4__acda (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__acda:
        lda #$FF
        sta z:DAT_0049
        lda #$00
        sta a:DAT_032b
        sta z:DAT_0047
        sta z:DAT_0083
        lda a:DAT_030c
        sta z:DispatchTargetPtrHi
        rts
        .byte $A0, $00, $20, $54, $C2, $90, $02, $A0
        .byte $04, $A5, $B6, $6A, $90, $02, $C8, $C8
        .byte $AD, $29, $03, $6A, $90, $01, $C8, $60


;============================================================================
; FUN_PRG4__ad05
;============================================================================
; FUN_PRG4__ad05 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ad05:
        lda z:DAT_00ae
        sec
        sbc a:DAT_0321
        sta a:DAT_0204
        lda z:DAT_00b0
        sbc a:DAT_0323
        sta a:DAT_0205
        rts


;============================================================================
; FUN_PRG4__ad17
;============================================================================
; FUN_PRG4__ad17 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ad17:
        lda z:DAT_00b2
        sec
        sbc a:DAT_0325
        sta a:DAT_0206
        lda z:DAT_00b4
        sbc a:DAT_0327
        sta a:DAT_0207
        rts
        .byte $A5, $AE, $38, $ED, $74, $03, $8D, $04
        .byte $02, $A5, $B0, $ED, $7C, $03, $8D, $05
        .byte $02, $60


;============================================================================
; FUN_PRG4__ad3b
;============================================================================
; FUN_PRG4__ad3b (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ad3b:
        lda z:DAT_00b2
        sec
        sbc a:DAT_0384
        sta a:DAT_0206
        lda z:DAT_00b4
        sbc a:DAT_038c
        sta a:DAT_0207
        rts


;============================================================================
; FUN_PRG4__ad4d
;============================================================================
; FUN_PRG4__ad4d (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ad4d:
        ldx #$80
        jsr FUN_PRG4__ad05
        bcs LAB_PRG4__ad72
        lda a:DAT_0205
        eor #$FF
        sta a:DAT_0205
        lda a:DAT_0204
        eor #$FF
        clc
        adc #$01
        sta a:DAT_0204
        lda a:DAT_0205
        adc #$00
        sta a:DAT_0205
        ldx #$40
        clc
LAB_PRG4__ad72:
        rts


;============================================================================
; FUN_PRG4__ad73
;============================================================================
; FUN_PRG4__ad73 (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ad73:
        ldx #$20
        jsr FUN_PRG4__ad17
        bcs LAB_PRG4__ad98
        lda a:DAT_0207
        eor #$FF
        sta a:DAT_0207
        lda a:DAT_0206
        eor #$FF
        clc
        adc #$01
        sta a:DAT_0206
        lda a:DAT_0207
        adc #$00
        sta a:DAT_0207
        ldx #$10
        clc
LAB_PRG4__ad98:
        rts
        .byte $A2, $80, $20, $29, $AD, $B0, $1E, $AD
        .byte $05, $02, $49, $FF, $8D, $05, $02, $AD
        .byte $04, $02, $49, $FF, $18, $69, $01, $8D
        .byte $04, $02, $AD, $05, $02, $69, $00, $8D
        .byte $05, $02, $A2, $40, $18, $60


;============================================================================
; FUN_PRG4__adbf
;============================================================================
; FUN_PRG4__adbf (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__adbf:
        ldx #$20
        jsr FUN_PRG4__ad3b
        bcs LAB_PRG4__ade4
        lda a:DAT_0207
        eor #$FF
        sta a:DAT_0207
        lda a:DAT_0206
        eor #$FF
        clc
        adc #$01
        sta a:DAT_0206
        lda a:DAT_0207
        adc #$00
        sta a:DAT_0207
        ldx #$10
        clc
LAB_PRG4__ade4:
        rts


;============================================================================
; FUN_PRG4__ade5
;============================================================================
; FUN_PRG4__ade5 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ade5:
        lda a:DAT_02af
        sta a:PaletteMailbox0
        jsr FUN_PRG4__9d61
        jmp $C257


;============================================================================
; FUN_PRG4__adf1
;============================================================================
; FUN_PRG4__adf1 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__adf1:
        sta z:AttrStep
        lda a:DAT_0329
        and #$01
        ora z:AttrStep
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__adfe
;============================================================================
; FUN_PRG4__adfe (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__adfe:
        pha
        jsr FUN_PRG4__ae1c
        pla
        jsr $C236
        jmp FUN_PRG4__ae11


;============================================================================
; FUN_PRG4__ae09
;============================================================================
; FUN_PRG4__ae09 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae09:
        pha
        jsr FUN_PRG4__ae1c
        pla
        jsr $C233


;============================================================================
; FUN_PRG4__ae11
;============================================================================
; FUN_PRG4__ae11 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae11:
        lda a:DAT_0321
        sta z:SnapPosXLo
        lda a:DAT_0323
        sta z:SnapPosXHi
        rts


;============================================================================
; FUN_PRG4__ae1c
;============================================================================
; FUN_PRG4__ae1c (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae1c:
        lda a:DAT_0325
        sta z:SnapPosYLo
        lda a:DAT_0327
        sta z:SnapPosYHi
        rts


;============================================================================
; FUN_PRG4__ae27
;============================================================================
; FUN_PRG4__ae27 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae27:
        lda a:DAT_0329
        ror
        lda #$80
        bcc LAB_PRG4__ae30
        lsr
LAB_PRG4__ae30:
        sta a:DAT_032f
        rts


;============================================================================
; FUN_PRG4__ae34
;============================================================================
; FUN_PRG4__ae34 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae34:
        lda #$00
        sta a:PaletteMailbox0
        ldx #$01
LAB_PRG4__ae3b:
        sta $0317,X
        dex
        bpl LAB_PRG4__ae3b
        rts


;============================================================================
; FUN_PRG4__ae42
;============================================================================
; FUN_PRG4__ae42 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae42:
        jsr FUN_PRG4__ae09
        lda #$04
        sta a:DAT_023e
        ldx #$48
        jsr $C22A
        lda a:DAT_0239
        cmp #$01
        beq LAB_PRG4__ae58
        cmp #$02
LAB_PRG4__ae58:
        rts


;============================================================================
; FUN_PRG4__ae59
;============================================================================
; FUN_PRG4__ae59 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae59:
        jsr FUN_PRG4__ae09


;============================================================================
; FUN_PRG4__ae5c
;============================================================================
; FUN_PRG4__ae5c (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae5c:
        ldx #$42
        jsr $C22A
        lda a:DAT_0239
        cmp #$02
        beq LAB_PRG4__ae6a
        cmp #$03
LAB_PRG4__ae6a:
        rts


;============================================================================
; FUN_PRG4__ae6b
;============================================================================
; FUN_PRG4__ae6b (size 35)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae6b:
        lda a:DAT_0329
        and #$62
        bne LAB_PRG4__ae8c
        jsr FUN_PRG4__ae1c
        jsr FUN_PRG4__ae11
        lda #$F4
        clc
        adc z:SnapPosXLo
        sta z:SnapPosXLo
        lda z:SnapPosXHi
        adc #$FF
        sta z:SnapPosXHi
        jsr FUN_PRG4__ae5c
        beq LAB_PRG4__ae8c
        sec
        rts
LAB_PRG4__ae8c:
        clc
        rts


;============================================================================
; FUN_PRG4__ae8e
;============================================================================
; FUN_PRG4__ae8e (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ae8e:
        lda a:DAT_0329
        and #$62
        bne LAB_PRG4__ae8c
        jsr FUN_PRG4__ae1c
        jsr FUN_PRG4__ae11
        lda #$0C
        clc
        adc z:SnapPosXLo
        sta z:SnapPosXLo
        lda z:SnapPosXHi
        adc #$00
        sta z:SnapPosXHi
        jsr FUN_PRG4__ae5c
        beq LAB_PRG4__ae8c
        sec
        rts


;============================================================================
; FUN_PRG4__aeaf
;============================================================================
; FUN_PRG4__aeaf (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aeaf:
        lda a:DAT_0329
        and #$62
        bne LAB_PRG4__ae8c
        lda #$F4
        jsr FUN_PRG4__adfe
        jsr FUN_PRG4__ae5c
        beq LAB_PRG4__ae8c
        sec
        rts


;============================================================================
; FUN_PRG4__aec2
;============================================================================
; FUN_PRG4__aec2 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aec2:
        lda a:DAT_0329
        and #$62
        bne LAB_PRG4__ae8c
        lda #$0C
        jsr FUN_PRG4__ae09
        jsr FUN_PRG4__ae5c
        beq LAB_PRG4__ae8c
        sec
        rts


;============================================================================
; FUN_PRG4__aed5
;============================================================================
; FUN_PRG4__aed5 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aed5:
        tya
        bpl FUN_PRG4__aef6


;============================================================================
; FUN_PRG4__aed8
;============================================================================
; FUN_PRG4__aed8 (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aed8:
        lda a:DAT_0321
        sec
        sbc #$18
        lda a:DAT_0323
        sbc #$00
        bcc LAB_PRG4__af13
        tya
        clc
        adc a:DAT_0321
        sta a:DAT_0321
        lda a:DAT_0323
        adc #$FF
        sta a:DAT_0323
        rts


;============================================================================
; FUN_PRG4__aef6
;============================================================================
; FUN_PRG4__aef6 (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__aef6:
        lda a:DAT_0321
        sec
        sbc #$E8
        lda a:DAT_0323
        sbc z:ScrollXLimit
        bcs LAB_PRG4__af13
        tya
        clc
        adc a:DAT_0321
        sta a:DAT_0321
        lda a:DAT_0323
        adc #$00
        sta a:DAT_0323
LAB_PRG4__af13:
        rts


;============================================================================
; FUN_PRG4__af14
;============================================================================
; FUN_PRG4__af14 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af14:
        tya
        bpl FUN_PRG4__af27


;============================================================================
; FUN_PRG4__af17
;============================================================================
; FUN_PRG4__af17 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af17:
        tya
        clc
        adc a:DAT_0325
        bcs LAB_PRG4__af23
        dec a:DAT_0327
        adc #$F0
LAB_PRG4__af23:
        sta a:DAT_0325
        rts


;============================================================================
; FUN_PRG4__af27
;============================================================================
; FUN_PRG4__af27 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af27:
        tya
        beq LAB_PRG4__af13
        clc
        adc a:DAT_0325
        bcs LAB_PRG4__af34
        cmp #$F0
        bcc LAB_PRG4__af3a
LAB_PRG4__af34:
        inc a:DAT_0327
        clc
        adc #$10
LAB_PRG4__af3a:
        sta a:DAT_0325
        rts


;============================================================================
; FUN_PRG4__af3e
;============================================================================
; FUN_PRG4__af3e (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af3e:
        tya
        beq LAB_PRG4__af13
        lda a:DAT_0325
        sec
        sbc #$10
        lda a:DAT_0327
        sbc #$00
        bcs FUN_PRG4__af17
        rts


;============================================================================
; FUN_PRG4__af4f
;============================================================================
; FUN_PRG4__af4f (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af4f:
        lda a:DAT_0325
        sec
        sbc #$E8
        lda a:DAT_0327
        sbc z:ScrollXLimit
        bcc FUN_PRG4__af27
        rts


;============================================================================
; FUN_PRG4__af5d
;============================================================================
; FUN_PRG4__af5d (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af5d:
        sta z:AttrStep
        lda a:DAT_0394
        and #$01
        ora z:AttrStep
        sta a:DAT_0394
        rts


;============================================================================
; FUN_PRG4__af6a
;============================================================================
; FUN_PRG4__af6a (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af6a:
        ldx z:DAT_0010
        stx a:DAT_0344
        lda a:DAT_02af
        sta a:PaletteMailbox1
        jsr FUN_PRG4__9d6f
        jmp $C257


;============================================================================
; FUN_PRG4__af7b
;============================================================================
; FUN_PRG4__af7b (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af7b:
        lda #$00
        sta a:PaletteMailbox1
        ldx #$07
LAB_PRG4__af82:
        sta $034C,X
        dex
        bpl LAB_PRG4__af82
        rts
        .byte $48, $20, $A7, $AF, $68, $20, $36, $C2
        .byte $4C, $9C, $AF, $48, $20, $A7, $AF, $68
        .byte $20, $33, $C2


;============================================================================
; FUN_PRG4__af9c
;============================================================================
; FUN_PRG4__af9c (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__af9c:
        lda $0374,X
        sta z:SnapPosXLo
        lda $037C,X
        sta z:SnapPosXHi
        rts


;============================================================================
; FUN_PRG4__afa7
;============================================================================
; FUN_PRG4__afa7 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__afa7:
        lda $0384,X
        sta z:SnapPosYLo
        lda $038C,X
        sta z:SnapPosYHi
        rts


;============================================================================
; FUN_PRG4__afb2
;============================================================================
; FUN_PRG4__afb2 (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__afb2:
        bpl FUN_PRG4__afc4


;============================================================================
; FUN_PRG4__afb4
;============================================================================
; FUN_PRG4__afb4 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__afb4:
        clc
        adc $0374,X
        sta $0374,X
        lda $037C,X
        adc #$FF
        sta $037C,X
        rts


;============================================================================
; FUN_PRG4__afc4
;============================================================================
; FUN_PRG4__afc4 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__afc4:
        beq LAB_PRG4__afd5
        clc
        adc $0374,X
        sta $0374,X
        lda $037C,X
        adc #$00
        sta $037C,X
LAB_PRG4__afd5:
        rts


;============================================================================
; FUN_PRG4__afd6
;============================================================================
; FUN_PRG4__afd6 (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__afd6:
        bpl FUN_PRG4__afe7


;============================================================================
; FUN_PRG4__afd8
;============================================================================
; FUN_PRG4__afd8 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__afd8:
        clc
        adc $0384,X
        bcs LAB_PRG4__afe3
        dec $038C,X
        adc #$F0
LAB_PRG4__afe3:
        sta $0384,X
        rts


;============================================================================
; FUN_PRG4__afe7
;============================================================================
; FUN_PRG4__afe7 (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__afe7:
        beq LAB_PRG4__afd5
        clc
        adc $0384,X
        bcs LAB_PRG4__aff3
        cmp #$F0
        bcc LAB_PRG4__aff9
LAB_PRG4__aff3:
        inc $038C,X
        clc
        adc #$10
LAB_PRG4__aff9:
        sta $0384,X
        rts


;============================================================================
; FUN_PRG4__affd
;============================================================================
; FUN_PRG4__affd (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__affd:
        lda #$00
        sta a:PaletteMailbox2
        ldx #$07
LAB_PRG4__b004:
        sta $043F,X
        dex
        bpl LAB_PRG4__b004
        rts


;============================================================================
; FUN_PRG4__b00b
;============================================================================
; FUN_PRG4__b00b (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b00b:
        ldx z:DAT_0010
        stx a:DAT_0437
        lda a:DAT_02af
        sta a:PaletteMailbox2
        jsr FUN_PRG4__9d7d
        jmp $C257


;============================================================================
; FUN_PRG4__b01c
;============================================================================
; FUN_PRG4__b01c (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b01c:
        bpl FUN_PRG4__b02e


;============================================================================
; FUN_PRG4__b01e
;============================================================================
; FUN_PRG4__b01e (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b01e:
        clc
        adc $0467,X
        sta $0467,X
        lda $046F,X
        adc #$FF
        sta $046F,X
        rts


;============================================================================
; FUN_PRG4__b02e
;============================================================================
; FUN_PRG4__b02e (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b02e:
        beq LAB_PRG4__b03f
        clc
        adc $0467,X
        sta $0467,X
        lda $046F,X
        adc #$00
        sta $046F,X
LAB_PRG4__b03f:
        rts


;============================================================================
; FUN_PRG4__b040
;============================================================================
; FUN_PRG4__b040 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b040:
        bpl LAB_PRG4__b051


;============================================================================
; FUN_PRG4__b042
;============================================================================
; FUN_PRG4__b042 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b042:
        clc
        adc $0477,X
        bcs LAB_PRG4__b04d
        dec $047F,X
        adc #$F0
LAB_PRG4__b04d:
        sta $0477,X
        rts
LAB_PRG4__b051:
        beq LAB_PRG4__b03f
        clc
        adc $0477,X
        bcs LAB_PRG4__b05d
        cmp #$F0
        bcc LAB_PRG4__b063
LAB_PRG4__b05d:
        inc $047F,X
        clc
        adc #$10
LAB_PRG4__b063:
        sta $0477,X
        rts


;============================================================================
; FUN_PRG4__b067
;============================================================================
; FUN_PRG4__b067 (size 56)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b067:
        lda #$08
        sta a:DAT_04d7
        lda z:DAT_00c6
        lsr
        sta z:GameStateTablePtr
        lda z:DAT_00c4
        sec
        sbc z:GameStateTablePtr
        sta z:GameStateTablePtr
        lda z:DAT_00c5
LAB_PRG4__b07a:
        clc
        adc z:DAT_002f
        sta a:DAT_04cf
        lda #$00
        adc z:DAT_0031
        sta a:DAT_04d1
        lda z:DAT_0033
        sta z:SnapPosYLo
        lda z:DAT_0035
        sta z:SnapPosYHi
        lda z:GameStateTablePtr
        jsr $C233
        lda z:SnapPosYLo
        sta a:DAT_04d3
        lda z:SnapPosYHi
        sta a:DAT_04d5
        rts


;============================================================================
; FUN_PRG4__b09f
;============================================================================
; FUN_PRG4__b09f (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b09f:
        lda #$08
        sta a:DAT_04d7
        lda z:DAT_00c2
        lsr
        sta z:GameStateTablePtr
        lda z:DAT_00c0
        sec
        sbc z:GameStateTablePtr
        sta z:GameStateTablePtr
        lda z:DAT_00c1
        jmp LAB_PRG4__b07a
LAB_PRG4__b0b5:
        pha
        lda z:DAT_0033
        sta z:SnapPosYLo
        lda z:DAT_0035
        sta z:SnapPosYHi
        pla
        jmp $C233


;============================================================================
; FUN_PRG4__b0c2
;============================================================================
; FUN_PRG4__b0c2 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b0c2:
        clc
        adc z:DAT_002f
        sta z:SnapPosXLo
        lda #$00
        adc z:DAT_0031
        sta z:SnapPosXHi
        rts


;============================================================================
; FUN_PRG4__b0ce
;============================================================================
; FUN_PRG4__b0ce (size 46)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b0ce:
        ldx #$03
LAB_PRG4__b0d0:
        lda #$08
        ldy $87,X
        cpy #$30
        bcc LAB_PRG4__b0da
        lda #$05
LAB_PRG4__b0da:
        cpx z:ActiveCharIdx
        bne LAB_PRG4__b0e1
        clc
        adc #$0A
LAB_PRG4__b0e1:
        clc
        adc $024A,X
        sta $024A,X
        sec
        sbc $C078,X
        bmi LAB_PRG4__b0f4
        sta $024A,X
        jsr $C281
LAB_PRG4__b0f4:
        dex
        bpl LAB_PRG4__b0d0
        lda #$3B
        jmp $C290


;============================================================================
; FUN_PRG4__b0fc
;============================================================================
; FUN_PRG4__b0fc (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b0fc:
        lda a:DAT_0329
        ror
        lda #$80
        bcc LAB_PRG4__b105
        lsr
LAB_PRG4__b105:
        sta z:DAT_0082
        lda z:RoundNumber
        asl
        tax
        lda $BC54,X
        sta z:GameStateTablePtr
        lda $BC55,X
        sta z:GameStateTablePtrHi
        ldy a:DAT_0319
        lda ($14),Y
        jmp LAB_PRG4__b13f


;============================================================================
; FUN_PRG4__b11d
;============================================================================
; FUN_PRG4__b11d (size 86)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b11d:
        lda z:DAT_0051
        bpl LAB_PRG4__b12c
        lda z:RoundNumber
        cmp #$01
        bne LAB_PRG4__b12e
        lda a:DAT_0315
        beq LAB_PRG4__b12e
LAB_PRG4__b12c:
        clc
        rts
LAB_PRG4__b12e:
        asl
        tax
        lda $BB18,X
        sta z:GameStateTablePtr
        lda $BB19,X
        sta z:GameStateTablePtrHi
        ldy a:DAT_0319
        lda ($14),Y
LAB_PRG4__b13f:
        bpl LAB_PRG4__b143
        clc
        rts
LAB_PRG4__b143:
        asl
        asl
        tay
        lda $BD89,Y
        clc
        adc a:DAT_031d
        sta z:DAT_00c0
        lda $BD8A,Y
        pha
        lda a:DAT_0329
        ror
        bcc LAB_PRG4__b160
        pla
        eor #$FF
        tax
        inx
        txa
        pha
LAB_PRG4__b160:
        pla
        clc
        adc a:DAT_031b
        sta z:DAT_00c1
        lda $BD8B,Y
        sta z:DAT_00c2
        lda $BD8C,Y
        sta z:DAT_00c3
        sec
        rts


;============================================================================
; FUN_PRG4__b173
;============================================================================
; FUN_PRG4__b173 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b173:
        lda a:DAT_0394
        ror
        lda #$80
        bcc LAB_PRG4__b17c
        lsr
LAB_PRG4__b17c:
        sta z:DAT_0082
        lda DAT_PRG4__bc8c
        sta z:GameStateTablePtr
        lda DAT_PRG4__bc8d
        sta z:GameStateTablePtrHi
        ldy a:DAT_0354
        lda ($14),Y
        jmp LAB_PRG4__b19f


;============================================================================
; FUN_PRG4__b190
;============================================================================
; FUN_PRG4__b190 (size 83)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b190:
        lda DAT_PRG4__bb50
        sta z:GameStateTablePtr
        lda DAT_PRG4__bb51
        sta z:GameStateTablePtrHi
        ldy a:DAT_0354
        lda ($14),Y
LAB_PRG4__b19f:
        bpl LAB_PRG4__b1a3
LAB_PRG4__b1a1:
        clc
        rts
LAB_PRG4__b1a3:
        ldx #$00
        jsr FUN_PRG4__af9c
        jsr FUN_PRG4__afa7
        jsr $C29F
        jsr $C218
        bcs LAB_PRG4__b1a1
        lda ($14),Y
        asl
        asl
        tay
        lda $BD89,Y
        clc
        adc z:DAT_0000
        sta z:DAT_00c0
        lda $BD8A,Y
        pha
        lda a:DAT_0394
        ror
        bcc LAB_PRG4__b1d1
        pla
        eor #$FF
        tax
        inx
        txa
        pha
LAB_PRG4__b1d1:
        pla
        clc
        adc z:DAT_0003
        sta z:DAT_00c1
        lda $BD8B,Y
        sta z:DAT_00c2
        lda $BD8C,Y
        sta z:DAT_00c3
        sec
        rts


;============================================================================
; FUN_PRG4__b1e3
;============================================================================
; FUN_PRG4__b1e3 (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b1e3:
        sta a:DAT_023f
        lda z:DAT_0053
        bpl LAB_PRG4__b1f4
        lda z:GameStatusFlags
        bmi LAB_PRG4__b1f4
        lda z:DAT_00b6
        and #$60
        beq LAB_PRG4__b1f6
LAB_PRG4__b1f4:
        clc
        rts
LAB_PRG4__b1f6:
        jsr FUN_PRG4__adbf
        lda a:DAT_0207
        bne LAB_PRG4__b1f4
        lda a:DAT_0206
        cmp #$20
        bcs LAB_PRG4__b1f4
        bcc LAB_PRG4__b24b


;============================================================================
; FUN_PRG4__b207
;============================================================================
; FUN_PRG4__b207 (size 96)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b207:
        sta a:DAT_023f
        lda z:DAT_0053
        bpl LAB_PRG4__b1f4
        lda z:GameStatusFlags
        bmi LAB_PRG4__b1f4
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG4__b1f4
        jsr FUN_PRG4__ad73
        lda a:DAT_0207
        bne LAB_PRG4__b1f4
        lda z:RoundNumber
        cmp #$08
        beq LAB_PRG4__b237
        cmp #$0B
        bne LAB_PRG4__b244
        lda a:DAT_0319
        cmp #$05
        beq LAB_PRG4__b24b
        cmp #$07
        beq LAB_PRG4__b24b
        bne LAB_PRG4__b244
LAB_PRG4__b237:
        lda a:DAT_032f
        and #$30
        beq LAB_PRG4__b244
        lda z:DAT_00ac
        cmp #$05
        bcc LAB_PRG4__b24b
LAB_PRG4__b244:
        lda a:DAT_0206
        cmp #$20
        bcs LAB_PRG4__b29b
LAB_PRG4__b24b:
        lda z:ActiveCharIdx
        asl
        tax
        lda $BB10,X
        sta z:GameStateTablePtr
        lda $BB11,X
        sta z:GameStateTablePtrHi
        ldy z:DAT_00a9
        lda ($14),Y
        bmi LAB_PRG4__b29b
        jsr FUN_PRG4__b29d
        bcc LAB_PRG4__b29b
        jmp $C284


;============================================================================
; FUN_PRG4__b267
;============================================================================
; FUN_PRG4__b267 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b267:
        jsr FUN_PRG4__ad73
        lda a:DAT_0207
        bne LAB_PRG4__b29b
        lda a:DAT_0206
        cmp #$20
        bcs LAB_PRG4__b29b
        bcc LAB_PRG4__b287


;============================================================================
; FUN_PRG4__b278
;============================================================================
; FUN_PRG4__b278 (size 37)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b278:
        jsr FUN_PRG4__adbf
        lda a:DAT_0207
        bne LAB_PRG4__b29b
        lda a:DAT_0206
        cmp #$20
        bcs LAB_PRG4__b29b
LAB_PRG4__b287:
        lda z:ActiveCharIdx
        asl
        tax
        lda $BC4C,X
        sta z:GameStateTablePtr
        lda $BC4D,X
        sta z:GameStateTablePtrHi
        ldy z:DAT_00a9
        lda ($14),Y
        bpl FUN_PRG4__b29d
LAB_PRG4__b29b:
        clc
        rts


;============================================================================
; FUN_PRG4__b29d
;============================================================================
; FUN_PRG4__b29d (size 46)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b29d:
        asl
        asl
        tay
        lda $BD89,Y
        clc
        adc z:TargetDiffY
        sta z:DAT_00c4
        lda $BD8A,Y
        pha
        lda z:DAT_00b6
        ror
        bcc LAB_PRG4__b2b8
        pla
        eor #$FF
        tax
        inx
        txa
        pha
LAB_PRG4__b2b8:
        pla
        clc
        adc z:TargetDiffX
        sta z:DAT_00c5
        lda $BD8B,Y
        sta z:DAT_00c6
        lda $BD8C,Y
        sta z:DAT_00c7
        jmp $C26C


;============================================================================
; FUN_PRG4__b2cb
;============================================================================
; FUN_PRG4__b2cb (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b2cb:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__b2e5
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__b2e5
;============================================================================
; FUN_PRG4__b2e5 (size 56)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b2e5:
        lda a:DAT_0329
        and #$60
        beq LAB_PRG4__b2ed
        rts
LAB_PRG4__b2ed:
        lda a:DAT_06d5
        bne LAB_PRG4__b314
        ldy #$04
        lda z:DAT_00b6
        and #$60
        bne LAB_PRG4__b2fd
        jsr FUN_PRG4__b388
LAB_PRG4__b2fd:
        tya
        jsr $C209
        .word FUN_PRG4__b30b
        .word FUN_PRG4__b330
        .word FUN_PRG4__b36a
        .word FUN_PRG4__b36a
        .word FUN_PRG4__b347


;============================================================================
; FUN_PRG4__b30b
;============================================================================
; FUN_PRG4__b30b (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b30b:
        lda #$04
        ora a:DAT_0329
        sta a:DAT_0329
        rts
LAB_PRG4__b314:
        dec a:DAT_06d5
        lda a:DAT_0329
        and #$6A
        bne LAB_PRG4__b32f
        lda a:DAT_032a
        bne LAB_PRG4__b32f
        ldx #$00
        jsr FUN_PRG4__ad05
        bcc LAB_PRG4__b32b
        inx
LAB_PRG4__b32b:
        txa
        jsr FUN_PRG4__adf1
LAB_PRG4__b32f:
        rts


;============================================================================
; FUN_PRG4__b330
;============================================================================
; FUN_PRG4__b330 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b330:
        ldx a:DAT_0330
        jsr FUN_PRG4__b730
        lda #$1E
        sta a:DAT_06d5
        sta a:DAT_0313
        lda #$10
        sta z:DAT_0047
        lda #$08
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b347
;============================================================================
; FUN_PRG4__b347 (size 35)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b347:
        lda a:DAT_0329
        ror
        lda #$80
        bcc LAB_PRG4__b350
        lsr
LAB_PRG4__b350:
        sta a:DAT_032f
        lda #$04
        sta a:DAT_0333
        sta a:DAT_0320
        lda #$14
        sta a:DAT_06d5
        lda #$5F
        jsr $C290
        lda #$02
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b36a
;============================================================================
; FUN_PRG4__b36a (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b36a:
        tya
        ora a:DAT_032f
        sta a:DAT_032f
        lda #$06
        sta a:DAT_0333
        sta a:DAT_0320
        lda #$32
        sta a:DAT_06d5
        lda #$5F
        jsr $C290
        lda #$02
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b388
;============================================================================
; FUN_PRG4__b388 (size 74)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b388:
        jsr FUN_PRG4__ad73
        stx a:DAT_032f
        jsr FUN_PRG4__ad4d
        stx a:DAT_0330
        lda a:DAT_0207
        bne LAB_PRG4__b3b5
        lda a:DAT_0205
        bne LAB_PRG4__b3b5
        lda a:DAT_0206
        cmp #$28
        bcs LAB_PRG4__b3b5
        lda a:DAT_0204
        cmp #$28
        bcs LAB_PRG4__b3b5
        lda a:DAT_0330
        sta a:DAT_032f
        ldy #$01
        rts
LAB_PRG4__b3b5:
        ldy #$02
        ldx a:DAT_032f
        lda a:DAT_0206
        sec
        sbc a:DAT_0204
        lda a:DAT_0207
        sbc a:DAT_0205
        bcs LAB_PRG4__b3ce
        ldx a:DAT_0330
        ldy #$03
LAB_PRG4__b3ce:
        stx a:DAT_032f
        rts


;============================================================================
; FUN_PRG4__b3d2
;============================================================================
; FUN_PRG4__b3d2 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b3d2:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__b3ef
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        jsr FUN_PRG4__8a94
        rts


;============================================================================
; FUN_PRG4__b3ef
;============================================================================
; FUN_PRG4__b3ef (size 127)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b3ef:
        lda a:DAT_0329
        and #$62
        bne LAB_PRG4__b41b
        lda a:DAT_06d5
        bne LAB_PRG4__b40e
        lda z:DAT_0051
        bpl LAB_PRG4__b459
        jsr FUN_PRG4__b4ce
        tya
        jsr $C209
        .word FUN_PRG4__b41c
        .word FUN_PRG4__b421
        .word LAB_PRG4__b4a0
        .word LAB_PRG4__b459
LAB_PRG4__b40e:
        dec a:DAT_06d5
        bne LAB_PRG4__b41b
        lda a:DAT_0329
        and #$FB
        sta a:DAT_0329
LAB_PRG4__b41b:
        rts


;============================================================================
; FUN_PRG4__b41c
;============================================================================
; FUN_PRG4__b41c (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b41c:
        lda #$10
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b421
;============================================================================
; FUN_PRG4__b421 (size 56)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b421:
        jsr FUN_PRG4__ad4d
        lda #$00
        cpx #$80
        beq LAB_PRG4__b42c
        lda #$01
LAB_PRG4__b42c:
        sta z:AttrStep
        lda a:DAT_0329
        and #$FE
        ora z:AttrStep
        sta a:DAT_0329
        lda #$24
        sta a:DAT_06d5
        lda #$00
        sta a:DAT_0337
        lda #$04
        sta a:DAT_0313
        ldx #$08
        lda a:DAT_032f
        and #$30
        bne LAB_PRG4__b452
        ldx #$0C
LAB_PRG4__b452:
        stx z:DAT_0047
        lda #$0C
        jmp FUN_PRG4__adf1
LAB_PRG4__b459:
        lda a:DAT_0321
        sec
        sbc #$20
        lda a:DAT_0323
        sbc #$00
        bcs LAB_PRG4__b46a
        lda #$80
        bne LAB_PRG4__b49b
LAB_PRG4__b46a:
        lda a:DAT_0321
        sec
        sbc #$E0
        lda a:DAT_0323
        sbc #$01
        bcc LAB_PRG4__b47b
        lda #$40
        bne LAB_PRG4__b49b
LAB_PRG4__b47b:
        lda a:DAT_0325
        sec
        sbc #$C0
        lda a:DAT_0327
        sbc #$01
        bcs LAB_PRG4__b499
        lda a:DAT_0325
        sec
        sbc #$D0
        lda a:DAT_0327
        sbc #$00
        bcs LAB_PRG4__b4a0
        lda #$20
        bne LAB_PRG4__b49b
LAB_PRG4__b499:
        lda #$10
LAB_PRG4__b49b:
        sta a:DAT_032f
        bne LAB_PRG4__b4a0
LAB_PRG4__b4a0:
        lda #$10
        sta a:DAT_0333
        sta a:DAT_0320
        lda #$02
        jsr FUN_PRG4__adf1
        lda #$5F
        jsr $C290
        rts


;============================================================================
; FUN_PRG4__b4b3
;============================================================================
; FUN_PRG4__b4b3 (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b4b3:
        ldx a:DAT_0330
        lda a:DAT_0206
        sec
        sbc a:DAT_0204
        lda a:DAT_0207
        sbc a:DAT_0205
        bcs LAB_PRG4__b4c8
        ldx a:DAT_032f
LAB_PRG4__b4c8:
        stx a:DAT_032f
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__b4ce
;============================================================================
; FUN_PRG4__b4ce (size 47)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b4ce:
        jsr FUN_PRG4__ad73
        stx a:DAT_032f
        jsr FUN_PRG4__ad4d
        stx a:DAT_0330
        lda a:DAT_0205
        bne FUN_PRG4__b4b3
        lda a:DAT_0207
        bne FUN_PRG4__b4b3
        jsr FUN_PRG4__b5a9
        jsr FUN_PRG4__b57d
        lda z:MapChunkOffset
        asl
        asl
        asl
        clc
        adc z:DAT_0010
        tax
        lda $B53D,X
        sta a:DAT_032f
        ldy $B4FD,X
        rts
DAT_PRG4__b4fd:
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $00, $01, $01, $00, $00, $00
        .byte $00, $00, $00, $02, $02, $00, $00, $00
        .byte $00, $01, $02, $03, $03, $02, $01, $00
        .byte $00, $01, $02, $03, $03, $02, $01, $00
        .byte $00, $00, $00, $02, $02, $00, $00, $00
        .byte $00, $00, $00, $01, $01, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
DAT_PRG4__b53d:
        .byte $20, $20, $20, $20, $20, $20, $20, $20
        .byte $80, $80, $20, $20, $20, $20, $40, $40
        .byte $80, $80, $20, $10, $10, $20, $40, $40
        .byte $80, $80, $40, $80, $40, $80, $40, $40
        .byte $80, $80, $40, $80, $40, $80, $40, $40
        .byte $80, $80, $10, $20, $20, $10, $40, $40
        .byte $80, $80, $10, $10, $10, $10, $40, $40
        .byte $10, $10, $10, $10, $10, $10, $10, $10


;============================================================================
; FUN_PRG4__b57d
;============================================================================
; FUN_PRG4__b57d (size 44)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b57d:
        ldy #$00
        lda a:DAT_0204
        cmp #$20
        bcc LAB_PRG4__b591
        iny
        cmp #$32
        bcc LAB_PRG4__b591
        iny
        cmp #$64
        bcc LAB_PRG4__b591
        iny
LAB_PRG4__b591:
        sty z:DAT_0010
        ldx a:DAT_0330
        cpx #$80
        beq LAB_PRG4__b5a1
        tya
        clc
        adc #$04
        sta z:DAT_0010
        rts
LAB_PRG4__b5a1:
        lda #$03
        sec
        sbc z:DAT_0010
        sta z:DAT_0010
        rts


;============================================================================
; FUN_PRG4__b5a9
;============================================================================
; FUN_PRG4__b5a9 (size 44)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b5a9:
        ldy #$00
        lda a:DAT_0206
        cmp #$18
        bcc LAB_PRG4__b5bd
        iny
        cmp #$28
        bcc LAB_PRG4__b5bd
        iny
        cmp #$50
        bcc LAB_PRG4__b5bd
        iny
LAB_PRG4__b5bd:
        ldx a:DAT_032f
        cpx #$20
        beq LAB_PRG4__b5cb
        tya
        clc
        adc #$04
        sta z:MapChunkOffset
        rts
LAB_PRG4__b5cb:
        sty z:MapChunkOffset
        lda #$03
        sec
        sbc z:MapChunkOffset
        sta z:MapChunkOffset
        rts


;============================================================================
; FUN_PRG4__b5d5
;============================================================================
; FUN_PRG4__b5d5 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b5d5:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__b5ef
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__b5ef
;============================================================================
; FUN_PRG4__b5ef (size 63)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b5ef:
        lda a:DAT_0315
        beq LAB_PRG4__b5f7
        dec a:DAT_0315
LAB_PRG4__b5f7:
        lda a:DAT_0329
        and #$62
        bne LAB_PRG4__b61e
        lda a:DAT_030a
        cmp #$40
        bcs LAB_PRG4__b60a
        lda #$04
        sta a:DAT_0335
LAB_PRG4__b60a:
        lda a:DAT_06d5
        bne LAB_PRG4__b62d
        jsr FUN_PRG4__b661
        tya
        jsr $C209
        .word FUN_PRG4__b636
        .word FUN_PRG4__b649
        .word FUN_PRG4__b636
        .word FUN_PRG4__b63b
LAB_PRG4__b61e:
        cmp #$40
        bne LAB_PRG4__b62d
        lda z:DAT_0045
        cmp #$01
        bne LAB_PRG4__b62d
        lda #$5A
        sta a:DAT_0315
LAB_PRG4__b62d:
        lda a:DAT_06d5
        beq LAB_PRG4__b635
        dec a:DAT_06d5
LAB_PRG4__b635:
        rts


;============================================================================
; FUN_PRG4__b636
;============================================================================
; FUN_PRG4__b636 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b636:
        lda #$00
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b63b
;============================================================================
; FUN_PRG4__b63b (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b63b:
        lda #$20
        sta a:DAT_06d5
        lda a:DAT_0329
        ora #$80
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__b649
;============================================================================
; FUN_PRG4__b649 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b649:
        lda z:DAT_0047
        bne LAB_PRG4__b62d
        lda z:RngState
        and #$C0
        beq FUN_PRG4__b63b
        lda #$0C
        sta z:DAT_0047
        lda #$00
        sta a:DAT_0337
        lda #$08
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b661
;============================================================================
; FUN_PRG4__b661 (size 39)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b661:
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        lda a:DAT_0207
        bne LAB_PRG4__b678
        lda a:DAT_0205
        bne LAB_PRG4__b678
        lda a:DAT_0204
        cmp #$28
        bcc LAB_PRG4__b67b
LAB_PRG4__b678:
        ldy #$00
        rts
LAB_PRG4__b67b:
        lda a:DAT_0206
        cmp #$18
        bcc LAB_PRG4__b685
        ldy #$00
        rts
LAB_PRG4__b685:
        ldy #$01
        rts


;============================================================================
; FUN_PRG4__b688
;============================================================================
; FUN_PRG4__b688 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b688:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__b6a2
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        rts


;============================================================================
; FUN_PRG4__b6a2
;============================================================================
; FUN_PRG4__b6a2 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b6a2:
        lda a:DAT_0329
        and #$6A
        bne LAB_PRG4__b6b6
        jsr FUN_PRG4__b6ef
        tya
        jsr $C209
        .word FUN_PRG4__b6c5
        .word FUN_PRG4__b6c6
        .word FUN_PRG4__b6de
LAB_PRG4__b6b6:
        cmp #$40
        bne FUN_PRG4__b6c5
        lda z:DAT_0045
        cmp #$01
        bne FUN_PRG4__b6c5
        lda #$14
        sta a:DAT_0315


;============================================================================
; FUN_PRG4__b6c5
;============================================================================
; FUN_PRG4__b6c5 (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b6c5:
        rts


;============================================================================
; FUN_PRG4__b6c6
;============================================================================
; FUN_PRG4__b6c6 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b6c6:
        lda z:DAT_0047
        bne FUN_PRG4__b6c5
        ldx a:DAT_0330
        jsr FUN_PRG4__b730
        lda #$0C
        sta z:DAT_0047
        lda #$00
        sta a:DAT_0337
        lda #$08
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b6de
;============================================================================
; FUN_PRG4__b6de (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b6de:
        lda #$0C
        sta a:DAT_0333
        sta a:DAT_0320
        lda #$16
        sta z:DAT_0047
        lda #$0A
        jmp FUN_PRG4__adf1


;============================================================================
; FUN_PRG4__b6ef
;============================================================================
; FUN_PRG4__b6ef (size 75)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b6ef:
        jsr FUN_PRG4__ad73
        stx a:DAT_032f
        jsr FUN_PRG4__ad4d
        stx a:DAT_0330
        lda a:DAT_0207
        bne LAB_PRG4__b705
        lda a:DAT_0205
        beq LAB_PRG4__b708
LAB_PRG4__b705:
        ldy #$00
        rts
LAB_PRG4__b708:
        lda a:DAT_0206
        cmp #$10
        bcs LAB_PRG4__b705
        lda a:DAT_0204
        cmp #$20
        bcc LAB_PRG4__b73b
        cmp #$30
        bcc LAB_PRG4__b728
        cmp #$40
        bcs LAB_PRG4__b705
        lda z:RngState
        and #$C0
        bne LAB_PRG4__b705
        ldy #$02
        bne LAB_PRG4__b72a
LAB_PRG4__b728:
        ldy #$01
LAB_PRG4__b72a:
        ldx a:DAT_0330
        stx a:DAT_032f


;============================================================================
; FUN_PRG4__b730
;============================================================================
; FUN_PRG4__b730 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b730:
        lda #$00
        cpx #$80
        beq LAB_PRG4__b738
        lda #$01
LAB_PRG4__b738:
        jmp FUN_PRG4__adf1
LAB_PRG4__b73b:
        lda z:RngState
        and #$C0
        bne LAB_PRG4__b728
        ldy #$02
        bne LAB_PRG4__b72a


;============================================================================
; FUN_PRG4__b745
;============================================================================
; FUN_PRG4__b745 (size 35)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b745:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__b768
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_06db
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        jsr FUN_PRG4__b917
        rts


;============================================================================
; FUN_PRG4__b768
;============================================================================
; FUN_PRG4__b768 (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b768:
        lda a:DAT_0329
        and #$60
        bne LAB_PRG4__b793
        lda a:DAT_06d5
        bne LAB_PRG4__b790
        lda a:DAT_0329
        and #$02
        bne LAB_PRG4__b793
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__b794
        tya
        jsr $C209
        .word FUN_PRG4__b8b6
        .word FUN_PRG4__b8dc
        .word FUN_PRG4__b8f0
        .word FUN_PRG4__b8ca
LAB_PRG4__b790:
        dec a:DAT_06d5
LAB_PRG4__b793:
        rts


;============================================================================
; FUN_PRG4__b794
;============================================================================
; FUN_PRG4__b794 (size 170)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b794:
        lda a:DAT_0207
        beq LAB_PRG4__b7a1
        lda a:DAT_0205
        beq LAB_PRG4__b7a1
        jmp LAB_PRG4__b822
LAB_PRG4__b7a1:
        lda a:DAT_06da
        beq LAB_PRG4__b7a9
        jmp LAB_PRG4__b82a
LAB_PRG4__b7a9:
        jsr FUN_PRG4__ad4d
        lda #$20
        cmp a:DAT_0204
        bcc LAB_PRG4__b7fb
        lda #$10
        cmp a:DAT_0204
        bcs LAB_PRG4__b7c6
        stx a:DAT_032f
        lda z:RngState
        and #$07
        beq LAB_PRG4__b7fb
        jmp LAB_PRG4__b822
LAB_PRG4__b7c6:
        lda z:RngState
        and #$01
        beq LAB_PRG4__b7cf
        jmp LAB_PRG4__b7ed
LAB_PRG4__b7cf:
        jsr FUN_PRG4__ad73
        lda #$50
        cmp a:DAT_0206
        bcc LAB_PRG4__b7fb
        lda #$32
        cmp a:DAT_0206
        bcc LAB_PRG4__b7ed
        lda #$14
        cmp a:DAT_0206
        bcc LAB_PRG4__b7f5
        jsr FUN_PRG4__b83e
LAB_PRG4__b7ea:
        jmp LAB_PRG4__b7fb
LAB_PRG4__b7ed:
        lda a:DAT_06d6
        beq LAB_PRG4__b82a
        jmp FUN_PRG4__b85d
LAB_PRG4__b7f5:
        txa
        eor #$FF
        and #$30
        tax
LAB_PRG4__b7fb:
        stx a:DAT_032f
        cpx #$80
        bne LAB_PRG4__b80a
        lda a:DAT_0329
        and #$FE
        sta a:DAT_0329
LAB_PRG4__b80a:
        cpx #$40
        bne LAB_PRG4__b816
        lda a:DAT_0329
        ora #$01
        sta a:DAT_0329
LAB_PRG4__b816:
        jsr FUN_PRG4__b884
        lda z:FrameCounterLo
        and #$0E
        beq LAB_PRG4__b84a
        jmp FUN_PRG4__b85d
LAB_PRG4__b822:
        ldy #$00
        lda #$00
        sta a:DAT_06da
        rts
LAB_PRG4__b82a:
        inc a:DAT_06da
        ldy #$03
        lda a:DAT_06da
        and #$04
        beq LAB_PRG4__b83d
        lda #$00
        sta a:DAT_06da
        ldy #$01
LAB_PRG4__b83d:
        rts


;============================================================================
; FUN_PRG4__b83e
;============================================================================
; FUN_PRG4__b83e (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b83e:
        lda a:DAT_0206
        bne LAB_PRG4__b7ea
        cpx #$20
        bne LAB_PRG4__b7ea
        ldx #$10
        rts
LAB_PRG4__b84a:
        lda #$08
        sta a:DAT_0333
        lda z:RngState
        and #$03
        clc
        adc a:DAT_0333
        sta a:DAT_0333
        ldy #$02
        rts


;============================================================================
; FUN_PRG4__b85d
;============================================================================
; FUN_PRG4__b85d (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b85d:
        lda #$00
        sta a:DAT_06da
        ldy #$03
        rts


;============================================================================
; FUN_PRG4__b865
;============================================================================
; FUN_PRG4__b865 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b865:
        lda a:DAT_032f
        cmp #$80
        bne LAB_PRG4__b874
        lda a:DAT_0329
        and #$FE
        sta a:DAT_0329
LAB_PRG4__b874:
        lda a:DAT_032f
        cmp #$40
        bne LAB_PRG4__b883
        lda a:DAT_0329
        ora #$01
        sta a:DAT_0329
LAB_PRG4__b883:
        rts


;============================================================================
; FUN_PRG4__b884
;============================================================================
; FUN_PRG4__b884 (size 50)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b884:
        lda z:RngState
        and #$03
        cmp #$02
        bcc LAB_PRG4__b8a0
        beq LAB_PRG4__b8a7
        lda a:DAT_0325
        sec
        sbc z:DAT_00b2
        lda a:DAT_0327
        sbc z:DAT_00b4
        bcs LAB_PRG4__b8a1
LAB_PRG4__b89b:
        lda #$20
        sta a:DAT_032f
LAB_PRG4__b8a0:
        rts
LAB_PRG4__b8a1:
        lda #$10
        sta a:DAT_032f
        rts
LAB_PRG4__b8a7:
        lda a:DAT_0325
        sec
        sbc #$95
        lda a:DAT_0327
        sbc #$01
        bcs LAB_PRG4__b8a1
        bcc LAB_PRG4__b89b


;============================================================================
; FUN_PRG4__b8b6
;============================================================================
; FUN_PRG4__b8b6 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b8b6:
        jsr FUN_PRG4__ad4d
        stx a:DAT_032f
        jsr FUN_PRG4__b865
        lda a:DAT_0329
        ora #$04
        sta a:DAT_0329
        jmp FUN_PRG4__9afe


;============================================================================
; FUN_PRG4__b8ca
;============================================================================
; FUN_PRG4__b8ca (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b8ca:
        jsr FUN_PRG4__ad4d
        stx a:DAT_032f
        jsr FUN_PRG4__b865
        lda a:DAT_0329
        ora #$04
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__b8dc
;============================================================================
; FUN_PRG4__b8dc (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b8dc:
        lda z:DAT_0047
        bne LAB_PRG4__b8ef
        lda #$0C
        sta z:DAT_0047
        lda a:DAT_0329
        ora #$08
        sta a:DAT_0329
        jsr FUN_PRG4__b865
LAB_PRG4__b8ef:
        rts


;============================================================================
; FUN_PRG4__b8f0
;============================================================================
; FUN_PRG4__b8f0 (size 39)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b8f0:
        ldy #$00
        lda a:DAT_0329
        and #$02
        bne LAB_PRG4__b916
        lda #$00
        sta a:DAT_06da
        lda a:DAT_0333
        sta a:DAT_0320
        lda #$00
        sta a:DAT_0331
        lda a:DAT_0329
        ora #$02
        sta a:DAT_0329
        lda #$5F
        jsr $C290
LAB_PRG4__b916:
        rts


;============================================================================
; FUN_PRG4__b917
;============================================================================
; FUN_PRG4__b917 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b917:
        lda #$00
        sta a:DAT_06d7
        sta a:DAT_06d8
        jsr FUN_PRG4__b92c
        jsr FUN_PRG4__b954
        sty a:DAT_0354
        jsr FUN_PRG4__8fa4
        rts


;============================================================================
; FUN_PRG4__b92c
;============================================================================
; FUN_PRG4__b92c (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b92c:
        lda a:DAT_06d6
        bne LAB_PRG4__b93b
        lda a:DAT_0329
        and #$08
        beq LAB_PRG4__b93b
        jsr FUN_PRG4__b93c
LAB_PRG4__b93b:
        rts


;============================================================================
; FUN_PRG4__b93c
;============================================================================
; FUN_PRG4__b93c (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b93c:
        lda a:DAT_0329
        and #$08
        beq LAB_PRG4__b953
        lda z:RngState
        and #$10
        bne LAB_PRG4__b953
        lda #$03
        sta a:DAT_0394
        lda #$01
        sta a:DAT_06d6
LAB_PRG4__b953:
        rts


;============================================================================
; FUN_PRG4__b954
;============================================================================
; FUN_PRG4__b954 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b954:
        lda a:DAT_0394
        and #$FE
        beq LAB_PRG4__b972
        lsr
        bne LAB_PRG4__b961
        jmp LAB_PRG4__b972
LAB_PRG4__b961:
        jsr $C242
        .word FUN_PRG4__b978
        .word FUN_PRG4__b978
        .word FUN_PRG4__b978
        .word FUN_PRG4__b978
        .word FUN_PRG4__b975
        .word FUN_PRG4__b975
        .word FUN_PRG4__b978
LAB_PRG4__b972:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__b975
;============================================================================
; FUN_PRG4__b975 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b975:
        ldy #$00
        rts


;============================================================================
; FUN_PRG4__b978
;============================================================================
; FUN_PRG4__b978 (size 96)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b978:
        lda a:DAT_06d6
        inc a:DAT_06d6
        cmp #$01
        beq LAB_PRG4__b996
        cmp #$20
        bcc LAB_PRG4__b9e3
        lda #$00
        sta a:DAT_06d6
        lda a:DAT_0394
        and #$00
        sta a:DAT_0394
        ldy #$00
        rts
LAB_PRG4__b996:
        lda a:DAT_0321
        sta a:DAT_0374
        lda a:DAT_0323
        sta a:DAT_037c
        lda a:DAT_0325
        sta a:DAT_0384
        lda a:DAT_0327
        sta a:DAT_038c
        lda a:DAT_0329
        and #$01
        sta z:GameStateTablePtr
        lda a:DAT_0394
        ora z:GameStateTablePtr
        sta a:DAT_0394
        jsr FUN_PRG4__b9ec
        lda #$4F
        jsr $C290
        lda #$50
        jsr $C290
        lda #$51
        jsr $C290


;============================================================================
; FUN_PRG4__b9cf
;============================================================================
; FUN_PRG4__b9cf (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b9cf:
        lda a:DAT_03ac
        asl
        asl
        asl
        bcs LAB_PRG4__b9dd
        asl
        bcs LAB_PRG4__b9e0
        ldy #$00
        rts
LAB_PRG4__b9dd:
        ldy #$18
        rts
LAB_PRG4__b9e0:
        ldy #$17
        rts
LAB_PRG4__b9e3:
        lda #$06
        jsr FUN_PRG4__8f56
        jsr FUN_PRG4__b9cf
        rts


;============================================================================
; FUN_PRG4__b9ec
;============================================================================
; FUN_PRG4__b9ec (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b9ec:
        jsr FUN_PRG4__ad73
        stx a:DAT_03ac
        rts


;============================================================================
; FUN_PRG4__b9f3
;============================================================================
; FUN_PRG4__b9f3 (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__b9f3:
        lda #$00
        sta a:DAT_0306
        sta a:DAT_0307
        jsr FUN_PRG4__9a28
        jsr FUN_PRG4__ba13
        jsr FUN_PRG4__9a43
        ldx #$D8
        jsr $C22A
        sty a:DAT_0319
        jsr FUN_PRG4__9944
        jsr FUN_PRG4__8d20
        rts


;============================================================================
; FUN_PRG4__ba13
;============================================================================
; FUN_PRG4__ba13 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ba13:
        lda a:DAT_0329
        and #$68
        bne LAB_PRG4__ba37
        lda a:DAT_06d5
        bne LAB_PRG4__ba34
        jsr FUN_PRG4__ad73
        jsr FUN_PRG4__ad4d
        jsr FUN_PRG4__ba38
        tya
        jsr $C209
        .word FUN_PRG4__baae
        .word FUN_PRG4__bab7
        .word FUN_PRG4__bac0
        .word FUN_PRG4__baea
LAB_PRG4__ba34:
        dec a:DAT_06d5
LAB_PRG4__ba37:
        rts


;============================================================================
; FUN_PRG4__ba38
;============================================================================
; FUN_PRG4__ba38 (size 118)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__ba38:
        lda a:DAT_0207
        bne LAB_PRG4__ba84
        lda a:DAT_0205
        bne LAB_PRG4__ba84
        lda a:DAT_06da
        and #$10
        bne LAB_PRG4__baa6
        lda a:DAT_06da
        bne LAB_PRG4__ba8c
        lda a:DAT_0206
        cmp #$64
        bcs LAB_PRG4__ba84
        lda a:DAT_0204
        cmp #$64
        bcs LAB_PRG4__ba84
        lda a:DAT_0206
        cmp #$32
        bcs LAB_PRG4__ba73
        lda a:DAT_0204
        cmp #$32
        bcs LAB_PRG4__ba73
        lda z:DAT_00b6
        and #$08
        beq LAB_PRG4__ba73
        jmp LAB_PRG4__baa6
LAB_PRG4__ba73:
        lda a:DAT_0206
        cmp #$10
        bcc LAB_PRG4__ba8c
        lda a:DAT_0204
        cmp #$10
        bcc LAB_PRG4__ba8c
        jmp LAB_PRG4__ba84
LAB_PRG4__ba84:
        ldy #$00
        lda #$00
        sta a:DAT_06da
        rts
LAB_PRG4__ba8c:
        lda a:DAT_06da
        bne LAB_PRG4__ba97
        inc a:DAT_06da
        ldy #$01
        rts
LAB_PRG4__ba97:
        inc a:DAT_06da
        ldy #$01
        lda a:DAT_06da
        and #$10
        beq LAB_PRG4__baa5
        ldy #$02
LAB_PRG4__baa5:
        rts
LAB_PRG4__baa6:
        lda #$00
        sta a:DAT_06da
        ldy #$03
        rts


;============================================================================
; FUN_PRG4__baae
;============================================================================
; FUN_PRG4__baae (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__baae:
        lda a:DAT_0329
        and #$FB
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__bab7
;============================================================================
; FUN_PRG4__bab7 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__bab7:
        lda a:DAT_0329
        ora #$04
        sta a:DAT_0329
        rts


;============================================================================
; FUN_PRG4__bac0
;============================================================================
; FUN_PRG4__bac0 (size 42)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__bac0:
        lda a:DAT_0204
        cmp a:DAT_0206
        bcc LAB_PRG4__bace
        jsr FUN_PRG4__ad4d
        jmp LAB_PRG4__bad1
LAB_PRG4__bace:
        jsr FUN_PRG4__ad73
LAB_PRG4__bad1:
        stx a:DAT_032f
        lda z:DAT_0047
        bne LAB_PRG4__bae9
        lda #$54
        jsr $C290
        lda #$0C
        sta z:DAT_0047
        lda a:DAT_0329
        ora #$08
        sta a:DAT_0329
LAB_PRG4__bae9:
        rts


;============================================================================
; FUN_PRG4__baea
;============================================================================
; FUN_PRG4__baea (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__baea:
        lda a:DAT_032f
        cmp #$40
        bcc LAB_PRG4__baf5
        eor #$C0
        bne LAB_PRG4__baf7
LAB_PRG4__baf5:
        eor #$30
LAB_PRG4__baf7:
        sta a:DAT_032f
        lda #$10
        sta a:DAT_06d5
        lda a:DAT_0329
        ora #$80
        sta a:DAT_0329
        lda a:DAT_0329
        and #$FB
        sta a:DAT_0329
        rts
DAT_PRG4__bb10:
        .byte $52
DAT_PRG4__bb11:
        .byte $BB, $67, $BB, $74, $BB, $7E, $BB
DAT_PRG4__bb18:
        .byte $8F
DAT_PRG4__bb19:
        .byte $BB, $99, $BB, $AC, $BB, $B8, $BB, $C5
        .byte $BB, $CE, $BB, $D9, $BB, $E3, $BB, $EC
        .byte $BB, $F7, $BB, $05, $BC, $10, $BC, $1F
        .byte $BC, $1F, $BC, $1F, $BC, $1F, $BC, $1F
        .byte $BC, $1F, $BC, $1F, $BC, $1F, $BC, $1F
        .byte $BC, $1F, $BC, $1F, $BC, $1F, $BC, $1F
        .byte $BC, $1F, $BC, $1F, $BC, $1F, $BC
DAT_PRG4__bb50:
        .byte $27
DAT_PRG4__bb51:
        .byte $BC
        .byte $80, $01, $01, $01, $03, $01, $01, $01
        .byte $01, $02, $80, $80, $01, $01, $01, $03
        .byte $01, $01, $01, $08, $80, $80, $06, $06
        .byte $06, $07, $06, $06, $06, $08, $06, $06
        .byte $80, $80, $80, $01, $01, $01, $03, $01
        .byte $11, $11, $80, $80, $80, $0B, $0B, $0B
        .byte $0C, $0C, $0D, $0B, $0B, $0C, $80, $80
        .byte $80, $80, $80, $80, $80, $80, $01, $01
        .byte $01, $03, $01, $03, $17, $80, $80, $80
        .byte $01, $01, $01, $01, $01, $01, $01, $01
        .byte $01, $01, $01, $01, $01, $03, $01, $03
        .byte $80, $80, $80, $0B, $0B, $0B, $24, $0B
        .byte $0B, $0B, $0B, $0B, $80, $80, $80, $01
        .byte $01, $19, $1A, $1B, $1B, $1C, $1C, $80
        .byte $80, $19, $1A, $80, $0B, $0B, $0B, $0B
        .byte $0B, $0B, $80, $80, $80, $0B, $0B, $0B
        .byte $0B, $80, $80, $80, $80, $80, $80, $80
        .byte $01, $01, $01, $03, $03, $3D, $3D, $80
        .byte $80, $80, $01, $01, $01, $01, $03, $01
        .byte $80, $80, $80, $0B, $0B, $0B, $24, $24
        .byte $24, $24, $80, $80, $24, $80, $01, $01
        .byte $01, $01, $01, $01, $01, $01, $80, $80
        .byte $80, $80, $80, $80, $0B, $21, $22, $0B
        .byte $0B, $0B, $80, $80, $80, $80, $80, $20
        .byte $20, $20, $20, $20, $0B, $0B, $80, $80
        .byte $80, $80, $80, $80, $80, $80, $00, $00
        .byte $00, $00, $11, $80, $80
DAT_PRG4__bc27:
        .byte $80, $80, $80, $80, $80, $80, $2C, $2C
        .byte $2C, $2D, $2E, $2D, $2E, $32, $32, $32
        .byte $32, $80, $80, $2F, $2F, $2F, $2F, $80
        .byte $80, $30, $30, $80, $80, $80, $80, $80
        .byte $80, $32, $32, $32, $32
DAT_PRG4__bc4c:
        .byte $8E
DAT_PRG4__bc4d:
        .byte $BC, $A3, $BC, $B0, $BC, $BA, $BC
DAT_PRG4__bc54:
        .byte $CC
DAT_PRG4__bc55:
        .byte $BC, $D6, $BC, $E9, $BC, $F5, $BC, $02
        .byte $BD, $0B, $BD, $16, $BD, $20, $BD, $29
        .byte $BD, $34, $BD, $42, $BD, $4D, $BD, $5C
        .byte $BD, $5C, $BD, $5C, $BD, $5C, $BD, $5C
        .byte $BD, $5C, $BD, $5C, $BD, $5C, $BD, $5C
        .byte $BD, $5C, $BD, $5C, $BD, $5C, $BD, $5C
        .byte $BD, $5C, $BD, $5C, $BD, $5C, $BD
DAT_PRG4__bc8c:
        .byte $64
DAT_PRG4__bc8d:
        .byte $BD
        .byte $80, $80, $80, $80, $80, $80, $04, $80
        .byte $80, $05, $80, $80, $80, $80, $80, $80
        .byte $80, $10, $10, $80, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $09, $80, $0A, $0A
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $10, $10, $80, $80, $80, $80, $80, $80
        .byte $80, $80, $0E, $80, $0F, $2B, $2B, $80
        .byte $80, $80, $2B, $80, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $18, $0E, $80, $80
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $12, $80, $80, $80, $80, $80, $80, $80
        .byte $80, $80, $25, $25, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $1D, $1E, $80, $1F
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $15, $80, $80, $80, $80, $80, $80, $80
        .byte $80, $26, $3B, $3B, $3B, $3B, $80, $80
        .byte $80, $80, $80, $80, $80, $13, $0B, $0B
        .byte $80, $80, $80, $80, $80, $80, $80, $16
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $80, $29, $2A, $80, $80, $3A, $80, $01
        .byte $01, $01, $01, $80, $80, $80, $23, $80
        .byte $80, $80, $80, $80, $80, $80, $80, $22
        .byte $80, $0B, $0B, $80, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $38, $80, $39, $80
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $80, $80, $10, $0F, $80, $80
DAT_PRG4__bd64:
        .byte $80, $80, $80, $80, $80, $80, $2C, $2C
        .byte $2C, $2D, $2E, $2D, $2E, $3C, $3C, $3C
        .byte $3C, $80, $33, $2F, $2F, $2F, $2F, $2D
        .byte $2D, $30, $30, $80, $80, $34, $35, $36
        .byte $37, $32, $32, $32, $32
DAT_PRG4__bd89:
        .byte $F0
DAT_PRG4__bd8a:
        .byte $00
DAT_PRG4__bd8b:
        .byte $20
DAT_PRG4__bd8c:
        .byte $08, $F0, $04, $30, $06, $F0, $F4, $28
        .byte $06, $F0, $04, $28, $06, $DB, $18, $0A
        .byte $08, $E0, $30, $0A, $08, $F0, $06, $30
        .byte $08, $F0, $06, $28, $08, $F0, $04, $30
        .byte $08, $DC, $24, $08, $04, $DC, $00, $0C
        .byte $06, $F0, $00, $30, $08, $F0, $00, $24
        .byte $08, $F0, $00, $20, $08, $F9, $24, $0B
        .byte $04, $D8, $1C, $08, $04, $D5, $20, $08
        .byte $04, $E8, $08, $28, $06, $E6, $24, $08
        .byte $04, $D0, $24, $08, $04, $F0, $04, $38
        .byte $06, $D0, $1E, $08, $04, $D8, $1D, $08
        .byte $04, $F8, $04, $18, $04, $CC, $1C, $08
        .byte $04, $F8, $08, $18, $08, $00, $04, $14
        .byte $0C, $F0, $F4, $30, $06, $F0, $08, $28
        .byte $08, $D0, $1C, $10, $04, $F8, $1C, $10
        .byte $04, $00, $1C, $08, $04, $F0, $00, $30
        .byte $06, $F0, $00, $28, $08, $F8, $04, $28
        .byte $08, $D0, $20, $08, $04, $F0, $04, $28
        .byte $08, $D0, $18, $08, $04, $D0, $1C, $08
        .byte $04, $C8, $08, $08, $04, $CD, $E8, $08
        .byte $04, $E0, $40, $10, $40, $E0, $00, $80
        .byte $08, $F0, $30, $08, $08, $00, $00, $08
        .byte $04, $00, $00, $08, $08, $00, $00, $10
        .byte $04, $00, $00, $10, $0C, $00, $00, $10
        .byte $10, $00, $00, $00, $00, $0C, $00, $20
        .byte $10, $00, $00, $18, $04, $00, $00, $80
        .byte $08, $80, $00, $80, $08, $00, $C0, $10
        .byte $40, $00, $40, $10, $40, $3C, $04, $50
        .byte $06, $E0, $08, $50, $06, $60, $00, $80
        .byte $08, $E0, $00, $20, $08, $0C, $00, $10
        .byte $08, $D0, $04, $18, $06
DAT_PRG4__be81:
        .byte $02, $03, $04, $05


;============================================================================
; FUN_PRG4__be85
;============================================================================
; FUN_PRG4__be85 (size 58)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG4__be85:
        bit a:DAT_043f
        bvc LAB_PRG4__be8f
        lda #$00
        sta a:PaletteMailbox2
LAB_PRG4__be8f:
        lda a:DAT_04bf
        inc a:DAT_04bf
        and #$0C
        lsr
        lsr
        tax
        lda $BE81,X
        sta a:DAT_0447
        lda #$00
        sta a:DAT_0487
        ldx #$00
        bit a:DAT_049f
        bmi LAB_PRG4__beb4
        lda #$F8
        jsr FUN_PRG4__b01e
        jmp LAB_PRG4__beb9
LAB_PRG4__beb4:
        lda #$08
        jsr FUN_PRG4__b02e
LAB_PRG4__beb9:
        lda #$F8
        jsr FUN_PRG4__b042
        rts
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF

