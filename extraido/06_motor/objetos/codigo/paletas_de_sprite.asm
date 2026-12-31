; ====================================================================================================
; Golden Axe (Sega System 16B) - Alocacao das 16 linhas de paleta de sprite e piscada
; ROM do 68000: $03F04 a $040C3
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_03F04:
    bsr.b   sub_03EE2                               ; 03F04  61dc
    tst.b   $ec1a.w                                 ; 03F06  4a38ec1a
    beq.w   loc_03F3E                               ; 03F0A  67000032
    tst.b   $ec00.w                                 ; 03F0E  4a38ec00
    bne.b   loc_03F16                               ; 03F12  6602
    rts                                             ; 03F14  4e75
loc_03F16:
    lea.l   $47ba(pc), a0                           ; 03F16  41fa08a2
    moveq   #$5, d0                                 ; 03F1A  7005
    bsr.b   sub_03EB0                               ; 03F1C  6192
    addq.w  #$1, a0                                 ; 03F1E  5248
    move.b  $ec00.w, d2                             ; 03F20  1438ec00
    cmpi.b  #$2, d2                                 ; 03F24  0c020002
    bcs.b   loc_03F30                               ; 03F28  6506
    subq.w  #$1, a0                                 ; 03F2A  5348
    moveq   #$0, d0                                 ; 03F2C  7000
    bsr.b   sub_03EB0                               ; 03F2E  6180
loc_03F30:
    moveq   #$0, d0                                 ; 03F30  7000
    bsr.w   sub_03EB0                               ; 03F32  6100ff7c
    add.b   #$30, d2                                ; 03F36  d43c0030
    move.b  d2, (a1)                                ; 03F3A  1282
    rts                                             ; 03F3C  4e75
loc_03F3E:
    lea.l   $47c2(pc), a0                           ; 03F3E  41fa0882
    moveq   #$8, d0                                 ; 03F42  7008
    bra.w   sub_03EB0                               ; 03F44  6000ff6a

; --------------------------------------------------------------------------------
sub_03F48:
    lea.l   $f000.w, a0                             ; 03F48  41f8f000
    lea.l   $47b2(pc), a1                           ; 03F4C  43fa0864
    move.l  (a1)+, (a0)+                            ; 03F50  20d9
    move.l  (a1), (a0)                              ; 03F52  2091
    lea.l   $f040.w, a0                             ; 03F54  41f8f040
    moveq   #$f, d0                                 ; 03F58  700f
loc_03F5A:
    clr.l   (a0)+                                   ; 03F5A  4298
    dbra    d0, loc_03F5A                           ; 03F5C  51c8fffc
    moveq   #$5f, d0                                ; 03F60  705f
loc_03F62:
    move.l  #$ffffffff, (a0)+                       ; 03F62  20fcffffffff
    dbra    d0, loc_03F62                           ; 03F68  51c8fff8
    rts                                             ; 03F6C  4e75

; --------------------------------------------------------------------------------
; Procura ou carrega a paleta +$0B numa das linhas do hardware.
aloca_paleta:
    lea.l   $f100.w, a0                             ; 03F6E  41f8f100
    moveq   #$0, d0                                 ; 03F72  7000
    move.b  $b(a6), d0                              ; 03F74  102e000b  paleta
    moveq   #$0, d1                                 ; 03F78  7200
    move.b  (a0, d0.w), d1                          ; 03F7A  12300000
    cmpi.w  #$3f, d1                                ; 03F7E  0c41003f
    bcs.b   sub_03FAC                               ; 03F82  6528
    move.b  $f000.w, d1                             ; 03F84  1238f000
    cmpi.w  #$3f, d1                                ; 03F88  0c41003f
    bcc.b   loc_03F94                               ; 03F8C  6406
    addq.b  #$1, $f000.w                            ; 03F8E  5238f000
    bra.b   loc_03FA6                               ; 03F92  6012
loc_03F94:
    move.b  $f001.w, d1                             ; 03F94  1238f001
    bmi.b   loc_03FA0                               ; 03F98  6b06
    bsr.b   sub_03FAC                               ; 03F9A  6110
    bra.w   loc_0402C                               ; 03F9C  6000008e
loc_03FA0:
    clr.b   $a(a6)                                  ; 03FA0  422e000a
    rts                                             ; 03FA4  4e75
loc_03FA6:
    bsr.b   sub_03FAC                               ; 03FA6  6104
    bra.w   loc_0402C                               ; 03FA8  60000082

; --------------------------------------------------------------------------------
sub_03FAC:
    move.b  d1, $a(a6)                              ; 03FAC  1d41000a
    move.b  d1, (a0, d0.w)                          ; 03FB0  11810000
    lsl.w   #$1, d1                                 ; 03FB4  e349
    lea.l   $f080.w, a1                             ; 03FB6  43f8f080
    move.w  (a1, d1.w), d2                          ; 03FBA  34311000
    bmi.b   loc_03FCA                               ; 03FBE  6b0a
    cmp.w   d0, d2                                  ; 03FC0  b440
    beq.b   loc_03FCA                               ; 03FC2  6706
    move.b  #$ff, (a0, d2.w)                        ; 03FC4  11bc00ff2000
loc_03FCA:
    move.w  d0, (a1, d1.w)                          ; 03FCA  33801000
    lsr.w   #$1, d1                                 ; 03FCE  e249
    lea.l   $f040.w, a0                             ; 03FD0  41f8f040
    addq.b  #$1, (a0, d1.w)                         ; 03FD4  52301000
    cmp.b   $f001.w, d1                             ; 03FD8  b238f001
    beq.b   loc_03FE0                               ; 03FDC  6702
    rts                                             ; 03FDE  4e75
loc_03FE0:
    lea.l   $1(a0, d1.w), a0                        ; 03FE0  41f01001
    move.w  d1, d0                                  ; 03FE4  3001
    move.w  #$3e, d1                                ; 03FE6  323c003e
    bra.b   loc_03FF2                               ; 03FEA  6006
loc_03FEC:
    addq.w  #$1, d0                                 ; 03FEC  5240
    tst.b   (a0)+                                   ; 03FEE  4a18
    beq.b   loc_04008                               ; 03FF0  6716
loc_03FF2:
    cmp.w   #$3e, d0                                ; 03FF2  b07c003e
    dbeq    d1, loc_03FEC                           ; 03FF6  57c9fff4
    bne.b   loc_04006                               ; 03FFA  660a
    lea.l   $f040.w, a0                             ; 03FFC  41f8f040
    moveq   #$ff, d0                                ; 04000  70ff
    dbra    d1, loc_03FEC                           ; 04002  51c9ffe8
loc_04006:
    moveq   #$ff, d0                                ; 04006  70ff
loc_04008:
    move.b  d0, $f001.w                             ; 04008  11c0f001
    rts                                             ; 0400C  4e75

; --------------------------------------------------------------------------------
; Libera a linha de paleta do objeto.
libera_paleta:
    lea.l   $f040.w, a0                             ; 0400E  41f8f040
    moveq   #$0, d0                                 ; 04012  7000
    move.b  $a(a6), d0                              ; 04014  102e000a
    subq.b  #$1, (a0, d0.w)                         ; 04018  53300000
    bne.b   loc_04024                               ; 0401C  6606
    tst.b   $f001.w                                 ; 0401E  4a38f001
    bmi.b   loc_04026                               ; 04022  6b02
loc_04024:
    rts                                             ; 04024  4e75
loc_04026:
    move.b  d0, $f001.w                             ; 04026  11c0f001
    rts                                             ; 0402A  4e75
loc_0402C:
    moveq   #$0, d0                                 ; 0402C  7000
    move.w  #$2700, sr                              ; 0402E  46fc2700
    move.b  $f006.w, d0                             ; 04032  1038f006
    movea.l $f002.w, a0                             ; 04036  2078f002
    move.w  #$2300, sr                              ; 0403A  46fc2300
    cmpi.b  #$3f, d0                                ; 0403E  0c00003f
    bcc.b   loc_0408C                               ; 04042  6448
    lsl.w   #$3, d0                                 ; 04044  e748
    lea.l   (a0, d0.w), a0                          ; 04046  41f00000
    cmpa.l  #$fffff400, a0                          ; 0404A  b1fcfffff400
    bcs.b   loc_04058                               ; 04050  6506
    suba.l  #$200, a0                               ; 04052  91fc00000200
loc_04058:
    moveq   #$0, d0                                 ; 04058  7000
    move.b  $a(a6), d0                              ; 0405A  102e000a
    lsl.w   #$5, d0                                 ; 0405E  eb48
    lea.l   $140800.l, a1                           ; 04060  43f900140800
    lea.l   $2(a1, d0.w), a1                        ; 04066  43f10002
    move.l  a1, (a0)+                               ; 0406A  20c9
    moveq   #$0, d0                                 ; 0406C  7000
    move.b  $b(a6), d0                              ; 0406E  102e000b  paleta
    move.w  d0, d1                                  ; 04072  3200
    lsl.w   #$3, d0                                 ; 04074  e748
    sub.w   d1, d0                                  ; 04076  9041
    lsl.w   #$2, d0                                 ; 04078  e548
    lea.l   $37e04.l, a1                            ; 0407A  43f900037e04
    lea.l   (a1, d0.w), a1                          ; 04080  43f10000
    move.l  a1, (a0)                                ; 04084  2089
    lea.l   $f006.w, a0                             ; 04086  41f8f006
    addq.b  #$1, (a0)                               ; 0408A  5210
loc_0408C:
    rts                                             ; 0408C  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0408E:
    movea.l $f002.w, a2                             ; 0408E  2478f002
    lea.l   $f006.w, a3                             ; 04092  47f8f006
    tst.b   (a3)                                    ; 04096  4a13
    beq.b   loc_040C2                               ; 04098  6728
loc_0409A:
    movea.l (a2)+, a1                               ; 0409A  225a
    movea.l (a2)+, a0                               ; 0409C  205a
    move.l  (a0)+, (a1)+                            ; 0409E  22d8
    move.l  (a0)+, (a1)+                            ; 040A0  22d8
    move.l  (a0)+, (a1)+                            ; 040A2  22d8
    move.l  (a0)+, (a1)+                            ; 040A4  22d8
    move.l  (a0)+, (a1)+                            ; 040A6  22d8
    move.l  (a0)+, (a1)+                            ; 040A8  22d8
    move.l  (a0), (a1)                              ; 040AA  2290
    cmpa.l  #$fffff400, a2                          ; 040AC  b5fcfffff400
    bcs.b   loc_040BA                               ; 040B2  6506
    suba.l  #$200, a2                               ; 040B4  95fc00000200
loc_040BA:
    subq.b  #$1, (a3)                               ; 040BA  5313
    bne.b   loc_0409A                               ; 040BC  66dc
    move.l  a2, $f002.w                             ; 040BE  21caf002
loc_040C2:
    rts                                             ; 040C2  4e75
