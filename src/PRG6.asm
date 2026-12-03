
;============================================================================
; Saki!! Otoko Juku (J).nes
;
; PRG6 ($8000 - $bfff) - switchable bank
;============================================================================

    .segment "PRG6"
    .reloc

        .byte $00, $C0, $00, $C0, $9A, $8B, $DA, $8B
        .byte $CA, $8C, $0A, $8D, $FA, $8D, $3A, $8E
        .byte $2A, $8F, $6A, $8F, $5A, $90, $9A, $90
        .byte $8A, $91, $CA, $91, $BA, $92, $FA, $92
        .byte $EA, $93, $2A, $94, $1A, $95, $5A, $95
        .byte $4A, $96, $8A, $96, $7A, $97, $BA, $97
        .byte $AA, $98, $EA, $98, $DA, $99, $1A, $9A
        .byte $0A, $9B, $4A, $9B, $3A, $9C, $7A, $9C
        .byte $6A, $9D, $AA, $9D, $9A, $9E, $DA, $9E
        .byte $CA, $9F, $0A, $A0, $FA, $A0, $3A, $A1
        .byte $2A, $A8, $6A, $A8, $5A, $A9, $9A, $A9
        .byte $8A, $AA, $CA, $AA, $BA, $AB, $FA, $AB
        .byte $EA, $AC, $2A, $AD, $1A, $AE, $5A, $AE
        .byte $4A, $AF, $8A, $AF, $7A, $B0, $BA, $B0
        .byte $AA, $B1, $EA, $B1, $DA, $B2, $1A, $B3
        .byte $0A, $B4, $4A, $B4, $3A, $B5, $7A, $B5
Prg6FuncPtrTable:
        .word Prg6Call00
        .word Prg6Call02
        .word Prg6Call04
        .word Prg6Call06
        .word Phase8_ToggleSelect
        .word PhaseA_WaitAnim
        .word FUN_PRG6__9519
        .word PhaseE_Dispatch7
        .word Prg6Call10
        .word Prg6Call12
        .word Phase14_Dispatch7
        .word Prg6Call16
        .word FUN_PRG6__83c8
        .word FUN_PRG6__98f9
        .word Prg6Call1c
        .word SetupVersusScreen
        .word Phase20_Dispatch7
        .word Prg6Call22
        .word Phase24_Dispatch7
        .word Prg6Call26
        .word Phase28_Dispatch7
        .word Prg6Call2a
        .word Phase2C_DispatchF
        .word FUN_PRG6__97f5
        .word Phase30_PrepareAnim
        .word Prg6Call32
        .word Phase34_SetupDispatch
        .word Phase36_DispatchVar


;============================================================================
; Prg6Call00
;============================================================================
; Prg6Call00 (size 3)
;
; FarCallTable $00 → PRG6 （semantics TBD）
;
;============================================================================

Prg6Call00:
        jsr FUN_PRG6__9519


;============================================================================
; Prg6LoadC0
;============================================================================
; Prg6LoadC0 (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

Prg6LoadC0:
        lda z:ActiveCharIdx
        sta z:DAT_00c0


;============================================================================
; Prg6SetupBase
;============================================================================
; Prg6SetupBase (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

Prg6SetupBase:
        lda #$00
        jsr FUN_PRG6__94d0
        lda #$00
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$0C
        jsr $C28D
        lda #$00
        sta z:DAT_006b
        sta z:DAT_001b


;============================================================================
; Prg6Call00Main
;============================================================================
; Prg6Call00Main (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

Prg6Call00Main:
        jsr ApiDispatchPhase


;============================================================================
; FUN_PRG6__80da
;============================================================================
; FUN_PRG6__80da (size 88)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__80da:
        lda #$00
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$0B
        bne Prg6Call00Main
        lda #$02
        jsr FUN_PRG6__950c
        ldx #$00
        stx z:DAT_001b
LAB_PRG6__80f5:
        lda $87,X
        bne LAB_PRG6__80fe
        lda z:DAT_001b
        jsr $C206
LAB_PRG6__80fe:
        inc z:DAT_001b
        ldx z:DAT_001b
        cpx #$04
        bne LAB_PRG6__80f5
        lda z:GameModeFlags
        beq LAB_PRG6__812d
        lda z:DAT_0081
        and #$0F
        beq LAB_PRG6__812d
        lda #$00
        sta z:DAT_006b
        sta z:DAT_001b
LAB_PRG6__8116:
        jsr FUN_PRG6__814f
        bcs LAB_PRG6__8125
        lda #$01
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
LAB_PRG6__8125:
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$0B
        bne LAB_PRG6__8116
LAB_PRG6__812d:
        ldx #$14
        jmp FUN_PRG6__984f
        .byte $00, $01, $03, $02


;============================================================================
; ApiDispatchPhase
;============================================================================
; ApiDispatchPhase (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

ApiDispatchPhase:
        jsr $C209
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word FUN_PRG6__8194
        .word LAB_PRG6__8190
        .word FUN_PRG6__9756
        .word LAB_PRG6__818c
        .word LAB_PRG6__8188
        .word FUN_PRG6__9756


;============================================================================
; FUN_PRG6__814f
;============================================================================
; FUN_PRG6__814f (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__814f:
        jsr $C209
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word LAB_PRG6__8174
        .word FUN_PRG6__8181
        .word LAB_PRG6__8170
        .word FUN_PRG6__8181
        .word LAB_PRG6__816c
        .word FUN_PRG6__8181
        .word FUN_PRG6__8168
        .word FUN_PRG6__8181


;============================================================================
; FUN_PRG6__8168
;============================================================================
; FUN_PRG6__8168 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8168:
        ldx #$07
        bne LAB_PRG6__8176
LAB_PRG6__816c:
        ldx #$06
        bne LAB_PRG6__8176
LAB_PRG6__8170:
        ldx #$05
        bne LAB_PRG6__8176
LAB_PRG6__8174:
        ldx #$04
LAB_PRG6__8176:
        lda $87,X
        sta z:DAT_00cf
        beq LAB_PRG6__817f
        txa
        bne LAB_PRG6__8198
LAB_PRG6__817f:
        sec
        rts


;============================================================================
; FUN_PRG6__8181
;============================================================================
; FUN_PRG6__8181 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8181:
        lda z:DAT_00cf
        beq LAB_PRG6__817f
        jmp FUN_PRG6__9756
LAB_PRG6__8188:
        lda #$03
        bne LAB_PRG6__8198
LAB_PRG6__818c:
        lda #$02
        bne LAB_PRG6__8198
LAB_PRG6__8190:
        lda #$01
        bne LAB_PRG6__8198


;============================================================================
; FUN_PRG6__8194
;============================================================================
; FUN_PRG6__8194 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8194:
        lda #$00
        sta z:DAT_006b
LAB_PRG6__8198:
        asl
        tay
        jmp FUN_PRG6__9759


;============================================================================
; FUN_PRG6__819d
;============================================================================
; FUN_PRG6__819d (size 141)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__819d:
        ldx z:DAT_00c0
        stx z:ActiveCharIdx
        stx z:DAT_0010
        lda z:NmiState
        and #$F0
        cmp #$A0
        beq LAB_PRG6__81ff
        lda z:GameModeFlags
        pha
        lda #$00
        sta z:GameModeFlags
        jsr FUN_PRG6__97f5
        pla
        sta z:GameModeFlags
        lda #$00
        sta a:DAT_013f
        lda z:NmiState
        and #$F0
        cmp #$E0
        beq LAB_PRG6__81f5
        cmp #$30
        beq LAB_PRG6__81f1
        lda #$22
        ldy z:GameModeFlags
        bne LAB_PRG6__81d3
        lda #$01
        bne LAB_PRG6__81db
LAB_PRG6__81d3:
        ldy z:ActiveCharIdx
        cpy z:ActiveCharIdx
        bne LAB_PRG6__81db
        lda #$2C
LAB_PRG6__81db:
        jsr FUN_PRG6__92ab
        inc z:NmiState
        lda #$02
        sta z:SplitModeSelect
LAB_PRG6__81e4:
        lda z:ActiveCharIdx
        sta z:DAT_00c0
        jsr FUN_PRG6__8276
        lda a:DAT_0223
        beq LAB_PRG6__8202
        rts
LAB_PRG6__81f1:
        lda #$2C
        bne LAB_PRG6__81d3
LAB_PRG6__81f5:
        lda #$2F
        ldx z:SceneId
        bne LAB_PRG6__81db
        lda #$1F
        bne LAB_PRG6__81db
LAB_PRG6__81ff:
        inc z:NmiState
        rts
LAB_PRG6__8202:
        lda z:NmiState
        and #$F0
        cmp #$90
        bne LAB_PRG6__8215
        sta z:NmiState
        lda #$00
        sta z:PhaseIndex
        lda #$89
        jmp $C21E
LAB_PRG6__8215:
        cmp #$30
        beq LAB_PRG6__826e
        cmp #$80
        beq LAB_PRG6__826e
        cmp #$A0
        beq LAB_PRG6__826e
        cmp #$E0
        beq LAB_PRG6__826e
        lda #$87
        jmp $C21E


;============================================================================
; PhaseA_WaitAnim
;============================================================================
; PhaseA_WaitAnim (size 76)
;
;============================================================================

PhaseA_WaitAnim:
        lda z:NmiState
        cmp #$51
        beq LAB_PRG6__81e4
        lda z:Joy1Edge
        and #$02
        bne LAB_PRG6__8202
        lda z:Joy1Edge
        and #$01
        beq LAB_PRG6__823f
        jmp FUN_PRG6__819d
LAB_PRG6__823f:
        lda z:DAT_00c0
        sta z:DAT_00c4
        lda z:Joy1Edge
        and #$C0
        beq LAB_PRG6__8257
        bmi LAB_PRG6__8251
        jsr FUN_PRG6__829d
        jmp LAB_PRG6__826e
LAB_PRG6__8251:
        jsr FUN_PRG6__82a7
        jmp LAB_PRG6__826e
LAB_PRG6__8257:
        lda z:GameModeFlags
        beq LAB_PRG6__826e
        lda z:Joy1Edge
        and #$30
        beq LAB_PRG6__826e
        cmp #$10
        beq LAB_PRG6__826b
        jsr FUN_PRG6__82ce
        jmp LAB_PRG6__826e
LAB_PRG6__826b:
        jsr FUN_PRG6__82bf
LAB_PRG6__826e:
        ldx #$3F
        lda z:FrameCounterLo
        and #$10
        bne LAB_PRG6__8278


;============================================================================
; FUN_PRG6__8276
;============================================================================
; FUN_PRG6__8276 (size 39)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8276:
        ldx #$00
LAB_PRG6__8278:
        stx a:DAT_0701
        ldx #$27
        lda z:DAT_00c0
        and #$04
        beq LAB_PRG6__8285
        ldx #$6F
LAB_PRG6__8285:
        stx a:OamShadow
        lda #$00
        sta a:DAT_0702
        lda z:DAT_00c0
        and #$03
        tax
        lda $AD8B,X
        sta a:DAT_0703
        ldx #$04
        stx z:OamIndex
        rts


;============================================================================
; FUN_PRG6__829d
;============================================================================
; FUN_PRG6__829d (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__829d:
        dec z:DAT_00c4
        bmi LAB_PRG6__82ed
        jsr FUN_PRG6__82df
        bcs FUN_PRG6__829d
        rts


;============================================================================
; FUN_PRG6__82a7
;============================================================================
; FUN_PRG6__82a7 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__82a7:
        ldx #$04
        lda z:GameModeFlags
        beq LAB_PRG6__82af
        ldx #$08
LAB_PRG6__82af:
        stx z:DAT_0000
        inc z:DAT_00c4
        lda z:DAT_00c4
        cmp z:DAT_0000
        bcs LAB_PRG6__82ed
        jsr FUN_PRG6__82df
        bcs FUN_PRG6__82a7
        rts


;============================================================================
; FUN_PRG6__82bf
;============================================================================
; FUN_PRG6__82bf (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__82bf:
        lda z:DAT_00c4
        sec
        sbc #$04
        sta z:DAT_00c4
        bmi LAB_PRG6__82ed
        jsr FUN_PRG6__82df
        bcs FUN_PRG6__82bf
        rts


;============================================================================
; FUN_PRG6__82ce
;============================================================================
; FUN_PRG6__82ce (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__82ce:
        lda z:DAT_00c4
        clc
        adc #$04
        sta z:DAT_00c4
        cmp #$08
        bcs LAB_PRG6__82ed
        jsr FUN_PRG6__82df
        bcs FUN_PRG6__82ce
        rts


;============================================================================
; FUN_PRG6__82df
;============================================================================
; FUN_PRG6__82df (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__82df:
        lda z:NmiState
        and #$F0
        cmp #$A0
        beq LAB_PRG6__82ef
        ldx z:DAT_00c4
        lda $87,X
        bne LAB_PRG6__82ef
LAB_PRG6__82ed:
        sec
        rts
LAB_PRG6__82ef:
        lda z:DAT_00c4
        sta z:DAT_00c0
        clc
        rts


;============================================================================
; Prg6Call16
;============================================================================
; Prg6Call16 (size 73)
;
; FarCallTable $16 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call16:
        lda z:PhaseIndex
        beq LAB_PRG6__8307
        cmp #$01
        beq LAB_PRG6__8342
        lda #$01
        sta z:SplitModeSelect
        jsr FUN_PRG6__9519
        jmp Prg6LoadC0
LAB_PRG6__8307:
        lda #$40
        sta a:DAT_013f
        jsr FUN_PRG6__9519
        lda #$01
        jsr FUN_PRG6__94d0
        lda #$00
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$00
        sta z:DAT_00c0
        lda #$02
        sta z:SplitModeSelect
        lda #$00
        sta z:DAT_001b
LAB_PRG6__8328:
        jsr SUB_PRG6__837f


;============================================================================
; FUN_PRG6__832b
;============================================================================
; FUN_PRG6__832b (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__832b:
        lda #$03
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$02
        bne LAB_PRG6__8328
        ldx z:DAT_0085
        jmp FUN_PRG6__984f
LAB_PRG6__8342:
        jsr FUN_PRG6__8355
        lda z:ActiveCharIdx
        lsr
        sta a:ChrBankShadow2
        ldx z:ActiveCharIdx
        jsr FUN_PRG6__9859
        ldx z:DAT_0085
        jmp FUN_PRG6__984f


;============================================================================
; FUN_PRG6__8355
;============================================================================
; FUN_PRG6__8355 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8355:
        jsr FUN_PRG6__9522


;============================================================================
; FUN_PRG6__8358
;============================================================================
; FUN_PRG6__8358 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8358:
        lda #$01
        jsr FUN_PRG6__94d0
        lda #$02
        jsr FUN_PRG6__94e3
        jsr $C21B


;============================================================================
; FUN_PRG6__8365
;============================================================================
; FUN_PRG6__8365 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8365:
        lda #$00
        sta z:DAT_001b
LAB_PRG6__8369:
        jsr ApiDispatchPhase__


;============================================================================
; FUN_PRG6__836c
;============================================================================
; FUN_PRG6__836c (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__836c:
        lda #$04
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$06
        bne LAB_PRG6__8369
        rts
SUB_PRG6__837f:
        jsr $C209
        .word VersusNullHandler
        .word FUN_PRG6__8386


;============================================================================
; FUN_PRG6__8386
;============================================================================
; FUN_PRG6__8386 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8386:
        jsr FUN_PRG6__9867
        lda #$03
        sta a:MapperConfigReg
        jmp FUN_PRG6__9725


;============================================================================
; ApiDispatchPhase__
;============================================================================
; ApiDispatchPhase__ (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

ApiDispatchPhase__:
        jsr $C209
        .word FUN_PRG6__83a0
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler


;============================================================================
; FUN_PRG6__83a0
;============================================================================
; FUN_PRG6__83a0 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__83a0:
        lda z:NmiState
        jsr FUN_PRG6__8800
        jsr $C209
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96fe
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96ed
        .word FUN_PRG6__9707
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96e8
        .word FUN_PRG6__971b
        .word FUN_PRG6__971b
        .word FUN_PRG6__971b
        .word FUN_PRG6__971b
        .word FUN_PRG6__971b


;============================================================================
; FUN_PRG6__83c8
;============================================================================
; FUN_PRG6__83c8 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__83c8:
        lda z:NmiState
        and #$07
        jsr $C209
        .word FUN_PRG6__83df
        .word LAB_PRG6__83e6
        .word LAB_PRG6__842e
        .word LAB_PRG6__8436
        .word LAB_PRG6__842a
        .word LAB_PRG6__8440
        .word LAB_PRG6__8456
        .word FUN_PRG6__8459


;============================================================================
; FUN_PRG6__83df
;============================================================================
; FUN_PRG6__83df (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__83df:
        inc z:NmiState
        lda #$16
        jmp FUN_PRG6__92ab
LAB_PRG6__83e6:
        lda #$01
        and z:Joy1Edge
        bne LAB_PRG6__8416
        ldx #$00
        lda #$30
        and z:Joy1Edge
        beq FUN_PRG6__83fb
        cmp #$10
        beq LAB_PRG6__83f9
        inx
LAB_PRG6__83f9:
        stx z:DAT_00c0


;============================================================================
; FUN_PRG6__83fb
;============================================================================
; FUN_PRG6__83fb (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__83fb:
        lda #$3F
        ldx z:DAT_00c0
        beq LAB_PRG6__8403
        lda #$4F
LAB_PRG6__8403:
        sta a:OamShadow
        lda #$00
        sta a:DAT_0701
        lda #$00
        sta a:DAT_0702
        lda #$68
        sta a:DAT_0703
        rts
LAB_PRG6__8416:
        jsr FUN_PRG6__83fb
        lda #$94
        ldx z:DAT_00c0
        beq LAB_PRG6__8421
        lda #$92
LAB_PRG6__8421:
        sta z:NmiState
        inc z:PhaseIndex
        lda #$89
        jmp $C21E
LAB_PRG6__842a:
        lda #$18
        bne LAB_PRG6__8430
LAB_PRG6__842e:
        lda #$17
LAB_PRG6__8430:
        jsr FUN_PRG6__92ab
        inc z:NmiState
LAB_PRG6__8435:
        rts
LAB_PRG6__8436:
        lda a:DAT_0223
        bne LAB_PRG6__8435
        lda #$87
        jmp $C21E
LAB_PRG6__8440:
        lda a:DAT_0223
        bne LAB_PRG6__8435
        lda z:ActiveCharIdx
        sta z:DAT_0085
        lda #$01
        sta z:SplitModeSelect
        inc z:PhaseIndex
        inc z:NmiState
        lda #$89
        jmp $C21E
LAB_PRG6__8456:
        jmp PhaseA_WaitAnim


;============================================================================
; FUN_PRG6__8459
;============================================================================
; FUN_PRG6__8459 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8459:
        jsr FUN_PRG6__8276
        lda a:DAT_0223
        bne LAB_PRG6__8466
        lda #$87
        jmp $C21E
LAB_PRG6__8466:
        rts


;============================================================================
; Prg6Call02
;============================================================================
; Prg6Call02 (size 44)
;
; FarCallTable $02 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call02:
        lda #$0C
        jsr $C28D
        jsr FUN_PRG6__9519
        lda #$02
        jsr FUN_PRG6__94d0
        lda #$01
        jsr FUN_PRG6__94e3
        jsr $C21B
        jsr FUN_PRG6__8805
        lda #$00
        sta z:DAT_006b
        sta z:DAT_001b
LAB_PRG6__8485:
        lda z:PhaseIndex
        bpl LAB_PRG6__8491
        lda z:DAT_001b
        jsr FUN_PRG6__84ee
        jmp LAB_PRG6__8496
LAB_PRG6__8491:
        lda z:DAT_001b
        jsr FUN_PRG6__84af
LAB_PRG6__8496:
        bcs LAB_PRG6__84a2
        lda #$05
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
LAB_PRG6__84a2:
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$1E
        bne LAB_PRG6__8485
        ldx #$14
        jmp FUN_PRG6__984f


;============================================================================
; FUN_PRG6__84af
;============================================================================
; FUN_PRG6__84af (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__84af:
        jsr $C209
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word LAB_PRG6__877c
        .word LAB_PRG6__8778
        .word LAB_PRG6__8774
        .word LAB_PRG6__8770
        .word LAB_PRG6__8792
        .word LAB_PRG6__878e
        .word LAB_PRG6__878a
        .word LAB_PRG6__8786
        .word LAB_PRG6__87cf
        .word LAB_PRG6__87cb
        .word FUN_PRG6__87c7
        .word LAB_PRG6__87c3
        .word LAB_PRG6__87ed
        .word LAB_PRG6__87e9
        .word FUN_PRG6__87e5
        .word LAB_PRG6__87e1
        .word FUN_PRG6__8194
        .word FUN_PRG6__9756
        .word LAB_PRG6__8190
        .word FUN_PRG6__9756
        .word LAB_PRG6__818c
        .word FUN_PRG6__9756
        .word LAB_PRG6__8188
        .word FUN_PRG6__9756
        .word VersusNullHandler
        .word FUN_PRG6__8530


;============================================================================
; FUN_PRG6__84ee
;============================================================================
; FUN_PRG6__84ee (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__84ee:
        jsr $C209
        .word FUN_PRG6__86e0
        .word LAB_PRG6__86dc
        .word LAB_PRG6__86d8
        .word LAB_PRG6__86d4
        .word LAB_PRG6__86f5
        .word LAB_PRG6__86f1
        .word LAB_PRG6__86ed
        .word LAB_PRG6__86e9
        .word LAB_PRG6__870e
        .word LAB_PRG6__870a
        .word LAB_PRG6__8706
        .word LAB_PRG6__8702
        .word FUN_PRG6__8727
        .word LAB_PRG6__8723
        .word LAB_PRG6__871f
        .word LAB_PRG6__871b
        .word FUN_PRG6__852d
        .word FUN_PRG6__852d
        .word FUN_PRG6__852d
        .word FUN_PRG6__852d
        .word FUN_PRG6__875b
        .word FUN_PRG6__8181
        .word FUN_PRG6__8757
        .word FUN_PRG6__8181
        .word FUN_PRG6__8753
        .word FUN_PRG6__8181
        .word LAB_PRG6__874f
        .word FUN_PRG6__8181
        .word VersusNullHandler
        .word FUN_PRG6__854b


;============================================================================
; FUN_PRG6__852d
;============================================================================
; FUN_PRG6__852d (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__852d:
        jmp ClearCmdBuffer


;============================================================================
; FUN_PRG6__8530
;============================================================================
; FUN_PRG6__8530 (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8530:
        lda #$FF
        sta a:DAT_0524
LAB_PRG6__8535:
        lda #$FD
        sta a:PpuCmdStream
        lda #$00
        sta a:DAT_0521
        lda #$FE
        sta a:DAT_0522
        lda #$00
        sta a:DAT_0523
        clc
        rts


;============================================================================
; FUN_PRG6__854b
;============================================================================
; FUN_PRG6__854b (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__854b:
        lda #$00
        sta a:DAT_0524
        beq LAB_PRG6__8535


;============================================================================
; Prg6Call12
;============================================================================
; Prg6Call12 (size 5)
;
; FarCallTable $12 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call12:
        lda z:PhaseIndex
        jsr $C209
        .word LAB_PRG6__85e1
        .word FUN_PRG6__8596
        .word FUN_PRG6__857f
        .word FUN_PRG6__855f


;============================================================================
; FUN_PRG6__855f
;============================================================================
; FUN_PRG6__855f (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__855f:
        lda #$01
        sta z:SplitModeSelect
        jsr FUN_PRG6__9522
        lda #$03
        jsr FUN_PRG6__94d0
        ldx #$14
        sta z:DAT_0085
        lda #$01
        jsr FUN_PRG6__94e3
        jsr $C21B
        jsr FUN_PRG6__8365
        ldx z:DAT_0085
        jmp FUN_PRG6__984f


;============================================================================
; FUN_PRG6__857f
;============================================================================
; FUN_PRG6__857f (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__857f:
        jsr FUN_PRG6__9522
        ldx #$00


;============================================================================
; Phase3C_FindSlot
;============================================================================
; Phase3C_FindSlot (size 18)
;
;============================================================================

Phase3C_FindSlot:
        lda z:DAT_0080
        and $C070,X
        bne LAB_PRG6__858e
        inx
        bne Phase3C_FindSlot
LAB_PRG6__858e:
        stx z:DAT_00c0
        jsr Prg6SetupBase
        jmp FUN_PRG6__85d2


;============================================================================
; FUN_PRG6__8596
;============================================================================
; FUN_PRG6__8596 (size 42)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8596:
        jsr FUN_PRG6__9519
        lda #$01
        jsr FUN_PRG6__94d0
        lda #$00
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$02
        sta z:SplitModeSelect
        lda #$80
        ldx z:GameModeFlags
        bne LAB_PRG6__85b6
        lda z:ActiveCharIdx
        lsr
        sta a:ChrBankShadow3
LAB_PRG6__85b6:
        sta a:DAT_013f
        lda #$00
        sta z:DAT_001b
LAB_PRG6__85bd:
        jsr FUN_PRG6__868f


;============================================================================
; FUN_PRG6__85c0
;============================================================================
; FUN_PRG6__85c0 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__85c0:
        lda #$0B
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$03
        bne LAB_PRG6__85bd


;============================================================================
; FUN_PRG6__85d2
;============================================================================
; FUN_PRG6__85d2 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__85d2:
        ldx z:DAT_0085
        lda z:GameModeFlags
        beq LAB_PRG6__85de
        lda z:RoundNumber
        clc
        adc #$04
        tax
LAB_PRG6__85de:
        jmp FUN_PRG6__984f
LAB_PRG6__85e1:
        lda #$09
        jsr $C28D
        lda #$09
        sta a:DAT_013f
        jsr FUN_PRG6__9519
        lda #$02
        jsr FUN_PRG6__94d0
        lda #$01
        jsr FUN_PRG6__94e3
        lda #$27
        sta a:DAT_0117
        lda #$17
        sta a:DAT_0118
        lda #$07
        sta a:DAT_0119
        jsr $C21B
        jsr FUN_PRG6__885a
        lda #$02
        sta z:SplitModeSelect
        ldx z:ActiveCharIdx
        lda $87,X
        sta z:DAT_00c1
        lda #$00
        sta z:FrameCounterLo
        sta z:FrameCounterHi
        sta z:DAT_006b
        sta z:DAT_001b
LAB_PRG6__8621:
        lda z:ActiveCharIdx
        cmp #$04
        bcc LAB_PRG6__862f
        lda z:DAT_001b
        jsr FUN_PRG6__866e
        jmp FUN_PRG6__8634
LAB_PRG6__862f:
        lda z:DAT_001b
        jsr FUN_PRG6__864d


;============================================================================
; FUN_PRG6__8634
;============================================================================
; FUN_PRG6__8634 (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8634:
        bcs LAB_PRG6__8640
        lda #$06
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
LAB_PRG6__8640:
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$0F
        bne LAB_PRG6__8621
        ldx #$12
        jmp FUN_PRG6__984f


;============================================================================
; FUN_PRG6__864d
;============================================================================
; FUN_PRG6__864d (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__864d:
        jsr $C209
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word FUN_PRG6__8194
        .word FUN_PRG6__9756
        .word LAB_PRG6__8190
        .word FUN_PRG6__9756
        .word LAB_PRG6__818c
        .word FUN_PRG6__9756
        .word LAB_PRG6__8188
        .word FUN_PRG6__9756
        .word FUN_PRG6__86a4


;============================================================================
; FUN_PRG6__866e
;============================================================================
; FUN_PRG6__866e (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__866e:
        jsr $C209
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word FUN_PRG6__875b
        .word FUN_PRG6__8181
        .word FUN_PRG6__8757
        .word FUN_PRG6__8181
        .word FUN_PRG6__8753
        .word FUN_PRG6__8181
        .word LAB_PRG6__874f
        .word FUN_PRG6__8181
        .word FUN_PRG6__86a4


;============================================================================
; FUN_PRG6__868f
;============================================================================
; FUN_PRG6__868f (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__868f:
        jsr $C209
        .word VersusNullHandler
        .word FUN_PRG6__8698
        .word FUN_PRG6__86b5


;============================================================================
; FUN_PRG6__8698
;============================================================================
; FUN_PRG6__8698 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8698:
        lda z:ActiveCharIdx
        lsr
        sta a:ChrBankShadow2
        sta a:ChrBankShadow3
        jmp FUN_PRG6__96ed


;============================================================================
; FUN_PRG6__86a4
;============================================================================
; FUN_PRG6__86a4 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__86a4:
        lda #$03
        sta a:MapperConfigReg
        ldx z:ActiveCharIdx
        lda $87,X
        bne LAB_PRG6__86b2
        jmp FUN_PRG6__971f
LAB_PRG6__86b2:
        jmp LAB_PRG6__9723


;============================================================================
; FUN_PRG6__86b5
;============================================================================
; FUN_PRG6__86b5 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__86b5:
        lda #$03
        sta a:MapperConfigReg
        lda z:GameModeFlags
        beq LAB_PRG6__86c1
        jmp FUN_PRG6__96fe
LAB_PRG6__86c1:
        lda #$40
        sta a:DAT_013f
        ldx #$14
        stx z:DAT_0085
        lda z:DAT_0080
        beq LAB_PRG6__86d1
        jsr FUN_PRG6__9867
LAB_PRG6__86d1:
        jmp FUN_PRG6__9725
LAB_PRG6__86d4:
        ldx #$03
        bne LAB_PRG6__86e2
LAB_PRG6__86d8:
        ldx #$02
        bne LAB_PRG6__86e2
LAB_PRG6__86dc:
        ldx #$01
        bne LAB_PRG6__86e2


;============================================================================
; FUN_PRG6__86e0
;============================================================================
; FUN_PRG6__86e0 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__86e0:
        ldx #$00
LAB_PRG6__86e2:
        lda $0428,X
        beq LAB_PRG6__8734
        clc
        rts
LAB_PRG6__86e9:
        ldx #$03
        bne LAB_PRG6__86f7
LAB_PRG6__86ed:
        ldx #$02
        bne LAB_PRG6__86f7
LAB_PRG6__86f1:
        ldx #$01
        bne LAB_PRG6__86f7
LAB_PRG6__86f5:
        ldx #$00
LAB_PRG6__86f7:
        lda $0428,X
        beq LAB_PRG6__8734
        ldy $0400,X
        jmp FUN_PRG6__877e
LAB_PRG6__8702:
        ldx #$03
        bne LAB_PRG6__8710
LAB_PRG6__8706:
        ldx #$02
        bne LAB_PRG6__8710
LAB_PRG6__870a:
        ldx #$01
        bne LAB_PRG6__8710
LAB_PRG6__870e:
        ldx #$00
LAB_PRG6__8710:
        lda $0428,X
        beq LAB_PRG6__8734
        ldy $0400,X
        jmp FUN_PRG6__8794
LAB_PRG6__871b:
        ldx #$03
        bne LAB_PRG6__8729
LAB_PRG6__871f:
        ldx #$02
        bne LAB_PRG6__8729
LAB_PRG6__8723:
        ldx #$01
        bne LAB_PRG6__8729


;============================================================================
; FUN_PRG6__8727
;============================================================================
; FUN_PRG6__8727 (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8727:
        ldx #$00
LAB_PRG6__8729:
        lda $0428,X
        beq LAB_PRG6__8734
        ldy $0400,X
        jmp FUN_PRG6__87d1
LAB_PRG6__8734:
        sec
        rts


;============================================================================
; FUN_PRG6__8736
;============================================================================
; FUN_PRG6__8736 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8736:
        ldx #$03
        bne LAB_PRG6__8744
        ldx #$02
        bne LAB_PRG6__8744
        ldx #$01
        bne LAB_PRG6__8744
        ldx #$00
LAB_PRG6__8744:
        lda $0428,X
        beq LAB_PRG6__8734
        ldy $0400,X
        jmp LAB_PRG6__87ef
LAB_PRG6__874f:
        ldx #$03
        bne LAB_PRG6__8761


;============================================================================
; FUN_PRG6__8753
;============================================================================
; FUN_PRG6__8753 (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8753:
        ldx #$02
        bne LAB_PRG6__8761


;============================================================================
; FUN_PRG6__8757
;============================================================================
; FUN_PRG6__8757 (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8757:
        ldx #$01
        bne LAB_PRG6__8761


;============================================================================
; FUN_PRG6__875b
;============================================================================
; FUN_PRG6__875b (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__875b:
        lda #$00
        sta z:DAT_006b
        ldx #$00
LAB_PRG6__8761:
        lda $0428,X
        sta z:DAT_00cf
        beq LAB_PRG6__8734
        lda $0400,X
        asl
        tay
        jmp FUN_PRG6__9759
LAB_PRG6__8770:
        ldy #$03
        bne FUN_PRG6__877e
LAB_PRG6__8774:
        ldy #$02
        bne FUN_PRG6__877e
LAB_PRG6__8778:
        ldy #$01
        bne FUN_PRG6__877e
LAB_PRG6__877c:
        ldy #$00


;============================================================================
; FUN_PRG6__877e
;============================================================================
; FUN_PRG6__877e (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__877e:
        lda $0087,Y
        ldx #$00
        jmp $C20C
LAB_PRG6__8786:
        ldy #$03
        bne FUN_PRG6__8794
LAB_PRG6__878a:
        ldy #$02
        bne FUN_PRG6__8794
LAB_PRG6__878e:
        ldy #$01
        bne FUN_PRG6__8794
LAB_PRG6__8792:
        ldy #$00


;============================================================================
; FUN_PRG6__8794
;============================================================================
; FUN_PRG6__8794 (size 47)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8794:
        ldx #$06
        jsr FUN_PRG6__9796
        lda $A869,Y
        sta z:DispatchTargetPtrHi
        lda $008F,Y
LAB_PRG6__87a1:
        ldx #$00
        sta z:GameStateTablePtr
        lda z:GameStateTablePtr
        beq LAB_PRG6__87b7
        lda #$C4
LAB_PRG6__87ab:
        sta $0520,X
        inx
        dec z:DispatchTargetPtrHi
        beq LAB_PRG6__87c1
        dec z:GameStateTablePtr
        bne LAB_PRG6__87ab
LAB_PRG6__87b7:
        lda #$EC
LAB_PRG6__87b9:
        sta $0520,X
        inx
        dec z:DispatchTargetPtrHi
        bne LAB_PRG6__87b9
LAB_PRG6__87c1:
        clc
        rts
LAB_PRG6__87c3:
        ldy #$03
        bne FUN_PRG6__87d1


;============================================================================
; FUN_PRG6__87c7
;============================================================================
; FUN_PRG6__87c7 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__87c7:
        ldy #$02
        bne FUN_PRG6__87d1
LAB_PRG6__87cb:
        ldy #$01
        bne FUN_PRG6__87d1
LAB_PRG6__87cf:
        ldy #$00


;============================================================================
; FUN_PRG6__87d1
;============================================================================
; FUN_PRG6__87d1 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__87d1:
        ldx #$06
        jsr FUN_PRG6__9796
        lda $A871,Y
        sta z:DispatchTargetPtrHi
        lda $0097,Y
        jmp LAB_PRG6__87a1
LAB_PRG6__87e1:
        ldy #$03
        bne LAB_PRG6__87ef


;============================================================================
; FUN_PRG6__87e5
;============================================================================
; FUN_PRG6__87e5 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__87e5:
        ldy #$02
        bne LAB_PRG6__87ef
LAB_PRG6__87e9:
        ldy #$01
        bne LAB_PRG6__87ef
LAB_PRG6__87ed:
        ldy #$00
LAB_PRG6__87ef:
        ldx #$0C
        jsr FUN_PRG6__9796
        lda $A879,Y
        sta z:DispatchTargetPtrHi
        lda $009F,Y
        jmp LAB_PRG6__87a1
        .byte $4A


;============================================================================
; FUN_PRG6__8800
;============================================================================
; FUN_PRG6__8800 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8800:
        lsr
        lsr
        lsr
        lsr
        rts


;============================================================================
; FUN_PRG6__8805
;============================================================================
; FUN_PRG6__8805 (size 85)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8805:
        lda #$04
        sta z:DAT_001b
        ldx #$00
        bit z:PhaseIndex
        bpl LAB_PRG6__8811
        ldx #$04
LAB_PRG6__8811:
        ldy #$00
        sty z:MapChunkOffset
LAB_PRG6__8815:
        lda $87,X
        bne LAB_PRG6__8821
        cpx #$04
        bcs LAB_PRG6__8845
        ldy z:MapChunkOffset
        bcc LAB_PRG6__8840
LAB_PRG6__8821:
        ldy #$00
        cmp #$31
        bcs LAB_PRG6__8829
        ldy #$02
LAB_PRG6__8829:
        tya
        ldy z:MapChunkOffset
        sta $0405,Y
        txa
        sta $0400,Y
        lda $AE49,Y
        sta $0414,Y
        lda #$2F
        sta $041E,Y
        lda #$80
LAB_PRG6__8840:
        sta $0428,Y
        inc z:MapChunkOffset
LAB_PRG6__8845:
        inx
        dec z:DAT_001b
        bne LAB_PRG6__8815
LAB_PRG6__884a:
        ldy z:MapChunkOffset
        cpy #$04
        beq LAB_PRG6__8859
        lda #$00
        sta $0428,Y
        inc z:MapChunkOffset
        bne LAB_PRG6__884a
LAB_PRG6__8859:
        rts


;============================================================================
; FUN_PRG6__885a
;============================================================================
; FUN_PRG6__885a (size 99)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__885a:
        lda #$04
        sta z:DAT_001b
        ldx #$00
        lda z:DAT_0080
        ldy z:ActiveCharIdx
        cpy #$04
        bcc LAB_PRG6__886c
        lda z:DAT_0081
        ldx #$04
LAB_PRG6__886c:
        sta z:DAT_0013
        ldy #$00
        sty z:MapChunkOffset
LAB_PRG6__8872:
        ldy z:MapChunkOffset
        lda z:DAT_0013
        and $C070,X
        beq LAB_PRG6__88b2
        lda $87,X
        cpx z:ActiveCharIdx
        bne LAB_PRG6__888f
        ldy #$20
        cmp #$30
        beq LAB_PRG6__8889
        ldy #$40
LAB_PRG6__8889:
        sty z:DAT_000e_1
        lda #$02
        bne LAB_PRG6__889c
LAB_PRG6__888f:
        ldy #$00
        cmp #$31
        bcs LAB_PRG6__8897
        ldy #$02
LAB_PRG6__8897:
        lda #$80
        sta z:DAT_000e_1
        tya
LAB_PRG6__889c:
        ldy z:MapChunkOffset
        sta $0405,Y
        txa
        sta $0400,Y
        lda $AE4D,Y
        sta $0414,Y
        lda #$3F
        sta $041E,Y
        lda z:DAT_000e_1
LAB_PRG6__88b2:
        sta $0428,Y
        inc z:MapChunkOffset
        inx
        dec z:DAT_001b
        bne LAB_PRG6__8872
        rts


;============================================================================
; Phase8_ToggleSelect
;============================================================================
; Phase8_ToggleSelect (size 33)
;
;============================================================================

Phase8_ToggleSelect:
        lda z:Joy1Edge
        and #$02
        bne LAB_PRG6__88d9
        lda z:DAT_0081
        and #$0F
        beq FUN_PRG6__88de
        lda z:Joy1Edge
        and #$01
        beq FUN_PRG6__88de
        lda z:PhaseIndex
        eor #$80
        sta z:PhaseIndex
        lda #$85
        bne LAB_PRG6__88db
LAB_PRG6__88d9:
        lda #$87
LAB_PRG6__88db:
        jsr $C21E


;============================================================================
; FUN_PRG6__88de
;============================================================================
; FUN_PRG6__88de (size 58)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__88de:
        lda #$03
        sta z:DAT_001b
LAB_PRG6__88e2:
        ldx z:DAT_001b
        lda $0428,X
        beq LAB_PRG6__8913
        lda $0414,X
        sta z:SnapPosXLo
        lda $041E,X
        sta z:SnapPosYLo
        lda #$00
        sta z:SnapPosYHi
        sta z:SnapPosXHi
        jsr $C218
        lda #$0F
        sta z:DAT_0004
        lda #$B0
        sta z:AttrStep
        lda $0405,X
        sta z:DAT_0001
        jsr FUN_PRG6__8918
        lda #$00
        sta z:DAT_0002
        jsr $C200
LAB_PRG6__8913:
        dec z:DAT_001b
        bpl LAB_PRG6__88e2
        rts


;============================================================================
; FUN_PRG6__8918
;============================================================================
; FUN_PRG6__8918 (size 81)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8918:
        lda $0428,X
        beq LAB_PRG6__8929
        and #$60
        bne LAB_PRG6__892a
        lda z:FrameCounterLo
        and #$08
        beq LAB_PRG6__8929
        inc z:DAT_0001
LAB_PRG6__8929:
        rts
LAB_PRG6__892a:
        lda z:FrameCounterHi
        cmp #$02
        bcc LAB_PRG6__893d
        lda $0428,X
        and #$20
        beq LAB_PRG6__8929
        lda #$80
        sta $0428,X
        rts
LAB_PRG6__893d:
        lda z:FrameCounterLo
        lsr
        lsr
        lsr
        ldy z:FrameCounterHi
        beq LAB_PRG6__8949
        clc
        adc #$20
LAB_PRG6__8949:
        tay
        lda $0428,X
        and #$20
        beq LAB_PRG6__8956
        tya
        clc
        adc #$40
        tay
LAB_PRG6__8956:
        lda $B0A7,Y
        sta z:DAT_0001
        cmp #$05
        bne LAB_PRG6__8968
        lda z:FrameCounterHi
        beq LAB_PRG6__8968
        lda #$00
        sta $0428,X
LAB_PRG6__8968:
        rts


;============================================================================
; Phase14_Dispatch7
;============================================================================
; Phase14_Dispatch7 (size 7)
;
;============================================================================

Phase14_Dispatch7:
        lda z:NmiState
        and #$07
        jsr $C209
        .word FUN_PRG6__8980
        .word FUN_PRG6__89fc
        .word FUN_PRG6__8a12
        .word LAB_PRG6__8a31
        .word LAB_PRG6__8a34
        .word FUN_PRG6__8a4e
        .word FUN_PRG6__8a56
        .word FUN_PRG6__8a5e


;============================================================================
; FUN_PRG6__8980
;============================================================================
; FUN_PRG6__8980 (size 124)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8980:
        lda z:FrameCounterLo
        sec
        sbc #$20
        lda z:FrameCounterHi
        sbc #$01
        bmi LAB_PRG6__8991
        lda #$01
        and z:Joy1Edge
        bne LAB_PRG6__89b4
LAB_PRG6__8991:
        lda z:FrameCounterHi
        cmp #$02
        beq LAB_PRG6__89b4
        cmp #$01
        bne LAB_PRG6__89b1
        lda z:FrameCounterLo
        bne LAB_PRG6__89b1
        lda #$09
        sta a:DAT_013f
        lda #$12
        ldx z:ActiveCharIdx
        ldy $87,X
        beq LAB_PRG6__89ae
        lda #$13
LAB_PRG6__89ae:
        jsr FUN_PRG6__92ab
LAB_PRG6__89b1:
        jmp FUN_PRG6__88de
LAB_PRG6__89b4:
        jsr FUN_PRG6__88de
        ldx z:ActiveCharIdx
        lda $87,X
        bne LAB_PRG6__89da
        ldy #$00
        cpx #$04
        bcc LAB_PRG6__89c4
        iny
LAB_PRG6__89c4:
        lda $0080,Y
        eor $C070,X
        sta $0080,Y
        lda z:DAT_0080
        beq LAB_PRG6__8a1b
        inc z:PhaseIndex
        inc z:NmiState
        lda #$88
        jmp $C21E
LAB_PRG6__89da:
        lda #$00
        sta z:PhaseIndex
        lda #$87
        ldx z:GameModeFlags
        beq LAB_PRG6__89f9
        ldy #$01
        ldx #$03
        lda z:DAT_0080
LAB_PRG6__89ea:
        ror
        bcc LAB_PRG6__89ee
        dey
LAB_PRG6__89ee:
        dex
        bpl LAB_PRG6__89ea
        ldx #$87
        tya
        beq LAB_PRG6__89f8
        ldx #$89
LAB_PRG6__89f8:
        txa
LAB_PRG6__89f9:
        jmp $C21E


;============================================================================
; FUN_PRG6__89fc
;============================================================================
; FUN_PRG6__89fc (size 22)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__89fc:
        lda #$33
        ldx z:GameModeFlags
        beq LAB_PRG6__8a0c
        lda #$21
        ldx z:RoundNumber
        cpx #$08
        beq LAB_PRG6__8a0c
        lda #$19
LAB_PRG6__8a0c:
        jsr FUN_PRG6__92ab
        inc z:NmiState
LAB_PRG6__8a11:
        rts


;============================================================================
; FUN_PRG6__8a12
;============================================================================
; FUN_PRG6__8a12 (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8a12:
        lda a:DAT_0223
        bne LAB_PRG6__8a11
        lda z:DAT_0080
        bne LAB_PRG6__8a28
LAB_PRG6__8a1b:
        lda #$03
        sta z:PhaseIndex
        lda #$85
        sta z:NmiState
        lda #$88
        jmp $C21E
LAB_PRG6__8a28:
        inc z:NmiState
        inc z:PhaseIndex
        lda #$88
        jmp $C21E
LAB_PRG6__8a31:
        jmp PhaseA_WaitAnim
LAB_PRG6__8a34:
        jsr FUN_PRG6__8276
        lda a:DAT_0223
        bne LAB_PRG6__8a11
        lda z:DAT_00a9
        bne LAB_PRG6__8a49
        bit z:GameModeFlags
        bpl LAB_PRG6__8a49
        lda #$81
        jmp $C21E
LAB_PRG6__8a49:
        lda #$87
        jmp $C21E


;============================================================================
; FUN_PRG6__8a4e
;============================================================================
; FUN_PRG6__8a4e (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8a4e:
        lda #$20
        jsr FUN_PRG6__92ab
        inc z:NmiState
        rts


;============================================================================
; FUN_PRG6__8a56
;============================================================================
; FUN_PRG6__8a56 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8a56:
        lda a:DAT_0223
        bne LAB_PRG6__8a11
        jmp $E000


;============================================================================
; FUN_PRG6__8a5e
;============================================================================
; FUN_PRG6__8a5e (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8a5e:
        rts


;============================================================================
; Prg6Call10
;============================================================================
; Prg6Call10 (size 24)
;
; FarCallTable $10 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call10:
        jsr FUN_PRG6__9519
        lda z:PhaseIndex
        clc
        adc #$03
        jsr FUN_PRG6__94d0
        lda #$02
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda z:PhaseIndex
        jsr $C209
        .word FUN_PRG6__8a7f
        .word FUN_PRG6__8ab6
        .word FUN_PRG6__8b31
        .word FUN_PRG6__8b83


;============================================================================
; FUN_PRG6__8a7f
;============================================================================
; FUN_PRG6__8a7f (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8a7f:
        lda #$0C
        jsr $C28D
        lda #$00
        sta z:DAT_001b
LAB_PRG6__8a88:
        jsr FUN_PRG6__8aa7


;============================================================================
; FUN_PRG6__8a8b
;============================================================================
; FUN_PRG6__8a8b (size 28)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8a8b:
        lda #$08
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$06
        bne LAB_PRG6__8a88
        ldx #$15
        jsr FUN_PRG6__9859
        ldx #$14
        jmp FUN_PRG6__984f


;============================================================================
; FUN_PRG6__8aa7
;============================================================================
; FUN_PRG6__8aa7 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8aa7:
        jsr $C209
        .word FUN_PRG6__971b
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler


;============================================================================
; FUN_PRG6__8ab6
;============================================================================
; FUN_PRG6__8ab6 (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8ab6:
        lda #$0C
        jsr $C28D
        lda #$C0
        sec
        sbc z:DAT_00a8
        lsr
        sta z:DAT_00c1
        sta z:DAT_00c5
        lda #$00
        sta a:DAT_013f
        sta z:SplitModeSelect
        sta z:DAT_001b
LAB_PRG6__8ace:
        jsr FUN_PRG6__8aed


;============================================================================
; FUN_PRG6__8ad1
;============================================================================
; FUN_PRG6__8ad1 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8ad1:
        lda #$09
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$05
        bne LAB_PRG6__8ace


;============================================================================
; FUN_PRG6__8ae3
;============================================================================
; FUN_PRG6__8ae3 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8ae3:
        ldx #$15
        jsr FUN_PRG6__9859
        ldx z:ActiveCharIdx
        jmp FUN_PRG6__984f


;============================================================================
; FUN_PRG6__8aed
;============================================================================
; FUN_PRG6__8aed (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8aed:
        jsr $C209
        .word FUN_PRG6__971b
        .word FUN_PRG6__8afa
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler


;============================================================================
; FUN_PRG6__8afa
;============================================================================
; FUN_PRG6__8afa (size 55)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8afa:
        ldx #$00
        lda z:DAT_00a8
        pha
        jsr FUN_PRG6__8800
        sta z:GameStateTablePtr
        pla
        and #$0F
        lsr
        lsr
        lsr
        sta z:GameStateTablePtrHi
        lda #$0C
        jsr $C221
        ldx #$0B
LAB_PRG6__8b13:
        lda $0520,X
        sta $0530,X
        dex
        bpl LAB_PRG6__8b13
        ldx #$0B
        ldy #$00
LAB_PRG6__8b20:
        lda $0530,Y
        cmp #$11
        bne LAB_PRG6__8b29
        lda #$13
LAB_PRG6__8b29:
        sta $0520,X
        iny
        dex
        bpl LAB_PRG6__8b20
        rts


;============================================================================
; FUN_PRG6__8b31
;============================================================================
; FUN_PRG6__8b31 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8b31:
        lda #$08
        jsr $C28D
        lda #$02
        sta z:SplitModeSelect
        lda #$01
        sta z:IrqHandlerSelect
        lda #$00
        sta z:SplitDelayCounter
        sta z:DAT_00c1
        lda #$00
        sta z:DAT_001b
LAB_PRG6__8b48:
        jsr FUN_PRG6__8b60


;============================================================================
; FUN_PRG6__8b4b
;============================================================================
; FUN_PRG6__8b4b (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8b4b:
        lda #$0A
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$0C
        bne LAB_PRG6__8b48
        jmp FUN_PRG6__8ae3


;============================================================================
; FUN_PRG6__8b60
;============================================================================
; FUN_PRG6__8b60 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8b60:
        jsr $C209
        .word VersusNullHandler
        .word VersusNullHandler
        .word FUN_PRG6__973b
        .word FUN_PRG6__9756
        .word VersusNullHandler
        .word FUN_PRG6__971f
        .word LAB_PRG6__9723
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word LAB_PRG6__8b7b
LAB_PRG6__8b7b:
        lda #$03
        sta a:MapperConfigReg
        jmp FUN_PRG6__96ed


;============================================================================
; FUN_PRG6__8b83
;============================================================================
; FUN_PRG6__8b83 (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8b83:
        lda #$0C
        jsr $C28D
        lda #$00
        sta z:IrqHandlerSelect
        sta z:SplitModeSelect
        bit z:GameModeFlags
        bpl LAB_PRG6__8b9b
        lda z:RoundNumber
        clc
        adc #$04
        tax
        jsr FUN_PRG6__9859
LAB_PRG6__8b9b:
        ldx z:ActiveCharIdx
        jmp FUN_PRG6__984f


;============================================================================
; PhaseE_Dispatch7
;============================================================================
; PhaseE_Dispatch7 (size 7)
;
;============================================================================

PhaseE_Dispatch7:
        lda z:NmiState
        and #$07
        jsr $C209
        .word FUN_PRG6__8bb7
        .word FUN_PRG6__8bbe
        .word FUN_PRG6__8bd9
        .word FUN_PRG6__8c72
        .word FUN_PRG6__8c8e
        .word FUN_PRG6__8c9c
        .word FUN_PRG6__8cb9
        .word LAB_PRG6__8c8d


;============================================================================
; FUN_PRG6__8bb7
;============================================================================
; FUN_PRG6__8bb7 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8bb7:
        inc z:NmiState
        lda #$09
        jmp FUN_PRG6__92ab


;============================================================================
; FUN_PRG6__8bbe
;============================================================================
; FUN_PRG6__8bbe (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8bbe:
        lda a:DAT_0223
        bne FUN_PRG6__8bcc
LAB_PRG6__8bc3:
        inc z:NmiState
        inc z:PhaseIndex
        lda #$84
        jmp $C21E


;============================================================================
; FUN_PRG6__8bcc
;============================================================================
; FUN_PRG6__8bcc (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8bcc:
        lda z:Joy1Edge
        and #$02
        beq LAB_PRG6__8bd7
LAB_PRG6__8bd2:
        lda #$87
        jmp $C21E
LAB_PRG6__8bd7:
        clc
LAB_PRG6__8bd8:
        rts


;============================================================================
; FUN_PRG6__8bd9
;============================================================================
; FUN_PRG6__8bd9 (size 153)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8bd9:
        jsr FUN_PRG6__8bcc
        bcs LAB_PRG6__8bd8
        lda z:Joy1Edge
        and #$01
        bne LAB_PRG6__8c30
        lda z:Joy1State
        and #$C0
        beq LAB_PRG6__8c18
        bmi LAB_PRG6__8c03
        lda z:FrameCounterLo
        and #$03
        bne LAB_PRG6__8c18
        lda z:DAT_00c5
        cmp z:DAT_00c1
        bcs LAB_PRG6__8c18
        dec z:DAT_00c1
        dec z:DAT_00c1
        dec z:DAT_00c1
        dec z:DAT_00c1
        jmp LAB_PRG6__8c18
LAB_PRG6__8c03:
        lda #$C0
        lsr
        cmp z:DAT_00c1
        beq LAB_PRG6__8c18
        lda z:FrameCounterLo
        and #$03
        bne LAB_PRG6__8c18
        inc z:DAT_00c1
        inc z:DAT_00c1
        inc z:DAT_00c1
        inc z:DAT_00c1
LAB_PRG6__8c18:
        lda #$27
        sta a:OamShadow
        lda #$01
        sta a:DAT_0701
        lda #$00
        sta a:DAT_0702
        lda z:DAT_00c1
        clc
        adc #$5C
        sta a:DAT_0703
        rts
LAB_PRG6__8c30:
        lda z:DAT_00c1
        sec
        sbc z:DAT_00c5
        sta z:DAT_00c1
        lda #$00
        sta z:GameStateTablePtrHi
        lda z:DAT_00c1
        asl
        rol z:GameStateTablePtrHi
        asl
        rol z:GameStateTablePtrHi
        sta z:GameStateTablePtr
        ldx z:ActiveCharIdx
        lda #$C0
        sec
        sbc $87,X
        sta z:DispatchTargetPtr
        lda z:GameStateTablePtr
        sec
        sbc z:DispatchTargetPtr
        lda z:GameStateTablePtrHi
        sbc #$00
        bcs LAB_PRG6__8c5e
        lda z:GameStateTablePtr
        jmp LAB_PRG6__8c60
LAB_PRG6__8c5e:
        lda z:DispatchTargetPtr
LAB_PRG6__8c60:
        sta a:DAT_0220
        lda z:DAT_00c1
        asl
        sta z:GameStateTablePtr
        lda z:DAT_00a8
        sec
        sbc z:GameStateTablePtr
        sta z:DAT_00a8
        jmp LAB_PRG6__8bc3


;============================================================================
; FUN_PRG6__8c72
;============================================================================
; FUN_PRG6__8c72 (size 23)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8c72:
        jsr FUN_PRG6__8cc2
        jsr FUN_PRG6__8c89
        bne LAB_PRG6__8c8d
        inc z:DAT_0031
        lda z:DAT_0031
        cmp #$02
        bcc LAB_PRG6__8c8d
        inc z:NmiState
        lda #$0A
        jmp FUN_PRG6__92ab


;============================================================================
; FUN_PRG6__8c89
;============================================================================
; FUN_PRG6__8c89 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8c89:
        inc z:DAT_002f
        inc z:DAT_002f
LAB_PRG6__8c8d:
        rts


;============================================================================
; FUN_PRG6__8c8e
;============================================================================
; FUN_PRG6__8c8e (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8c8e:
        jsr FUN_PRG6__8cc2
        jsr FUN_PRG6__8c89
        lda a:DAT_0223
        bne LAB_PRG6__8c8d
        jmp LAB_PRG6__8bc3


;============================================================================
; FUN_PRG6__8c9c
;============================================================================
; FUN_PRG6__8c9c (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8c9c:
        lda a:DAT_0220
        beq LAB_PRG6__8cb4
        lda z:FrameCounterLo
        and #$0F
        bne LAB_PRG6__8cac
        lda #$52
        jsr $C290
LAB_PRG6__8cac:
        dec a:DAT_0220
        ldx z:ActiveCharIdx
        inc $87,X
        rts
LAB_PRG6__8cb4:
        sta z:FrameCounterLo
        inc z:NmiState
        rts


;============================================================================
; FUN_PRG6__8cb9
;============================================================================
; FUN_PRG6__8cb9 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8cb9:
        lda z:FrameCounterLo
        cmp #$80
        bcc LAB_PRG6__8c8d
        jmp LAB_PRG6__8bd2


;============================================================================
; FUN_PRG6__8cc2
;============================================================================
; FUN_PRG6__8cc2 (size 81)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__8cc2:
        lda z:FrameCounterLo
        and #$7F
        beq LAB_PRG6__8cd9
        cmp #$01
        beq LAB_PRG6__8cde
        cmp #$40
        beq LAB_PRG6__8ce3
        cmp #$41
        bne LAB_PRG6__8cf3
        lda #$03
        jmp LAB_PRG6__8ce5
LAB_PRG6__8cd9:
        lda #$00
        jmp LAB_PRG6__8ce5
LAB_PRG6__8cde:
        lda #$01
        jmp LAB_PRG6__8ce5
LAB_PRG6__8ce3:
        lda #$02
LAB_PRG6__8ce5:
        pha
        lda #$02
        sta z:AudioMode
        lda #$12
        jsr FUN_PRG6__950c
        pla
        jsr $C224
LAB_PRG6__8cf3:
        lda #$80
        sta z:DAT_0003
        sta z:DAT_0000
        lda #$54
        sta z:DAT_0004
        lda #$B3
        sta z:AttrStep
        ldx #$00
        lda z:FrameCounterLo
        and #$40
        beq LAB_PRG6__8d0a
        inx
LAB_PRG6__8d0a:
        stx z:DAT_0001
        lda #$00
        sta z:DAT_0002
        jmp $C200
DAT_PRG6__8d13:
        .byte $2B
DAT_PRG6__8d14:
        .byte $22, $4B, $20, $A7, $20
DAT_PRG6__8d19:
        .byte $9C
DAT_PRG6__8d1a:
        .byte $22, $BC, $20, $18, $21
DAT_PRG6__8d1f:
        .byte $60
DAT_PRG6__8d20:
        .byte $8D, $65, $8D, $6B, $8D, $71, $8D, $78
        .byte $8D, $7D, $8D, $84, $8D, $8A, $8D
DAT_PRG6__8d2f:
        .byte $3F
DAT_PRG6__8d30:
        .byte $8D, $42, $8D, $46, $8D, $4A, $8D, $4F
        .byte $8D, $52, $8D, $57, $8D, $5B, $8D, $26
        .byte $26, $FF, $17, $89, $0F, $FF, $B0, $50
        .byte $66, $FF, $17, $2A, $22, $2C, $FF, $93
        .byte $16, $FF, $8C, $37, $0D, $06, $FF, $1E
        .byte $07, $31, $FF, $2A, $05, $96, $31, $FF
        .byte $26, $3F, $26, $26, $FF, $17, $3F, $17
        .byte $89, $0F, $FF, $B0, $3F, $B0, $50, $66
        .byte $FF, $17, $3F, $17, $2A, $22, $2C, $FF
        .byte $93, $3F, $93, $16, $FF, $8C, $3F, $8C
        .byte $37, $0D, $06, $FF, $1E, $3F, $1E, $07
        .byte $31, $FF, $2A, $3F, $2A, $05, $96, $31
        .byte $FF
DAT_PRG6__8d91:
        .byte $77
DAT_PRG6__8d92:
        .byte $8E, $A7, $8E, $B8, $8E, $D9, $8E, $27
        .byte $8F, $4D, $8F, $11, $8E, $4E, $8E, $E5
        .byte $8E, $5B, $8F, $7F, $8F, $96, $8F, $03
        .byte $8F, $FF, $8D, $11, $8E, $11, $8E, $11
        .byte $8E, $11, $8E, $A9, $8F, $BA, $8F, $C9
        .byte $8F, $11, $8E, $DB, $8F, $F8, $8F, $06
        .byte $90, $13, $90, $30, $90, $59, $90, $78
        .byte $90, $97, $90, $11, $8E, $BE, $90, $D4
        .byte $90, $0D, $91, $24, $91, $3E, $91, $57
        .byte $91, $11, $8E, $67, $91, $7C, $91, $8F
        .byte $91, $A3, $91, $B6, $91, $C4, $91, $DF
        .byte $91, $F6, $91, $07, $92, $22, $92, $33
        .byte $92, $4A, $92, $57, $92, $6B, $92, $74
        .byte $92, $8A, $92, $93, $92, $FB, $80, $F8
        .byte $12, $27, $15, $1D, $3F, $05, $0A, $16
        .byte $08, $2C, $41, $F9, $30, $F8, $FF, $FB
        .byte $02, $0A, $0E, $22, $2A, $05, $14, $8D
        .byte $06, $11, $05, $89, $3F, $0D, $0D, $22
        .byte $96, $27, $2C, $FA, $17, $1D, $18, $3E
        .byte $FC, $F8, $93, $89, $3F, $0D, $1C, $8F
        .byte $38, $0A, $5F, $04, $05, $16, $19, $3F
        .byte $0A, $0E, $22, $2A, $FA, $19, $5C, $19
        .byte $5D, $26, $09, $14, $25, $1D, $18, $05
        .byte $41, $F9, $40, $FF, $F8, $08, $2D, $13
        .byte $14, $89, $3F, $0A, $0E, $22, $1C, $08
        .byte $17, $0D, $8F, $39, $0B, $5E, $1B, $FA
        .byte $31, $1C, $0F, $1D, $05, $19, $3F, $0F
        .byte $39, $06, $0F, $1F, $5F, $06, $37, $16
        .byte $27, $2C, $F9, $40, $FF, $FB, $80, $2F
        .byte $0F, $89, $3F, $08, $17, $0D, $8F, $39
        .byte $0B, $8F, $39, $0B, $14, $3A, $06, $3F
        .byte $FA, $07, $93, $8F, $22, $20, $05, $1D
        .byte $14, $96, $04, $3D, $2C, $41, $41, $FC
        .byte $F8, $18, $19, $5F, $10, $2C, $1C, $93
        .byte $40, $F9, $40, $F8, $FF, $FB, $80, $F8
        .byte $08, $2D, $1C, $96, $9D, $31, $1C, $29
        .byte $06, $93, $18, $F9, $40, $FF, $FB, $01
        .byte $F8, $27, $37, $13, $3D, $41, $00, $08
        .byte $2D, $13, $14, $00, $05, $14, $8D, $06
        .byte $11, $05, $1C, $FA, $0F, $3A, $06, $2B
        .byte $93, $3D, $41, $41, $F9, $40, $FF, $FB
        .byte $80, $F8, $08, $2F, $37, $13, $3E, $3E
        .byte $F9, $40, $FF, $FB, $80, $29, $0B, $92
        .byte $3F, $13, $13, $09, $05, $1A, $05, $13
        .byte $3F, $FA, $08, $17, $0D, $8F, $39, $0B
        .byte $1C, $3F, $26, $0E, $97, $26, $29, $3E
        .byte $FF, $FB, $80, $F8, $2F, $0F, $1D, $3F
        .byte $0A, $0E, $22, $13, $14, $1C, $09, $08
        .byte $5F, $3F, $0C, $37, $0F, $16, $FA, $2F
        .byte $10, $2D, $2C, $0D, $17, $1D, $18, $05
        .byte $93, $2E, $06, $3E, $FF, $FB, $80, $F8
        .byte $2F, $0F, $89, $3F, $08, $17, $0D, $8F
        .byte $39, $0B, $8F, $39, $0B, $14, $3A, $06
        .byte $3F, $FA, $07, $93, $8F, $22, $20, $05
        .byte $1D, $14, $96, $04, $3D, $2C, $41, $41
        .byte $F9, $40, $FF, $FB, $02, $8D, $CE, $09
        .byte $0E, $0E, $0E, $0E, $0E, $0E, $F9, $40
        .byte $FF, $FB, $01, $F8, $08, $17, $0D, $8F
        .byte $39, $0B, $25, $05, $9F, $15, $3F, $93
        .byte $05, $08, $31, $0F, $3A, $06, $FA, $97
        .byte $1C, $0B, $2A, $05, $08, $0B, $2C, $31
        .byte $93, $40, $F9, $40, $FF, $FB, $80, $1F
        .byte $0F, $8A, $93, $3E, $FA, $23, $31, $18
        .byte $1C, $0D, $07, $89, $0A, $0D, $07, $2C
        .byte $3E, $41, $FC, $FF, $FB, $02, $2F, $13
        .byte $0F, $26, $3F, $17, $26, $19, $13, $13
        .byte $09, $08, $06, $3C, $F9, $40, $FF, $FB
        .byte $80, $04, $3D, $41, $FA, $FD, $1C, $5B
        .byte $89, $0A, $07, $13, $3D, $41, $41, $FF
        .byte $FB, $80, $F7, $1C, $5B, $89, $0A, $07
        .byte $12, $06, $8F, $38, $04, $41, $FF, $FB
        .byte $80, $F8, $12, $27, $15, $1D, $3F, $0F
        .byte $31, $96, $08, $2C, $41, $F9, $30, $F8
        .byte $FF, $FB, $80, $FD, $3D, $41, $00, $26
        .byte $06, $8F, $39, $06, $9F, $31, $93, $41
        .byte $FA, $08, $2D, $13, $14, $17, $09, $2F
        .byte $2D, $41, $41, $F9, $40, $FF, $FB, $02
        .byte $08, $3F, $08, $0D, $2C, $91, $3F, $FE
        .byte $3C, $F9, $40, $FF, $FB, $02, $10, $3F
        .byte $10, $22, $1B, $07, $3E, $3E, $F9, $40
        .byte $FF, $FB, $80, $0D, $06, $3F, $14, $09
        .byte $2A, $1C, $0E, $89, $04, $37, $16, $1D
        .byte $FA, $0F, $3A, $06, $9F, $19, $18, $2A
        .byte $31, $18, $3C, $F9, $40, $FF, $FB, $80
        .byte $26, $26, $3F, $17, $89, $0F, $3F, $B0
        .byte $50, $66, $3F, $17, $2A, $22, $2C, $3E
        .byte $3E, $FA, $0A, $0E, $22, $13, $14, $65
        .byte $19, $31, $1C, $3F, $9F, $06, $31, $5F
        .byte $05, $1C, $2C, $41, $F9, $FF, $FF, $FB
        .byte $80, $2A, $0B, $0F, $3A, $06, $8F, $38
        .byte $3D, $41, $FA, $0D, $1C, $14, $3A, $06
        .byte $0F, $96, $3F, $13, $1C, $31, $93, $91
        .byte $05, $41, $41, $F9, $FF, $FF, $FB, $80
        .byte $89, $31, $9D, $2D, $3F, $04, $17, $1D
        .byte $31, $9F, $31, $93, $41, $FA, $08, $2D
        .byte $13, $14, $89, $15, $05, $16, $2C, $92
        .byte $41, $41, $F9, $FF, $FF, $FB, $80, $0E
        .byte $10, $89, $3F, $2F, $0F, $2A, $1C, $13
        .byte $05, $0F, $3A, $06, $8F, $38, $3D, $41
        .byte $FA, $26, $06, $3F, $09, $37, $13, $26
        .byte $97, $06, $91, $31, $8F, $38, $3D, $41
        .byte $41, $F9, $FF, $FF, $FB, $80, $F8, $59
        .byte $58, $1D, $00, $08, $2D, $19, $0A, $2A
        .byte $11, $16, $26, $2A, $06, $91, $41, $F9
        .byte $40, $FF, $FB, $02, $1F, $37, $3E, $00
        .byte $0D, $1C, $16, $05, $97, $1C, $00, $0F
        .byte $2D, $31, $19, $FA, $06, $14, $09, $16
        .byte $31, $29, $06, $96, $1D, $3F, $FC, $F8
        .byte $05, $14, $8D, $06, $11, $05, $00, $1E
        .byte $37, $17, $06, $17, $0F, $16, $1C, $FA
        .byte $0F, $09, $0B, $1D, $18, $05, $92, $41
        .byte $F9, $40, $FF, $FB, $80, $0F, $3A, $11
        .byte $31, $3F, $0D, $1C, $8F, $38, $0A, $1C
        .byte $16, $0A, $96, $1D, $18, $05, $18, $F9
        .byte $40, $FF, $FB, $80, $F8, $FE, $1C, $08
        .byte $17, $0F, $22, $07, $1D, $3F, $FA, $08
        .byte $2D, $89, $17, $37, $16, $27, $2C, $91
        .byte $41, $F9, $40, $FF, $FB, $02, $14, $39
        .byte $06, $8D, $0B, $0E, $31, $91, $31, $1B
        .byte $31, $1C, $FA, $1E, $8F, $39, $15, $19
        .byte $09, $0C, $16, $FC, $FF, $FB, $02, $F9
        .byte $01, $F8, $96, $1D, $3F, $28, $0B, $89
        .byte $29, $05, $F9, $40, $FF, $F8, $13, $05
        .byte $2B, $3A, $0B, $5F, $3F, $09, $05, $1F
        .byte $0B, $0F, $16, $27, $2E, $06, $3C, $F9
        .byte $40, $FF, $F8, $93, $2D, $09, $3F, $5A
        .byte $B2, $56, $5F, $04, $8C, $16, $27, $2E
        .byte $06, $3C, $F9, $40, $FF, $F8, $55, $4E
        .byte $56, $1C, $2B, $3A, $06, $5F, $1F, $27
        .byte $0F, $16, $27, $2E, $06, $3C, $F9, $40
        .byte $FF, $F8, $93, $2D, $09, $3F, $29, $23
        .byte $89, $07, $2A, $11, $16, $27, $2E, $06
        .byte $3C, $F9, $40, $FF, $FB, $02, $13, $10
        .byte $09, $37, $13, $91, $3F, $FD, $41, $F9
        .byte $40, $FF, $FB, $02, $08, $12, $09, $37
        .byte $13, $18, $3C, $FA, $19, $8C, $93, $0F
        .byte $13, $1C, $09, $17, $08, $26, $37, $13
        .byte $91, $3C, $F9, $40, $FF, $FB, $80, $F8
        .byte $0D, $05, $15, $1D, $3F, $08, $2D, $19
        .byte $22, $09, $11, $16, $26, $2A, $06, $91
        .byte $41, $F9, $40, $FF, $FB, $80, $F8, $1F
        .byte $37, $3E, $3F, $25, $8F, $38, $18, $05
        .byte $91, $41, $F9, $40, $FF, $FB, $01, $14
        .byte $0A, $0F, $3A, $06, $3D, $41, $FA, $FD
        .byte $1C, $27, $15, $3F, $27, $37, $16, $0B
        .byte $2D, $2C, $91, $41, $41, $F9, $40, $FF
        .byte $FB, $80, $F8, $0D, $0D, $1D, $3F, $08
        .byte $2D, $89, $05, $0B, $91, $41, $F9, $40
        .byte $FF, $FB, $01, $F8, $27, $37, $13, $3D
        .byte $41, $FA, $FD, $13, $14, $1C, $09, $14
        .byte $8F, $38, $3D, $41, $41, $F9, $40, $FF
        .byte $FB, $80, $F8, $08, $3F, $08, $22, $07
        .byte $1D, $41, $F9, $40, $FF, $FB, $02, $08
        .byte $2D, $26, $3F, $05, $37, $0F, $3A, $19
        .byte $13, $13, $09, $06, $91, $3C, $F9, $40
        .byte $FF, $FB, $80, $F8, $FD, $3E, $41, $F9
        .byte $40, $FF, $FB, $02, $0A, $0E, $22, $2A
        .byte $1D, $3F, $18, $19, $26, $2F, $09, $37
        .byte $16, $08, $2A, $31, $3E, $F9, $40, $FF
        .byte $FB, $80, $F8, $FE, $3E, $41, $F9, $40
        .byte $FF, $FB, $80, $F8, $1F, $37, $3E, $00
        .byte $05, $05, $0F, $3A, $06, $9F, $93, $37
        .byte $13, $91, $3E, $F9, $40, $FF


;============================================================================
; Phase30_PrepareAnim
;============================================================================
; Phase30_PrepareAnim (size 3)
;
;============================================================================

Phase30_PrepareAnim:
        lda a:DAT_0222


;============================================================================
; FUN_PRG6__92ab
;============================================================================
; FUN_PRG6__92ab (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__92ab:
        asl
        tay
        lda $8D91,Y
        sta z:DAT_001f
        lda $8D92,Y
        sta z:DAT_001f_1
        lda #$01
        sta a:DAT_0223
        lda #$00
        sta a:DAT_0228
        sta a:DAT_0224
        rts


;============================================================================
; Prg6Call06
;============================================================================
; Prg6Call06 (size 103)
;
; FarCallTable $06 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call06:
        lda a:PpuCmdStream
        bne LAB_PRG6__9333
        lda a:DAT_0223
        beq LAB_PRG6__9333
        bmi LAB_PRG6__9309
        rol
        bpl LAB_PRG6__92d7
        jmp FUN_PRG6__935e
LAB_PRG6__92d7:
        rol
        bmi LAB_PRG6__9334
        rol
        bmi LAB_PRG6__933e
        inc a:DAT_0228
        lda a:DAT_0228
        and #$00
        bne LAB_PRG6__9333
        jsr FUN_PRG6__9489
        cmp #$F7
        bcs LAB_PRG6__92f1
        jmp FUN_PRG6__93b0
LAB_PRG6__92f1:
        sec
        sbc #$F7
        jsr $C209
        .word FUN_PRG6__9448
        .word FUN_PRG6__93ff
        .word LAB_PRG6__940d
        .word LAB_PRG6__9417
        .word FUN_PRG6__9434
        .word FUN_PRG6__943f
        .word FUN_PRG6__945e
        .word FUN_PRG6__9459
        .word LAB_PRG6__9483
LAB_PRG6__9309:
        lda a:DAT_0225
        beq FUN_PRG6__931b
        lda #$7F
        jsr FUN_PRG6__9357
        jsr FUN_PRG6__931b
        lda #$00
        jmp FUN_PRG6__9419


;============================================================================
; FUN_PRG6__931b
;============================================================================
; FUN_PRG6__931b (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__931b:
        inc a:DAT_0225
        ldx z:PpuCmdLength
        jsr FUN_PRG6__94a4
        jsr FUN_PRG6__9492
        jsr FUN_PRG6__94a4
        jsr FUN_PRG6__9492
        lda #$00
        stx z:PpuCmdLength
        sta $0520,X
LAB_PRG6__9333:
        rts
LAB_PRG6__9334:
        lda z:Joy1Edge
        and #$01
        beq LAB_PRG6__9333
        lda #$DF
        bne FUN_PRG6__9357
LAB_PRG6__933e:
        inc a:DAT_0228
        lda a:DAT_0228
        and #$00
        bne LAB_PRG6__9333
        ldy a:DAT_0225
        inc a:DAT_0225
        lda $022B,Y
        cmp #$FF
        bne FUN_PRG6__93b0
        lda #$EF


;============================================================================
; FUN_PRG6__9357
;============================================================================
; FUN_PRG6__9357 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9357:
        and a:DAT_0223
        sta a:DAT_0223
        rts


;============================================================================
; FUN_PRG6__935e
;============================================================================
; FUN_PRG6__935e (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__935e:
        lda z:Joy1Edge
        and #$01
        beq LAB_PRG6__936d
        lda #$00
        jsr FUN_PRG6__937b
        lda #$BF
        bne FUN_PRG6__9357
LAB_PRG6__936d:
        lda z:FrameCounterLo
        and #$07
        bne LAB_PRG6__9333
        lda z:FrameCounterLo
        and #$18
        beq FUN_PRG6__937b
        lda #$79


;============================================================================
; FUN_PRG6__937b
;============================================================================
; FUN_PRG6__937b (size 53)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__937b:
        sta z:GameStateTablePtr
        ldy #$03
        lda a:DAT_022a
        bmi LAB_PRG6__9386
        ldy #$02
LAB_PRG6__9386:
        sty z:AudioMode
        and #$03
        asl
        tay
        ldx z:PpuCmdLength
        lda #$01
        sta $0520,X
        inx
        lda $8D1A,Y
        sta $0520,X
        inx
        lda $8D19,Y
        sta $0520,X
        inx
        lda z:GameStateTablePtr
        sta $0520,X
        inx
        stx z:PpuCmdLength
        lda #$00
        sta $0520,X
        rts


;============================================================================
; FUN_PRG6__93b0
;============================================================================
; FUN_PRG6__93b0 (size 62)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__93b0:
        jsr FUN_PRG6__93ee
        pha
        jsr FUN_PRG6__94c4
        ldx z:PpuCmdLength
        lda #$82
        sta $0520,X
        inx
        lda a:DAT_0227
        sta $0520,X
        inx
        lda a:DAT_0226
        sta $0520,X
        inx
        tya
        sta $0520,X
        inx
        pla
        sta $0520,X
        inx
        stx z:PpuCmdLength
        lda #$00
        sta $0520,X
        inc a:DAT_0226
        lda a:DAT_0226
        and #$03
        bne LAB_PRG6__93ed
        lda #$3A
        jmp $C290
LAB_PRG6__93ed:
        rts


;============================================================================
; FUN_PRG6__93ee
;============================================================================
; FUN_PRG6__93ee (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__93ee:
        ldy #$00
        cmp #$80
        bcc LAB_PRG6__93fe
        ldy #$3B
        cmp #$C0
        bcc LAB_PRG6__93fc
        ldy #$3C
LAB_PRG6__93fc:
        and #$3F
LAB_PRG6__93fe:
        rts


;============================================================================
; FUN_PRG6__93ff
;============================================================================
; FUN_PRG6__93ff (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__93ff:
        lda #$00
        jsr FUN_PRG6__9419
        lda #$00
        sta a:DAT_0225
        lda #$80
        bne LAB_PRG6__9441
LAB_PRG6__940d:
        jsr FUN_PRG6__9489
        sta a:DAT_0229
        lda #$20
        bne LAB_PRG6__9441
LAB_PRG6__9417:
        lda #$40


;============================================================================
; FUN_PRG6__9419
;============================================================================
; FUN_PRG6__9419 (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9419:
        sta z:GameStateTablePtr
        lda a:DAT_022a
        and #$03
        asl
        tax
        lda $8D13,X
        clc
        adc z:GameStateTablePtr
        sta a:DAT_0226
        lda $8D14,X
        adc #$00
        sta a:DAT_0227
        rts


;============================================================================
; FUN_PRG6__9434
;============================================================================
; FUN_PRG6__9434 (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9434:
        jsr FUN_PRG6__9489
        sta a:DAT_022a
        lda #$00
        jmp FUN_PRG6__9419


;============================================================================
; FUN_PRG6__943f
;============================================================================
; FUN_PRG6__943f (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__943f:
        lda #$40
LAB_PRG6__9441:
        ora a:DAT_0223
        sta a:DAT_0223
        rts


;============================================================================
; FUN_PRG6__9448
;============================================================================
; FUN_PRG6__9448 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9448:
        lda z:ActiveCharIdx
        asl
        tax
        lda $8D1F,X
        sta z:GameStateTablePtr
        lda $8D20,X
        sta z:GameStateTablePtrHi
        jmp LAB_PRG6__946c


;============================================================================
; FUN_PRG6__9459
;============================================================================
; FUN_PRG6__9459 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9459:
        lda z:DAT_0085
        jmp LAB_PRG6__9460


;============================================================================
; FUN_PRG6__945e
;============================================================================
; FUN_PRG6__945e (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__945e:
        lda z:ActiveCharIdx
LAB_PRG6__9460:
        asl
        tax
        lda $8D2F,X
        sta z:GameStateTablePtr
        lda $8D30,X
        sta z:GameStateTablePtrHi
LAB_PRG6__946c:
        lda #$00
        sta a:DAT_0225
        ldy #$00
LAB_PRG6__9473:
        lda ($14),Y
        sta $022B,Y
        cmp #$FF
        beq LAB_PRG6__947f
        iny
        bne LAB_PRG6__9473
LAB_PRG6__947f:
        lda #$10
        bne LAB_PRG6__9441
LAB_PRG6__9483:
        lda #$00
        sta a:DAT_0223
        rts


;============================================================================
; FUN_PRG6__9489
;============================================================================
; FUN_PRG6__9489 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9489:
        ldy a:DAT_0224
        inc a:DAT_0224
        lda ($1F),Y
        rts


;============================================================================
; FUN_PRG6__9492
;============================================================================
; FUN_PRG6__9492 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9492:
        lda a:DAT_0226
        clc
        adc #$20
        sta a:DAT_0226
        lda a:DAT_0227
        adc #$00
        sta a:DAT_0227
        rts


;============================================================================
; FUN_PRG6__94a4
;============================================================================
; FUN_PRG6__94a4 (size 32)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__94a4:
        lda #$12
        sta z:GameStateTablePtr
        sta $0520,X
        inx
        lda a:DAT_0227
        sta $0520,X
        inx
        lda a:DAT_0226
        sta $0520,X
        inx
        lda #$00
LAB_PRG6__94bc:
        sta $0520,X
        inx
        dec z:GameStateTablePtr
        bne LAB_PRG6__94bc


;============================================================================
; FUN_PRG6__94c4
;============================================================================
; FUN_PRG6__94c4 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__94c4:
        lda #$03
        bit a:DAT_022a
        bmi LAB_PRG6__94cd
        lda #$02
LAB_PRG6__94cd:
        sta z:AudioMode
        rts


;============================================================================
; FUN_PRG6__94d0
;============================================================================
; FUN_PRG6__94d0 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__94d0:
        asl
        asl
        asl
        tay
        ldx #$00
LAB_PRG6__94d6:
        lda $A881,Y
        sta $012A,X
        iny
        inx
        cpx #$08
        bne LAB_PRG6__94d6
        rts


;============================================================================
; FUN_PRG6__94e3
;============================================================================
; FUN_PRG6__94e3 (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__94e3:
        ldx #$00
        stx z:DAT_0001
        asl
        rol z:DAT_0001
        asl
        rol z:DAT_0001
        asl
        rol z:DAT_0001
        asl
        rol z:DAT_0001
        asl
        rol z:DAT_0001
        clc
        adc #$E9
        sta z:DAT_0000
        lda z:DAT_0001
        adc #$A8
        sta z:DAT_0001
        ldy #$1F
LAB_PRG6__9503:
        lda ($00),Y
        sta $010A,Y
        dey
        bpl LAB_PRG6__9503
        rts


;============================================================================
; FUN_PRG6__950c
;============================================================================
; FUN_PRG6__950c (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__950c:
        asl
        tax
        lda $AA29,X
        sta z:GameStateTablePtr
        lda $AA2A,X
        sta z:GameStateTablePtrHi
        rts


;============================================================================
; FUN_PRG6__9519
;============================================================================
; FUN_PRG6__9519 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9519:
        jsr $C215
        jsr $C20F
        jsr FUN_PRG6__965d


;============================================================================
; FUN_PRG6__9522
;============================================================================
; FUN_PRG6__9522 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9522:
        jsr $C212
        jsr $C20F
        lda #$00
        sta a:PpuCmdStream
        sta z:PpuCmdLength
        sta z:PpuUpdateMode
        rts


;============================================================================
; Prg6Call04
;============================================================================
; Prg6Call04 (size 8)
;
; FarCallTable $04 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call04:
        lda z:NmiState
        jsr FUN_PRG6__8800
        jsr $C209
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__9567
        .word FUN_PRG6__9574
        .word FUN_PRG6__9574
        .word LAB_PRG6__9581
        .word FUN_PRG6__9574
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__955a
        .word FUN_PRG6__95c8


;============================================================================
; FUN_PRG6__955a
;============================================================================
; FUN_PRG6__955a (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__955a:
        lda z:SplitModeSelect
        jsr $C209
        .word FUN_PRG6__958e
        .word FUN_PRG6__95c8
        .word FUN_PRG6__95c8
        .word FUN_PRG6__95c8


;============================================================================
; FUN_PRG6__9567
;============================================================================
; FUN_PRG6__9567 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9567:
        lda z:SplitModeSelect
        jsr $C209
        .word FUN_PRG6__95c8
        .word FUN_PRG6__95c8
        .word FUN_PRG6__95c9
        .word FUN_PRG6__95de


;============================================================================
; FUN_PRG6__9574
;============================================================================
; FUN_PRG6__9574 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9574:
        lda z:SplitModeSelect
        jsr $C209
        .word FUN_PRG6__95c8
        .word FUN_PRG6__95c8
        .word FUN_PRG6__95c8
        .word FUN_PRG6__9616
LAB_PRG6__9581:
        lda z:SplitModeSelect
        jsr $C209
        .word FUN_PRG6__958e
        .word FUN_PRG6__95c8
        .word FUN_PRG6__95c8
        .word FUN_PRG6__9616


;============================================================================
; FUN_PRG6__958e
;============================================================================
; FUN_PRG6__958e (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__958e:
        ldx a:PpuCmdStream
        bne FUN_PRG6__95c8
        lda z:FrameCounterLo
        and #$03
        bne FUN_PRG6__95c8
        lda #$03
        sta z:AudioMode
        jsr FUN_PRG6__95ac
        lda z:GameModeFlags
        beq FUN_PRG6__95c8
        lda #$0E
        sta a:PpuCmdStream
        jmp LAB_PRG6__96d8


;============================================================================
; FUN_PRG6__95ac
;============================================================================
; FUN_PRG6__95ac (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__95ac:
        ldx z:PpuCmdLength
        lda #$06
        sta $0520,X
        inx
        lda #$20
        sta $0520,X
        inx
        lda #$29
        sta $0520,X
        inx


;============================================================================
; FUN_PRG6__95c0
;============================================================================
; FUN_PRG6__95c0 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__95c0:
        ldy z:ActiveCharIdx
        lda $0087,Y
        jsr $C20C


;============================================================================
; FUN_PRG6__95c8
;============================================================================
; FUN_PRG6__95c8 (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__95c8:
        rts


;============================================================================
; FUN_PRG6__95c9
;============================================================================
; FUN_PRG6__95c9 (size 21)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__95c9:
        lda z:NmiState
        cmp #$40
        bne LAB_PRG6__95d6
        inc z:NmiState
        lda #$00
        jmp FUN_PRG6__92ab
LAB_PRG6__95d6:
        lda a:DAT_0223
        bne LAB_PRG6__95dd
        inc z:SplitModeSelect
LAB_PRG6__95dd:
        rts


;============================================================================
; FUN_PRG6__95de
;============================================================================
; FUN_PRG6__95de (size 99)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__95de:
        lda #$01
        and z:Joy1Edge
        bne LAB_PRG6__9632
        lda a:FadeStepCounter
        bne FUN_PRG6__9616
        lda #$30
        and z:Joy1Edge
        beq FUN_PRG6__9616
        cmp #$10
        bne LAB_PRG6__9602
        dec a:DAT_021f
        bpl FUN_PRG6__9616
        lda #$01
        ldx z:GameModeFlags
        bne LAB_PRG6__9613
        lda #$02
        bne LAB_PRG6__9613
LAB_PRG6__9602:
        inc a:DAT_021f
        lda #$02
        ldx z:GameModeFlags
        bne LAB_PRG6__960d
        lda #$03
LAB_PRG6__960d:
        sec
        sbc a:DAT_021f
        bne FUN_PRG6__9616
LAB_PRG6__9613:
        sta a:DAT_021f


;============================================================================
; FUN_PRG6__9616
;============================================================================
; FUN_PRG6__9616 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9616:
        ldx a:DAT_021f
        lda $962F,X
        sta a:DAT_07fc
        lda #$00
        sta a:DAT_07fd
        lda #$00
        sta a:DAT_07fe
        lda #$68
        sta a:DAT_07ff
LAB_PRG6__962e:
        rts
DAT_PRG6__962f:
        .byte $B7
DAT_PRG6__9630:
        .byte $C7
DAT_PRG6__9631:
        .byte $D7
LAB_PRG6__9632:
        lda #$39
        jsr $C290
        lda a:DAT_021f
        bne LAB_PRG6__9640
        lda z:DAT_00a8
        beq LAB_PRG6__962e
LAB_PRG6__9640:
        lda a:DAT_021f
        clc
        adc #$84
        jsr $C21E
        ldx #$00
        lda a:DAT_021f
        cmp #$01
        bne LAB_PRG6__965a
        lda z:ActiveCharIdx
        cmp #$04
        bcc LAB_PRG6__965a
        ldx #$80
LAB_PRG6__965a:
        stx z:PhaseIndex
        rts


;============================================================================
; FUN_PRG6__965d
;============================================================================
; FUN_PRG6__965d (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__965d:
        lda #$00
        sta z:DAT_001b
LAB_PRG6__9661:
        lda z:NmiState
        and #$F0
        cmp #$90
        bne LAB_PRG6__966f
        lda z:DAT_001b
        cmp #$0D
        bcc LAB_PRG6__9692
LAB_PRG6__966f:
        lda z:GameModeFlags
        bmi LAB_PRG6__967f
        lda z:DAT_001b
        cmp #$06
        bcc LAB_PRG6__9685
        cmp #$0F
        bcc LAB_PRG6__9692
        bcs LAB_PRG6__9685
LAB_PRG6__967f:
        lda z:DAT_001b
        cmp #$06
        bcc LAB_PRG6__9692
LAB_PRG6__9685:
        jsr FUN_PRG6__969b


;============================================================================
; FUN_PRG6__9688
;============================================================================
; FUN_PRG6__9688 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9688:
        lda #$07
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
LAB_PRG6__9692:
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$19
        bne LAB_PRG6__9661
        rts


;============================================================================
; FUN_PRG6__969b
;============================================================================
; FUN_PRG6__969b (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__969b:
        jsr $C209
        .word FUN_PRG6__96f9
        .word FUN_PRG6__96d0
        .word FUN_PRG6__973b
        .word FUN_PRG6__9756
        .word VersusNullHandler
        .word VersusNullHandler
        .word FUN_PRG6__96ed
        .word FUN_PRG6__96fe
        .word FUN_PRG6__96d5
        .word FUN_PRG6__973b
        .word FUN_PRG6__9756
        .word FUN_PRG6__9746
        .word FUN_PRG6__9756
        .word FUN_PRG6__9756
        .word VersusNullHandler
        .word FUN_PRG6__9707
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word FUN_PRG6__9707
        .word VersusNullHandler
        .word VersusNullHandler
        .word LoadStageCmdData
        .word VersusNullHandler


;============================================================================
; FUN_PRG6__96d0
;============================================================================
; FUN_PRG6__96d0 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__96d0:
        ldx #$00
        jmp FUN_PRG6__95c0


;============================================================================
; FUN_PRG6__96d5
;============================================================================
; FUN_PRG6__96d5 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__96d5:
        jsr FUN_PRG6__96d0
LAB_PRG6__96d8:
        lda #$00
        sta $0520,X
        inx
        sta $0520,X
        inx
        lda a:DAT_030a
        jmp $C20C


;============================================================================
; FUN_PRG6__96e8
;============================================================================
; FUN_PRG6__96e8 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__96e8:
        ldx #$16
        jmp FUN_PRG6__9725


;============================================================================
; FUN_PRG6__96ed
;============================================================================
; FUN_PRG6__96ed (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__96ed:
        ldx z:ActiveCharIdx
        jsr FUN_PRG6__97af
        lda #$80
        sta z:DAT_006b
        jmp LAB_PRG6__9728


;============================================================================
; FUN_PRG6__96f9
;============================================================================
; FUN_PRG6__96f9 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__96f9:
        ldx z:ActiveCharIdx
        jmp FUN_PRG6__9725


;============================================================================
; FUN_PRG6__96fe
;============================================================================
; FUN_PRG6__96fe (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__96fe:
        lda z:RoundNumber
        clc
        adc #$04
        tax
        jmp FUN_PRG6__9725


;============================================================================
; FUN_PRG6__9707
;============================================================================
; FUN_PRG6__9707 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9707:
        lda z:NmiState
        and #$E0
        cmp #$E0
        bne LAB_PRG6__9717
        ldx z:SceneId
        lda $9737,X
        tax
        bne FUN_PRG6__9725
LAB_PRG6__9717:
        ldx #$14
        bne FUN_PRG6__9725


;============================================================================
; FUN_PRG6__971b
;============================================================================
; FUN_PRG6__971b (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__971b:
        ldx #$15
        bne FUN_PRG6__9725


;============================================================================
; FUN_PRG6__971f
;============================================================================
; FUN_PRG6__971f (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__971f:
        ldx #$12
        bne FUN_PRG6__9725
LAB_PRG6__9723:
        ldx #$13


;============================================================================
; FUN_PRG6__9725
;============================================================================
; FUN_PRG6__9725 (size 18)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9725:
        jsr FUN_PRG6__97af
LAB_PRG6__9728:
        lda #$1E
        sta z:DAT_001c
        lda #$3F
        sta z:GameStateTablePtr
        lda #$AB
        sta z:GameStateTablePtrHi
        jmp LAB_PRG6__9783
DAT_PRG6__9737:
        .byte $14, $12, $15, $13


;============================================================================
; FUN_PRG6__973b
;============================================================================
; FUN_PRG6__973b (size 11)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__973b:
        lda #$00
        sta z:DAT_006b
        lda z:ActiveCharIdx
        asl
        tay
        jmp FUN_PRG6__9759


;============================================================================
; FUN_PRG6__9746
;============================================================================
; FUN_PRG6__9746 (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9746:
        lda #$40
        sta z:DAT_006b
        lda z:RoundNumber
        asl
        clc
        adc z:RoundNumber
        adc #$10
        tay
        jmp FUN_PRG6__9759


;============================================================================
; FUN_PRG6__9756
;============================================================================
; FUN_PRG6__9756 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9756:
        ldy z:MapChunkOffset
        iny


;============================================================================
; FUN_PRG6__9759
;============================================================================
; FUN_PRG6__9759 (size 57)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9759:
        sty z:MapChunkOffset
        lda #$39
        sta z:GameStateTablePtr
        lda #$AC
        sta z:GameStateTablePtrHi
        lda $ABE1,Y
        beq ClearCmdBuffer
        bpl LAB_PRG6__977c
        ldx #$C0
        stx a:PpuCmdStream
        inx
        stx a:DAT_0521
        inx
        stx a:DAT_0522
        inx
        stx a:DAT_0523
        rts
LAB_PRG6__977c:
        asl
        asl
        tay
        lda #$04
        sta z:DAT_001c
LAB_PRG6__9783:
        ldx #$00
LAB_PRG6__9785:
        lda ($14),Y
        ora z:DAT_006b
        sta $0520,X
        inx
        iny
        dec z:DAT_001c
        bne LAB_PRG6__9785


;============================================================================
; VersusNullHandler
;============================================================================
; VersusNullHandler (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

VersusNullHandler:
        clc
        rts


;============================================================================
; ClearCmdBuffer
;============================================================================
; ClearCmdBuffer (size 2)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

ClearCmdBuffer:
        ldx #$10


;============================================================================
; FUN_PRG6__9796
;============================================================================
; FUN_PRG6__9796 (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9796:
        lda #$00
LAB_PRG6__9798:
        sta $0520,X
        dex
        bpl LAB_PRG6__9798
        rts


;============================================================================
; LoadStageCmdData
;============================================================================
; LoadStageCmdData (size 16)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

LoadStageCmdData:
        lda z:GameModeFlags
        bne ClearCmdBuffer
        ldx #$09
LAB_PRG6__97a5:
        lda $ABD8,X
        sta $0520,X
        dex
        bpl LAB_PRG6__97a5
        rts


;============================================================================
; FUN_PRG6__97af
;============================================================================
; FUN_PRG6__97af (size 35)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__97af:
        ldy #$1E
        lda $AB23,X
        sta z:DAT_006b
        cpx #$04
        bcc LAB_PRG6__97ca
        cpx #$08
        bcs LAB_PRG6__97c6
        bit z:GameModeFlags
        bpl LAB_PRG6__97ca
        lda #$C0
        sta z:DAT_006b
LAB_PRG6__97c6:
        cpx #$18
        bcs LAB_PRG6__97d1
LAB_PRG6__97ca:
        txa
        and #$01
        bne LAB_PRG6__97d1
        ldy #$00
LAB_PRG6__97d1:
        rts


;============================================================================
; FUN_PRG6__97d2
;============================================================================
; FUN_PRG6__97d2 (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__97d2:
        jsr FUN_PRG6__97af
        lda $C0E2,X
        sta a:DAT_050b
        lda #$02
        sta z:AudioMode
        lda #$20
        sta z:DAT_0001
        lda #$42
        sta z:DAT_0000
        jmp LAB_PRG6__980a


;============================================================================
; Phase36_DispatchVar
;============================================================================
; Phase36_DispatchVar (size 11)
;
;============================================================================

Phase36_DispatchVar:
        ldx z:ActiveCharIdx
        jsr FUN_PRG6__97af
        lda #$80
        sta z:DAT_006b
        bne LAB_PRG6__97fa


;============================================================================
; FUN_PRG6__97f5
;============================================================================
; FUN_PRG6__97f5 (size 76)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__97f5:
        ldx z:DAT_0010
        jsr FUN_PRG6__97af
LAB_PRG6__97fa:
        lda $C0E2,X
        sta a:DAT_0503
        lda #$03
        sta z:AudioMode
        lda #$22
        sta z:DAT_0001
        sta z:DAT_0000
LAB_PRG6__980a:
        ldx z:PpuCmdLength
        lda #$05
        sta z:DAT_001b
LAB_PRG6__9810:
        lda #$06
        sta z:DAT_001c
        sta $0520,X
        inx
        lda z:DAT_0001
        sta $0520,X
        inx
        lda z:DAT_0000
        sta $0520,X
        inx
LAB_PRG6__9824:
        lda $AB3F,Y
        ora z:DAT_006b
        sta $0520,X
        inx
        iny
        dec z:DAT_001c
        bne LAB_PRG6__9824
        jsr FUN_PRG6__9841
        dec z:DAT_001b
        bne LAB_PRG6__9810
        stx z:PpuCmdLength
        lda #$00
        sta $0520,X
        rts


;============================================================================
; FUN_PRG6__9841
;============================================================================
; FUN_PRG6__9841 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9841:
        lda z:DAT_0000
        clc
        adc #$20
        sta z:DAT_0000
        lda z:DAT_0001
        adc #$00
        sta z:DAT_0001
        rts


;============================================================================
; FUN_PRG6__984f
;============================================================================
; FUN_PRG6__984f (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__984f:
        stx a:DAT_023c
        lda $C0E2,X
        sta a:DAT_010d
        rts


;============================================================================
; FUN_PRG6__9859
;============================================================================
; FUN_PRG6__9859 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9859:
        stx a:DAT_023d
        lda $C0E2,X
        sta a:DAT_0115
        rts
DAT_PRG6__9863:
        .byte $00
DAT_PRG6__9864:
        .byte $01
DAT_PRG6__9865:
        .byte $03, $02


;============================================================================
; FUN_PRG6__9867
;============================================================================
; FUN_PRG6__9867 (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9867:
        ldx #$FF
LAB_PRG6__9869:
        inx
        ldy $9863,X
        sty z:DAT_0085
        cpy z:ActiveCharIdx
        beq LAB_PRG6__9869
        lda $0087,Y
        beq LAB_PRG6__9869
        ldx z:DAT_0085
        rts


;============================================================================
; Prg6Call1c
;============================================================================
; Prg6Call1c (size 126)
;
; FarCallTable $1C → PRG6（semantics TBD）
;
;============================================================================

Prg6Call1c:
        lda z:PhaseIndex
        beq LAB_PRG6__98b9
        lda #$03
        sta z:IrqHandlerSelect
        jsr FUN_PRG6__9522
        lda #$08
        jsr FUN_PRG6__94d0
        lda #$07
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$0C
        jsr FUN_PRG6__950c
        lda #$6E
        sta a:DAT_0364
        lda #$00
        sta a:DAT_0394
        sta a:DAT_03cc
        lda #$00
        sta z:DAT_0033
        sta z:DAT_00c0
        sta z:DAT_001b
LAB_PRG6__98ad:
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$04
        bne LAB_PRG6__98ad
        rts
LAB_PRG6__98b9:
        lda #$04
        sta z:IrqHandlerSelect
        lda #$00
        jsr $C28A
        jsr FUN_PRG6__9522
        lda #$07
        jsr FUN_PRG6__94d0
        lda #$06
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$14
        jsr FUN_PRG6__950c
        lda #$50
        sta z:DAT_0033
        lda #$F0
        sta z:NmiState
        lda #$08
        sta z:DAT_004e
        lda #$07
        sta z:DAT_004f
        lda #$00
        sta z:DAT_001b
LAB_PRG6__98eb:
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$06
        bne LAB_PRG6__98eb
        jmp FUN_PRG6__9ad7


;============================================================================
; FUN_PRG6__98f9
;============================================================================
; FUN_PRG6__98f9 (size 7)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__98f9:
        lda z:NmiState
        and #$03
        jsr $C209
        .word FUN_PRG6__9908
        .word FUN_PRG6__9926
        .word FUN_PRG6__996a
        .word FUN_PRG6__99a7


;============================================================================
; FUN_PRG6__9908
;============================================================================
; FUN_PRG6__9908 (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9908:
        lda z:Joy1Edge
        and #$08
        bne LAB_PRG6__9912
        lda z:DAT_004f
        bpl LAB_PRG6__9915
LAB_PRG6__9912:
        jmp FUN_PRG6__9990
LAB_PRG6__9915:
        inc z:DAT_0033
        lda z:DAT_0033
        cmp #$F0
        bne LAB_PRG6__9925
        lda #$00
        sta z:DAT_0033
        sta z:FrameCounterLo
        inc z:NmiState
LAB_PRG6__9925:
        rts


;============================================================================
; FUN_PRG6__9926
;============================================================================
; FUN_PRG6__9926 (size 68)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9926:
        lda z:Joy1Edge
        and #$08
        bne FUN_PRG6__9990
        lda z:DAT_004f
        bmi FUN_PRG6__9990
        lda z:FrameCounterLo
        cmp #$10
        bcc LAB_PRG6__9925
        cmp #$FF
        bcc LAB_PRG6__9943
        lda #$00
        sta z:FrameCounterLo
        sta z:FrameCounterHi
        inc z:NmiState
        rts
LAB_PRG6__9943:
        sec
        sbc #$10
        lsr
        lsr
        tax
        lda $9B4E,X
        cpx #$08
        bcs LAB_PRG6__995a
        sta a:DAT_0509
        sta a:DAT_050a
        sta a:DAT_050b
        rts
LAB_PRG6__995a:
        cpx #$10
        bcs LAB_PRG6__9962
        sta a:DAT_050b
        rts
LAB_PRG6__9962:
        cpx #$20
        bcs LAB_PRG6__9969
        sta a:DAT_050a
LAB_PRG6__9969:
        rts


;============================================================================
; FUN_PRG6__996a
;============================================================================
; FUN_PRG6__996a (size 38)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__996a:
        lda z:Joy1Edge
        and #$08
        bne FUN_PRG6__9990
        lda z:DAT_004f
        bmi FUN_PRG6__9990
        lda z:FrameCounterLo
        cmp #$40
        bcc LAB_PRG6__998d
        lda z:FrameCounterHi
        beq LAB_PRG6__997e
LAB_PRG6__997e:
        lda #$20
        sta a:DAT_0501
        lda #$10
        sta a:DAT_0502
        lda #$00
        sta a:DAT_0503
LAB_PRG6__998d:
        jmp FUN_PRG6__9aaa


;============================================================================
; FUN_PRG6__9990
;============================================================================
; FUN_PRG6__9990 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9990:
        jsr FUN_PRG6__9aaa
        lda #$8F
        jsr $C21E
        inc z:PhaseIndex
        lda #$F3
        sta z:NmiState


;============================================================================
; FUN_PRG6__999e
;============================================================================
; FUN_PRG6__999e (size 9)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__999e:
        lda #$58
        sta z:DAT_0043
        lda #$02
        sta z:DAT_004f
        rts


;============================================================================
; FUN_PRG6__99a7
;============================================================================
; FUN_PRG6__99a7 (size 102)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__99a7:
        lda z:DAT_004f
        bpl LAB_PRG6__99b8
        lda #$F0
        sta z:NmiState
        lda #$00
        sta z:PhaseIndex
        lda #$8F
        jmp $C21E
LAB_PRG6__99b8:
        lda #$04
        sta z:OamIndex
        jsr FUN_PRG6__9a28
        jsr FUN_PRG6__9a7a
        lda a:DAT_0394
        bmi LAB_PRG6__9a02
        bne FUN_PRG6__99e7
        lda #$08
        and z:Joy1Edge
        beq LAB_PRG6__99d5
        jsr FUN_PRG6__999e
        inc a:DAT_0394
LAB_PRG6__99d5:
        ldx #$00
        lda #$30
        and z:Joy1Edge
        beq FUN_PRG6__99e7
        cmp #$10
        beq LAB_PRG6__99e2
        inx
LAB_PRG6__99e2:
        stx z:DAT_00c0
        jsr FUN_PRG6__999e


;============================================================================
; FUN_PRG6__99e7
;============================================================================
; FUN_PRG6__99e7 (size 27)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__99e7:
        lda #$4F
        ldx z:DAT_00c0
        beq LAB_PRG6__99ef
        lda #$67
LAB_PRG6__99ef:
        sta a:OamShadow
        lda #$80
        sta a:DAT_0701
        lda #$00
        sta a:DAT_0702
        lda #$80
        sta a:DAT_0703
        rts
LAB_PRG6__9a02:
        jsr FUN_PRG6__99e7
        lda a:DAT_0109
        ldx z:DAT_00c0
        bne LAB_PRG6__9a12
        lda #$C0
        sta z:DAT_00a8
        lda #$00
LAB_PRG6__9a12:
        sta z:SceneId
        jsr $C299
        lda #$03
        sta z:IrqHandlerSelect
        lda #$E0
        sta z:NmiState
        lda #$00
        sta z:PhaseIndex
        lda #$8E
        jmp $C21E


;============================================================================
; FUN_PRG6__9a28
;============================================================================
; FUN_PRG6__9a28 (size 82)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9a28:
        lda #$8E
        sta z:DAT_0004
        lda #$9B
        sta z:AttrStep
        lda a:DAT_0394
        beq LAB_PRG6__9a59
        inc a:DAT_03cc
        lda a:DAT_03cc
        cmp #$60
        bne LAB_PRG6__9a44
        lda #$80
        sta a:DAT_0394
LAB_PRG6__9a44:
        lda #$FF
        ldx a:DAT_03cc
        cpx #$1C
        bcc LAB_PRG6__9a59
        cpx #$20
        bcc LAB_PRG6__9a57
        lda #$04
        cpx #$26
        bcc LAB_PRG6__9a59
LAB_PRG6__9a57:
        lda #$00
LAB_PRG6__9a59:
        clc
        adc a:DAT_0364
        sta a:DAT_0364
        sta z:DAT_0000
        lda #$30
        sta z:DAT_0003
        lda #$06
        ldx a:DAT_03cc
        cpx #$26
        bcs LAB_PRG6__9a71
        lda #$05
LAB_PRG6__9a71:
        sta z:DAT_0001
        lda #$00
        sta z:DAT_0002
        jmp $C200


;============================================================================
; FUN_PRG6__9a7a
;============================================================================
; FUN_PRG6__9a7a (size 29)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9a7a:
        lda #$15
        jsr FUN_PRG6__950c
        ldx #$00
        lda a:DAT_03cc
        cmp #$01
        beq FUN_PRG6__9a97
        inx
        cmp #$26
        beq FUN_PRG6__9a97
        inx
        cmp #$20
        beq FUN_PRG6__9a97
        cmp #$21
        beq FUN_PRG6__9a9b
        rts


;============================================================================
; FUN_PRG6__9a97
;============================================================================
; FUN_PRG6__9a97 (size 4)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9a97:
        txa
        jmp $C224


;============================================================================
; FUN_PRG6__9a9b
;============================================================================
; FUN_PRG6__9a9b (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9a9b:
        lda #$42
        jsr $C290
        lda #$43
        jsr $C290
        lda #$44
        jmp $C290


;============================================================================
; FUN_PRG6__9aaa
;============================================================================
; FUN_PRG6__9aaa (size 45)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9aaa:
        lda #$8E
        sta z:DAT_0004
        lda #$9B
        sta z:AttrStep
        ldx #$07
        stx z:DAT_001c
LAB_PRG6__9ab6:
        ldx z:DAT_001c
        lda $0394,X
        beq LAB_PRG6__9ac8
        lda z:FrameCounterLo
        and #$01
        bne LAB_PRG6__9ac6
        dec $0394,X
LAB_PRG6__9ac6:
        bne LAB_PRG6__9ad2
LAB_PRG6__9ac8:
        jsr FUN_PRG6__9af8
        lda #$00
        sta z:DAT_0002
        jsr $C200
LAB_PRG6__9ad2:
        dec z:DAT_001c
        bpl LAB_PRG6__9ab6
        rts


;============================================================================
; FUN_PRG6__9ad7
;============================================================================
; FUN_PRG6__9ad7 (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9ad7:
        ldx #$07
LAB_PRG6__9ad9:
        txa
        sta $03BC,X
        asl
        asl
        asl
        asl
        sta $0394,X
        lda $9B6E,X
        sta $035C,X
        lda #$00
        sta $0364,X
        lda #$02
        sta $03CC,X
        dex
        bpl LAB_PRG6__9ad9
        rts


;============================================================================
; FUN_PRG6__9af8
;============================================================================
; FUN_PRG6__9af8 (size 86)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9af8:
        lda z:FrameCounterLo
        and #$01
        beq LAB_PRG6__9b3b
        dec $03CC,X
        bne LAB_PRG6__9b15
        inc $03BC,X
        lda $03BC,X
        and #$07
        sta $03BC,X
        tay
        lda $9B7E,Y
        sta $03CC,X
LAB_PRG6__9b15:
        ldy $03BC,X
        lda $9B86,Y
        sta z:DAT_0001
        lda $9B76,Y
        asl
        tay
        lda $C0C0,Y
        clc
        adc $035C,X
        sta $035C,X
        sta z:DAT_0003
        lda $C0C1,Y
        clc
        adc $0364,X
        sta $0364,X
        sta z:DAT_0000
        rts
LAB_PRG6__9b3b:
        lda $0364,X
        sta z:DAT_0000
        lda $035C,X
        sta z:DAT_0003
        ldy $03BC,X
        lda $9B86,Y
        sta z:DAT_0001
        rts
DAT_PRG6__9b4e:
        .byte $0F, $0F, $00, $00, $10, $10, $20, $20
        .byte $20, $20, $10, $10, $00, $00, $0F, $0F
        .byte $36, $36, $26, $26, $16, $16, $26, $26
        .byte $36, $36, $20, $20, $20, $20, $20, $20
        .byte $30, $F0, $50, $D0, $70, $B0
DAT_PRG6__9b74:
        .byte $90
DAT_PRG6__9b75:
        .byte $E0
DAT_PRG6__9b76:
        .byte $0B, $0A, $09, $08, $07, $08, $09, $0A
DAT_PRG6__9b7e:
        .byte $02, $04, $04, $08, $04, $04, $02, $04
DAT_PRG6__9b86:
        .byte $01, $01, $01, $02, $01, $01, $01, $02
        .byte $AC, $9B, $9C, $9B, $AD, $9B, $AC, $9B
        .byte $AC, $9B, $C2, $9B, $B6, $9B, $F8, $28
        .byte $23, $F8, $F8, $29, $23, $00, $00, $2A
        .byte $23, $F8, $00, $2B, $23, $00, $80, $00
        .byte $2C, $23, $F8, $00, $2D, $23, $00, $80
        .byte $00, $25, $02, $08, $00, $26, $02, $10
        .byte $08, $27, $01, $0E, $00, $04, $00, $00
        .byte $00, $05, $00, $08, $00, $06, $00, $10
        .byte $00, $07, $00, $18, $08, $0D, $01, $0E
        .byte $08, $0E, $01, $16, $08, $0F, $01, $1E
        .byte $08, $08, $00, $00, $08, $09, $00, $08
        .byte $10, $10, $01, $0E, $10, $11, $01, $16
        .byte $10, $12, $01, $1E, $0E, $1B, $01, $26
        .byte $10, $0A, $00, $00, $10, $0B, $00, $08
        .byte $18, $0C, $00, $06, $18, $13, $01, $0E
        .byte $18, $14, $02, $16, $18, $15, $01, $1E
        .byte $16, $1C, $01, $26, $16, $1F, $02, $2E
        .byte $1A, $21, $02, $36, $1E, $23, $02, $3E
        .byte $20, $16, $01, $0E, $20, $17, $01, $16
        .byte $20, $18, $01, $1E, $1E, $1D, $01, $26
        .byte $1E, $20, $02, $2E, $22, $22, $02, $36
        .byte $26, $24, $01, $3E, $28, $19, $01, $16
        .byte $28, $1A, $01, $1E, $26, $1E, $01, $26
        .byte $80


;============================================================================
; SetupVersusScreen
;============================================================================
; SetupVersusScreen (size 85)
;
; Versus screen setup：initialize split screen、load CHR/palette、clear timers，then dispatch to per-frame versus logic。
;
; OUTPUTS:
;     PhaseIndex=0 initialization path:
;     ApiPlayMusic(7) → $D864 → 9E33()
;     → SplitModeSelect=2 / IrqHandlerSelect=2
;     → $13F=9(SceneId even) 10(SceneId odd)
;     → 9519(full screen initialization) → 94d0(9) CHR9 → 94e3(3) 3
;     → C21B(fade in) → clear GameModeFlags/$23A/$68/$3E/$3F/$1B
;     → ApiDispatchPhase_ (inline table 9CC6: 12Handle)
;     PhaseIndex≠0 per-frame path:
;     IrqHandlerSelect=0 / SplitModeSelect=1 → 9522 → Prg6LoadC0 → 984F($14,$60)
;     See: docs/Analysis.md §4.5 14
;
;============================================================================

SetupVersusScreen:
        lda z:PhaseIndex
        beq LAB_PRG6__9c5c
        lda #$00
        sta z:IrqHandlerSelect
        lda #$01
        sta z:SplitModeSelect
        jsr FUN_PRG6__9522
        jsr Prg6LoadC0
        jmp LAB_PRG6__9cb8
LAB_PRG6__9c5c:
        lda #$07
        jsr $C28A
        jsr $C25D
        jsr FUN_PRG6__9e33
        lda #$02
        sta z:SplitModeSelect
        sta z:IrqHandlerSelect
        ldx #$09
        lda z:SceneId
        and #$01
        bne LAB_PRG6__9c77
        ldx #$0A
LAB_PRG6__9c77:
        stx a:DAT_013f
        jsr FUN_PRG6__9519
        lda #$09
        jsr FUN_PRG6__94d0
        lda #$03
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$00
        sta z:GameModeFlags
        sta a:DAT_023a
        sta z:ScriptOffset
        sta z:FrameCounterLo
        sta z:FrameCounterHi
        sta z:DAT_001b
LAB_PRG6__9c99:
        jsr VersusPhaseDispatch


;============================================================================
; FUN_PRG6__9c9c
;============================================================================
; FUN_PRG6__9c9c (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9c9c:
        lda #$0D
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$05
        bne LAB_PRG6__9c99
        lda #$0E
        jsr FUN_PRG6__950c
        lda z:SceneId
        jsr $C206
LAB_PRG6__9cb8:
        ldy z:SceneId
        ldx DAT_PRG6__9cc0
        jmp FUN_PRG6__984f
DAT_PRG6__9cc0:
        .byte $14, $12, $15, $13


;============================================================================
; VersusPhaseDispatch
;============================================================================
; VersusPhaseDispatch (size 3)
;
; first JSR $C209 (DispatchTableCall) A index 4 inline table（$9CC6，all point to $9792）：
; table[0]=$9792 CLC/RTS（no-op，A=0 default）
; table[1]=$9794 clear $0520-$0530
; table[2]=$9792 no-op
; table[3]=$9792 no-op
; then continue to SceneId data copy： $60<<3 from $B69D 12 bytesto $0520。
;
; INPUTS:
;     Called: SetupVersusScreen $9C99。
;
;============================================================================

VersusPhaseDispatch:
        jsr $C209
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word FUN_PRG6__9cd1


;============================================================================
; FUN_PRG6__9cd1
;============================================================================
; FUN_PRG6__9cd1 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9cd1:
        lda z:SceneId
        asl
        asl
        sta z:GameStateTablePtr
        asl
        clc
        adc z:GameStateTablePtr
        tax
        ldy #$00
LAB_PRG6__9cde:
        lda $B69D,X
        sta $0520,Y
        inx
        iny
        cpy #$0C
        bne LAB_PRG6__9cde
        rts


;============================================================================
; Phase20_Dispatch7
;============================================================================
; Phase20_Dispatch7 (size 7)
;
;============================================================================

Phase20_Dispatch7:
        lda z:NmiState
        and #$07
        jsr $C209
        .word FUN_PRG6__9d02
        .word LAB_PRG6__9d32
        .word FUN_PRG6__9d5a
        .word FUN_PRG6__9d72
        .word LAB_PRG6__9d83
        .word FUN_PRG6__9d86
        .word LAB_PRG6__9d11
        .word LAB_PRG6__9d11


;============================================================================
; FUN_PRG6__9d02
;============================================================================
; FUN_PRG6__9d02 (size 48)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9d02:
        jsr FUN_PRG6__9dbb
        lda z:FrameCounterLo
        cmp #$10
        bcc LAB_PRG6__9d11
        cmp #$30
        bcc LAB_PRG6__9d12
        inc z:NmiState
LAB_PRG6__9d11:
        rts
LAB_PRG6__9d12:
        and #$07
        bne LAB_PRG6__9d11
        ldx #$0F
LAB_PRG6__9d18:
        lda $0500,X
        cmp #$0F
        beq LAB_PRG6__9d2c
        lda $0500,X
        sec
        sbc #$10
        bpl LAB_PRG6__9d29
        lda #$0F
LAB_PRG6__9d29:
        sta $0500,X
LAB_PRG6__9d2c:
        dex
        cpx #$08
        bne LAB_PRG6__9d18
        rts
LAB_PRG6__9d32:
        jsr FUN_PRG6__9dbb
        lda #$0F
        jsr FUN_PRG6__950c
        lda z:SceneId
        jsr $C224
        lda z:SceneId
        asl
        asl
        asl
        tax
        ldy #$08
LAB_PRG6__9d47:
        lda $B67D,X
        sta $010A,Y
        inx
        iny
        cpy #$10
        bne LAB_PRG6__9d47
        lda #$00
        sta z:FrameCounterLo
        inc z:NmiState
        rts


;============================================================================
; FUN_PRG6__9d5a
;============================================================================
; FUN_PRG6__9d5a (size 24)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9d5a:
        jsr FUN_PRG6__9dbb
        lda z:FrameCounterLo
        cmp #$10
        bcc LAB_PRG6__9d11
        cmp #$30
        bcc FUN_PRG6__9d93
        lda z:SceneId
        clc
        adc #$1A
        jsr FUN_PRG6__92ab
        inc z:NmiState
        rts


;============================================================================
; FUN_PRG6__9d72
;============================================================================
; FUN_PRG6__9d72 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9d72:
        jsr FUN_PRG6__9dbb
        lda a:DAT_0223
        bne LAB_PRG6__9d11
        inc z:NmiState
        inc z:PhaseIndex
        lda #$8E
        jmp $C21E
LAB_PRG6__9d83:
        jmp PhaseA_WaitAnim


;============================================================================
; FUN_PRG6__9d86
;============================================================================
; FUN_PRG6__9d86 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9d86:
        jsr FUN_PRG6__8276
        lda a:DAT_0223
        bne LAB_PRG6__9d11
        lda #$81
        jmp $C21E


;============================================================================
; FUN_PRG6__9d93
;============================================================================
; FUN_PRG6__9d93 (size 40)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9d93:
        and #$07
        bne LAB_PRG6__9dba
        ldy z:FrameCounterLo
        ldx #$0F
LAB_PRG6__9d9b:
        lda $0500,X
        cmp $010A,X
        beq LAB_PRG6__9db5
        cpy #$10
        bne LAB_PRG6__9daf
        lda $010A,X
        and #$0F
        jmp LAB_PRG6__9db2
LAB_PRG6__9daf:
        clc
        adc #$10
LAB_PRG6__9db2:
        sta $0500,X
LAB_PRG6__9db5:
        dex
        cpx #$08
        bne LAB_PRG6__9d9b
LAB_PRG6__9dba:
        rts


;============================================================================
; FUN_PRG6__9dbb
;============================================================================
; FUN_PRG6__9dbb (size 120)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9dbb:
        lda #$7E
        sta z:DAT_0004
        lda #$9E
        sta z:AttrStep
        ldx #$00
        stx z:DAT_001c
LAB_PRG6__9dc7:
        stx z:DAT_0001
        lda #$00
        sta z:DAT_0008
        lda z:FrameCounterLo
        and #$03
        bne LAB_PRG6__9def
        lda a:DAT_041c
        bmi LAB_PRG6__9de7
        lda a:DAT_0414
        sec
        sbc a:DAT_0418
        lda a:DAT_0419
        sbc a:DAT_041d
        bcs LAB_PRG6__9def
LAB_PRG6__9de7:
        inc $0414,X
        bne LAB_PRG6__9def
        inc $0419,X
LAB_PRG6__9def:
        lda $0419,X
        sta z:DAT_0009
        lda $0414,X
        sta z:DAT_0003
        ldy #$A0
        cmp #$80
        bcc LAB_PRG6__9e0e
        ldy #$70
        cmp #$B0
        bcs LAB_PRG6__9e0e
        lda #$B0
        sec
        sbc z:DAT_0003
        clc
        adc #$70
        tay
LAB_PRG6__9e0e:
        tya
        clc
        adc $041E,X
        sta z:DAT_0000
        inc $042D,X
        lda $042D,X
        and #$08
        bne LAB_PRG6__9e23
        inc z:DAT_0000
        inc z:DAT_0000
LAB_PRG6__9e23:
        lda #$00
        sta z:DAT_0002
        jsr $C22D
        inc z:DAT_001c
        ldx z:DAT_001c
        cpx #$04
        bne LAB_PRG6__9dc7
        rts


;============================================================================
; FUN_PRG6__9e33
;============================================================================
; FUN_PRG6__9e33 (size 55)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9e33:
        ldx #$00
        lda z:SceneId
        asl
        asl
        tay
LAB_PRG6__9e3a:
        lda $9E6A,Y
        sta $0414,X
        lda z:SceneId
        bne LAB_PRG6__9e48
        lda #$FF
        bne LAB_PRG6__9e4a
LAB_PRG6__9e48:
        lda #$00
LAB_PRG6__9e4a:
        sta $0419,X
        txa
        and #$01
        sta $041E,X
        asl
        asl
        sta $042D,X
        iny
        inx
        cpx #$04
        bne LAB_PRG6__9e3a
        lda $9E6A,Y
        sta $0414,X
        lda #$00
        sta $0419,X
        rts
DAT_PRG6__9e6a:
        .byte $FF, $F2, $E5, $D8, $3F, $32, $25, $18
        .byte $6F, $62, $55, $48, $AF, $A2, $95, $88
        .byte $E0, $D3, $C6, $B9, $86, $9E, $97, $9E
        .byte $A8, $9E, $B9, $9E, $F0, $E0, $03, $F8
        .byte $F0, $E1, $03, $00, $F8, $E2, $03, $F8
        .byte $F8, $E3, $03, $00, $80, $F0, $E4, $03
        .byte $F8, $F0, $E5, $03, $00, $F8, $E2, $03
        .byte $F8, $F8, $E3, $03, $00, $80, $F0, $E6
        .byte $03, $F8, $F0, $E7, $03, $00, $F8, $E2
        .byte $03, $F8, $F8, $E3, $03, $00, $80, $F0
        .byte $E8, $03, $F8, $F0, $E9, $03, $00, $F8
        .byte $E2, $03, $F8, $F8, $E3, $03, $00, $80


;============================================================================
; Prg6Call22
;============================================================================
; Prg6Call22 (size 42)
;
; FarCallTable $22 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call22:
        lda #$0C
        jsr $C28D
        lda z:PhaseIndex
        bne LAB_PRG6__9ee9
        lda z:ActiveCharIdx
        sta z:DAT_0086
        jsr FUN_PRG6__8355
        lda #$73
        sta a:ChrBankShadow2
        ldx z:ActiveCharIdx
        jsr FUN_PRG6__984f
        ldx #$16
        jmp FUN_PRG6__9859
LAB_PRG6__9ee9:
        jsr FUN_PRG6__9522
        jsr Prg6LoadC0
        ldx z:ActiveCharIdx
        jmp FUN_PRG6__984f


;============================================================================
; Phase24_Dispatch7
;============================================================================
; Phase24_Dispatch7 (size 7)
;
;============================================================================

Phase24_Dispatch7:
        lda z:NmiState
        and #$07
        jsr $C209
        .word FUN_PRG6__9f1f
        .word FUN_PRG6__9f33
        .word FUN_PRG6__9f7a
        .word FUN_PRG6__9fea
        .word FUN_PRG6__a00b
        .word FUN_PRG6__a024
        .word FUN_PRG6__9f0b
        .word FUN_PRG6__9ffd


;============================================================================
; FUN_PRG6__9f0b
;============================================================================
; FUN_PRG6__9f0b (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9f0b:
        lda #$00
        sta z:SplitModeSelect
        lda z:ActiveCharIdx
        lsr
        sta a:DAT_013f
        lda #$24
        jsr FUN_PRG6__92ab
        lda #$A7
        sta z:NmiState
        rts


;============================================================================
; FUN_PRG6__9f1f
;============================================================================
; FUN_PRG6__9f1f (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9f1f:
        jsr FUN_PRG6__a025
        lda a:DAT_0237
        bmi FUN_PRG6__9f0b
        lda #$00
        sta z:DAT_00c1
        lda #$23
        jsr FUN_PRG6__92ab
        inc z:NmiState
LAB_PRG6__9f32:
        rts


;============================================================================
; FUN_PRG6__9f33
;============================================================================
; FUN_PRG6__9f33 (size 71)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9f33:
        lda z:DAT_00c1
        beq LAB_PRG6__9f44
        cmp #$01
        beq LAB_PRG6__9f54
LAB_PRG6__9f3b:
        inc z:PhaseIndex
        inc z:NmiState
        lda #$8A
        jmp $C21E
LAB_PRG6__9f44:
        lda a:DAT_0223
        bne LAB_PRG6__9f32
        inc z:DAT_00c1
        lda a:DAT_0237
        clc
        adc #$26
        jmp FUN_PRG6__92ab
LAB_PRG6__9f54:
        lda a:DAT_0223
        bne LAB_PRG6__9f32
        lda a:DAT_0237
        beq LAB_PRG6__9f71
        cmp #$01
        beq LAB_PRG6__9f3b
        cmp #$03
        beq LAB_PRG6__9f3b
        lda #$3B
        jsr $C290
        lda #$C0
        sta z:DAT_00a8
        bne LAB_PRG6__9f75
LAB_PRG6__9f71:
        lda #$A4
        bne LAB_PRG6__9f77
LAB_PRG6__9f75:
        lda #$A6
LAB_PRG6__9f77:
        sta z:NmiState
        rts


;============================================================================
; FUN_PRG6__9f7a
;============================================================================
; FUN_PRG6__9f7a (size 112)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9f7a:
        jsr PhaseA_WaitAnim
        lda z:NmiState
        cmp #$A3
        bne LAB_PRG6__9f32
        ldx z:ActiveCharIdx
        lda $C070,X
        and a:DAT_0238
        beq LAB_PRG6__9fc2
        lda a:DAT_0237
        cmp #$01
        beq LAB_PRG6__9fb5
        lda $C070,X
        ora z:DAT_0080
        sta z:DAT_0080
        lda #$C0
        sta $87,X
LAB_PRG6__9f9f:
        lda #$3B
        jsr $C290
        lda z:DAT_0086
        sta z:ActiveCharIdx
        lda #$00
        sta z:PhaseIndex
        lda #$A6
        sta z:NmiState
        lda #$8A
        jmp $C21E
LAB_PRG6__9fb5:
        lda $A869,X
        sta $8F,X
        lda $A871,X
        sta $97,X
        jmp LAB_PRG6__9f9f
LAB_PRG6__9fc2:
        lda z:DAT_0086
        sta z:ActiveCharIdx
        jsr FUN_PRG6__8276
        ldx #$16
        stx z:DAT_0010
        jsr FUN_PRG6__97f5
        ldx #$16
        lda $C0E2,X
        sta a:DAT_0503
        lda #$73
        sta a:DAT_013f
        lda #$14
        ldx z:SceneId
        cpx #$03
        bne LAB_PRG6__9fe7
        lda #$0D
LAB_PRG6__9fe7:
        jmp FUN_PRG6__92ab


;============================================================================
; FUN_PRG6__9fea
;============================================================================
; FUN_PRG6__9fea (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9fea:
        jsr FUN_PRG6__8276
        lda #$02
        sta z:SplitModeSelect
        lda z:DAT_0086
        sta z:ActiveCharIdx
        lda a:DAT_0223
        bne LAB_PRG6__a00a
        dec z:NmiState
        rts


;============================================================================
; FUN_PRG6__9ffd
;============================================================================
; FUN_PRG6__9ffd (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__9ffd:
        lda a:DAT_0223
        bne LAB_PRG6__a00a
        jsr $C29C
        lda #$81
        jmp $C21E
LAB_PRG6__a00a:
        rts


;============================================================================
; FUN_PRG6__a00b
;============================================================================
; FUN_PRG6__a00b (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a00b:
        ldx z:ActiveCharIdx
        lda #$C0
        cmp $87,X
        bne LAB_PRG6__a016
        jmp LAB_PRG6__9f75
LAB_PRG6__a016:
        inc $87,X
        lda z:FrameCounterLo
        and #$0F
        bne LAB_PRG6__a023
        lda #$52
        jsr $C290
LAB_PRG6__a023:
        rts


;============================================================================
; FUN_PRG6__a024
;============================================================================
; FUN_PRG6__a024 (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a024:
        rts


;============================================================================
; FUN_PRG6__a025
;============================================================================
; FUN_PRG6__a025 (size 101)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a025:
        lda z:SceneId
        beq LAB_PRG6__a079
        cmp #$01
        beq LAB_PRG6__a04a
        cmp #$02
        beq LAB_PRG6__a040
        lda z:DAT_0080
        cmp #$0F
        beq LAB_PRG6__a079
        eor #$0F
        sta a:DAT_0238
        lda #$03
        bne LAB_PRG6__a086
LAB_PRG6__a040:
        lda z:DAT_00a8
        cmp #$C0
        beq LAB_PRG6__a079
        lda #$02
        bne LAB_PRG6__a086
LAB_PRG6__a04a:
        lda #$00
        sta a:DAT_0238
        ldx #$03
LAB_PRG6__a051:
        lda $C070,X
        and z:DAT_0080
        beq LAB_PRG6__a066
        lda $A869,X
        cmp $8F,X
        bne LAB_PRG6__a069
        lda $A871,X
        cmp $97,X
        bne LAB_PRG6__a069
LAB_PRG6__a066:
        clc
        bcc LAB_PRG6__a06a
LAB_PRG6__a069:
        sec
LAB_PRG6__a06a:
        rol a:DAT_0238
        dex
        bpl LAB_PRG6__a051
        lda a:DAT_0238
        beq LAB_PRG6__a079
        lda #$01
        bne LAB_PRG6__a086
LAB_PRG6__a079:
        ldy #$00
        ldx z:ActiveCharIdx
        lda $87,X
        cmp #$C0
        bne LAB_PRG6__a085
        ldy #$80
LAB_PRG6__a085:
        tya
LAB_PRG6__a086:
        sta a:DAT_0237
        rts


;============================================================================
; Prg6Call26
;============================================================================
; Prg6Call26 (size 5)
;
; FarCallTable $26 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call26:
        lda z:PhaseIndex
        jsr $C209
        .word FUN_PRG6__a10c
        .word DAT_PRG6__a0fa
        .word DAT_PRG6__a0bf
        .word FUN_PRG6__a09b
DAT_PRG6__a097:
        .byte $03, $03, $02, $02


;============================================================================
; FUN_PRG6__a09b
;============================================================================
; FUN_PRG6__a09b (size 36)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a09b:
        lda #$02
        sta z:SplitModeSelect
        jsr FUN_PRG6__8355
        lda #$0F
        sta a:DAT_0113
        sta a:DAT_0114
        sta a:DAT_0115
        ldx z:SceneId
        lda $A097,X
        sta a:ChrBankShadow2
        lda #$74
        sta a:ChrBankShadow3
        ldx z:ActiveCharIdx
        jmp FUN_PRG6__984f
DAT_PRG6__a0bf:
        .byte $20, $22, $95, $A9, $0B, $20, $D0, $94
        .byte $A9, $08, $20, $E3, $94, $20, $1B, $C2
        .byte $20, $22, $95, $A9, $16, $20, $0C, $95
        .byte $A9, $74, $8D, $2D, $01, $A9, $80, $85
        .byte $3E, $A9, $01, $85, $38, $A9, $00, $85
        .byte $37, $85, $1B, $20, $03, $C2, $E6, $1B
        .byte $A5, $1B, $C9, $02, $D0, $F5, $A6, $84
        .byte $4C, $4F, $98
DAT_PRG6__a0fa:
        .byte $20, $55, $83, $A9, $0A, $8D, $2C, $01
        .byte $A2, $15, $20, $59, $98, $A6, $84, $4C
        .byte $4F, $98


;============================================================================
; FUN_PRG6__a10c
;============================================================================
; FUN_PRG6__a10c (size 83)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a10c:
        lda z:SceneId
        cmp #$01
        bne LAB_PRG6__a119
        inc z:PhaseIndex
        inc z:NmiState
        jmp Prg6Call26
LAB_PRG6__a119:
        lda #$04
        jsr $C28A
        lda #$00
        sta z:DAT_00b0
        sta z:DAT_00b4
        sta z:DAT_00b7
        lda #$30
        sta z:DAT_00ae
        lda #$A0
        sta z:DAT_00b2
        lda #$80
        sta z:DAT_00b6
        lda #$10
        sta z:DAT_00a9
        lda #$0A
        jsr FUN_PRG6__94d0
        lda #$04
        jsr FUN_PRG6__94e3
        jsr $C21B
        jsr FUN_PRG6__9522
        lda #$10
        jsr FUN_PRG6__950c
        lda #$00
        sta z:DAT_001b
LAB_PRG6__a14f:
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$04
        bne LAB_PRG6__a14f
        ldx z:ActiveCharIdx
        jmp FUN_PRG6__984f


;============================================================================
; Phase28_Dispatch7
;============================================================================
; Phase28_Dispatch7 (size 7)
;
;============================================================================

Phase28_Dispatch7:
        lda z:NmiState
        and #$07
        jsr $C209
        .word FUN_PRG6__a176
        .word FUN_PRG6__a1a9
        .word FUN_PRG6__a1b1
        .word FUN_PRG6__a1bb
        .word FUN_PRG6__a1c7
        .word FUN_PRG6__a1d5
        .word FUN_PRG6__a1ff
        .word FUN_PRG6__a240


;============================================================================
; FUN_PRG6__a176
;============================================================================
; FUN_PRG6__a176 (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a176:
        lda z:FrameCounterLo
        ror
        bcc LAB_PRG6__a17d
        inc z:DAT_00ae
LAB_PRG6__a17d:
        lda z:DAT_00ae
        cmp #$C0
        bcs LAB_PRG6__a19d
        lda z:FrameCounterLo
        and #$07
        bne FUN_PRG6__a195
        inc z:DAT_00a9
        lda z:DAT_00a9
        cmp #$13
        bcc FUN_PRG6__a195
        lda #$10
        sta z:DAT_00a9


;============================================================================
; FUN_PRG6__a195
;============================================================================
; FUN_PRG6__a195 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a195:
        ldx #$40
        jsr $C22A
        jmp FUN_PRG6__a251
LAB_PRG6__a19d:
        jsr FUN_PRG6__a195
        inc z:NmiState
        inc z:PhaseIndex
        lda #$8B
        jmp $C21E


;============================================================================
; FUN_PRG6__a1a9
;============================================================================
; FUN_PRG6__a1a9 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a1a9:
        lda #$2A
        jsr FUN_PRG6__92ab
        inc z:NmiState
        rts


;============================================================================
; FUN_PRG6__a1b1
;============================================================================
; FUN_PRG6__a1b1 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a1b1:
        lda a:DAT_0223
        bne LAB_PRG6__a1c6
        lda #$81
        jmp $C21E


;============================================================================
; FUN_PRG6__a1bb
;============================================================================
; FUN_PRG6__a1bb (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a1bb:
        lda z:FrameCounterLo
        bne LAB_PRG6__a1c6
        lda #$31


;============================================================================
; FUN_PRG6__a1c1
;============================================================================
; FUN_PRG6__a1c1 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a1c1:
        jsr FUN_PRG6__92ab
        inc z:NmiState
LAB_PRG6__a1c6:
        rts


;============================================================================
; FUN_PRG6__a1c7
;============================================================================
; FUN_PRG6__a1c7 (size 14)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a1c7:
        lda a:DAT_0223
        beq LAB_PRG6__a1c6
        inc z:NmiState
        inc z:PhaseIndex
        lda #$8B
        jmp $C21E


;============================================================================
; FUN_PRG6__a1d5
;============================================================================
; FUN_PRG6__a1d5 (size 42)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a1d5:
        lda #$00
        sta z:DAT_00c0
        lda #$32
        ldx z:RoundNumber
        beq LAB_PRG6__a1e1
        lda #$0B
LAB_PRG6__a1e1:
        jsr FUN_PRG6__a1c1
        ldy z:SceneId
        ldx $A23C,Y
        jsr FUN_PRG6__97af
        lda #$02
        sta z:AudioMode
        lda #$80
        sta z:DAT_006b
        lda #$21
        sta z:DAT_0001
        lda #$8D
        sta z:DAT_0000
        jmp LAB_PRG6__980a


;============================================================================
; FUN_PRG6__a1ff
;============================================================================
; FUN_PRG6__a1ff (size 61)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a1ff:
        lda z:DAT_00c0
        bne LAB_PRG6__a223
        lda a:DAT_0223
        bne LAB_PRG6__a1c6
        lda #$20
        sta a:DAT_0113
        lda #$36
        sta a:DAT_0114
        ldy z:SceneId
        ldx $A23C,Y
        lda $C0E2,X
        sta a:DAT_0115
        inc z:DAT_00c0
        lda #$00
        sta z:FrameCounterLo
LAB_PRG6__a223:
        lda z:FrameCounterLo
        cmp #$40
        bcc LAB_PRG6__a239
        ldx z:SceneId
        lda $A23C,X
        sta z:DAT_0085
        tax
        lda #$35
        jsr FUN_PRG6__92ab
        inc z:NmiState
        rts
LAB_PRG6__a239:
        jmp FUN_PRG6__9d93
DAT_PRG6__a23c:
        .byte $07, $06, $05, $04


;============================================================================
; FUN_PRG6__a240
;============================================================================
; FUN_PRG6__a240 (size 17)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a240:
        lda a:DAT_0223
        bne LAB_PRG6__a1c6
        lda z:SceneId
        cmp #$03
        beq LAB_PRG6__a24e
        jmp FUN_PRG6__a465
LAB_PRG6__a24e:
        jmp FUN_PRG6__a4c8


;============================================================================
; FUN_PRG6__a251
;============================================================================
; FUN_PRG6__a251 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a251:
        lda #$6A
        sta z:DAT_0004
        lda #$A2
        sta z:AttrStep
        lda #$4F
        sta z:DAT_0000
        lda #$C0
        sta z:DAT_0003
        lda #$00
        sta z:DAT_0001
        sta z:DAT_0002
        jmp $C200
        .byte $6C, $A2, $00, $40, $02, $00, $00, $41
        .byte $02, $08, $00, $42, $02, $10, $08, $43
        .byte $02, $00, $08, $44, $02, $08, $08, $45
        .byte $02, $10, $10, $46, $02, $00, $10, $47
        .byte $02, $08, $10, $48, $02, $10, $18, $49
        .byte $02, $00, $18, $4A, $02, $08, $18, $4B
        .byte $02, $10, $20, $4C, $02, $00, $20, $4D
        .byte $02, $08, $20, $4E, $02, $10, $28, $4F
        .byte $02, $00, $28, $50, $02, $08, $28, $51
        .byte $02, $10, $30, $52, $02, $00, $30, $53
        .byte $02, $08, $30, $54, $02, $10, $38, $55
        .byte $02, $00, $38, $56, $02, $08, $38, $57
        .byte $02, $10, $80


;============================================================================
; Prg6Call2a
;============================================================================
; Prg6Call2a (size 5)
;
; FarCallTable $2A → PRG6（semantics TBD）
;
;============================================================================

Prg6Call2a:
        lda z:PhaseIndex
        jsr $C209
        .word FUN_PRG6__a2da
        .word FUN_PRG6__a310
        .word FUN_PRG6__a316
        .word FUN_PRG6__a35e


;============================================================================
; FUN_PRG6__a2da
;============================================================================
; FUN_PRG6__a2da (size 54)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a2da:
        lda #$01
        sta z:SplitModeSelect
        lda #$80
        sta z:GameModeFlags
        lda #$C0
        sta a:DAT_030a
        jsr FUN_PRG6__9519
        jsr FUN_PRG6__8358
        ldx z:RoundNumber
        lda $C0A8,X
        sta a:ChrBankShadow3
        cpx #$08
        bne LAB_PRG6__a2fd
        lda #$00
        sta z:ActiveCharIdx
LAB_PRG6__a2fd:
        lda #$00
        sta a:DAT_013f
        lda z:RoundNumber
        clc
        adc #$04
        tax
        jsr FUN_PRG6__9859
LAB_PRG6__a30b:
        ldx z:ActiveCharIdx
        jmp FUN_PRG6__984f


;============================================================================
; FUN_PRG6__a310
;============================================================================
; FUN_PRG6__a310 (size 6)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a310:
        jsr Prg6Call00
        jmp LAB_PRG6__a2fd


;============================================================================
; FUN_PRG6__a316
;============================================================================
; FUN_PRG6__a316 (size 46)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a316:
        lda #$00
        sta a:DAT_013f
        lda #$0A
        jsr $C28D
        lda #$00
        sta z:DAT_002f
        sta z:DAT_0033
        sta a:DAT_042d
        lda #$02
        sta z:IrqHandlerSelect
        jsr FUN_PRG6__9522
        lda #$0B
        jsr FUN_PRG6__94d0
        lda #$05
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$00
        sta z:DAT_001b
LAB_PRG6__a341:
        jsr ApiDispatchPhase___


;============================================================================
; FUN_PRG6__a344
;============================================================================
; FUN_PRG6__a344 (size 26)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a344:
        lda #$13
        jsr FUN_PRG6__950c
        lda z:DAT_001b
        jsr $C203
        inc z:DAT_001b
        lda z:DAT_001b
        cmp #$08
        bne LAB_PRG6__a341
        ldx #$12
        jsr FUN_PRG6__984f
        jmp LAB_PRG6__a30b


;============================================================================
; FUN_PRG6__a35e
;============================================================================
; FUN_PRG6__a35e (size 31)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a35e:
        lda #$00
        sta z:IrqHandlerSelect
        lda #$01
        sta z:SplitModeSelect
        lda z:NmiState
        pha
        lda #$80
        sta z:NmiState
        jsr FUN_PRG6__8355
        pla
        sta z:NmiState
        lda #$0A
        sta a:ChrBankShadow2
        ldx #$14
        jmp FUN_PRG6__9859


;============================================================================
; ApiDispatchPhase___
;============================================================================
; ApiDispatchPhase___ (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

ApiDispatchPhase___:
        jsr $C209
        .word FUN_PRG6__971f
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
        .word VersusNullHandler
DAT_PRG6__a390:
        .byte $88, $44, $22, $11
DAT_PRG6__a394:
        .byte $07, $06, $05, $04
DAT_PRG6__a398:
        .byte $02, $02, $03, $03
DAT_PRG6__a39c:
        .byte $02, $01, $01, $02


;============================================================================
; Phase2C_DispatchF
;============================================================================
; Phase2C_DispatchF (size 7)
;
;============================================================================

Phase2C_DispatchF:
        lda z:NmiState
        and #$0F
        jsr $C209
        .word FUN_PRG6__a3bf
        .word FUN_PRG6__a3d3
        .word PhaseA_WaitAnim_PRG62
        .word FUN_PRG6__a40d
        .word FUN_PRG6__a41a
        .word FUN_PRG6__a429
        .word FUN_PRG6__a452
        .word FUN_PRG6__a4a6
        .word FUN_PRG6__a4b9
        .word FUN_PRG6__a4be
        .word FUN_PRG6__a4e6
        .word FUN_PRG6__a4e6


;============================================================================
; FUN_PRG6__a3bf
;============================================================================
; FUN_PRG6__a3bf (size 20)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a3bf:
        lda #$00
        sta z:DAT_00c1
        lda #$06
        ldx z:RoundNumber
        cpx #$08
        beq LAB_PRG6__a3cd
        lda #$2B
LAB_PRG6__a3cd:
        jsr FUN_PRG6__92ab
        inc z:NmiState
LAB_PRG6__a3d2:
        rts


;============================================================================
; FUN_PRG6__a3d3
;============================================================================
; FUN_PRG6__a3d3 (size 55)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a3d3:
        lda z:RoundNumber
        cmp #$08
        bne LAB_PRG6__a3df
        lda z:DAT_00c1
        beq LAB_PRG6__a3ed
        bmi LAB_PRG6__a3e4
LAB_PRG6__a3df:
        lda a:DAT_0223
        bne LAB_PRG6__a3d2
LAB_PRG6__a3e4:
        inc z:PhaseIndex
        inc z:NmiState
        lda #$83
        jmp $C21E
LAB_PRG6__a3ed:
        lda a:DAT_0223
        bne LAB_PRG6__a3d2
        lda #$00
        sta a:ChrBankShadow3
        lda #$00
        sta z:FrameCounterLo
        inc z:DAT_00c1
        ldx z:ActiveCharIdx
        lda $C0E2,X
        sta a:DAT_050b
        lda #$07
        jmp FUN_PRG6__92ab

; ----- PhaseA_WaitAnim_PRG62 (size 3) -----
PhaseA_WaitAnim_PRG62:
        jmp PhaseA_WaitAnim


;============================================================================
; FUN_PRG6__a40d
;============================================================================
; FUN_PRG6__a40d (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a40d:
        jsr FUN_PRG6__8276
        lda a:DAT_0223
        bne LAB_PRG6__a3d2
        lda #$81
        jmp $C21E


;============================================================================
; FUN_PRG6__a41a
;============================================================================
; FUN_PRG6__a41a (size 15)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a41a:
        jsr FUN_PRG6__a50a
        lda a:DAT_042d
        cmp #$80
        bcc LAB_PRG6__a3d2
        lda #$2E
        jmp LAB_PRG6__a3cd


;============================================================================
; FUN_PRG6__a429
;============================================================================
; FUN_PRG6__a429 (size 41)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a429:
        jsr FUN_PRG6__a50a
        lda a:DAT_0223
        bne LAB_PRG6__a3d2
        jsr FUN_PRG6__a556
        bcs LAB_PRG6__a448
        lda #$00
        sta z:GameModeFlags
        lda z:ActiveCharIdx
        cmp #$04
        bcc LAB_PRG6__a443
        jsr FUN_PRG6__a4e7
LAB_PRG6__a443:
        lda #$81
        jmp $C21E
LAB_PRG6__a448:
        ldx #$13
        jsr FUN_PRG6__97d2
        lda #$30
        jmp LAB_PRG6__a3cd


;============================================================================
; FUN_PRG6__a452
;============================================================================
; FUN_PRG6__a452 (size 72)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a452:
        jsr FUN_PRG6__a50a
        lda a:DAT_0223
        bne LAB_PRG6__a49b
        lda z:SceneId
        cmp #$03
        beq LAB_PRG6__a49c
        lda a:DAT_023a
        bne LAB_PRG6__a471


;============================================================================
; FUN_PRG6__a465
;============================================================================
; FUN_PRG6__a465 (size 12)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a465:
        inc z:SceneId
        lda z:SceneId
        sta a:DAT_0109
        lda #$8E
        jmp $C21E
LAB_PRG6__a471:
        ldx z:SceneId
        lda z:DAT_0081
        ora $A390,X
        sta z:DAT_0081
        ldy $A394,X
        lda $A398,X
        sta $008F,Y
        lda $A39C,X
        sta $0097,Y
        lda #$C0
        sta $0087,Y
        lda #$02
        sta z:PhaseIndex
        lda #$B3
        sta z:NmiState
        lda #$8B
        jmp $C21E
LAB_PRG6__a49b:
        rts
LAB_PRG6__a49c:
        lda #$0A
        sta a:ChrBankShadow2
        lda #$02
        jmp LAB_PRG6__a3cd


;============================================================================
; FUN_PRG6__a4a6
;============================================================================
; FUN_PRG6__a4a6 (size 19)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a4a6:
        jsr FUN_PRG6__a50a
        lda a:DAT_0223
        bne LAB_PRG6__a49b
        lda #$03
        sta z:PhaseIndex
        inc z:NmiState
        lda #$83
        jmp $C21E


;============================================================================
; FUN_PRG6__a4b9
;============================================================================
; FUN_PRG6__a4b9 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a4b9:
        lda #$34
        jmp LAB_PRG6__a3cd


;============================================================================
; FUN_PRG6__a4be
;============================================================================
; FUN_PRG6__a4be (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a4be:
        lda a:DAT_0223
        bne LAB_PRG6__a49b
        lda a:DAT_023a
        bne LAB_PRG6__a471


;============================================================================
; FUN_PRG6__a4c8
;============================================================================
; FUN_PRG6__a4c8 (size 30)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a4c8:
        jsr $C25D
        lda #$14
        sta a:ScriptPosMirror
        sta a:DAT_0209
        sta z:ScriptOffset
        lda #$08
        sta z:RoundNumber
        lda #$00
        sta z:PhaseIndex
        sta z:NmiState
        sta z:GameModeFlags
        lda #$81
        jmp $C21E


;============================================================================
; FUN_PRG6__a4e6
;============================================================================
; FUN_PRG6__a4e6 (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a4e6:
        rts


;============================================================================
; FUN_PRG6__a4e7
;============================================================================
; FUN_PRG6__a4e7 (size 10)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a4e7:
        ldx #$FF
LAB_PRG6__a4e9:
        inx
        lda $87,X
        beq LAB_PRG6__a4e9
        stx z:ActiveCharIdx
        rts


;============================================================================
; FUN_PRG6__a4f1
;============================================================================
; FUN_PRG6__a4f1 (size 25)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a4f1:
        lda z:FrameCounterLo
        and #$1F
        bne LAB_PRG6__a509
        lda z:ActiveCharIdx
        cmp #$03
        bne LAB_PRG6__a502
        lda #$80
        sta z:DAT_00c1
        rts
LAB_PRG6__a502:
        inc z:ActiveCharIdx
        ldx z:ActiveCharIdx
        jsr FUN_PRG6__97d2
LAB_PRG6__a509:
        rts


;============================================================================
; FUN_PRG6__a50a
;============================================================================
; FUN_PRG6__a50a (size 44)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a50a:
        lda #$11
        jsr FUN_PRG6__950c
        inc a:DAT_042d
        lda a:DAT_042d
        and #$07
        beq LAB_PRG6__a51a
        rts
LAB_PRG6__a51a:
        lda #$02
        sta z:AudioMode
        lda a:DAT_042d
        lsr
        lsr
        lsr
        and #$0F
        pha
        tax
        lda $A546,X
        jsr $C224
        pla
        tax
        lda $A536,X
        jmp $C224
DAT_PRG6__a536:
        .byte $01, $00, $01, $00, $01, $00, $01, $00
        .byte $01, $00, $01, $00, $01, $00, $01, $00
DAT_PRG6__a546:
        .byte $02, $02, $02, $03, $03, $03, $02, $02
        .byte $02, $03, $03, $03, $02, $02, $02, $02


;============================================================================
; FUN_PRG6__a556
;============================================================================
; FUN_PRG6__a556 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a556:
        jsr FUN_PRG6__a563
        beq LAB_PRG6__a561
        cmp #$14
        beq LAB_PRG6__a561
        clc
        rts
LAB_PRG6__a561:
        sec
        rts


;============================================================================
; FUN_PRG6__a563
;============================================================================
; FUN_PRG6__a563 (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a563:
        lda #$00
        sta a:DAT_02b0
        lda #$15
        ldx z:SceneId
        beq LAB_PRG6__a57a
        lda #$06
        dex
        beq LAB_PRG6__a57a
        lda #$01
        dex
        beq LAB_PRG6__a57a
        lda #$0A
LAB_PRG6__a57a:
        sta z:DAT_0013
        lda z:ScriptOffset
        sec
        sbc z:DAT_0013
        tax
        lda $A58E,X
        sta a:ScriptPosMirror
        sta a:DAT_0209
        sta z:ScriptOffset
        rts
DAT_PRG6__a58e:
        .byte $05, $0A, $11, $00, $02, $05, $06


;============================================================================
; FUN_PRG6__a595
;============================================================================
; FUN_PRG6__a595 (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a595:
        brk
        .byte $01, $03, $07, $00, $01, $07, $0C, $14


;============================================================================
; Prg6Call32
;============================================================================
; Prg6Call32 (size 5)
;
; FarCallTable $32 → PRG6（semantics TBD）
;
;============================================================================

Prg6Call32:
        lda z:PhaseIndex
        jsr $C209
        .word LAB_PRG6__a5a5
LAB_PRG6__a5a5:
        lda #$06
        jsr $C28A
        lda #$01
        sta z:SplitModeSelect
        lda #$0A
        sta a:DAT_013f
        jsr FUN_PRG6__9519
        lda #$0C
        jsr FUN_PRG6__94d0
        lda #$09
        jsr FUN_PRG6__94e3
        jsr $C21B
        lda #$00
        sta a:DAT_02b3
        sta z:DAT_00e5
        sta a:DAT_02b6
        lda #$80
        sta a:DAT_02b4
        lda #$20
        sta a:DAT_02b5
        lda #$00
        sta z:FrameCounterLo
        sta z:FrameCounterHi
        sta z:DAT_00c0
        sta z:DAT_001b
        jsr FUN_PRG6__a5f9
        .byte $B0, $0A, $A9, $17, $20, $0C, $95, $A5
        .byte $1B, $20, $03, $C2, $E6, $1B, $A5, $1B
        .byte $C9, $01, $D0, $E9, $60


;============================================================================
; FUN_PRG6__a5f9
;============================================================================
; FUN_PRG6__a5f9 (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a5f9:
        jsr $C209
        .word VersusNullHandler


;============================================================================
; Thunk_DispatchTableCall__
;============================================================================
; Thunk_DispatchTableCall__ (size 3)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

Thunk_DispatchTableCall__:
        jsr $C209
        .word LAB_PRG6__a635
        .word LAB_PRG6__a635
        .word LAB_PRG6__a635
        .word LAB_PRG6__a635
        .word LAB_PRG6__a62d
        .word FUN_PRG6__a621
        .word LAB_PRG6__a625
        .word FUN_PRG6__a629
DAT_PRG6__a611:
        .byte $82
DAT_PRG6__a612:
        .byte $20, $89, $20, $90, $20, $97, $20, $C2
        .byte $21, $C9, $21, $D0, $21, $D7, $21


;============================================================================
; FUN_PRG6__a621
;============================================================================
; FUN_PRG6__a621 (size 8)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a621:
        lda #$02
        bne LAB_PRG6__a62f
LAB_PRG6__a625:
        lda #$04
        bne LAB_PRG6__a62f


;============================================================================
; FUN_PRG6__a629
;============================================================================
; FUN_PRG6__a629 (size 51)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a629:
        lda #$08
        bne LAB_PRG6__a62f
LAB_PRG6__a62d:
        lda #$01
LAB_PRG6__a62f:
        and z:DAT_0081
        bne LAB_PRG6__a635
        sec
        rts
LAB_PRG6__a635:
        ldx z:DAT_001b
        txa
        asl
        tay
        lda $A611,Y
        sta z:DAT_0000
        lda $A612,Y
        sta z:DAT_0001
        lda #$02
        sta z:AudioMode
        txa
        lsr
        clc
        ror
        ror
        ror
        sta z:DAT_006b
        ldy #$00
        txa
        and #$01
        beq LAB_PRG6__a659
        ldy #$1E
LAB_PRG6__a659:
        jmp LAB_PRG6__980a
DAT_PRG6__a65c:
        .byte $80
DAT_PRG6__a65d:
        .byte $00, $00, $01, $80, $01, $00, $02, $80
        .byte $02, $00, $03, $80, $03, $00, $04, $00
        .byte $05, $00, $06, $00, $07, $00, $08, $80
        .byte $08, $00, $09, $00, $0A, $00, $0B, $00
        .byte $0C, $00, $0D, $00, $0E, $00, $0F, $00
        .byte $10, $00, $11, $00, $12, $00, $13, $80
        .byte $16, $FF, $FF


;============================================================================
; Phase34_SetupDispatch
;============================================================================
; Phase34_SetupDispatch (size 8)
;
;============================================================================

Phase34_SetupDispatch:
        jsr FUN_PRG6__a6cc
        lda z:DAT_00c0
        jsr $C209
        .word FUN_PRG6__a6f2
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a6f8
        .word FUN_PRG6__a705
        .word LAB_PRG6__a712
        .word LAB_PRG6__a71b
        .word LAB_PRG6__a724
        .word FUN_PRG6__a735
        .word FUN_PRG6__a73e
        .word FUN_PRG6__a747
        .word FUN_PRG6__a750
        .word FUN_PRG6__a759
        .word FUN_PRG6__a762
        .word FUN_PRG6__a76b
        .word LAB_PRG6__a774
        .word LAB_PRG6__a77d
        .word LAB_PRG6__a786
        .word LAB_PRG6__a78f
        .word LAB_PRG6__a798
        .word LAB_PRG6__a7a1


;============================================================================
; FUN_PRG6__a6cc
;============================================================================
; FUN_PRG6__a6cc (size 43)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a6cc:
        lda z:DAT_00c0
        asl
        tax
        lda $A65C,X
        cmp z:FrameCounterLo
        bne LAB_PRG6__a6f3
        lda $A65D,X
        cmp z:FrameCounterHi
        bne LAB_PRG6__a6f3
        inc z:DAT_00c0
        lda z:DAT_00c0
        sec
        sbc #$0D
        sta a:DAT_02b3
        lda #$01
        sta z:DAT_00c1
        lda #$00
        sta z:DAT_00e5
        sta z:DAT_001c


;============================================================================
; FUN_PRG6__a6f2
;============================================================================
; FUN_PRG6__a6f2 (size 1)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a6f2:
        rts
LAB_PRG6__a6f3:
        lda #$00
        sta z:DAT_00c1
        rts


;============================================================================
; FUN_PRG6__a6f8
;============================================================================
; FUN_PRG6__a6f8 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a6f8:
        lda z:DAT_00c1
        beq FUN_PRG6__a6f2
        ldy z:DAT_00c0
        dey
        tya
        sta z:DAT_001b
        jmp Thunk_DispatchTableCall__


;============================================================================
; FUN_PRG6__a705
;============================================================================
; FUN_PRG6__a705 (size 13)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a705:
        lda z:DAT_00c1
        beq FUN_PRG6__a6f2
        lda #$02
        sta z:SplitModeSelect
        lda #$08
        jmp FUN_PRG6__92ab
LAB_PRG6__a712:
        lda z:DAT_00c1
        beq FUN_PRG6__a6f2
        lda #$0C
        jmp FUN_PRG6__92ab
LAB_PRG6__a71b:
        lda z:DAT_00c1
        beq FUN_PRG6__a6f2
        lda #$04
        jmp FUN_PRG6__92ab
LAB_PRG6__a724:
        lda #$10
        sta z:AudioMode
        lda #$04
        sta z:IrqHandlerSelect
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a823


;============================================================================
; FUN_PRG6__a735
;============================================================================
; FUN_PRG6__a735 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a735:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848


;============================================================================
; FUN_PRG6__a73e
;============================================================================
; FUN_PRG6__a73e (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a73e:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848


;============================================================================
; FUN_PRG6__a747
;============================================================================
; FUN_PRG6__a747 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a747:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848


;============================================================================
; FUN_PRG6__a750
;============================================================================
; FUN_PRG6__a750 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a750:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848


;============================================================================
; FUN_PRG6__a759
;============================================================================
; FUN_PRG6__a759 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a759:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848


;============================================================================
; FUN_PRG6__a762
;============================================================================
; FUN_PRG6__a762 (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a762:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848


;============================================================================
; FUN_PRG6__a76b
;============================================================================
; FUN_PRG6__a76b (size 5)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a76b:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848
LAB_PRG6__a774:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848
LAB_PRG6__a77d:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848
LAB_PRG6__a786:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848
LAB_PRG6__a78f:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848
LAB_PRG6__a798:
        lda z:DAT_00e5
        jsr $C209
        .word FUN_PRG6__a7b3
        .word FUN_PRG6__a848
LAB_PRG6__a7a1:
        jsr $C29C
        lda z:Joy1Edge
        and #$08
        bne LAB_PRG6__a7ab
        rts
LAB_PRG6__a7ab:
        lda #$00
        sta a:DAT_0109
        jmp $E000


;============================================================================
; FUN_PRG6__a7b3
;============================================================================
; FUN_PRG6__a7b3 (size 112)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a7b3:
        ldx #$00
        lda #$20
        sta $0520,X
        inx
        lda a:DAT_02b5
        sta $0520,X
        inx
        lda a:DAT_02b4
        sta $0520,X
        inx
        ldy #$21
LAB_PRG6__a7cb:
        lda #$00
        sta $0520,X
        inx
        dey
        bne LAB_PRG6__a7cb
        stx z:PpuCmdLength
        lda a:DAT_02b4
        clc
        adc #$20
        sta a:DAT_02b4
        lda a:DAT_02b5
        adc #$00
        sta a:DAT_02b5
        cmp #$23
        beq LAB_PRG6__a7ec
        rts
LAB_PRG6__a7ec:
        lda #$80
        sta a:DAT_02b4
        lda #$20
        sta a:DAT_02b5
        lda a:DAT_02b3
        asl
        asl
        clc
        adc a:DAT_02b3
        tax
        lda $BA41,X
        sta a:ChrBankShadow2
        lda $BA42,X
        sta a:ChrBankShadow3
        lda $BA43,X
        sta a:DAT_0507
        lda $BA44,X
        sta a:DAT_050b
        lda $BA45,X
        sta a:DAT_050f
        lda #$01
        sta z:DAT_00e5
        rts


;============================================================================
; FUN_PRG6__a823
;============================================================================
; FUN_PRG6__a823 (size 37)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a823:
        lda z:DAT_001c
        bne LAB_PRG6__a847
        ldx #$03
LAB_PRG6__a829:
        lda $BA3D,X
        sta $0500,X
        sta $0504,X
        sta $0508,X
        sta $050C,X
        dex
        bpl LAB_PRG6__a829
        lda #$3F
        sta a:ChrBankShadow0
        lda #$0E
        sta a:ChrBankShadow1
        inc z:DAT_001c
LAB_PRG6__a847:
        rts


;============================================================================
; FUN_PRG6__a848
;============================================================================
; FUN_PRG6__a848 (size 33)
;
; TODO: Add function description
;
; INPUTS:
;     TODO
;
; OUTPUTS:
;     TODO
;
; CALLS:
;     TODO
;
; XREFS:
;     TODO
;============================================================================

FUN_PRG6__a848:
        lda a:DAT_02b3
        asl
        tay
        lda $BA19,Y
        sta z:GameStateTablePtr
        lda $BA1A,Y
        sta z:GameStateTablePtrHi
        ldx a:DAT_02b3
        lda z:DAT_001c
        cmp $BA31,X
        bcs LAB_PRG6__a868
        lda z:DAT_001c
        jsr $C224
        inc z:DAT_001c
LAB_PRG6__a868:
        rts
DAT_PRG6__a869:
        .byte $06
DAT_PRG6__a86a:
        .byte $04
DAT_PRG6__a86b:
        .byte $05
DAT_PRG6__a86c:
        .byte $05, $06, $06, $05, $05
DAT_PRG6__a871:
        .byte $05, $06
DAT_PRG6__a873:
        .byte $04
DAT_PRG6__a874:
        .byte $05, $05, $04, $04, $05
DAT_PRG6__a879:
        .byte $09, $06
DAT_PRG6__a87b:
        .byte $08
DAT_PRG6__a87c:
        .byte $05, $00, $00, $00, $00
ChrFontSetTable:
        .byte $0B, $0C, $0D, $00, $72, $00, $00, $00
        .byte $0E, $0D, $00, $00, $72, $00, $00, $00
        .byte $0B, $0C, $00, $11, $6E, $6F, $72, $72
        .byte $0E, $0D, $0A, $00, $70, $71, $00, $00
        .byte $0B, $0D, $0A, $11, $72, $71, $00, $00
        .byte $0B, $0F, $09, $11, $70, $71, $00, $73
        .byte $0B, $0C, $3B, $11, $70, $71, $00, $00
        .byte $3F, $3C, $3B, $3A, $6E, $6F, $72, $00
        .byte $3E, $3F, $00, $00, $6E, $6F, $72, $00
        .byte $14, $15, $11, $3A, $72, $73, $00, $6F
        .byte $12, $74, $00, $00, $62, $6F, $66, $67
        .byte $0E, $0D, $09, $13, $62, $63, $64, $65
        .byte $00, $01, $02, $03, $62, $63, $64, $65
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $20, $36, $1C, $0F, $00, $00, $00
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $00, $00, $00, $0F, $20, $10, $00
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $20, $36, $1C, $0F, $35, $16, $06
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $20, $10, $00, $0F, $38, $27, $16
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $20, $36, $12, $0F, $26, $26, $26
        .byte $0F, $20, $36, $0F, $0F, $20, $10, $00
        .byte $0F, $20, $36, $0F, $0F, $20, $36, $0F
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $20, $10, $00, $0F, $20, $10, $00
        .byte $0F, $20, $36, $0F, $0F, $20, $10, $00
        .byte $0F, $20, $36, $0F, $0F, $36, $11, $0C
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $20, $10, $00, $0F, $20, $10, $00
        .byte $0F, $36, $27, $00, $0F, $11, $01, $0F
        .byte $0F, $36, $11, $0F, $0F, $21, $10, $00
        .byte $0F, $20, $36, $11, $0F, $20, $10, $00
        .byte $0F, $20, $36, $12, $0F, $20, $36, $11
        .byte $0F, $36, $27, $0F, $0F, $11, $01, $0F
        .byte $0F, $31, $21, $11, $0F, $21, $10, $00
        .byte $0F, $0F, $0F, $0F, $0F, $21, $11, $00
        .byte $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F
        .byte $0F, $36, $27, $0F, $0F, $11, $01
FUN_PRG6__a9c0:
        .byte $0F, $0F, $31, $21, $11, $0F, $35, $25
        .byte $00, $0F, $20, $36, $11, $0F, $20, $36
        .byte $16, $0F, $20, $37, $11, $0F, $20, $16
        .byte $11, $0F, $20, $00, $0F, $0F, $36, $16
        .byte $0F, $0F, $20, $16, $0F, $0F, $35, $25
        .byte $0F, $0F, $20, $36, $11, $0F, $20, $10
        .byte $00, $0F, $20, $36, $21, $0F, $11, $17
        .byte $07, $0F, $20, $00, $0F, $0F, $36, $35
        .byte $0F, $0F, $20, $35, $0F, $0F, $36, $26
        .byte $16, $0F, $20, $36, $11, $0F, $20, $36
        .byte $27, $0F, $20, $36, $25, $0F, $20, $36
        .byte $37, $0F, $20, $36, $31, $0F, $20, $36
        .byte $0F, $0F, $20, $36, $0F, $0F, $36, $26
        .byte $16
DAT_PRG6__aa29:
        .byte $17
DAT_PRG6__aa2a:
        .byte $AD, $D5, $AC, $BD, $AC, $59, $AD, $65
        .byte $AD, $D7, $AE, $8B, $AF, $59, $AA, $28
        .byte $B1, $4C, $B1, $6A, $B1, $E5, $AF, $DA
        .byte $B3, $6F, $B5, $8D, $B5, $A5, $B5, $FD
        .byte $B7, $27, $B9, $B2, $B1, $F7, $B8, $F2
        .byte $B3, $16, $B4, $15, $B8, $F3, $B9, $22
        .byte $20, $20, $05, $06, $05, $29, $20, $20
        .byte $05, $06, $01, $69, $20, $20, $05, $02
        .byte $02, $6B, $20, $20, $05, $02, $02, $31
        .byte $20, $EF, $AA, $0D, $04, $C0, $23, $7D
        .byte $AC, $10, $01, $22, $20, $20, $05, $06
        .byte $05, $38, $20, $20, $05, $06, $05, $29
        .byte $20, $20, $05, $0E, $01, $69, $20, $20
        .byte $05, $02, $02, $6B, $20, $20, $05, $02
        .byte $02, $71, $20, $20, $05, $02, $02, $73
        .byte $20, $20, $05, $02, $02, $75, $20, $20
        .byte $05, $02, $02, $C0, $23, $8D, $AC, $10
        .byte $01, $22, $22, $20, $05, $06, $05, $09
        .byte $22, $8D, $AB, $02, $06, $1D, $22, $99
        .byte $AB, $01, $06, $0B, $22, $7B, $AB, $12
        .byte $01, $AB, $22, $7B, $AB, $12, $01, $02
        .byte $23, $20, $05, $06, $05, $0F, $23, $C9
        .byte $AB, $07, $01, $4F, $23, $D0, $AB, $08
        .byte $01, $8F, $23, $20, $05, $09, $01, $E0
        .byte $23, $9D, $AC, $20, $01, $C4, $C5, $C6
        .byte $C7, $C8, $C9, $CA, $CB, $CC, $CD, $CE
        .byte $CF, $00, $D0, $D1, $D2, $D3, $D4, $D5
        .byte $D6, $D7, $D8, $D9, $DA, $DB, $00, $DC
        .byte $DD, $DE, $DF, $E0, $E1, $E2, $E3, $E4
        .byte $E5, $E6, $E7, $E8, $E9, $EA, $EB, $EC
        .byte $ED, $EE, $EF, $F0, $F1, $F2, $F3, $F4
        .byte $F5
DAT_PRG6__ab23:
        .byte $80, $80, $80, $80, $80, $80, $80, $80
        .byte $C0, $C0, $C0, $C0, $C0, $C0, $C0, $C0
        .byte $C0, $C0, $80, $80, $80, $80, $80, $80
        .byte $C0, $C0, $C0, $C0
DAT_PRG6__ab3f:
        .byte $04, $05, $06, $07, $08, $09, $14, $15
        .byte $16, $17, $18, $19, $24, $25, $26, $27
        .byte $28, $29, $34, $35, $36, $37, $38, $39
        .byte $10, $11, $12, $13, $20, $21
DAT_PRG6__ab5d:
        .byte $0A
DAT_PRG6__ab5e:
        .byte $0B
DAT_PRG6__ab5f:
        .byte $0C
        .byte $0D, $0E, $0F, $1A, $1B, $1C, $1D, $1E
        .byte $1F, $2A, $2B, $2C, $2D, $2E, $2F, $3A
        .byte $3B, $3C, $3D, $3E, $3F, $22, $23, $30
        .byte $31, $32, $33, $43, $43, $43, $43, $43
        .byte $43, $43, $43, $43, $43, $43, $43, $43
        .byte $43, $43, $43, $43, $43, $00, $45, $00
        .byte $44, $00, $44, $49, $4A, $00, $44, $00
        .byte $47, $46, $44, $44, $44, $44, $48, $43, $43, $43, $43, $43, $43, $43, $43, $63, $43, $43, $43, $43, $43, $43, $43, $43, $43, $00, $00, $00
        .byte $00, $00, $00, $00, $00, $64, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $45
        .byte $44, $44, $44, $44, $47, $55, $4E, $56
        .byte $5F, $08, $0B, $2C, $52, $53, $4E, $54
        .byte $52, $5F, $23, $2C, $4B, $4C, $4D, $4E
        .byte $42, $4F, $50, $4C
DAT_PRG6__abe0:
        .byte $51
DAT_PRG6__abe1:
        .byte $03
        .byte $00, $06, $07, $08, $00, $09, $0A, $04
        .byte $05, $0B, $0C, $0F, $10, $0D, $0E, $00
        .byte $04, $05, $00, $0B, $0C, $00, $0F, $10
        .byte $00, $0D, $0E, $00, $00, $84, $0E, $0F
        .byte $10, $00, $85, $0A, $00, $0C, $0D, $00
        .byte $86, $09, $0E, $0F, $10, $87, $0B, $09
        .byte $01, $02, $03, $00, $07, $08, $04, $04
        .byte $04, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $04, $04, $04, $04, $04
        .byte $04, $04, $04, $00, $88, $09, $00, $05
        .byte $09, $00, $06, $09, $00, $04, $09
DAT_PRG6__ac39:
        .byte $00, $00, $00, $00, $00, $01, $10, $11
        .byte $02, $03, $12, $13
DAT_PRG6__ac45:
        .byte $04
DAT_PRG6__ac46:
        .byte $05
        .byte $14, $15, $06, $07, $16, $17, $08, $09
        .byte $18, $19, $0A, $0B, $1A, $1B, $0C, $0D
        .byte $1C, $1D, $0E, $0F, $1E, $1F, $20, $21
        .byte $30, $31, $22, $23, $32, $33, $24, $25
        .byte $34, $35, $26, $27, $36, $37, $28, $29
        .byte $38, $39, $2A, $2B, $3A, $3B, $2C, $2D
        .byte $3C, $3D, $2E, $2F, $3E, $3F, $00, $00
        .byte $55, $55, $55, $55, $55, $55, $00, $00
        .byte $55, $55, $55, $55, $55, $55, $00, $00
        .byte $55, $55, $55, $55, $AA, $AA, $00, $00
        .byte $55, $55, $55, $55, $AA, $AA, $00, $00
        .byte $55, $55, $55, $55, $55, $55, $00, $00
        .byte $55, $55, $55, $55, $55, $55, $00, $00
        .byte $55, $55, $55, $55, $55, $55, $00, $00
        .byte $55, $55, $55, $55, $55, $55, $C9, $23
        .byte $89, $AD, $01, $02, $CB, $23, $89, $AD
        .byte $01, $02, $CC, $23, $89, $AD, $01, $02
        .byte $CE, $23, $89, $AD, $01, $02, $83, $21
        .byte $B9, $AD, $01, $0A, $9C, $21, $C3, $AD
        .byte $01, $0A, $A4, $22, $A1, $AD, $18, $01
        .byte $E6, $21, $20, $05, $02, $02, $46, $22
        .byte $20, $05, $02, $02, $EC, $21, $20, $05
        .byte $02, $02, $4C, $22, $20, $05, $02, $02
        .byte $F2, $21, $20, $05, $02, $02, $52, $22
        .byte $20, $05, $02, $02, $F8, $21, $20, $05
        .byte $02, $02, $58, $22, $20, $05, $02, $02
        .byte $83, $20, $8F, $AD, $01, $09, $9C, $20
        .byte $98, $AD, $01, $09, $84, $20, $A1, $AD
        .byte $18, $01, $84, $21, $A1, $AD, $18, $01
        .byte $C0, $23, $CD, $AD, $30, $01, $C6, $20
        .byte $20, $05, $02, $02, $CC, $20, $20, $05
        .byte $02, $02, $2C, $21, $20, $05, $02, $02
        .byte $D2, $20, $20, $05, $02, $02, $D8, $20
        .byte $20, $05, $02, $02, $38, $21, $20, $05
        .byte $02, $02, $0F, $21, $3D, $AE, $04, $03
        .byte $22, $22, $20, $05, $06, $05, $8D, $21
        .byte $20, $05, $06, $05, $86, $20, $C3, $AB
        .byte $01, $06, $99, $20, $99, $AB, $01, $06
        .byte $87, $20, $7B, $AB, $12, $01, $27, $21
        .byte $9F, $AB, $12, $02, $C8, $23, $0D, $AE
        .byte $20, $01, $F5, $FF
DAT_PRG6__ad8b:
        .byte $34, $64, $94, $C4, $85, $84, $84, $84
        .byte $84, $84, $84, $84, $87, $86, $84, $84
        .byte $84, $84, $84, $84, $84, $88, $83, $83
        .byte $83, $83, $83, $83, $83, $83, $83, $83
        .byte $83, $83, $83, $83, $83, $83, $83, $83
        .byte $83, $83, $83, $83, $83, $83, $B0, $84
        .byte $84, $84, $84, $84, $84, $84, $84, $87
        .byte $B1, $84, $84, $84, $84, $84, $84, $84
        .byte $84, $88, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $AA, $AA, $55, $55, $55, $55
        .byte $55, $55, $AA, $AA, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $AA, $AA, $AA, $AA, $AA, $AA
        .byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA
        .byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA
        .byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA
        .byte $AA, $AA, $09, $2F, $2C, $00, $00, $3B
        .byte $00, $00, $15, $15, $0C, $2C
DAT_PRG6__ae49:
        .byte $20
        .byte $58, $90, $C8
DAT_PRG6__ae4d:
        .byte $38
DAT_PRG6__ae4e:
        .byte $68
        .byte $98, $C8, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $A0, $A0, $A0, $A0, $A0, $A0
        .byte $A0, $A0, $5A, $5A, $5A, $5A, $5A, $5A
        .byte $5A, $5A, $55, $55, $55, $55, $55, $55
        .byte $55, $55, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
        .byte $FF, $FF, $00, $D0, $D1, $00, $00, $D2
        .byte $D3, $D3, $D1, $00, $00, $D2, $D3, $D3
        .byte $D1, $00, $00, $D2, $D3, $D3, $D1, $00
        .byte $00, $D2, $D4, $00, $D5, $D6, $D7, $D8
        .byte $D9, $DA, $DB, $DB, $D7, $D8, $D9, $DA
        .byte $DB, $DB, $D7, $D8, $D9, $DA, $DB, $DB
        .byte $D7, $D8, $D9, $DA, $DC, $DD, $DE, $DF
        .byte $DF, $DF, $DF, $DF, $DF, $DF, $DF, $DF
        .byte $DF, $DF, $DF, $DF, $DF, $DF, $DF, $DF
        .byte $DF, $DF, $DF, $DF, $DF, $DF, $DF, $E0
        .byte $C8, $C9, $CA, $CB, $CC, $CD, $CE, $CF
        .byte $C3, $20, $CF, $AE, $02, $04, $CA, $20
        .byte $CF, $AE, $02, $04, $D1, $20, $CF, $AE
        .byte $02, $04, $D8, $20, $CF, $AE, $02, $04
        .byte $63, $21, $20, $05, $06, $01, $6A, $21
        .byte $20, $05, $06, $01, $71, $21, $20, $05
        .byte $06, $01, $78, $21, $20, $05, $06, $01
        .byte $03, $22, $20, $05, $06, $01, $0A, $22
        .byte $20, $05, $06, $01, $11, $22, $20, $05
        .byte $06, $01, $18, $22, $20, $05, $06, $01
        .byte $43, $22, $20, $05, $06, $01, $4A, $22
        .byte $20, $05, $06, $01, $51, $22, $20, $05
        .byte $06, $01, $58, $22, $20, $05, $06, $01
        .byte $83, $22, $20, $05, $06, $02, $8A, $22
        .byte $20, $05, $06, $02, $91, $22, $20, $05
        .byte $06, $02, $98, $22, $20, $05, $06, $02
        .byte $A3, $21, $20, $05, $02, $02, $A5, $21
        .byte $20, $05, $02, $02, $AA, $21, $20, $05
        .byte $02, $02, $AC, $21, $20, $05, $02, $02
        .byte $B1, $21, $20, $05, $02, $02, $B3, $21
        .byte $20, $05, $02, $02, $B8, $21, $20, $05
        .byte $02, $02, $BA, $21, $20, $05, $02, $02
        .byte $C0, $23, $51, $AE, $30, $01, $02, $22
        .byte $20, $05, $01, $05, $63, $21, $81, $AE
        .byte $1A, $03, $D0, $23, $F7, $AF, $18, $01
        .byte $06, $21, $CF, $AE, $02, $04, $0C, $21
        .byte $CF, $AE, $02, $04, $12, $21, $CF, $AE
        .byte $02, $04, $18, $21, $CF, $AE, $02, $04
        .byte $C6, $21, $20, $05, $02, $02, $06, $22
        .byte $20, $05, $02, $02, $CC, $21, $20, $05
        .byte $02, $02, $0C, $22, $20, $05, $02, $02
        .byte $D2, $21, $20, $05, $02, $02, $12, $22
        .byte $20, $05, $02, $02, $D8, $21, $20, $05
        .byte $02, $02, $18, $22, $20, $05, $02, $02
        .byte $22, $22, $20, $05, $06, $05, $D0, $23
        .byte $CD, $AD, $14, $01, $0D, $21, $20, $05
        .byte $06, $05, $22, $22, $20, $05, $06, $05
        .byte $FF, $BB, $FF, $EE, $BB, $FF, $EE, $FF
        .byte $5F, $5F, $5F, $5F, $5F, $5F, $5F, $5F
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $2B, $B0, $4C, $B0, $61, $B0, $6A, $B0
        .byte $73, $B0, $77, $B0, $84, $B0, $80, $B0
        .byte $7C, $B0, $78, $B0, $89, $B0, $9A, $B0
        .byte $9E, $B0, $A2, $B0, $E0, $31, $03, $F8
        .byte $E0, $31, $43, $00, $E8, $30, $03, $F8
        .byte $E8, $30, $43, $00, $F0, $2F, $03, $F8
        .byte $F0, $2F, $43, $00, $F8, $2E, $03, $F8
        .byte $F8, $2E, $43, $00, $80, $E8, $34, $03
        .byte $FC, $F0, $33, $03, $F8, $F0, $33, $43
        .byte $00, $F8, $32, $03, $F8, $F8, $32, $43
        .byte $00, $80, $F0, $36, $03, $FC, $F8, $35
        .byte $03, $FC, $80, $F0, $38, $03, $FB, $F8
        .byte $37, $03, $FB, $80, $F8, $39, $01, $FB
        .byte $80, $E0, $3D, $01, $FB, $E8, $3C, $01
        .byte $FB, $F0, $3B, $01, $FB, $F8, $3A, $01
        .byte $FB, $80, $E0, $3F, $01, $FC, $E8, $3E
        .byte $01, $FB, $F0, $3E, $01, $FB, $F8, $3A
        .byte $01, $FB, $80, $F0, $3B, $01, $FB, $E8
        .byte $3C, $01, $FB, $E0, $3D, $01, $FB, $80
DAT_PRG6__b0a7:
        .byte $02, $03, $02, $03, $02, $03, $02, $03
        .byte $02, $03, $02, $03, $04, $04, $04, $04
        .byte $04, $05, $05, $05, $05, $06, $07, $08
        .byte $0B, $0C, $0D, $05, $05, $05, $05, $05
        .byte $05, $05, $05, $05, $05, $05, $05, $05
        .byte $05, $05, $05, $05, $05, $05, $05, $05
        .byte $05, $05, $05, $05, $05, $05, $05, $05
        .byte $05, $05, $05, $05, $05, $05, $05, $05
        .byte $05, $01, $00, $01, $00, $01, $00, $01
        .byte $00, $01, $00, $01, $00, $01, $02, $00
        .byte $01, $03, $00, $01, $02, $00, $01, $03
        .byte $00, $01, $02, $03, $02, $03, $02, $03
        .byte $02, $03, $02, $03, $02, $03, $02, $03
        .byte $02, $03, $02, $03, $02, $03, $02, $03
        .byte $02, $03, $02, $03, $02, $03, $02, $03
        .byte $02, $03, $02, $03, $02, $03, $02, $03
        .byte $02, $42, $20, $20, $05, $06, $05, $29
        .byte $20, $8D, $AB, $02, $06, $3D, $20, $99
        .byte $AB, $01, $06, $2B, $20, $7B, $AB, $12
        .byte $01, $CB, $20, $7B, $AB, $12, $01, $C0
        .byte $23, $FD, $AD, $10, $01, $42, $20, $20
        .byte $05, $06, $05, $8C, $20, $20, $05, $0C
        .byte $01, $6B, $20, $CA, $B1, $02, $01, $77
        .byte $20, $CC, $B1, $02, $01, $C0, $23, $FD
        .byte $AD, $10, $01, $83, $20, $46, $B3, $06
        .byte $02, $8B, $20, $46, $B3, $06, $02, $93
        .byte $20, $20, $05, $02, $02, $96, $20, $20
        .byte $05, $02, $02, $99, $20, $52, $B3, $01
        .byte $02, $02, $21, $20, $05, $06, $05, $18
        .byte $21, $20, $05, $06, $05, $28, $21, $CE
        .byte $B1, $0A, $04, $32, $21, $B6, $B2, $06
        .byte $04, $A4, $21, $F6, $B1, $18, $08, $C0
        .byte $23, $0D, $AE, $30, $01, $22, $22, $20
        .byte $05, $06, $05, $32, $21, $B6, $B2, $06
        .byte $04, $EA, $21, $E6, $B2, $0C, $04, $32
        .byte $21, $CE, $B2, $06, $04, $EA, $21, $16
        .byte $B3, $0C, $04, $72, $73, $74, $75, $C0
        .byte $C6, $C7, $7F, $C0, $C6, $C7, $7F, $C0
        .byte $C6, $C3, $C4, $C1, $C2, $C3, $C4, $C1
        .byte $C2, $C3, $C4, $C7, $7F, $C0, $C6, $C7
        .byte $7F, $C0, $C6, $C7, $7F, $C1, $C2, $C3
        .byte $C4, $C1, $C2, $C3, $C4, $C1, $C2, $C0
        .byte $C6, $C7, $7F, $C0, $C6, $C7, $7F, $C0
        .byte $C6, $C7, $C8, $C5, $C6, $C7, $7F, $C0
        .byte $C6, $C7, $7F, $C0, $C6, $C7, $7F, $C3
        .byte $C4, $C1, $C2, $C3, $C4, $C1, $C2, $C3
        .byte $C4, $03, $40, $41, $03, $C1, $C2, $C3
        .byte $C4, $C1, $C2, $C3, $C4, $C1, $C2, $C7
        .byte $7F, $C0, $C6, $C7, $7F, $C0, $C6, $C7
        .byte $C8, $42, $43, $44, $45, $C5, $C6, $C7
        .byte $7F, $C0, $C6, $C7, $7F, $C0, $C6, $C1
        .byte $C2, $C3, $C4, $C1, $C2, $C3, $C4, $46
        .byte $47, $48, $49, $4A, $4B, $4C, $4D, $C1
        .byte $C2, $C3, $C4, $C1, $C2, $C3, $C4, $C5
        .byte $C6, $C7, $C8, $C5, $C6, $C7, $C8, $4E
        .byte $4F, $50, $51, $52, $53, $54, $55, $C5
        .byte $C6, $C7, $C8, $C5, $C6, $C7, $C8, $C9
        .byte $CA, $03, $CB, $C9, $CA, $03, $CB, $00
        .byte $56, $57, $58, $59, $5A, $5B, $00, $C9
        .byte $CA, $03, $CB, $C9, $CA, $03, $CB, $CC
        .byte $CD, $CE, $CF, $CC, $CD, $CE, $CF, $00
        .byte $5C, $5D, $03, $5E, $5F, $60, $00, $CC
        .byte $CD, $CE, $CF, $CC, $CD, $CE, $CF, $D0
        .byte $D1, $D2, $D3, $D0, $D1, $D2, $D3, $00
        .byte $61, $62, $FA, $63, $64, $65, $00, $D0
        .byte $D1, $D2, $D3, $D0, $D1, $D2, $D3, $DA
        .byte $DB, $01, $DC, $DD, $DE, $C1, $DF, $E0
        .byte $01, $E1, $E2, $C0, $E3, $E4, $E5, $E6
        .byte $E7, $C3, $C4, $E8, $E9, $EA, $EB, $EC
        .byte $ED, $EE, $01, $EF, $F0, $C1, $F1, $F2
        .byte $F3, $F4, $F5, $C0, $C6, $C7, $F6, $F7
        .byte $F8, $D5, $C4, $C1, $D4, $D5, $F9, $C0
        .byte $C6, $C7, $C8, $42, $43, $44, $45, $C5
        .byte $C6, $C7, $7F, $C3, $C4, $46, $47, $48
        .byte $49, $4A, $4B, $4C, $4D, $C1, $C2, $C7
        .byte $C8, $4E, $4F, $50, $51, $52, $53, $54
        .byte $55, $C5, $C6, $03, $CB, $00, $56, $57
        .byte $58, $59, $5A, $5B, $00, $C9, $CA, $66
        .byte $67, $68, $C8, $42, $D6, $D7, $45, $C5
        .byte $69, $6A, $6B, $6C, $6D, $6E, $6F, $70
        .byte $D8, $D9, $71, $72, $73, $74, $75, $C7
        .byte $C8, $76, $77, $78, $79, $03, $03, $7A
        .byte $7B, $C5, $C6, $03, $CB, $00, $7C, $7D
        .byte $58, $59, $03, $7E, $00, $C9, $CA, $E1
        .byte $E2, $E5, $00, $00, $00, $E3, $E4, $E6
        .byte $E7, $E8, $E9, $EA, $EB, $58, $B3, $99
        .byte $B3, $CF, $C1, $03, $C0, $CF, $C0, $03
        .byte $DC, $CF, $C0, $03, $FC, $DF, $C0, $03
        .byte $CC, $DF, $C0, $03, $EC, $DF, $C0, $03
        .byte $0C, $EF, $C1, $03, $A0, $EF, $C0, $03
        .byte $BC, $EF, $C0, $03, $DC, $EF, $C0, $03
        .byte $1C, $EF, $C0, $03, $3C, $EF, $C1, $43
        .byte $58, $FF, $C0, $03, $AC, $FF, $C0, $03
        .byte $CC, $FF, $C0, $03, $2C, $FF, $C0, $03
        .byte $4C, $80, $CF, $C3, $03, $C0, $CF, $C2
        .byte $03, $DC, $CF, $C2, $03, $FC, $DF, $C2
        .byte $03, $CC, $DF, $C2, $03, $EC, $DF, $C2
        .byte $03, $0C, $EF, $C3, $03, $A0, $EF, $C2
        .byte $03, $BC, $EF, $C2, $03, $DC, $EF, $C2
        .byte $03, $1C, $EF, $C2, $03, $3C, $EF, $C3
        .byte $43, $58, $FF, $C2, $03, $AC, $FF, $C2
        .byte $03, $CC, $FF, $C2, $03, $2C, $FF, $C2
        .byte $03, $4C, $80, $06, $21, $8F, $B4, $08
        .byte $08, $52, $21, $28, $B4, $05, $01, $B2
        .byte $21, $2D, $B4, $08, $01, $D0, $23, $47
        .byte $B5, $10, $01, $8A, $20, $EF, $AA, $0D
        .byte $04, $46, $21, $CF, $B4, $14, $06, $C3
        .byte $22, $35, $B4, $1A, $01, $05, $23, $4F
        .byte $B4, $17, $01, $49, $23, $66, $B4, $0D
        .byte $01, $C8, $23, $57, $B5, $18, $01, $28
        .byte $21, $73, $B4, $02, $02, $28, $21, $77
        .byte $B4, $02, $02, $68, $21, $7B, $B4, $04
        .byte $05, $56, $57, $44, $55, $57, $46, $52
        .byte $51, $57, $4C, $51, $58, $48, $20, $00
        .byte $04, $0E, $0C, $15, $04, $00, $10, $0C
        .byte $1C, $04, $16, $0B, $0C, $17, $04, $1F
        .byte $16, $0B, $18, $08, $0C, $16, $0B, $04
        .byte $1E, $09, $18, $0D, $0C, $00, $17, $19
        .byte $1E, $17, $12, $08, $0C, $00, $04, $11
        .byte $0C, $10, $04, $17, $0C, $12, $11, $20
        .byte $00, $24, $25, $11, $07, $25, $26, $00
        .byte $21, $22, $23, $23, $3C, $3D, $3E, $3F
        .byte $0A, $0B, $0F, $10, $17, $76, $77, $1A
        .byte $1F, $78, $79, $22, $7A, $7B, $7C, $7D
        .byte $2F, $30, $31, $7E, $36, $37, $38, $7F
        .byte $02, $04, $05, $06, $07, $08, $75, $02
        .byte $02, $09, $0A, $0B, $0C, $0D, $0E, $02
        .byte $02, $02, $0F, $10, $11, $12, $13, $14
        .byte $15, $16, $17, $18, $19, $1A, $1B, $1C
        .byte $1D, $1E, $1F, $20, $21, $22, $23, $24
        .byte $25, $26, $27, $28, $29, $2A, $2B, $2C
        .byte $2D, $2E, $2F, $30, $31, $32, $33, $34
        .byte $35, $36, $36, $37, $38, $39, $3A, $3B
        .byte $01, $01, $80, $81, $01, $01, $01, $82
        .byte $83, $01, $01, $01, $01, $84, $85, $01
        .byte $01, $01, $01, $01, $01, $87, $88, $89
        .byte $8A, $8B, $8C, $8D, $8E, $01, $01, $01
        .byte $01, $8F, $90, $01, $BE, $BF, $40, $01
        .byte $01, $91, $92, $93, $94, $95, $96, $97
        .byte $98, $99, $9A, $9B, $9C, $9D, $9E, $9F
        .byte $41, $42, $43, $01, $AF, $A0, $A1, $A2
        .byte $A3, $A4, $A5, $A6, $A7, $A8, $A9, $AA
        .byte $AB, $AC, $AD, $AE, $44, $45, $46, $01
        .byte $B0, $B1, $B2, $B3, $B4, $B5, $B6, $B7
        .byte $B8, $B9, $01, $01, $BA, $BB, $BC, $BD
        .byte $47, $48, $49, $01, $01, $01, $01, $01
        .byte $01, $01, $01, $01, $01, $01, $01, $01
        .byte $01, $01, $01, $01, $01, $01, $01, $01
        .byte $00, $88, $50, $22, $55, $55, $55, $55
        .byte $00, $00, $C5, $00, $55, $55, $55, $55
        .byte $55, $55, $55, $55, $55, $55, $55, $55
        .byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA
        .byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA
        .byte $42, $21, $CD, $B6, $1C, $05, $E2, $21
        .byte $59, $B7, $1C, $05, $C0, $23, $CD, $AD
        .byte $30, $01, $71, $20, $EF, $AA, $0D, $04
        .byte $A5, $20, $20, $05, $06, $02, $D0, $23
        .byte $E5, $B7, $04, $02, $D2, $23, $ED, $B7
        .byte $03, $02, $D2, $23, $F3, $B7, $02, $03
        .byte $E4, $23, $F9, $B7, $04, $01, $42, $21
        .byte $BD, $B5, $0C, $04, $48, $21, $ED, $B5
        .byte $0C, $04, $4A, $21, $1D, $B6, $06, $08
        .byte $12, $22, $4D, $B6, $0C, $04, $04, $10
        .byte $54, $55, $56, $57, $58, $59, $5A, $5B, $5C, $5D, $5E, $5F, $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6A, $6B, $6C, $6D, $6E, $6F, $70, $71, $72, $73, $74, $75, $20, $30, $3A, $76, $77, $78, $79, $7A, $7B, $7C, $7D, $00
        .byte $7F, $80, $81, $82, $83, $84, $85, $86
        .byte $87, $88, $89, $8A, $7E, $8B, $8C, $8D
        .byte $8E, $8F, $90, $91, $92, $93, $94, $95
        .byte $7E, $96, $97, $98, $99, $9A, $9B, $9C
        .byte $9D, $9E, $9F, $A0, $A1, $A2, $A3, $A4
        .byte $99, $99, $A5, $A7, $A7, $A7, $A9, $AA
        .byte $04, $10, $10, $AB, $AC, $AD, $BC, $01
        .byte $01, $AE, $AF, $B0, $BC, $01, $01, $B1
        .byte $B2, $B3, $B4, $B5, $B6, $B7, $B8, $B9
        .byte $BA, $BB, $00, $BD, $BE, $BF, $C0, $C1
        .byte $C2, $C3, $C4, $C5, $C6, $C7, $C8, $C9
        .byte $CA, $CB, $CC, $CD, $CE, $CF, $D0, $D1
        .byte $E3, $E2, $E1, $E0, $DF, $DE, $DD, $DC
        .byte $DB, $DA, $D9, $D8, $EE, $ED, $EC, $EB
        .byte $EA, $E9, $E8, $E7, $E6, $00, $E5, $E4
        .byte $00, $F7, $F6, $00, $F5, $F4, $F3, $F2
        .byte $F1, $00, $F0, $EF, $00, $FF, $FE, $FD
        .byte $FC, $FB, $FA, $F9, $A8, $00, $A6, $F8
DAT_PRG6__b67d:
        .byte $0F, $21, $17, $10, $0F, $33, $23, $10
        .byte $0F, $19, $17, $07, $0F, $19, $17, $07
        .byte $0F, $21, $17, $07, $0F, $19, $17, $07
        .byte $0F, $21, $11, $01, $0F, $38, $17, $07
DAT_PRG6__b69d:
        .byte $AD
DAT_PRG6__b69e:
        .byte $AE, $00, $00, $B1, $B2, $AF, $B0, $B5
        .byte $B6, $B3, $B4, $AD, $AE, $B7, $B8, $B1
        .byte $B2, $AF, $B0, $B5, $B6, $B3, $B4, $AD
        .byte $AE, $B9, $BA, $B1, $B2, $AF, $B0, $BB
        .byte $BC, $B3, $B4, $F6, $F7, $FA, $FB, $B1
        .byte $B2, $F8, $F9, $FC, $FD, $B3, $B4, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $02, $08, $09
        .byte $0A, $0B, $02, $02, $02, $02, $02, $05
        .byte $06, $07, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $0C, $0D, $16, $17, $40, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $41, $42, $43
        .byte $44, $45, $46, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $05, $06, $07
        .byte $02, $02, $02, $02, $02, $02, $02, $47
        .byte $48, $49, $4A, $4B, $4C, $4D, $4E, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $4F, $50, $51, $00, $00, $00, $00, $D2
        .byte $D3, $00, $00, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $52, $53, $00, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $02
        .byte $02, $02, $02, $02, $02, $02, $02, $02
        .byte $02, $02, $02, $02, $02, $0E, $0F, $2F
        .byte $00, $00, $D2, $D3, $00, $00, $00, $00
        .byte $00, $00, $00, $11, $11, $12, $13, $14
        .byte $15, $02, $02, $18, $19, $1A, $1B, $1C
        .byte $1D, $1E, $1F, $3F, $D2, $D3, $00, $00
        .byte $00, $00, $00, $00, $D4, $D5, $D6, $21
        .byte $21, $22, $23, $24, $25, $26, $27, $28
        .byte $29, $2A, $2B, $2C, $2D, $2E, $00, $00
        .byte $00, $00, $00, $00, $D4, $D5, $D6, $D7
        .byte $29, $2A, $2B, $31, $31, $32, $33, $34
        .byte $35, $36, $37, $38, $39, $39, $3B, $3C
        .byte $3D, $3E, $00, $00, $D4, $D5, $D6, $D7
        .byte $2C, $2D, $29, $2A, $2B, $2C, $2D, $95
        .byte $A5, $E5, $75, $59, $5A, $5E, $57, $A5
        .byte $A5, $A5, $5A, $5A, $5A, $95, $A5, $D9
        .byte $FE, $5D, $5F, $9D, $AB, $AA, $66, $19
        .byte $20, $41, $B8, $01, $0A, $44, $21, $4B
        .byte $B8, $04, $08, $44, $22, $6B, $B8, $0A
        .byte $02, $D0, $23, $21, $B8, $20, $01, $86
        .byte $21, $7F, $B8, $14, $06, $D8, $23, $71
        .byte $AE, $10, $01, $00, $55, $55, $55, $00
        .byte $00, $00, $00, $00, $55, $55, $55, $00
        .byte $00, $00, $00, $00, $55, $55, $55, $00
        .byte $00, $00, $00, $00, $55, $55, $55, $00
        .byte $00, $00, $00, $67, $67, $67, $67, $67
        .byte $67, $67, $67, $67, $67, $00, $40, $41
        .byte $00, $40, $03, $45, $42, $03, $03, $43
        .byte $44, $03, $03, $45, $46, $03, $03, $43
        .byte $44, $03, $03, $45, $46, $03, $03, $43
        .byte $44, $03, $03, $45, $46, $03, $03, $03
        .byte $03, $03, $03, $03, $03, $03, $47, $03
        .byte $03, $03, $03, $03, $03, $03, $03, $47
        .byte $00, $E0, $03, $E0, $E1, $E0, $E1, $03
        .byte $C8, $C9, $CA, $CB, $CC, $CD, $03, $E0
        .byte $E1, $E0, $03, $03, $E1, $E1, $DE, $DF
        .byte $03, $E1, $03, $E1, $CE, $CF, $D0, $D1
        .byte $D2, $D3, $E0, $03, $03, $E1, $DF, $03
        .byte $03, $03, $03, $E0, $E1, $03, $E1, $E0
        .byte $D4, $D5, $D6, $D7, $D8, $E0, $03, $03
        .byte $03, $03, $03, $03, $E1, $E1, $03, $03
        .byte $DE, $E1, $03, $03, $E0, $D9, $DA, $DB
        .byte $03, $E1, $DF, $03, $E0, $E1, $DE, $E1
        .byte $E0, $E0, $03, $03, $E1, $03, $03, $DE
        .byte $E1, $DC, $DD, $E0, $03, $E0, $03, $E0
        .byte $03, $E0, $03, $E0, $03, $E1, $E0, $E1
        .byte $03, $E1, $E0, $03, $DE, $03, $E0, $03
        .byte $03, $DE, $03, $E1, $E0, $03, $E0, $03
        .byte $E0, $42, $20, $20, $05, $06, $05, $29
        .byte $20, $8D, $AB, $02, $06, $3D, $20, $99
        .byte $AB, $01, $06, $2B, $20, $7B, $AB, $12
        .byte $01, $CB, $20, $7B, $AB, $12, $01, $86
        .byte $21, $3F, $B9, $14, $06, $C0, $23, $FD
        .byte $AD, $10, $01, $D8, $23, $71, $AE, $10
        .byte $01, $0A, $22, $B7, $B9, $03, $02, $0A
        .byte $22, $BD, $B9, $03, $02, $96, $21, $C3
        .byte $B9, $04, $06, $96, $21, $DB, $B9, $04
        .byte $06, $04, $05, $06, $07, $01, $08, $01
        .byte $09, $0A, $0B, $0C, $01, $0D, $0E, $0F
        .byte $10, $11, $12, $13, $14, $15, $01, $16
        .byte $17, $18, $01, $08, $01, $19, $0B, $1A
        .byte $0D, $0E, $1B, $1C, $1D, $1E, $14, $1F
        .byte $01, $20, $21, $22, $23, $24, $25, $01
        .byte $26, $01, $27, $01, $28, $01, $01, $29
        .byte $2A, $2B, $2C, $2D, $2E, $2F, $30, $31
        .byte $32, $33, $01, $01, $01, $34, $35, $36
        .byte $37, $01, $38, $39, $3A, $3B, $3C, $3D
        .byte $3E, $3F, $48, $49, $4A, $4B, $4C, $4D
        .byte $4E, $4F, $50, $51, $52, $53, $54, $55
        .byte $56, $57, $58, $59, $5A, $5B, $5C, $5D
        .byte $5E, $5F, $60, $61, $62, $63, $64, $65
        .byte $66, $67, $68, $69, $6A, $03, $03, $03
        .byte $6B, $4B, $4C, $4D, $5F, $60, $61, $6C
        .byte $6D, $6E, $6F, $70, $71, $11, $12, $13
        .byte $14, $1E, $14, $1F, $01, $2B, $2C, $2D
        .byte $2E, $3B, $3C, $3D, $3E, $57, $58, $59
        .byte $5A, $03, $03, $03, $6B, $72, $73, $74
        .byte $14, $75, $76, $77, $01, $2B, $78, $79
        .byte $7A, $3B, $7B, $03, $7C, $57, $7D, $03
        .byte $7E, $03, $03, $03, $7F, $C8, $23, $F9
        .byte $B9, $20, $01, $00, $00, $00, $00, $FF
        .byte $FF, $00, $00, $00, $00, $00, $00, $FF
        .byte $FF, $00, $00, $55, $55, $FF, $FF, $AA
        .byte $AA, $55, $55, $55, $55, $FF, $FF, $AA
        .byte $AA, $55, $55
DAT_PRG6__ba19:
        .byte $7D
DAT_PRG6__ba1a:
        .byte $BA, $89, $BA, $9B, $BA, $AD, $BA, $BF
        .byte $BA, $D1, $BA, $01, $BB, $25, $BB, $55
        .byte $BB, $7F, $BB, $A9, $BB, $C1, $BB
DAT_PRG6__ba31:
        .byte $02, $03, $03, $03, $03, $08, $06, $08
        .byte $07, $07, $04, $03, $0F, $20
DAT_PRG6__ba3f:
        .byte $36
DAT_PRG6__ba40:
        .byte $16
DAT_PRG6__ba41:
        .byte $70
DAT_PRG6__ba42:
        .byte $71
DAT_PRG6__ba43:
        .byte $21
DAT_PRG6__ba44:
        .byte $16
DAT_PRG6__ba45:
        .byte $16, $70, $71, $21, $16, $16, $70, $71
        .byte $16, $16, $16, $70, $71, $16, $16, $16
        .byte $70, $71, $38, $16, $16, $3C, $3D, $37
        .byte $17, $16, $3C, $3D, $35, $23, $16, $3C
        .byte $3D, $27, $17, $27, $70, $71, $2C, $27
        .byte $10, $64, $65, $3C, $29, $22, $74, $75
        .byte $16, $29, $22, $70, $71, $16, $29, $22
        .byte $6C, $21, $D3, $BB, $09, $01, $D0, $23
        .byte $12, $BC, $10, $01, $4D, $21, $DC, $BB
        .byte $09, $02, $8E, $21, $EE, $BB, $0A, $02
        .byte $48, $21, $02, $BC, $04, $04, $4D, $21
        .byte $22, $BC, $07, $01, $8E, $21, $29, $BC
        .byte $0B, $02, $48, $21, $3F, $BC, $04, $04
        .byte $4D, $21, $4F, $BC, $06, $01, $8F, $21
        .byte $55, $BC, $08, $02, $48, $21, $65, $BC
        .byte $04, $04, $4D, $21, $75, $BC, $07, $01
        .byte $AE, $21, $7C, $BC, $09, $01, $48, $21
        .byte $85, $BC, $04, $04, $0D, $21, $95, $BC
        .byte $07, $02, $4F, $21, $A3, $BC, $07, $02
        .byte $08, $21, $02, $BC, $04, $04, $D0, $23
        .byte $12, $BC, $08, $01, $CD, $21, $B1, $BC
        .byte $06, $02, $10, $22, $BD, $BC, $05, $02
        .byte $C8, $21, $3F, $BC, $04, $04, $D8, $23
        .byte $C7, $BC, $10, $01, $0D, $21, $D7, $BC
        .byte $06, $02, $4E, $21, $E3, $BC, $09, $02
        .byte $08, $21, $65, $BC, $04, $04, $CD, $21
        .byte $F5, $BC, $06, $01, $2F, $22, $FB, $BC
        .byte $08, $01, $C8, $21, $85, $BC, $04, $04
        .byte $CD, $20, $03, $BD, $06, $02, $4E, $21
        .byte $0F, $BD, $09, $02, $08, $21, $21, $BD
        .byte $04, $04, $2E, $22, $31, $BD, $0A, $01
        .byte $C8, $21, $3B, $BD, $04, $04, $EE, $22
        .byte $4B, $BD, $07, $01, $88, $22, $52, $BD
        .byte $04, $04, $E8, $23, $62, $BD, $08, $01
        .byte $CD, $20, $03, $BD, $06, $02, $6E, $21
        .byte $6A, $BD, $06, $01, $08, $21, $70, $BD
        .byte $04, $04, $2E, $22, $80, $BD, $04, $01
        .byte $C8, $21, $84, $BD, $04, $04, $CE, $22
        .byte $94, $BD, $09, $02, $88, $22, $3B, $BD
        .byte $04, $04, $C8, $20, $A6, $BD, $0E, $01
        .byte $6F, $21, $B4, $BD, $05, $01, $08, $21
        .byte $02, $BC, $04, $04, $2F, $22, $B9, $BD
        .byte $04, $01, $C8, $21, $3F, $BC, $04, $04
        .byte $EE, $22, $BD, $BD, $08, $01, $88, $22
        .byte $65, $BC, $04, $04, $4D, $21, $C5, $BD
        .byte $0B, $01, $AF, $21, $D0, $BD, $07, $01
        .byte $48, $21, $52, $BD, $04, $04, $D0, $23
        .byte $12, $BC, $10, $01, $4D, $21, $D7, $BD
        .byte $0C, $01, $B0, $21, $E3, $BD, $06, $01
        .byte $48, $21, $52, $BD, $04, $04, $16, $00
        .byte $17, $00, $04, $00, $09, $00, $09, $08
        .byte $1B, $08, $06, $18, $17, $0C, $1C, $08
        .byte $13, $15, $12, $07, $18, $06, $08, $00
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $7B, $54, $78, $7D, $6B, $7D
        .byte $00, $44, $4A, $5C, $5F, $C0, $C1, $C2
        .byte $C3, $C4, $C5, $C6, $C7, $C8, $C9, $CA
        .byte $CB, $CC, $CD, $CE, $CF, $00, $00, $55
        .byte $00, $00, $00, $00, $00, $00, $00, $55
        .byte $00, $00, $00, $00, $00, $13, $15, $12
        .byte $07, $18, $06, $08, $7B, $00, $00, $00
        .byte $7B, $00, $00, $00, $00, $00, $00, $56
        .byte $71, $4F, $7A, $5D, $57, $00, $5F, $63
        .byte $5E, $4E, $D0, $D1, $D2, $D3, $D4, $D5
        .byte $D6, $D7, $D8, $D9, $DA, $DB, $DC, $DD
        .byte $DE, $DF, $07, $0C, $15, $08, $06, $17
        .byte $00, $7B, $00, $00, $00, $00, $00, $00
        .byte $48, $4A, $5C, $65, $00, $5E, $6E, $4F
        .byte $E0, $E1, $E2, $E3, $E4, $E5, $E6, $E7
        .byte $E8, $E9, $EA, $EB, $EC, $ED, $EE, $EF
        .byte $13, $15, $12, $0A, $15, $04, $10, $0C
        .byte $00, $1E, $00, $11, $00, $1E, $00, $06
        .byte $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7
        .byte $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF
        .byte $10, $18, $16, $0C, $06, $00, $00, $06
        .byte $12, $10, $13, $12, $16, $08, $00, $7B
        .byte $00, $00, $00, $00, $00, $44, $53, $54
        .byte $00, $5D, $6C, $4A, $16, $12, $18, $11
        .byte $07, $00, $08, $09, $09, $08, $06, $17
        .byte $7C, $00, $00, $00, $00, $60, $00, $6C
        .byte $00, $7D, $00, $00, $AA, $00, $00, $00
        .byte $00, $00, $00, $00, $AA, $00, $00, $00
        .byte $00, $00, $06, $0B, $0C, $08, $09, $00
        .byte $07, $08, $16, $0C, $0A, $11, $00, $00
        .byte $7B, $00, $00, $00, $00, $00, $00, $5D
        .byte $6A, $53, $71, $00, $4F, $71, $4E, $4B
        .byte $07, $08, $16, $0C, $0A, $11, $5F, $6B
        .byte $4D, $00, $4F, $4F, $7A, $46, $04, $16
        .byte $16, $0C, $16, $17, $07, $08, $16, $0C
        .byte $0A, $11, $00, $00, $00, $00, $00, $00
        .byte $00, $00, $7B, $51, $71, $4B, $46, $00
        .byte $4F, $7A, $46, $4F, $90, $91, $92, $93
        .byte $94, $95, $96, $97, $98, $99, $9A, $9B
        .byte $9C, $9D, $9E, $9F, $4A, $78, $6E, $6A
        .byte $45, $71, $00, $68, $46, $4D, $A0, $A1
        .byte $A2, $A3, $A4, $A5, $A6, $A7, $A8, $A9
        .byte $AA, $AB, $AC, $AD, $AE, $AF, $4E, $4E
        .byte $6A, $00, $62, $50, $63, $B0, $B1, $B2
        .byte $B3, $B4, $B5, $B6, $B7, $B8, $B9, $BA
        .byte $BB, $BC, $BD, $BE, $BF, $00, $00, $FF
        .byte $00, $00, $00, $00, $00, $48, $49, $00
        .byte $66, $6B, $63, $80, $81, $82, $83, $84
        .byte $85, $86, $87, $88, $89, $8A, $8B, $8C
        .byte $8D, $8E, $8F, $4F, $62, $6B, $50, $90
        .byte $91, $92, $93, $94, $95, $96, $97, $98
        .byte $99, $9A, $9B, $9C, $9D, $9E, $9F, $7B
        .byte $00, $00, $00, $00, $00, $00, $00, $00
        .byte $4F, $71, $58, $45, $00, $5C, $6B, $68
        .byte $4A, $16, $13, $08, $06, $0C, $04, $0F
        .byte $00, $17, $0B, $04, $11, $0E, $16, $05
        .byte $00, $1E, $00, $05, $16, $12, $0A, $04
        .byte $17, $04, $11, $0C, $1E, $1C, $04, $11
        .byte $0A, $04, $10, $08, $00, $07, $08, $16
        .byte $0C, $0A, $11, $74, $00, $00, $73, $00
        .byte $00, $74, $13, $15, $08, $16, $08, $11
        .byte $17, $08, $07, $00, $05, $1C, $24, $25
        .byte $11, $07, $25, $26, $50, $40, $30, $20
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
        .byte $37, $37, $30, $31, $31, $32, $32, $33
        .byte $33, $34, $34, $35, $35, $36, $36, $37
        .byte $37, $38, $30, $31, $31, $32, $32, $33
        .byte $34, $34, $35, $35, $36, $37, $37, $38
        .byte $38, $39, $30, $31, $31, $32, $33, $33
        .byte $34, $35, $35, $36, $37, $37, $38, $39
        .byte $39, $3A, $30, $31, $31, $32, $33, $34
        .byte $34, $35, $36, $37, $37, $38, $39, $3A
        .byte $3A, $3B, $30, $31, $32, $32, $33, $34
        .byte $35, $36, $36, $37, $38, $39, $3A, $3A
        .byte $3B, $3C, $30, $31, $32, $33, $33, $34
        .byte $35, $36, $37, $38, $39, $3A, $3A, $3B
        .byte $3C, $3D, $30, $31, $32, $33, $34, $35
        .byte $36, $37, $37, $38, $39, $3A, $3B, $3C
        .byte $3D, $3E, $30, $31, $32, $33, $34, $35
        .byte $36, $37, $38, $39, $3A, $3B, $3C, $3D
        .byte $3E, $3F, $FF, $FF, $FF, $FF, $FF, $FF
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
        .byte $FF, $FF, $FF


