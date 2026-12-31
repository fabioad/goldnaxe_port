; ====================================================================================================
; Golden Axe (Sega System 16B) - Troca de manipulador ao subir ou descer da montaria
; ROM do 68000: $0CBD2 a $0CCD5
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_0CBD2:
    lea.l   $ccae(pc), a0                           ; 0CBD2  41fa00da
    bra.b   loc_0CBE2                               ; 0CBD6  600a

; --------------------------------------------------------------------------------
sub_0CBD8:
    lea.l   $cc7e(pc), a0                           ; 0CBD8  41fa00a4
    bra.b   loc_0CBE2                               ; 0CBDC  6004

; --------------------------------------------------------------------------------
sub_0CBDE:
    lea.l   $cc96(pc), a0                           ; 0CBDE  41fa00b6
loc_0CBE2:
    move.b  $bf(a6), d0                             ; 0CBE2  102e00bf  acoplado.variante
    andi.w  #$f0, d0                                ; 0CBE6  024000f0
    ror.w   #$1, d0                                 ; 0CBEA  e258
    adda.w  d0, a0                                  ; 0CBEC  d0c0
    move.l  (a0)+, $2(a6)                           ; 0CBEE  2d580002  manipulador
    movea.l (a0), a0                                ; 0CBF2  2050
    jmp     (a0)                                    ; 0CBF4  4ed0
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0CBF6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71         ; 0CC06

script_0CC12:                    ; 0CC12  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur 100  flags 0  dx    3  dy   -8  quadro 1079
    ; dur  10  flags 0  dx    3  dy   -8  quadro 1080
    ; dur  10  flags 0  dx    3  dy   -8  quadro 1081
    ; dur  10  flags 0  dx    3  dy   -8  quadro 1080
    dc.b    $64,$00,$00,$03,$FF,$F8,$04,$37
    dc.b    $0A,$00,$00,$03,$FF,$F8,$04,$38
    dc.b    $0A,$00,$00,$03,$FF,$F8,$04,$39
    dc.b    $0A,$00,$00,$03,$FF,$F8,$04,$38

script_0CC34:                    ; 0CC34  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 0  dx    0  dy   16  quadro  446
    dc.b    $01,$00,$00,$00,$00,$10,$01,$BE

script_0CC3E:                    ; 0CC3E  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   8  flags 0  dx    0  dy    0  quadro 1176
    ; dur   8  flags 0  dx    0  dy    0  quadro 1175
    ; dur   8  flags 0  dx    0  dy    0  quadro 1174
    ; dur   8  flags 0  dx    0  dy    0  quadro 1175
    dc.b    $08,$00,$00,$00,$00,$00,$04,$98
    dc.b    $08,$00,$00,$00,$00,$00,$04,$97
    dc.b    $08,$00,$00,$00,$00,$00,$04,$96
    dc.b    $08,$00,$00,$00,$00,$00,$04,$97

script_0CC60:                    ; 0CC60  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx    0  dy    0  quadro  592
    dc.b    $01,$01,$00,$00,$00,$00,$02,$50

script_0CC6A:                    ; 0CC6A  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 0  dx    0  dy    0  quadro  593
    dc.b    $01,$00,$00,$00,$00,$00,$02,$51

script_0CC74:                    ; 0CC74  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 0  dx    0  dy    0  quadro  594
    dc.b    $01,$00,$00,$00,$00,$00,$02,$52
    dc.w    $0002,$E516,$0002,$E552,$0002,$F678,$0002,$F6B4; 0CC7E
    dc.w    $0003,$074E,$0003,$078A,$0003,$18DA,$0003,$1916; 0CC8E
    dc.w    $0003,$2C3C,$0003,$2C78,$0003,$3CB4,$0003,$3CF0; 0CC9E
    dc.w    $0002,$B22E,$0002,$B26A,$0002,$C2E4,$0002,$C320; 0CCAE
    dc.w    $0002,$D3A2,$0002,$D3DE,$0068,$006C,$006A,$006C; 0CCBE
    dc.w    $0068,$006E,$006A,$006E                     ; 0CCCE
