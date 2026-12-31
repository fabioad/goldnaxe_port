; ====================================================================================================
; Golden Axe (Sega System 16B) - Camera: rolagem, limites e trechos travados
; ROM do 68000: $0BF42 a $0C0D9
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Rolagem e trechos travados.
camera:
    btst.b  #$6, $ec26.w                            ; 0BF42  08380006ec26
    bne.b   loc_0BF56                               ; 0BF48  660c
    tst.b   $ecc9.w                                 ; 0BF4A  4a38ecc9  magia_pedida
    bne.b   loc_0BF56                               ; 0BF4E  6606
    tst.b   $ec9f.w                                 ; 0BF50  4a38ec9f  magia_em_curso
    beq.b   loc_0BF5C                               ; 0BF54  6706
loc_0BF56:
    jmp     sub_03D3A                               ; 0BF56  4ef900003d3a
loc_0BF5C:
    move.w  $ed32.w, d0                             ; 0BF5C  3038ed32  camera_x
    cmpi.w  #$14c0, d0                              ; 0BF60  0c4014c0
    beq.b   loc_0BF7E                               ; 0BF64  6718
    cmpi.w  #$1460, d0                              ; 0BF66  0c401460
    bcs.b   loc_0BF7E                               ; 0BF6A  6512
    addq.w  #$1, d0                                 ; 0BF6C  5240
    cmpi.b  #$1, $ed4a.w                            ; 0BF6E  0c380001ed4a  fase
    bne.b   loc_0BF9C                               ; 0BF74  6626
    cmpi.w  #$14a0, d0                              ; 0BF76  0c4014a0
    bcs.b   loc_0BF7E                               ; 0BF7A  6502
    bra.b   loc_0BF9C                               ; 0BF7C  601e
loc_0BF7E:
    move.w  $c02c.w, d0                             ; 0BF7E  3038c02c
    move.w  $c22c.w, d1                             ; 0BF82  3238c22c
    move.w  $ed32.w, d2                             ; 0BF86  3438ed32  camera_x
    bsr.w   sub_0C094                               ; 0BF8A  61000108
    subi.w  #$a0, d0                                ; 0BF8E  044000a0
    cmpi.w  #$1000, d0                              ; 0BF92  0c401000
    bcc.b   loc_0BF9C                               ; 0BF96  6404
    move.w  #$1000, d0                              ; 0BF98  303c1000
loc_0BF9C:
    move.w  $ed32.w, d1                             ; 0BF9C  3238ed32  camera_x
    cmp.w   d1, d0                                  ; 0BFA0  b041
    bcc.b   loc_0BFA6                               ; 0BFA2  6402
    move.w  d1, d0                                  ; 0BFA4  3001
loc_0BFA6:
    bsr.w   sub_0C0BE                               ; 0BFA6  61000116
    move.w  d1, d0                                  ; 0BFAA  3001
    bsr.w   sub_0C36E                               ; 0BFAC  610003c0
    cmp.w   d1, d0                                  ; 0BFB0  b041
    bcs.b   loc_0BFE4                               ; 0BFB2  6530
    cmp.w   $ed32.w, d1                             ; 0BFB4  b278ed32  camera_x
    bhi.b   loc_0BFE2                               ; 0BFB8  6228
    tst.w   $ed5a.w                                 ; 0BFBA  4a78ed5a  inimigos_vivos
    bne.b   loc_0BFE2                               ; 0BFBE  6622
    cmpi.w  #$14c0, d1                              ; 0BFC0  0c4114c0
    bcs.b   loc_0BFCC                               ; 0BFC4  6506
    move.w  #$14c0, d1                              ; 0BFC6  323c14c0
    bra.b   loc_0BFE2                               ; 0BFCA  6016
loc_0BFCC:
    addq.b  #$1, $ed44.w                            ; 0BFCC  5238ed44
    move.w  #$41, d2                                ; 0BFD0  343c0041
    tst.w   $ec9a.w                                 ; 0BFD4  4a78ec9a
    beq.b   loc_0BFDE                               ; 0BFD8  6704
    move.w  #$40, d2                                ; 0BFDA  343c0040
loc_0BFDE:
    move.w  d2, $ec9a.w                             ; 0BFDE  31c2ec9a
loc_0BFE2:
    move.w  d1, d0                                  ; 0BFE2  3001
loc_0BFE4:
    move.w  d0, d1                                  ; 0BFE4  3200
    cmpi.w  #$14c0, d1                              ; 0BFE6  0c4114c0
    bne.b   loc_0C024                               ; 0BFEA  6638
    tst.w   $ed5a.w                                 ; 0BFEC  4a78ed5a  inimigos_vivos
    bne.b   loc_0C024                               ; 0BFF0  6632
    cmpi.w  #$3c, $ed52.w                           ; 0BFF2  0c78003ced52
    bcs.b   loc_0C00E                               ; 0BFF8  6514
    lea.l   $c000.w, a6                             ; 0BFFA  4df8c000  objetos
    move.b  $1(a6), $e039.w                         ; 0BFFE  11ee0001e039
    lea.l   $c200.w, a6                             ; 0C004  4df8c200  objeto_jogador2
    move.b  $1(a6), $e0b9.w                         ; 0C008  11ee0001e0b9
loc_0C00E:
    addq.w  #$1, $ed52.w                            ; 0C00E  5278ed52
    cmpi.w  #$78, $ed52.w                           ; 0C012  0c780078ed52
    bcs.b   loc_0C024                               ; 0C018  650a
    bset.b  #$5, $ec26.w                            ; 0C01A  08f80005ec26
    clr.w   $ed52.w                                 ; 0C020  4278ed52
loc_0C024:
    move.w  d1, $ed32.w                             ; 0C024  31c1ed32  camera_x
    moveq   #$0, d0                                 ; 0C028  7000
    move.b  $ed4a.w, d0                             ; 0C02A  1038ed4a  fase
    ror.w   #$4, d0                                 ; 0C02E  e858
    add.w   d1, d0                                  ; 0C030  d041
    move.w  d0, $ed3c.w                             ; 0C032  31c0ed3c
    move.w  #$1000, d6                              ; 0C036  3c3c1000
    move.w  #$1120, d7                              ; 0C03A  3e3c1120
    jsr     limites_do_chao                         ; 0C03E  4eb90000c336  Z minimo e maximo do trecho.
    move.w  $c030.w, d0                             ; 0C044  3038c030
    subi.w  #$1000, d0                              ; 0C048  04401000
    move.w  d0, d2                                  ; 0C04C  3400
    asr.w   #$2, d2                                 ; 0C04E  e442
    sub.w   d2, d0                                  ; 0C050  9042
    add.w   $c054.w, d0                             ; 0C052  d078c054
    move.w  $c230.w, d1                             ; 0C056  3238c230
    subi.w  #$1000, d1                              ; 0C05A  04411000
    move.w  d1, d2                                  ; 0C05E  3401
    asr.w   #$2, d2                                 ; 0C060  e442
    sub.w   d2, d1                                  ; 0C062  9242
    add.w   $c254.w, d1                             ; 0C064  d278c254
    move.w  $ed36.w, d2                             ; 0C068  3438ed36
    addi.w  #$a0, d2                                ; 0C06C  064200a0
    bsr.w   sub_0C094                               ; 0C070  61000022
    subi.w  #$a0, d0                                ; 0C074  044000a0
    cmp.w   d6, d0                                  ; 0C078  b046
    bcc.b   loc_0C07E                               ; 0C07A  6402
    move.w  d6, d0                                  ; 0C07C  3006
loc_0C07E:
    cmp.w   d7, d0                                  ; 0C07E  b047
    bcs.b   loc_0C084                               ; 0C080  6502
    move.w  d7, d0                                  ; 0C082  3007
loc_0C084:
    move.w  $ed36.w, d1                             ; 0C084  3238ed36
    bsr.b   sub_0C0BE                               ; 0C088  6134
    move.w  d1, $ed36.w                             ; 0C08A  31c1ed36
    jmp     sub_03D3A                               ; 0C08E  4ef900003d3a

; --------------------------------------------------------------------------------
sub_0C094:
    moveq   #$0, d3                                 ; 0C094  7600
    btst.b  #$0, $ec28.w                            ; 0C096  08380000ec28
    bne.b   loc_0C0A2                               ; 0C09C  6604
    move.w  d1, d0                                  ; 0C09E  3001
    addq.w  #$1, d3                                 ; 0C0A0  5243
loc_0C0A2:
    btst.b  #$0, $ec29.w                            ; 0C0A2  08380000ec29
    bne.b   loc_0C0AE                               ; 0C0A8  6604
    move.w  d0, d1                                  ; 0C0AA  3200
    addq.w  #$1, d3                                 ; 0C0AC  5243
loc_0C0AE:
    cmpi.w  #$2, d3                                 ; 0C0AE  0c430002
    beq.b   loc_0C0BA                               ; 0C0B2  6706
    add.w   d1, d0                                  ; 0C0B4  d041
    asr.w   #$1, d0                                 ; 0C0B6  e240
    rts                                             ; 0C0B8  4e75
loc_0C0BA:
    move.w  d2, d0                                  ; 0C0BA  3002
    rts                                             ; 0C0BC  4e75

; --------------------------------------------------------------------------------
sub_0C0BE:
    move.w  d0, d2                                  ; 0C0BE  3400
    sub.w   d1, d2                                  ; 0C0C0  9441
    addq.w  #$1, d2                                 ; 0C0C2  5242
    bpl.b   loc_0C0CA                               ; 0C0C4  6a04
    moveq   #$0, d2                                 ; 0C0C6  7400
    bra.b   loc_0C0D4                               ; 0C0C8  600a
loc_0C0CA:
    cmpi.w  #$2, d2                                 ; 0C0CA  0c420002
    bls.b   loc_0C0D4                               ; 0C0CE  6304
    move.w  #$2, d2                                 ; 0C0D0  343c0002
loc_0C0D4:
    subq.w  #$1, d2                                 ; 0C0D4  5342
    add.w   d2, d1                                  ; 0C0D6  d242
    rts                                             ; 0C0D8  4e75
