; ====================================================================================================
; Golden Axe (Sega System 16B) - Modo de teste e ajustes (servico)
; ROM do 68000: $05978 a $06A57
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Menu de servico.
modo_de_teste:
    move.b  #$ff, $ec1e.w                           ; 05978  11fc00ffec1e
    move.w  #$2700, sr                              ; 0597E  46fc2700
    lea.l   $ff00.w, a7                             ; 05982  4ff8ff00
    move.w  #$2300, sr                              ; 05986  46fc2300
    moveq   #$0, d0                                 ; 0598A  7000
    move.b  d0, $ecfc.w                             ; 0598C  11c0ecfc
    bclr.b  #$6, $c40001.l                          ; 05990  08b9000600c40001
    lea.l   $c000.w, a0                             ; 05998  41f8c000  objetos
    move.w  #$5, d1                                 ; 0599C  323c0005
loc_059A0:
    move.l  d0, (a0)+                               ; 059A0  20c0
    dbra    d1, loc_059A0                           ; 059A2  51c9fffc
    move.b  #$7, $c010.w                            ; 059A6  11fc0007c010
    bset.b  #$5, $ec18.w                            ; 059AC  08f80005ec18  controle_de_video
    move.b  $ec18.w, $c40001.l                      ; 059B2  13f8ec1800c40001  controle_de_video
loc_059BA:
    bsr.w   sub_05A5C                               ; 059BA  610000a0
    lea.l   $1101c4.l, a0                           ; 059BE  41f9001101c4
    lea.l   $64f5(pc), a1                           ; 059C4  43fa0b2f
    bsr.w   sub_06448                               ; 059C8  61000a7e
    moveq   #$0, d0                                 ; 059CC  7000
    move.b  $c010.w, d0                             ; 059CE  1038c010
    move.l  d0, d1                                  ; 059D2  2200
    bra.b   loc_05A20                               ; 059D4  604a
loc_059D6:
    bsr.w   sub_05B16                               ; 059D6  6100013e
    lea.l   $c000.w, a0                             ; 059DA  41f8c000  objetos
    move.b  (a0), d0                                ; 059DE  1010
    not.b   d0                                      ; 059E0  4600
    and.b   $8(a0), d0                              ; 059E2  c0280008
    btst.b  #$2, d0                                 ; 059E6  08000002
    bne.b   loc_05A38                               ; 059EA  664c
    btst.b  #$2, (a0)                               ; 059EC  08100002
    bne.b   loc_059D6                               ; 059F0  66e4
    move.b  $1(a0), d0                              ; 059F2  10280001
    move.b  $9(a0), d1                              ; 059F6  12280009
    not.b   d1                                      ; 059FA  4601
    and.b   d0, d1                                  ; 059FC  c200
    moveq   #$30, d2                                ; 059FE  7430
    and.b   d1, d2                                  ; 05A00  c401
    beq.b   loc_059D6                               ; 05A02  67d2
    moveq   #$1, d0                                 ; 05A04  7001
    andi.b  #$10, d2                                ; 05A06  02020010
    bne.b   loc_05A0E                               ; 05A0A  6602
    neg.b   d0                                      ; 05A0C  4400
loc_05A0E:
    moveq   #$0, d1                                 ; 05A0E  7200
    move.b  $c010.w, d1                             ; 05A10  1238c010
    add.b   $c010.w, d0                             ; 05A14  d038c010
    andi.b  #$7, d0                                 ; 05A18  02000007
    move.b  d0, $c010.w                             ; 05A1C  11c0c010
loc_05A20:
    lea.l   $110344.l, a1                           ; 05A20  43f900110344
    lsl.w   #$8, d1                                 ; 05A26  e149
    clr.w   -$4(a1, d1.w)                           ; 05A28  427110fc
    lsl.w   #$8, d0                                 ; 05A2C  e148
    move.w  #$a03e, -$4(a1, d0.w)                   ; 05A2E  33bca03e00fc
    bra.w   loc_059D6                               ; 05A34  6000ffa0
loc_05A38:
    lea.l   $64b8(pc), a0                           ; 05A38  41fa0a7e
    moveq   #$0, d0                                 ; 05A3C  7000
    move.b  $c010.w, d0                             ; 05A3E  1038c010
    add.w   d0, d0                                  ; 05A42  d040
    adda.w  d0, a0                                  ; 05A44  d0c0
    adda.w  (a0), a0                                ; 05A46  d0d0
    jsr     (a0)                                    ; 05A48  4e90
    move.b  $c010.w, d0                             ; 05A4A  1038c010
    addq.b  #$1, d0                                 ; 05A4E  5200
    andi.b  #$7, d0                                 ; 05A50  02000007
    move.b  d0, $c010.w                             ; 05A54  11c0c010
    bra.w   loc_059BA                               ; 05A58  6000ff60

; --------------------------------------------------------------------------------
sub_05A5C:
    jsr     sub_03962                               ; 05A5C  4eb900003962
    jsr     sub_0399E                               ; 05A62  4eb90000399e
    stop    #$2300                                  ; 05A68  4e722300
    move.w  #$ffff, $200004.l                       ; 05A6C  33fcffff00200004
    move.w  #$7777, $110e80.l                       ; 05A74  33fc777700110e80
    move.w  #$0, $110e82.l                          ; 05A7C  33fc000000110e82
    move.w  #$888, $140000.l                        ; 05A84  33fc088800140000
    move.w  #$fff, $140002.l                        ; 05A8C  33fc0fff00140002
    move.w  #$888, $140004.l                        ; 05A94  33fc088800140004
    move.w  #$0, $140006.l                          ; 05A9C  33fc000000140006
    move.w  #$888, $140010.l                        ; 05AA4  33fc088800140010
    move.w  #$ff0, $140012.l                        ; 05AAC  33fc0ff000140012
    move.w  #$888, $140014.l                        ; 05AB4  33fc088800140014
    move.w  #$0, $140016.l                          ; 05ABC  33fc000000140016
    move.w  #$888, $140020.l                        ; 05AC4  33fc088800140020
    move.w  #$ff, $140022.l                         ; 05ACC  33fc00ff00140022
    move.w  #$888, $140024.l                        ; 05AD4  33fc088800140024
    move.w  #$0, $140026.l                          ; 05ADC  33fc000000140026
    rts                                             ; 05AE4  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05AE6:
    bsr.w   sub_05B16                               ; 05AE6  6100002e
    lea.l   $c000.w, a0                             ; 05AEA  41f8c000  objetos
    move.b  (a0), d0                                ; 05AEE  1010
    not.b   d0                                      ; 05AF0  4600
    and.b   $8(a0), d0                              ; 05AF2  c0280008
    btst.b  #$2, d0                                 ; 05AF6  08000002
    beq.b   sub_05AE6                               ; 05AFA  67ea
    rts                                             ; 05AFC  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05AFE:
    bsr.w   sub_05B16                               ; 05AFE  61000016
    lea.l   $c000.w, a0                             ; 05B02  41f8c000  objetos
    move.b  (a0), d0                                ; 05B06  1010
    not.b   d0                                      ; 05B08  4600
    and.b   $8(a0), d0                              ; 05B0A  c0280008
    andi.b  #$34, d0                                ; 05B0E  02000034
    beq.b   sub_05AFE                               ; 05B12  67ea
    rts                                             ; 05B14  4e75

; --------------------------------------------------------------------------------
sub_05B16:
    stop    #$2300                                  ; 05B16  4e722300
    lea.l   $c000.w, a0                             ; 05B1A  41f8c000  objetos
    move.l  (a0), $8(a0)                            ; 05B1E  21500008
    move.w  $4(a0), $c(a0)                          ; 05B22  31680004000c
    lea.l   $c41001.l, a1                           ; 05B28  43f900c41001
    bsr.b   sub_05B4E                               ; 05B2E  611e
    lea.l   $c41003.l, a1                           ; 05B30  43f900c41003
    bsr.b   sub_05B4E                               ; 05B36  6116
    lea.l   $c41007.l, a1                           ; 05B38  43f900c41007
    bsr.b   sub_05B4E                               ; 05B3E  610e
    lea.l   $c42003.l, a1                           ; 05B40  43f900c42003
    bsr.b   sub_05B4E                               ; 05B46  6106
    lea.l   $c42001.l, a1                           ; 05B48  43f900c42001

; --------------------------------------------------------------------------------
sub_05B4E:
    move.b  (a1), d0                                ; 05B4E  1011
    not.b   d0                                      ; 05B50  4600
    move.b  (a1), d1                                ; 05B52  1211
    not.b   d1                                      ; 05B54  4601
    move.b  (a1), d2                                ; 05B56  1411
    not.b   d2                                      ; 05B58  4602
    and.b   d1, d0                                  ; 05B5A  c001
    and.b   d2, d0                                  ; 05B5C  c002
    move.b  d0, (a0)+                               ; 05B5E  10c0
    rts                                             ; 05B60  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05B62:
    jsr     sub_03962                               ; 05B62  4eb900003962
    stop    #$2300                                  ; 05B68  4e722300
    lea.l   $66c4(pc), a3                           ; 05B6C  47fa0b56
    lea.l   $65cc(pc), a1                           ; 05B70  43fa0a5a
    bsr.w   sub_0643E                               ; 05B74  610008c8
loc_05B78:
    bsr.w   sub_05B16                               ; 05B78  6100ff9c
    lea.l   $c000.w, a0                             ; 05B7C  41f8c000  objetos
    move.b  (a0), d0                                ; 05B80  1010
    not.b   d0                                      ; 05B82  4600
    and.b   $8(a0), d0                              ; 05B84  c0280008
    btst.b  #$2, d0                                 ; 05B88  08000002
    beq.b   loc_05B90                               ; 05B8C  6702
    rts                                             ; 05B8E  4e75
loc_05B90:
    lea.l   $68e2(pc), a3                           ; 05B90  47fa0d50
    move.l  #$110000, d0                            ; 05B94  203c00110000
    moveq   #$7, d1                                 ; 05B9A  7207
    lea.l   $c003.w, a2                             ; 05B9C  45f8c003
    bsr.b   sub_05BBE                               ; 05BA0  611c
    bsr.b   sub_05C02                               ; 05BA2  615e
    move.l  #$110000, d0                            ; 05BA4  203c00110000
    subq.l  #$2, a3                                 ; 05BAA  558b
    add.w   #$100, d0                               ; 05BAC  d07c0100
    moveq   #$7, d1                                 ; 05BB0  7207
    lea.l   $c004.w, a2                             ; 05BB2  45f8c004
    bsr.b   sub_05BBE                               ; 05BB6  6106
    bsr.w   sub_05CA0                               ; 05BB8  610000e6
    bra.b   loc_05B78                               ; 05BBC  60ba

; --------------------------------------------------------------------------------
sub_05BBE:
    add.w   (a3)+, d0                               ; 05BBE  d05b
    movea.l d0, a0                                  ; 05BC0  2040
    move.b  (a2), d0                                ; 05BC2  1012
loc_05BC4:
    ror.b   #$1, d0                                 ; 05BC4  e218
    tst.b   d0                                      ; 05BC6  4a00
    bpl.b   loc_05BE2                               ; 05BC8  6a18
    movea.l a0, a1                                  ; 05BCA  2248
    move.w  #$a200, (a0)                            ; 05BCC  30bca200
    bsr.w   sub_06470                               ; 05BD0  6100089e
    move.w  #$a24f, (a0)                            ; 05BD4  30bca24f
    bsr.w   sub_06470                               ; 05BD8  61000896
    move.w  #$a24e, (a0)                            ; 05BDC  30bca24e
    bra.b   loc_05BF8                               ; 05BE0  6016
loc_05BE2:
    movea.l a0, a1                                  ; 05BE2  2248
    move.w  #$a24f, (a0)                            ; 05BE4  30bca24f
    bsr.w   sub_06470                               ; 05BE8  61000886
    move.w  #$a246, (a0)                            ; 05BEC  30bca246
    bsr.w   sub_06470                               ; 05BF0  6100087e
    move.w  #$a246, (a0)                            ; 05BF4  30bca246
loc_05BF8:
    lea.l   $8(a1), a0                              ; 05BF8  41e90008
    dbra    d1, loc_05BC4                           ; 05BFC  51c9ffc6
    rts                                             ; 05C00  4e75

; --------------------------------------------------------------------------------
sub_05C02:
    lea.l   $1104d8.l, a0                           ; 05C02  41f9001104d8
    movea.l a0, a4                                  ; 05C08  2848
    move.w  #$2, d6                                 ; 05C0A  3c3c0002
loc_05C0E:
    move.w  #$10, d7                                ; 05C0E  3e3c0010
    movea.l a0, a1                                  ; 05C12  2248
loc_05C14:
    clr.w   (a0)                                    ; 05C14  4250
    bsr.w   sub_06470                               ; 05C16  61000858
    dbra    d7, loc_05C14                           ; 05C1A  51cffff8
    lea.l   $80(a1), a0                             ; 05C1E  41e90080
    dbra    d6, loc_05C0E                           ; 05C22  51ceffea
    movea.l a4, a0                                  ; 05C26  204c
    not.b   d0                                      ; 05C28  4600
    bne.b   loc_05C3C                               ; 05C2A  6610
    move.w  #$200, d1                               ; 05C2C  323c0200
    lea.l   $65a0(pc), a1                           ; 05C30  43fa096e
    lea.l   $88(a0), a0                             ; 05C34  41e80088
    bra.w   sub_0644A                               ; 05C38  60000810
loc_05C3C:
    not.b   d0                                      ; 05C3C  4600
    move.w  d0, -(a7)                               ; 05C3E  3f00
    lea.l   $65aa(pc), a1                           ; 05C40  43fa0968
    bsr.w   sub_06448                               ; 05C44  61000802
    lea.l   $100(a4), a0                            ; 05C48  41ec0100
    lea.l   $65aa(pc), a1                           ; 05C4C  43fa095c
    bsr.w   sub_06448                               ; 05C50  610007f6
    move.w  (a7)+, d0                               ; 05C54  301f
    lea.l   (a4), a0                                ; 05C56  41d4
    lea.l   $65bc(pc), a1                           ; 05C58  43fa0962
    move.b  d0, d1                                  ; 05C5C  1200
    bsr.b   sub_05C68                               ; 05C5E  6108
    lea.l   $100(a4), a0                            ; 05C60  41ec0100
    move.b  d1, d0                                  ; 05C64  1001
    rol.b   #$4, d0                                 ; 05C66  e918

; --------------------------------------------------------------------------------
sub_05C68:
    lea.l   $65bc(pc), a1                           ; 05C68  43fa0952
    andi.w  #$f, d0                                 ; 05C6C  0240000f
    adda.w  d0, a1                                  ; 05C70  d2c0
    move.b  (a1), d2                                ; 05C72  1411
    move.b  d2, d3                                  ; 05C74  1602
    andi.w  #$f, d3                                 ; 05C76  0243000f
    beq.b   loc_05C82                               ; 05C7A  6706
    move.w  #$a053, $20(a0)                         ; 05C7C  317ca0530020
loc_05C82:
    addi.w  #$a231, d3                              ; 05C82  0643a231
    move.w  d3, $10(a0)                             ; 05C86  31430010
    rol.b   #$4, d2                                 ; 05C8A  e91a
    andi.w  #$f, d2                                 ; 05C8C  0242000f
    beq.b   loc_05C98                               ; 05C90  6706
    move.w  #$a053, $c(a0)                          ; 05C92  317ca053000c
loc_05C98:
    addi.w  #$a231, d2                              ; 05C98  0642a231
    move.w  d2, (a0)                                ; 05C9C  3082
    rts                                             ; 05C9E  4e75

; --------------------------------------------------------------------------------
sub_05CA0:
    lea.l   $66c8(pc), a4                           ; 05CA0  49fa0a26
    move.w  #$200, d1                               ; 05CA4  323c0200
    moveq   #$4, d7                                 ; 05CA8  7e04
loc_05CAA:
    lea.l   $110000.l, a0                           ; 05CAA  41f900110000
    move.b  $c004.w, d0                             ; 05CB0  1038c004
    movea.l a4, a1                                  ; 05CB4  224c
    adda.w  (a4)+, a1                               ; 05CB6  d2dc
    adda.w  -$2(a1), a0                             ; 05CB8  d0e9fffe
    and.w   (a4)+, d0                               ; 05CBC  c05c
    move.b  (a4)+, d2                               ; 05CBE  141c
    lsr.b   d2, d0                                  ; 05CC0  e428
    move.b  (a4)+, d2                               ; 05CC2  141c
    lsl.b   d2, d0                                  ; 05CC4  e528
    adda.w  d0, a1                                  ; 05CC6  d2c0
    bsr.w   sub_0644A                               ; 05CC8  61000780
    dbra    d7, loc_05CAA                           ; 05CCC  51cfffdc
    rts                                             ; 05CD0  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05CD2:
    jsr     sub_03962                               ; 05CD2  4eb900003962
    stop    #$2300                                  ; 05CD8  4e722300
    move.b  #$40, $ecfc.w                           ; 05CDC  11fc0040ecfc
    lea.l   $6951(pc), a1                           ; 05CE2  43fa0c6d
    lea.l   $68e4(pc), a3                           ; 05CE6  47fa0bfc
    bsr.w   sub_0643E                               ; 05CEA  61000752
    moveq   #$0, d0                                 ; 05CEE  7000
    move.l  d0, d1                                  ; 05CF0  2200
    move.b  d0, $c011.w                             ; 05CF2  11c0c011
    move.b  #$0, $c012.w                            ; 05CF6  11fc0000c012
    move.b  #$d, $c013.w                            ; 05CFC  11fc000dc013
    move.b  #$35, $c014.w                           ; 05D02  11fc0035c014
    bsr.w   sub_05DFC                               ; 05D08  610000f2
loc_05D0C:
    bsr.w   sub_05B16                               ; 05D0C  6100fe08
    lea.l   $c000.w, a0                             ; 05D10  41f8c000  objetos
    move.b  (a0), d0                                ; 05D14  1010
    not.b   d0                                      ; 05D16  4600
    and.b   $8(a0), d0                              ; 05D18  c0280008
    andi.b  #$4, d0                                 ; 05D1C  02000004
    beq.b   loc_05D2A                               ; 05D20  6708
    move.b  #$0, $ecfc.w                            ; 05D22  11fc0000ecfc
    rts                                             ; 05D28  4e75
loc_05D2A:
    lea.l   $c001.w, a0                             ; 05D2A  41f8c001
    move.b  $0(a0), d0                              ; 05D2E  10280000
    move.b  $8(a0), d1                              ; 05D32  12280008
    not.b   d1                                      ; 05D36  4601
    and.b   d0, d1                                  ; 05D38  c200
    beq.w   loc_05D0C                               ; 05D3A  6700ffd0
    lea.l   $64a8(pc), a2                           ; 05D3E  45fa0768
    moveq   #$0, d0                                 ; 05D42  7000
    move.w  d0, d2                                  ; 05D44  3400
loc_05D46:
    btst.l  d0, d1                                  ; 05D46  0101
    beq.b   loc_05D5C                               ; 05D48  6712
    move.w  d0, d2                                  ; 05D4A  3400
    add.w   d2, d2                                  ; 05D4C  d442
    movem.l d0-d1/a2, -(a7)                         ; 05D4E  48e7c020
    adda.w  d2, a2                                  ; 05D52  d4c2
    adda.w  (a2), a2                                ; 05D54  d4d2
    jsr     (a2)                                    ; 05D56  4e92
    movem.l (a7)+, d0-d1/a2                         ; 05D58  4cdf0403
loc_05D5C:
    addq.b  #$1, d0                                 ; 05D5C  5200
    cmpi.b  #$8, d0                                 ; 05D5E  0c000008
    bcc.w   loc_05D0C                               ; 05D62  6400ffa8
    bra.b   loc_05D46                               ; 05D66  60de

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05D68:
    move.b  #$ff, d5                                ; 05D68  1a3c00ff
    bra.b   loc_05D72                               ; 05D6C  6004
    dc.w    $1A3C,$0001                                 ; 05D6E
loc_05D72:
    cmpi.b  #$1, $c011.w                            ; 05D72  0c380001c011
    beq.b   loc_05D98                               ; 05D78  671e
    bcc.b   loc_05DB6                               ; 05D7A  643a
    moveq   #$0, d7                                 ; 05D7C  7e00
    move.b  $c012.w, d6                             ; 05D7E  1c38c012
    add.b   d5, d6                                  ; 05D82  dc05
    bpl.b   loc_05D8A                               ; 05D84  6a04
    moveq   #$c, d6                                 ; 05D86  7c0c
    bra.b   loc_05D92                               ; 05D88  6008
loc_05D8A:
    cmpi.b  #$d, d6                                 ; 05D8A  0c06000d
    bcs.b   loc_05D92                               ; 05D8E  6502
    move.b  d7, d6                                  ; 05D90  1c07
loc_05D92:
    move.b  d6, $c012.w                             ; 05D92  11c6c012
    bra.b   loc_05DD2                               ; 05D96  603a
loc_05D98:
    moveq   #$d, d7                                 ; 05D98  7e0d
    move.b  $c013.w, d6                             ; 05D9A  1c38c013
    add.b   d5, d6                                  ; 05D9E  dc05
    cmp.b   d7, d6                                  ; 05DA0  bc07
    bcc.b   loc_05DA8                               ; 05DA2  6404
    moveq   #$34, d6                                ; 05DA4  7c34
    bra.b   loc_05DB0                               ; 05DA6  6008
loc_05DA8:
    cmpi.b  #$35, d6                                ; 05DA8  0c060035
    bcs.b   loc_05DB0                               ; 05DAC  6502
    move.b  d7, d6                                  ; 05DAE  1c07
loc_05DB0:
    move.b  d6, $c013.w                             ; 05DB0  11c6c013
    bra.b   loc_05DD2                               ; 05DB4  601c
loc_05DB6:
    moveq   #$35, d7                                ; 05DB6  7e35
    move.b  $c014.w, d6                             ; 05DB8  1c38c014
    add.b   d5, d6                                  ; 05DBC  dc05
    cmp.b   d7, d6                                  ; 05DBE  bc07
    bcc.b   loc_05DC6                               ; 05DC0  6404
    moveq   #$48, d6                                ; 05DC2  7c48
    bra.b   loc_05DCE                               ; 05DC4  6008
loc_05DC6:
    cmpi.b  #$49, d6                                ; 05DC6  0c060049
    bcs.b   loc_05DCE                               ; 05DCA  6502
    move.b  d7, d6                                  ; 05DCC  1c07
loc_05DCE:
    move.b  d6, $c014.w                             ; 05DCE  11c6c014
loc_05DD2:
    bra.w   loc_05E48                               ; 05DD2  60000074

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05DD6:
    move.b  #$ff, d0                                ; 05DD6  103c00ff
    bra.b   loc_05DE0                               ; 05DDA  6004
    dc.w    $103C,$0001                                 ; 05DDC
loc_05DE0:
    moveq   #$0, d1                                 ; 05DE0  7200
    move.b  $c011.w, d1                             ; 05DE2  1238c011
    add.b   $c011.w, d0                             ; 05DE6  d038c011
    bpl.b   loc_05DF0                               ; 05DEA  6a04
    moveq   #$2, d0                                 ; 05DEC  7002
    bra.b   loc_05DF8                               ; 05DEE  6008
loc_05DF0:
    cmpi.b  #$3, d0                                 ; 05DF0  0c000003
    bcs.b   loc_05DF8                               ; 05DF4  6502
    moveq   #$0, d0                                 ; 05DF6  7000
loc_05DF8:
    move.b  d0, $c011.w                             ; 05DF8  11c0c011

; --------------------------------------------------------------------------------
sub_05DFC:
    lea.l   $11064c.l, a1                           ; 05DFC  43f90011064c
    lsl.w   #$8, d1                                 ; 05E02  e149
    clr.w   -$4(a1, d1.w)                           ; 05E04  427110fc
    lsl.w   #$8, d0                                 ; 05E08  e148
    move.w  #$a03e, -$4(a1, d0.w)                   ; 05E0A  33bca03e00fc
    rts                                             ; 05E10  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05E12:
    cmpi.b  #$1, $c011.w                            ; 05E12  0c380001c011
    beq.b   loc_05E22                               ; 05E18  6708
    bcc.b   loc_05E28                               ; 05E1A  640c
    move.b  $c012.w, d1                             ; 05E1C  1238c012
    bra.b   loc_05E2C                               ; 05E20  600a
loc_05E22:
    move.b  $c013.w, d1                             ; 05E22  1238c013
    bra.b   loc_05E2C                               ; 05E26  6004
loc_05E28:
    move.b  $c014.w, d1                             ; 05E28  1238c014
loc_05E2C:
    clr.b   $ecfc.w                                 ; 05E2C  4238ecfc
    stop    #$2300                                  ; 05E30  4e722300
    stop    #$2300                                  ; 05E34  4e722300
    lea.l   $6a0a(pc), a1                           ; 05E38  43fa0bd0
    andi.w  #$ff, d1                                ; 05E3C  024100ff
    move.b  (a1, d1.w), $ecfc.w                     ; 05E40  11f11000ecfc
    rts                                             ; 05E46  4e75
loc_05E48:
    sub.b   d7, d6                                  ; 05E48  9c07
    move.l  #$110000, d0                            ; 05E4A  203c00110000
    move.w  $68e4.l, d0                             ; 05E50  3039000068e4
    addi.w  #$14, d0                                ; 05E56  06400014
    moveq   #$0, d2                                 ; 05E5A  7400
    move.b  $c011.w, d2                             ; 05E5C  1438c011
    lsl.w   #$8, d2                                 ; 05E60  e14a
    add.w   d2, d0                                  ; 05E62  d042
    movea.l d0, a0                                  ; 05E64  2040
    lea.l   $68ca(pc), a1                           ; 05E66  43fa0a62
    move.w  #$a000, d2                              ; 05E6A  343ca000
    move.b  d6, d0                                  ; 05E6E  1006
    lsr.b   #$4, d0                                 ; 05E70  e808
    bsr.b   sub_05E76                               ; 05E72  6102
    move.b  d6, d0                                  ; 05E74  1006

; --------------------------------------------------------------------------------
sub_05E76:
    andi.w  #$f, d0                                 ; 05E76  0240000f
    move.b  (a1, d0.w), d2                          ; 05E7A  14310000
    move.w  d2, (a0)                                ; 05E7E  3082
    bra.w   sub_06470                               ; 05E80  600005ee
    dc.w    $4EF9,$0000,$6B68                           ; 05E84

; --------------------------------------------------------------------------------
sub_05E8A:
    jsr     sub_03962                               ; 05E8A  4eb900003962
    stop    #$2300                                  ; 05E90  4e722300
    lea.l   $1101ca.l, a0                           ; 05E94  41f9001101ca
    lea.l   $64d1(pc), a1                           ; 05E9A  43fa0635
    bsr.w   sub_06448                               ; 05E9E  610005a8
    lea.l   $110b46.l, a0                           ; 05EA2  41f900110b46
    lea.l   $6578(pc), a1                           ; 05EA8  43fa06ce
    bsr.w   sub_06448                               ; 05EAC  6100059a
    clr.b   $c010.w                                 ; 05EB0  4238c010
    bra.b   loc_05EF2                               ; 05EB4  603c
loc_05EB6:
    bsr.w   sub_05B16                               ; 05EB6  6100fc5e
    lea.l   $c000.w, a0                             ; 05EBA  41f8c000  objetos
    move.b  (a0), d0                                ; 05EBE  1010
    not.b   d0                                      ; 05EC0  4600
    and.b   $8(a0), d0                              ; 05EC2  c0280008
    andi.b  #$4, d0                                 ; 05EC6  02000004
    bne.b   loc_05F14                               ; 05ECA  6648
    move.b  $1(a0), d0                              ; 05ECC  10280001
    move.b  $9(a0), d1                              ; 05ED0  12280009
    not.b   d1                                      ; 05ED4  4601
    and.b   d0, d1                                  ; 05ED6  c200
    moveq   #$30, d2                                ; 05ED8  7430
    and.b   d1, d2                                  ; 05EDA  c401
    beq.b   loc_05EB6                               ; 05EDC  67d8
    moveq   #$1, d0                                 ; 05EDE  7001
    andi.b  #$10, d2                                ; 05EE0  02020010
    bne.b   loc_05EEC                               ; 05EE4  6606
    clr.b   $c010.w                                 ; 05EE6  4238c010
    bra.b   loc_05EF2                               ; 05EEA  6006
loc_05EEC:
    move.b  #$ff, $c010.w                           ; 05EEC  11fc00ffc010
loc_05EF2:
    move.b  $c010.w, d1                             ; 05EF2  1238c010
    move.b  d1, d0                                  ; 05EF6  1001
    not.b   d0                                      ; 05EF8  4600
    move.b  d0, $c010.w                             ; 05EFA  11c0c010
    lea.l   $1103d4.l, a1                           ; 05EFE  43f9001103d4
    lsl.w   #$8, d1                                 ; 05F04  e149
    clr.w   -$4(a1, d1.w)                           ; 05F06  427110fc
    lsl.w   #$8, d0                                 ; 05F0A  e148
    move.w  #$a03e, -$4(a1, d0.w)                   ; 05F0C  33bca03e00fc
    bra.b   loc_05EB6                               ; 05F12  60a2
loc_05F14:
    tst.b   $c010.w                                 ; 05F14  4a38c010
    bne.b   loc_05F3E                               ; 05F18  6624
    jsr     sub_06AF8                               ; 05F1A  4eb900006af8
    lea.l   $110550.l, a0                           ; 05F20  41f900110550
    lea.l   $64c8(pc), a1                           ; 05F26  43fa05a0
    move.w  #$200, d1                               ; 05F2A  323c0200
    bsr.w   sub_0644A                               ; 05F2E  6100051a
    move.w  #$b4, d0                                ; 05F32  303c00b4
loc_05F36:
    stop    #$2300                                  ; 05F36  4e722300
    dbra    d0, loc_05F36                           ; 05F3A  51c8fffa
loc_05F3E:
    move.b  #$6, $c010.w                            ; 05F3E  11fc0006c010
    rts                                             ; 05F44  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05F46:
    clr.b   $ec1e.w                                 ; 05F46  4238ec1e
    lea.l   $ff00.w, a7                             ; 05F4A  4ff8ff00
    move.w  #$2700, sr                              ; 05F4E  46fc2700
    jmp     $45c.w                                  ; 05F52  4ef8045c

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05F56:
    jsr     sub_03962                               ; 05F56  4eb900003962
    stop    #$2300                                  ; 05F5C  4e722300
    lea.l   $689e(pc), a1                           ; 05F60  43fa093c
    lea.l   $689c(pc), a3                           ; 05F64  47fa0936
    bsr.w   sub_0643E                               ; 05F68  610004d4
    bsr.w   sub_06448                               ; 05F6C  610004da
    lea.l   $68c2(pc), a2                           ; 05F70  45fa0950
    lea.l   $3f0.l, a3                              ; 05F74  47f9000003f0
    lea.l   $3f8.l, a4                              ; 05F7A  49f9000003f8
    movea.l a3, a1                                  ; 05F80  224b
    moveq   #$0, d4                                 ; 05F82  7800
    moveq   #$0, d5                                 ; 05F84  7a00
    lea.l   $5f92(pc), a6                           ; 05F86  4dfa000a
    moveq   #$1, d6                                 ; 05F8A  7c01
loc_05F8C:
    movea.l (a2)+, a0                               ; 05F8C  205a
    bra.w   loc_06226                               ; 05F8E  60000296

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_05F92:
    cmp.w   (a1)+, d0                               ; 05F92  b059
    beq.w   loc_05FE2                               ; 05F94  6700004c
    bset.b  d5, d4                                  ; 05F98  0bc4
    move.b  $c41001.l, d1                           ; 05F9A  123900c41001
    not.b   d1                                      ; 05FA0  4601
    cmpi.b  #$28, d1                                ; 05FA2  0c010028
    bne.b   loc_05FE2                               ; 05FA6  663a
    move.b  $c41003.l, d1                           ; 05FA8  123900c41003
    not.b   d1                                      ; 05FAE  4601
    cmpi.b  #$67, d1                                ; 05FB0  0c010067
    bne.b   loc_05FE2                               ; 05FB4  662c
    lea.l   $1104e2.l, a5                           ; 05FB6  4bf9001104e2
    move.w  d5, d1                                  ; 05FBC  3205
    lsl.w   #$7, d1                                 ; 05FBE  ef49
    adda.w  d1, a5                                  ; 05FC0  dac1
    moveq   #$3, d1                                 ; 05FC2  7203
loc_05FC4:
    swap    d1                                      ; 05FC4  4841
    rol.w   #$4, d0                                 ; 05FC6  e958
    move.w  d0, d1                                  ; 05FC8  3200
    andi.w  #$f, d1                                 ; 05FCA  0241000f
    cmpi.w  #$a, d1                                 ; 05FCE  0c41000a
    bcs.b   loc_05FD6                               ; 05FD2  6502
    addq.w  #$7, d1                                 ; 05FD4  5e41
loc_05FD6:
    addi.w  #$30, d1                                ; 05FD6  06410030
    move.w  d1, (a5)+                               ; 05FDA  3ac1
    swap    d1                                      ; 05FDC  4841
    dbra    d1, loc_05FC4                           ; 05FDE  51c9ffe4
loc_05FE2:
    addq.w  #$1, d5                                 ; 05FE2  5245
    dbra    d6, loc_05F8C                           ; 05FE4  51ceffa6
    move.l  #$110000, d0                            ; 05FE8  203c00110000
    move.w  $689c.l, d0                             ; 05FEE  30390000689c
    addi.w  #$28c, d0                               ; 05FF4  0640028c
    movea.l d0, a0                                  ; 05FF8  2040
    moveq   #$1, d2                                 ; 05FFA  7401
    lea.l   $6004(pc), a6                           ; 05FFC  4dfa0006
    bra.w   loc_06254                               ; 06000  60000252
    dc.w    $6100,$0192,$4EB9,$0000,$3962,$47FA,$07A7,$4BFA; 06004
    dc.w    $0778,$7E00,$6100,$0130,$6100,$013A,$DAFC,$0006; 06014
    dc.w    $0800,$0002,$6624,$9AFC,$0006,$7800,$49FA,$0006; 06024
    dc.w    $6100,$0178,$7401,$6100,$0194,$6100,$010A,$43FA; 06034
    dc.w    $0773,$6100,$0400,$6100,$014C,$4EB9,$0000,$3962; 06044
    dc.w    $7E01,$6100,$00F2,$6100,$00FC,$DAFC,$0006,$0800; 06054
    dc.w    $0002,$6618,$9AFC,$0006,$7800,$49FA,$0006,$6100; 06064
    dc.w    $013A,$7401,$6100,$0156,$6100,$011A,$4EB9,$0000; 06074
    dc.w    $3962,$6100,$00C2,$6100,$00CC,$DAFC,$0006,$0800; 06084
    dc.w    $0002,$6618,$9AFC,$0006,$7800,$49FA,$0006,$6100; 06094
    dc.w    $010A,$7401,$6100,$0126,$6100,$00EA,$4EB9,$0000; 060A4
    dc.w    $3962,$7E02,$6100,$0090,$6100,$009A,$DAFC,$0006; 060B4
    dc.w    $0800,$0002,$6676,$9AFC,$0006,$41F9,$0014,$0010; 060C4
    dc.w    $43FA,$0924,$7006,$20D1,$20E9,$0004,$20E9,$0008; 060D4
    dc.w    $20E9,$000C,$51C8,$FFF0,$7800,$49FA,$0032,$45F8; 060E4
    dc.w    $C000,$47F9,$0010,$1000,$3A3C,$0FFF,$26DA,$51CD; 060F4
    dc.w    $FFFC,$13FC,$00FF,$0011,$0000,$11FC,$00FF,$ECD4; 06104
    dc.w    $6100,$0098,$4238,$ECD4,$4239,$0011,$0000,$45F8; 06114
    dc.w    $C000,$47F9,$0010,$1000,$3A3C,$0FFF,$24DB,$51CD; 06124
    dc.w    $FFFC,$7401,$6100,$0096,$6100,$0054,$11FC,$0000; 06134
    dc.w    $C010,$6000,$F902,$41F9,$0011,$02C6,$43FA,$0652; 06144
    dc.w    $6000,$02F2,$224B,$6100,$02EC,$2649,$43FA,$0711; 06154
    dc.w    $6100,$02E2,$6100,$F994,$41F9,$0011,$0846,$7200; 06164
    dc.w    $7413,$7809,$3602,$2248,$3081,$6100,$02F0,$51CB; 06174
    dc.w    $FFF8,$2049,$6100,$02F4,$51CC,$FFEA,$4E75,$43FA; 06184
    dc.w    $06CC,$6004,$43FA,$06EE,$6100,$F8CA,$41F9,$0011; 06194
    dc.w    $0846,$6100,$02A0,$6000,$F93A,$46FC,$2700,$7A00; 061A4
    dc.w    $205D,$321D,$4DFA,$0006,$6000,$0022,$5245,$5248; 061B4
    dc.w    $4DFA,$0006,$6000,$0016,$5245,$4ED4,$41F9,$0011; 061C4
    dc.w    $055A,$4DFA,$0006,$6000,$0078,$4E75,$363C,$00FF; 061D4
    dc.w    $2248,$3401,$3003,$E948,$8043,$1280,$5200,$5449; 061E4
    dc.w    $51CA,$FFF8,$2248,$3401,$3003,$E948,$8043,$5300; 061F4
    dc.w    $5549,$5200,$5449,$B011,$56CA,$FFF8,$6700,$0004; 06204
    dc.w    $0BC4,$7000,$3401,$2248,$1280,$5449,$51CA,$FFFA; 06214
    dc.w    $4ED6                                       ; 06224
loc_06226:
    moveq   #$0, d0                                 ; 06226  7000
    move.l  #$3ffff, d1                             ; 06228  223c0003ffff
loc_0622E:
    cmpa.l  a3, a0                                  ; 0622E  b1cb
    bcs.w   loc_06240                               ; 06230  6500000e
    cmpa.l  a4, a0                                  ; 06234  b1cc
    bcc.w   loc_06240                               ; 06236  64000008
    addq.w  #$2, a0                                 ; 0623A  5448
    bra.w   loc_0624E                               ; 0623C  60000010
loc_06240:
    move.w  (a0)+, d3                               ; 06240  3618
    eor.w   d3, d0                                  ; 06242  b740
    lsr.w   #$1, d0                                 ; 06244  e248
    bcc.w   loc_0624E                               ; 06246  64000006
    eori.w  #$8810, d0                              ; 0624A  0a408810
loc_0624E:
    subq.l  #$1, d1                                 ; 0624E  5381
    bcc.b   loc_0622E                               ; 06250  64dc
    jmp     (a6)                                    ; 06252  4ed6
loc_06254:
    ror.w   #$1, d4                                 ; 06254  e25c
    bcs.b   loc_06288                               ; 06256  6530
    bsr.w   sub_06264                               ; 06258  6100000a
loc_0625C:
    addq.w  #$1, d3                                 ; 0625C  5243
    dbra    d2, loc_06254                           ; 0625E  51cafff4
    jmp     (a6)                                    ; 06262  4ed6

; --------------------------------------------------------------------------------
sub_06264:
    movea.l a0, a1                                  ; 06264  2248
    move.w  #$a247, (a0)                            ; 06266  30bca247
    bsr.w   sub_06470                               ; 0626A  61000204
    move.w  #$a24f, (a0)                            ; 0626E  30bca24f
    bsr.w   sub_06470                               ; 06272  610001fc
    move.w  #$a24f, (a0)                            ; 06276  30bca24f
    bsr.w   sub_06470                               ; 0627A  610001f4
    move.w  #$a244, (a0)                            ; 0627E  30bca244
    movea.l a1, a0                                  ; 06282  2049
    bra.w   sub_0647E                               ; 06284  600001f8
loc_06288:
    movea.l a0, a1                                  ; 06288  2248
    move.w  #$a242, (a0)                            ; 0628A  30bca242
    bsr.w   sub_06470                               ; 0628E  610001e0
    move.w  #$a241, (a0)                            ; 06292  30bca241
    bsr.w   sub_06470                               ; 06296  610001d8
    move.w  #$a244, (a0)                            ; 0629A  30bca244
    bsr.w   sub_06470                               ; 0629E  610001d0
    move.w  #$a220, (a0)                            ; 062A2  30bca220
    movea.l a1, a0                                  ; 062A6  2049
    bsr.w   sub_0647E                               ; 062A8  610001d4
    bra.b   loc_0625C                               ; 062AC  60ae

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_062AE:
    jsr     sub_03962                               ; 062AE  4eb900003962
    stop    #$2300                                  ; 062B4  4e722300
    lea.l   $68e8(pc), a1                           ; 062B8  43fa062e
    lea.l   $68da(pc), a3                           ; 062BC  47fa061c
    bsr.w   sub_0643E                               ; 062C0  6100017c
loc_062C4:
    bsr.w   sub_05B16                               ; 062C4  6100f850
    move.l  #$110000, d0                            ; 062C8  203c00110000
    lea.l   $c000.w, a2                             ; 062CE  45f8c000  objetos
    lea.l   $68dc(pc), a3                           ; 062D2  47fa0608
    move.w  #$18, d0                                ; 062D6  303c0018
    moveq   #$5, d1                                 ; 062DA  7205
    bsr.b   sub_06306                               ; 062DC  6128
    move.w  #$10, d0                                ; 062DE  303c0010
    moveq   #$7, d1                                 ; 062E2  7207
    bsr.b   sub_06306                               ; 062E4  6120
    subq.l  #$2, a3                                 ; 062E6  558b
    move.w  #$20, d0                                ; 062E8  303c0020
    moveq   #$7, d1                                 ; 062EC  7207
    bsr.b   sub_06306                               ; 062EE  6116
    lea.l   $c000.w, a0                             ; 062F0  41f8c000  objetos
    move.b  (a0), d0                                ; 062F4  1010
    not.b   d0                                      ; 062F6  4600
    and.b   $8(a0), d0                              ; 062F8  c0280008
    andi.b  #$4, d0                                 ; 062FC  02000004
    beq.w   loc_062C4                               ; 06300  6700ffc2
    rts                                             ; 06304  4e75

; --------------------------------------------------------------------------------
sub_06306:
    add.w   (a3)+, d0                               ; 06306  d05b
    movea.l d0, a0                                  ; 06308  2040
    move.b  (a2)+, d0                               ; 0630A  101a
loc_0630C:
    ror.b   #$1, d0                                 ; 0630C  e218
    tst.b   d0                                      ; 0630E  4a00
    bpl.b   loc_06322                               ; 06310  6a10
    movea.l a0, a1                                  ; 06312  2248
    move.w  #$a24f, (a0)                            ; 06314  30bca24f
    bsr.w   sub_06470                               ; 06318  61000156
    move.w  #$a24e, (a0)                            ; 0631C  30bca24e
    bra.b   loc_06330                               ; 06320  600e
loc_06322:
    movea.l a0, a1                                  ; 06322  2248
    move.w  #$a200, (a0)                            ; 06324  30bca200
    bsr.w   sub_06470                               ; 06328  61000146
    move.w  #$a200, (a0)                            ; 0632C  30bca200
loc_06330:
    movea.l a1, a0                                  ; 06330  2049
    bsr.w   sub_0647E                               ; 06332  6100014a
    dbra    d1, loc_0630C                           ; 06336  51c9ffd4
    rts                                             ; 0633A  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0633C:
    jsr     sub_03962                               ; 0633C  4eb900003962
    stop    #$2300                                  ; 06342  4e722300
    bsr.w   sub_06390                               ; 06346  61000048
    bsr.w   sub_06352                               ; 0634A  61000006
    bra.w   sub_05AE6                               ; 0634E  6000f796

; --------------------------------------------------------------------------------
sub_06352:
    move.w  #$8220, d2                              ; 06352  343c8220
    lea.l   $1000b2.l, a0                           ; 06356  41f9001000b2
    bsr.b   sub_06384                               ; 0635C  6126
    lea.l   $100d32.l, a0                           ; 0635E  41f900100d32
    bsr.b   sub_06384                               ; 06364  611e
    lea.l   $1000b2.l, a0                           ; 06366  41f9001000b2
    bsr.b   sub_06374                               ; 0636C  6106
    lea.l   $1000fc.l, a0                           ; 0636E  41f9001000fc

; --------------------------------------------------------------------------------
sub_06374:
    move.w  #$19, d1                                ; 06374  323c0019
loc_06378:
    move.w  d2, (a0)                                ; 06378  3082
    lea.l   $80(a0), a0                             ; 0637A  41e80080
    dbra    d1, loc_06378                           ; 0637E  51c9fff8
    rts                                             ; 06382  4e75

; --------------------------------------------------------------------------------
sub_06384:
    move.w  #$25, d1                                ; 06384  323c0025
loc_06388:
    move.w  d2, (a0)+                               ; 06388  30c2
    dbra    d1, loc_06388                           ; 0638A  51c9fffc
    rts                                             ; 0638E  4e75

; --------------------------------------------------------------------------------
sub_06390:
    lea.l   $698a(pc), a1                           ; 06390  43fa05f8
    lea.l   $6986(pc), a3                           ; 06394  47fa05f0
    bsr.w   sub_0643E                               ; 06398  610000a4
    bsr.b   sub_06412                               ; 0639C  6174
    move.w  #$7777, $110e80.l                       ; 0639E  33fc777700110e80
    clr.w   $110e82.l                               ; 063A6  427900110e82
    lea.l   $10023a.l, a1                           ; 063AC  43f90010023a
    move.w  #$8200, d7                              ; 063B2  3e3c8200
    move.w  #$3, d6                                 ; 063B6  3c3c0003
loc_063BA:
    bsr.b   sub_063C6                               ; 063BA  610a
    lea.l   $280(a1), a1                            ; 063BC  43e90280
    dbra    d6, loc_063BA                           ; 063C0  51cefff8
    rts                                             ; 063C4  4e75

; --------------------------------------------------------------------------------
sub_063C6:
    movea.l a1, a0                                  ; 063C6  2049
    move.w  #$9, d5                                 ; 063C8  3a3c0009
loc_063CC:
    move.w  d7, (a0)                                ; 063CC  3087
    move.w  d7, $80(a0)                             ; 063CE  31470080
    move.w  d7, $100(a0)                            ; 063D2  31470100
    move.w  d7, $180(a0)                            ; 063D6  31470180
    move.w  d7, $200(a0)                            ; 063DA  31470200
    move.w  d7, $2(a0)                              ; 063DE  31470002
    move.w  d7, $82(a0)                             ; 063E2  31470082
    move.w  d7, $102(a0)                            ; 063E6  31470102
    move.w  d7, $182(a0)                            ; 063EA  31470182
    move.w  d7, $202(a0)                            ; 063EE  31470202
    move.w  d7, $4(a0)                              ; 063F2  31470004
    move.w  d7, $84(a0)                             ; 063F6  31470084
    move.w  d7, $104(a0)                            ; 063FA  31470104
    move.w  d7, $184(a0)                            ; 063FE  31470184
    move.w  d7, $204(a0)                            ; 06402  31470204
    addq.l  #$6, a0                                 ; 06406  5c88
    addi.w  #$40, d7                                ; 06408  06470040
    dbra    d5, loc_063CC                           ; 0640C  51cdffbe
    rts                                             ; 06410  4e75

; --------------------------------------------------------------------------------
sub_06412:
    lea.l   $140080.l, a0                           ; 06412  41f900140080
    lea.l   $69aa(pc), a1                           ; 06418  43fa0590
    move.w  #$27, d5                                ; 0641C  3a3c0027
loc_06420:
    bsr.b   sub_06428                               ; 06420  6106
    dbra    d5, loc_06420                           ; 06422  51cdfffc
    rts                                             ; 06426  4e75

; --------------------------------------------------------------------------------
sub_06428:
    moveq   #$7, d6                                 ; 06428  7c07
    move.w  (a1)+, d7                               ; 0642A  3e19
loc_0642C:
    move.w  d7, (a0)+                               ; 0642C  30c7
    dbra    d6, loc_0642C                           ; 0642E  51cefffc
    rts                                             ; 06432  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06434:
    move.b  (a0)+, (a1)+                            ; 06434  12d8
    addq.l  #$1, a1                                 ; 06436  5289
    dbra    d0, sub_06434                           ; 06438  51c8fffa
    rts                                             ; 0643C  4e75

; --------------------------------------------------------------------------------
sub_0643E:
    move.l  #$110000, d0                            ; 0643E  203c00110000
    move.w  (a3)+, d0                               ; 06444  301b
    movea.l d0, a0                                  ; 06446  2040

; --------------------------------------------------------------------------------
sub_06448:
    clr.w   d1                                      ; 06448  4241

; --------------------------------------------------------------------------------
sub_0644A:
    move.w  #$a000, d0                              ; 0644A  303ca000
    add.w   d1, d0                                  ; 0644E  d041
loc_06450:
    movea.l a0, a2                                  ; 06450  2448
loc_06452:
    move.b  (a1)+, d0                               ; 06452  1019
    beq.b   loc_06468                               ; 06454  6712
    cmpi.b  #$ff, d0                                ; 06456  0c00ffff
    beq.b   sub_0643E                               ; 0645A  67e2
    cmpi.b  #$fe, d0                                ; 0645C  0c00fffe
    beq.b   loc_0646E                               ; 06460  670c
    move.w  d0, (a0)                                ; 06462  3080
    bsr.b   sub_06470                               ; 06464  610a
    bra.b   loc_06452                               ; 06466  60ea
loc_06468:
    movea.l a2, a0                                  ; 06468  204a
    bsr.b   sub_0647E                               ; 0646A  6112
    bra.b   loc_06450                               ; 0646C  60e2
loc_0646E:
    rts                                             ; 0646E  4e75

; --------------------------------------------------------------------------------
sub_06470:
    addq.w  #$2, a0                                 ; 06470  5448
    rts                                             ; 06472  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06474:
    subq.w  #$2, a0                                 ; 06474  5548
    rts                                             ; 06476  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_06478:
    suba.w  #$80, a0                                ; 06478  90fc0080
    rts                                             ; 0647C  4e75

; --------------------------------------------------------------------------------
sub_0647E:
    adda.w  #$80, a0                                ; 0647E  d0fc0080
    rts                                             ; 06482  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06484
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06494
    dc.w    $4E71,$4E71,$F96A,$F968,$F966,$F87A,$F92C,$F924; 064A4
    dc.w    $F8BA,$F8B2,$FA9E,$FDF4,$F816,$FE7E,$F6A2,$F9C2; 064B4
    dc.w    $F9C6,$FA80,$434F,$4D50,$4C45,$5445,$FE42,$4143; 064C4
    dc.w    $4B55,$5020,$5241,$4D20,$434C,$4541,$5200,$0020; 064D4
    dc.w    $2020,$2020,$4E4F,$0000,$2020,$2020,$2059,$4553; 064E4
    dc.w    $FE20,$2020,$2020,$5445,$5354,$2050,$524F,$4752; 064F4
    dc.w    $414D,$0000,$004D,$454D,$4F52,$5920,$5445,$5354; 06504
    dc.w    $0000,$494E,$5055,$5420,$5445,$5354,$0000,$534F; 06514
    dc.w    $554E,$4420,$5445,$5354,$0000,$432E,$522E,$542E; 06524
    dc.w    $5445,$5354,$0000,$4449,$5020,$5357,$4954,$4348; 06534
    dc.w    $2041,$5353,$4947,$4E4D,$454E,$5453,$0000,$424F; 06544
    dc.w    $4F4B,$4B45,$4550,$494E,$4700,$0042,$4143,$4B55; 06554
    dc.w    $5020,$5241,$4D20,$434C,$4541,$5200,$0045,$5849; 06564
    dc.w    $5400,$0000,$2020,$2053,$454C,$4543,$5420,$4259; 06574
    dc.w    $2053,$5449,$434B,$0000,$2020,$2050,$5553,$4820; 06584
    dc.w    $5445,$5354,$2042,$5554,$544F,$4EFE,$4652,$4545; 06594
    dc.w    $2050,$4C41,$59FE,$2020,$434F,$494E,$2020,$2020; 065A4
    dc.w    $4352,$4544,$4954,$20FE,$0001,$0203,$0405,$1020; 065B4
    dc.w    $3012,$5332,$4534,$1200,$4449,$5020,$5357,$4954; 065C4
    dc.w    $4348,$2041,$5353,$4947,$4E4D,$454E,$5453,$0000; 065D4
    dc.w    $3120,$2020,$3220,$2020,$3320,$2020,$3420,$2020; 065E4
    dc.w    $3520,$2020,$3620,$2020,$3720,$2020,$38FF,$5357; 065F4
    dc.w    $2E31,$0000,$5357,$2E32,$0000,$2E31,$2031,$3233; 06604
    dc.w    $3420,$2043,$4F49,$4E20,$3100,$002E,$3120,$3536; 06614
    dc.w    $3738,$2020,$434F,$494E,$2032,$0000,$2E32,$2031; 06624
    dc.w    $2020,$2020,$2053,$5441,$5254,$2043,$5245,$4449; 06634
    dc.w    $5400,$002E,$3220,$3220,$2020,$2020,$4144,$5645; 06644
    dc.w    $5254,$4953,$4520,$534F,$554E,$4400,$002E,$3220; 06654
    dc.w    $3334,$2020,$2020,$4E55,$4D42,$4552,$204F,$4620; 06664
    dc.w    $504C,$4159,$4552,$2853,$2900,$002E,$3220,$3536; 06674
    dc.w    $2020,$2020,$504C,$4159,$4552,$204D,$4554,$4552; 06684
    dc.w    $0000,$2E32,$2033,$3435,$3620,$2047,$414D,$4520; 06694
    dc.w    $4449,$4646,$4943,$554C,$5459,$0000,$002E,$3220; 066A4
    dc.w    $3738,$2020,$2020,$4E4F,$5420,$5553,$4544,$FE00; 066B4
    dc.w    $0142,$02B4,$0020,$0001,$0001,$0020,$0002,$0102; 066C4
    dc.w    $0024,$000C,$0201,$0028,$0030,$0401,$002C,$003C; 066D4
    dc.w    $0203,$06F6,$31FE,$32FE,$07F2,$4F46,$46FE,$204F; 066E4
    dc.w    $4EFE,$08F6,$32FE,$31FE,$33FE,$35FE,$09F6,$33FE; 066F4
    dc.w    $32FE,$34FE,$35FE,$0AEA,$204E,$4F52,$4D41,$4CFE; 06704
    dc.w    $2048,$4152,$4445,$52FE,$2045,$4153,$4945,$52FE; 06714
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$2020,$2048,$4152,$44FE; 06724
    dc.w    $4841,$5244,$4553,$54FE,$2A2A,$2A2A,$2A2A,$2AFE; 06734
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$2020,$2045,$4153,$59FE; 06744
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$4541,$5349,$4553,$54FE; 06754
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$2A2A,$2A2A,$2A2A,$2AFE; 06764
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$2A2A,$2A2A,$2A2A,$2AFE; 06774
    dc.w    $5350,$4543,$4941,$4CFE,$0011,$0000,$07FF,$0010; 06784
    dc.w    $0000,$7FFF,$0014,$0000,$07FF,$FFFF,$C000,$1FFF; 06794
    dc.w    $2020,$2020,$4D45,$4D4F,$5259,$2054,$4553,$5400; 067A4
    dc.w    $0000,$FE20,$2020,$4649,$5820,$5649,$4445,$4F20; 067B4
    dc.w    $5241,$4D20,$0000,$2020,$2020,$2048,$3135,$0020; 067C4
    dc.w    $2020,$2020,$4831,$3600,$0000,$0000,$FE20,$5343; 067D4
    dc.w    $524F,$4C4C,$2056,$4944,$454F,$2052,$414D,$0000; 067E4
    dc.w    $2020,$2020,$2048,$3133,$0020,$2020,$2020,$4A31; 067F4
    dc.w    $3300,$0000,$0000,$FE20,$2020,$2020,$434F,$4C4F; 06804
    dc.w    $5220,$5241,$4D20,$2020,$0000,$2020,$2020,$204A; 06814
    dc.w    $2039,$0020,$2020,$2020,$4A31,$3000,$0000,$0000; 06824
    dc.w    $FE20,$2020,$2053,$4352,$4154,$4348,$2052,$414D; 06834
    dc.w    $2020,$2000,$0020,$2020,$2020,$4520,$3900,$2020; 06844
    dc.w    $2020,$2045,$3130,$0000,$0000,$00FE,$2050,$5553; 06854
    dc.w    $4820,$5445,$5354,$2054,$4F20,$4558,$4954,$FE20; 06864
    dc.w    $5055,$5348,$2053,$5441,$5254,$2054,$4F20,$5445; 06874
    dc.w    $5354,$0000,$2050,$5553,$4820,$5445,$5354,$2054; 06884
    dc.w    $4F20,$4E45,$5854,$FE00,$024E,$4D45,$4D4F,$5259; 06894
    dc.w    $2054,$4553,$5400,$0000,$2052,$4F4D,$2054,$4553; 068A4
    dc.w    $5400,$00FE,$2041,$2031,$0020,$4120,$32FE,$0000; 068B4
    dc.w    $0000,$0000,$0000,$3031,$3233,$3435,$3637,$3839; 068C4
    dc.w    $4142,$4344,$4546,$014E,$0248,$06C8,$05D8,$02BE; 068D4
    dc.w    $064C,$014E,$494E,$5055,$5420,$5445,$5354,$FF43; 068E4
    dc.w    $4F49,$4E20,$3100,$434F,$494E,$2032,$0054,$4553; 068F4
    dc.w    $5400,$5345,$5256,$4943,$4500,$3150,$2053,$5441; 06904
    dc.w    $5254,$0032,$5020,$5354,$4152,$54FF,$4D41,$4749; 06914
    dc.w    $4300,$4154,$5441,$434B,$004A,$554D,$5000,$0044; 06924
    dc.w    $4F57,$4E00,$5550,$0052,$4947,$4854,$004C,$4546; 06934
    dc.w    $54FF,$3150,$2020,$2020,$2020,$3250,$FE42,$2E47; 06944
    dc.w    $2E4D,$2E20,$4E4F,$2E30,$3000,$0045,$4645,$4354; 06954
    dc.w    $2020,$4E4F,$2E30,$3000,$0056,$4F49,$4345,$2020; 06964
    dc.w    $4E4F,$2E30,$30FF,$534F,$554E,$4420,$5445,$5354; 06974
    dc.w    $FE00,$00CE,$0D44,$432E,$522E,$542E,$5445,$5354; 06984
    dc.w    $FF43,$2E52,$2E54,$2E50,$4F53,$4954,$494F,$4E20; 06994
    dc.w    $4348,$4543,$4BFE,$0666,$0777,$0888,$0999,$0AAA; 069A4
    dc.w    $0BBB,$0CCC,$0DDD,$0EEE,$0FFF,$0006,$0007,$0008; 069B4
    dc.w    $0009,$000A,$000B,$000C,$000D,$000E,$000F,$0060; 069C4
    dc.w    $0070,$0080,$0090,$00A0,$00B0,$00C0,$00D0,$00E0; 069D4
    dc.w    $00F0,$0600,$0700,$0800,$0900,$0A00,$0B00,$0C00; 069E4
    dc.w    $0D00,$0E00,$0F00,$0000,$000F,$00F0,$00FF,$0F00; 069F4
    dc.w    $0F0F,$0FF0,$0FFF,$C0C1,$C2C3,$C4C5,$C6C7,$C8C9; 06A04
    dc.w    $CACB,$CC90,$9192,$9394,$9596,$9798,$999C,$9E9F; 06A14
    dc.w    $A0A1,$A2A3,$A4A5,$A6A7,$A8A9,$AAB0,$B1B2,$B3B4; 06A24
    dc.w    $B5B6,$B7B8,$B9BA,$BBBC,$BDBE,$BF41,$4243,$4445; 06A34
    dc.w    $4647,$4849,$4A4B,$4C4D,$4E4F,$5051,$5253,$5400; 06A44
    dc.w    $4E71,$4E71                                 ; 06A54
