* Golden Axe (Sega System 16B): Troca de manipulador ao subir ou descer da montaria
* $0CBD2 a $0CCD5

sub_0CBD2:
    lea.l   loc_0CCAE(pc),a0                            ; 0CBD2
    bra.b   loc_0CBE2                                   ; 0CBD6

sub_0CBD8:
    lea.l   loc_0CC7E(pc),a0                            ; 0CBD8
    bra.b   loc_0CBE2                                   ; 0CBDC

sub_0CBDE:
    lea.l   loc_0CC96(pc),a0                            ; 0CBDE
loc_0CBE2:
    move.b  $bf(a6),d0                                  ; 0CBE2 acoplado.variante
    andi.w  #$f0,d0                                     ; 0CBE6
    ror.w   #$1,d0                                      ; 0CBEA
    adda.w  d0,a0                                       ; 0CBEC
    move.l  (a0)+,$2(a6)                                ; 0CBEE manipulador
    movea.l (a0),a0                                     ; 0CBF2
    jmp     (a0)                                        ; 0CBF4
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0CBF6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71         ; 0CC06
script_0CC12:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $64,$00,$00,$03,$FF,$F8,$04,$37                     ; dur 100 dx 3 dy -8 quadro 1079
    dc.b    $0A,$00,$00,$03,$FF,$F8,$04,$38                     ; dur 10 dx 3 dy -8 quadro 1080
    dc.b    $0A,$00,$00,$03,$FF,$F8,$04,$39                     ; dur 10 dx 3 dy -8 quadro 1081
    dc.b    $0A,$00,$00,$03,$FF,$F8,$04,$38                     ; dur 10 dx 3 dy -8 quadro 1080
script_0CC34:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$00,$00,$00,$10,$01,$BE                     ; dur 1 dx 0 dy 16 quadro 446
script_0CC3E:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $08,$00,$00,$00,$00,$00,$04,$98                     ; dur 8 dx 0 dy 0 quadro 1176
    dc.b    $08,$00,$00,$00,$00,$00,$04,$97                     ; dur 8 dx 0 dy 0 quadro 1175
    dc.b    $08,$00,$00,$00,$00,$00,$04,$96                     ; dur 8 dx 0 dy 0 quadro 1174
    dc.b    $08,$00,$00,$00,$00,$00,$04,$97                     ; dur 8 dx 0 dy 0 quadro 1175
script_0CC60:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$00,$00,$00,$00,$02,$50                     ; dur 1 dx 0 dy 0 quadro 592
script_0CC6A:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$00,$00,$00,$00,$02,$51                     ; dur 1 dx 0 dy 0 quadro 593
script_0CC74:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$00,$00,$00,$00,$02,$52                     ; dur 1 dx 0 dy 0 quadro 594
loc_0CC7E:
    dc.w    $0002,$E516,$0002,$E552,$0002,$F678,$0002,$F6B4; 0CC7E
    dc.w    $0003,$074E,$0003,$078A                     ; 0CC8E
loc_0CC96:
    dc.w    $0003,$18DA,$0003,$1916,$0003,$2C3C,$0003,$2C78; 0CC96
    dc.w    $0003,$3CB4,$0003,$3CF0                     ; 0CCA6
loc_0CCAE:
    dc.w    $0002,$B22E,$0002,$B26A,$0002,$C2E4,$0002,$C320; 0CCAE
    dc.w    $0002,$D3A2,$0002,$D3DE                     ; 0CCBE
loc_0CCC6:
    dc.w    $0068,$006C,$006A,$006C,$0068,$006E,$006A,$006E; 0CCC6
