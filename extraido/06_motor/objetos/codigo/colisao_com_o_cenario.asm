; ====================================================================================================
; Golden Axe (Sega System 16B) - Colisao com o mapa de alturas do cenario
; ROM do 68000: $0C42C a $0C65F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Compara com o mapa de alturas.
colisao_cenario:
    move.b  $58(a6), $5a(a6)                        ; 0C42C  1d6e0058005a  colisao
    move.b  $5b(a6), $58(a6)                        ; 0C432  1d6e005b0058  colisao
    move.w  $54(a6), $56(a6)                        ; 0C438  3d6e00540056  altura_do_chao
    clr.w   $66(a6)                                 ; 0C43E  426e0066  altura_do_degrau
loc_0C442:
    move.b  $52(a6), d0                             ; 0C442  102e0052
    ext.w   d0                                      ; 0C446  4880
    add.w   $1c(a6), d0                             ; 0C448  d06e001c
    move.b  $53(a6), d2                             ; 0C44C  142e0053
    ext.w   d2                                      ; 0C450  4882
    add.w   $1c(a6), d2                             ; 0C452  d46e001c
    move.w  $14(a6), d1                             ; 0C456  322e0014  z
    bsr.b   sub_0C4B2                               ; 0C45A  6156
    cmp.w   $18(a6), d1                             ; 0C45C  b26e0018  y
    bhi.w   colisao_paredes                         ; 0C460  6200009a
    cmp.w   $56(a6), d1                             ; 0C464  b26e0056
    bcc.w   colisao_paredes                         ; 0C468  64000092
    move.w  $14(a6), d0                             ; 0C46C  302e0014  z
    cmp.w   $1e(a6), d0                             ; 0C470  b06e001e
    bcs.b   loc_0C494                               ; 0C474  651e
    andi.w  #$fff8, d0                              ; 0C476  0240fff8
    subq.w  #$1, d0                                 ; 0C47A  5340
    move.w  d0, $14(a6)                             ; 0C47C  3d400014  z
    clr.w   $46(a6)                                 ; 0C480  426e0046  vel_z
    bset.b  #$2, $58(a6)                            ; 0C484  08ee00020058  colisao
    bra.b   loc_0C442                               ; 0C48A  60b6

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0C48C:
    bset.b  #$6, $58(a6)                            ; 0C48C  08ee00060058  colisao
    bra.b   colisao_paredes                         ; 0C492  6068
loc_0C494:
    andi.w  #$fff8, d0                              ; 0C494  0240fff8
    addq.w  #$8, d0                                 ; 0C498  5040
    move.w  d0, $14(a6)                             ; 0C49A  3d400014  z
    clr.w   $46(a6)                                 ; 0C49E  426e0046  vel_z
    bset.b  #$3, $58(a6)                            ; 0C4A2  08ee00030058  colisao
    bra.b   loc_0C442                               ; 0C4A8  6098

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0C4AA:
    bset.b  #$3, $58(a6)                            ; 0C4AA  08ee00030058  colisao
    bra.b   colisao_paredes                         ; 0C4B0  604a

; --------------------------------------------------------------------------------
sub_0C4B2:
    lea.l   $10c000.l, a0                           ; 0C4B2  41f90010c000
    movea.l a0, a1                                  ; 0C4B8  2248
    subi.w  #$1000, d0                              ; 0C4BA  04401000
    andi.w  #$3ff8, d0                              ; 0C4BE  02403ff8
    lsl.w   #$3, d0                                 ; 0C4C2  e748
    subi.w  #$1000, d2                              ; 0C4C4  04421000
    andi.w  #$3ff8, d2                              ; 0C4C8  02423ff8
    lsl.w   #$3, d2                                 ; 0C4CC  e74a
    subi.w  #$f80, d1                               ; 0C4CE  04410f80
    andi.w  #$1f8, d1                               ; 0C4D2  024101f8
    lsr.w   #$3, d1                                 ; 0C4D6  e649
    adda.w  d0, a0                                  ; 0C4D8  d0c0
    adda.w  d1, a0                                  ; 0C4DA  d0c1
    adda.w  d1, a1                                  ; 0C4DC  d2c1
    adda.w  d2, a1                                  ; 0C4DE  d2c2
    move.w  #$ff, d1                                ; 0C4E0  323c00ff
loc_0C4E4:
    cmp.b   (a0), d1                                ; 0C4E4  b210
    bcs.b   loc_0C4EA                               ; 0C4E6  6502
    move.b  (a0), d1                                ; 0C4E8  1210
loc_0C4EA:
    cmpa.l  a0, a1                                  ; 0C4EA  b3c8
    beq.b   loc_0C4F4                               ; 0C4EC  6706
    adda.w  #$40, a0                                ; 0C4EE  d0fc0040
    bra.b   loc_0C4E4                               ; 0C4F2  60f0
loc_0C4F4:
    lsl.w   #$3, d1                                 ; 0C4F4  e749
    addi.w  #$e00, d1                               ; 0C4F6  06410e00
    rts                                             ; 0C4FA  4e75

; --------------------------------------------------------------------------------
; Para em X quando o degrau e alto.
colisao_paredes:
    move.b  $52(a6), d0                             ; 0C4FC  102e0052
    ext.w   d0                                      ; 0C500  4880
    add.w   $10(a6), d0                             ; 0C502  d06e0010  x
    move.b  $53(a6), d2                             ; 0C506  142e0053
    ext.w   d2                                      ; 0C50A  4882
    add.w   $10(a6), d2                             ; 0C50C  d46e0010  x
    move.w  $14(a6), d1                             ; 0C510  322e0014  z
    bsr.b   sub_0C4B2                               ; 0C514  619c
    cmp.w   $18(a6), d1                             ; 0C516  b26e0018  y
    bhi.b   loc_0C594                               ; 0C51A  6278
    cmp.w   $56(a6), d1                             ; 0C51C  b26e0056
    bcc.b   loc_0C586                               ; 0C520  6464
    move.w  $56(a6), d0                             ; 0C522  302e0056
    sub.w   d1, d0                                  ; 0C526  9041
    move.w  d0, $66(a6)                             ; 0C528  3d400066  altura_do_degrau
    move.w  $10(a6), d0                             ; 0C52C  302e0010  x
    cmp.w   $1c(a6), d0                             ; 0C530  b06e001c
    bcs.b   loc_0C55E                               ; 0C534  6528
    move.b  $52(a6), d1                             ; 0C536  122e0052
    ext.w   d1                                      ; 0C53A  4881
    add.w   d0, d1                                  ; 0C53C  d240
    andi.w  #$7, d1                                 ; 0C53E  02410007
    addq.w  #$1, d1                                 ; 0C542  5241
    sub.w   d1, d0                                  ; 0C544  9041
    move.w  d0, $10(a6)                             ; 0C546  3d400010  x
    clr.w   $40(a6)                                 ; 0C54A  426e0040  vel_x
    bset.b  #$6, $58(a6)                            ; 0C54E  08ee00060058  colisao
    bra.b   colisao_paredes                         ; 0C554  60a6

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0C556:
    bset.b  #$6, $58(a6)                            ; 0C556  08ee00060058  colisao
    bra.b   loc_0C586                               ; 0C55C  6028
loc_0C55E:
    move.b  $53(a6), d1                             ; 0C55E  122e0053
    ext.w   d1                                      ; 0C562  4881
    add.w   d0, d1                                  ; 0C564  d240
    andi.w  #$7, d1                                 ; 0C566  02410007
    subq.w  #$8, d1                                 ; 0C56A  5141
    sub.w   d1, d0                                  ; 0C56C  9041
    move.w  d0, $10(a6)                             ; 0C56E  3d400010  x
    clr.w   $40(a6)                                 ; 0C572  426e0040  vel_x
    bset.b  #$7, $58(a6)                            ; 0C576  08ee00070058  colisao
    bra.w   colisao_paredes                         ; 0C57C  6000ff7e
    dc.w    $08EE,$0007,$0058                           ; 0C580
loc_0C586:
    move.w  d1, $18(a6)                             ; 0C586  3d410018  y
    bset.b  #$4, $58(a6)                            ; 0C58A  08ee00040058  colisao
    clr.w   $4c(a6)                                 ; 0C590  426e004c  vel_y
loc_0C594:
    move.w  d1, $54(a6)                             ; 0C594  3d410054  altura_do_chao
    rts                                             ; 0C598  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0C59A:
    lea.l   $100000.l, a0                           ; 0C59A  41f900100000
    lea.l   $108000.l, a1                           ; 0C5A0  43f900108000
    moveq   #$0, d0                                 ; 0C5A6  7000
    move.b  $ed4a.w, d0                             ; 0C5A8  1038ed4a  fase
    mulu.w  #$6000, d0                              ; 0C5AC  c0fc6000
    andi.w  #$7000, d0                              ; 0C5B0  02407000
    moveq   #$0, d1                                 ; 0C5B4  7200
    move.w  #$17ff, d2                              ; 0C5B6  343c17ff
loc_0C5BA:
    move.l  d1, (a0, d0.w)                          ; 0C5BA  21810000
    move.l  d1, (a1, d0.w)                          ; 0C5BE  23810000
    addq.w  #$4, d0                                 ; 0C5C2  5840
    andi.w  #$7ffc, d0                              ; 0C5C4  02407ffc
    dbra    d2, loc_0C5BA                           ; 0C5C8  51cafff0
    rts                                             ; 0C5CC  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0C5CE:
    lea.l   $cce6.l, a0                             ; 0C5CE  41f90000cce6
    moveq   #$0, d0                                 ; 0C5D4  7000
    move.b  $ed4a.w, d0                             ; 0C5D6  1038ed4a  fase
    add.w   d0, d0                                  ; 0C5DA  d040
    add.w   d0, d0                                  ; 0C5DC  d040
    movea.l (a0, d0.w), a0                          ; 0C5DE  20700000
    lea.l   $100000.l, a2                           ; 0C5E2  45f900100000
    movea.l a2, a1                                  ; 0C5E8  224a
    moveq   #$3, d5                                 ; 0C5EA  7a03
loc_0C5EC:
    movea.l a2, a1                                  ; 0C5EC  224a
    moveq   #$3f, d4                                ; 0C5EE  783f
loc_0C5F0:
    moveq   #$f, d3                                 ; 0C5F0  760f
    moveq   #$0, d2                                 ; 0C5F2  7400
loc_0C5F4:
    bsr.b   sub_0C62A                               ; 0C5F4  6134
    bcs.b   loc_0C604                               ; 0C5F6  650c
    addi.w  #$80, d1                                ; 0C5F8  06410080
    andi.w  #$1ffe, d1                              ; 0C5FC  02411ffe
    move.w  d0, (a1, d1.w)                          ; 0C600  33801000
loc_0C604:
    addi.w  #$100, d2                               ; 0C604  06420100
    bsr.b   sub_0C62A                               ; 0C608  6120
    addi.w  #$80, d2                                ; 0C60A  06420080
    dbra    d3, loc_0C5F4                           ; 0C60E  51cbffe4
    addq.w  #$2, a1                                 ; 0C612  5449
    dbra    d4, loc_0C5F0                           ; 0C614  51ccffda
    move.l  a2, d0                                  ; 0C618  200a
    addi.w  #$2000, d0                              ; 0C61A  06402000
    andi.w  #$7000, d0                              ; 0C61E  02407000
    movea.l d0, a2                                  ; 0C622  2440
    dbra    d5, loc_0C5EC                           ; 0C624  51cdffc6
    rts                                             ; 0C628  4e75

; --------------------------------------------------------------------------------
sub_0C62A:
    moveq   #$0, d0                                 ; 0C62A  7000
    move.b  (a0)+, d0                               ; 0C62C  1018
    lsl.w   #$3, d0                                 ; 0C62E  e748
    addi.w  #$e00, d0                               ; 0C630  06400e00
    cmpi.w  #$1000, d0                              ; 0C634  0c401000
    bcs.b   loc_0C65E                               ; 0C638  6524
    move.w  d0, d1                                  ; 0C63A  3200
    lsr.b   #$4, d0                                 ; 0C63C  e808
    andi.w  #$f, d0                                 ; 0C63E  0240000f
    cmpi.w  #$a, d0                                 ; 0C642  0c40000a
    bcs.b   loc_0C64A                               ; 0C646  6502
    addq.w  #$7, d0                                 ; 0C648  5e40
loc_0C64A:
    addi.w  #$30, d0                                ; 0C64A  06400030
    lsl.w   #$4, d1                                 ; 0C64E  e949
    add.w   d2, d1                                  ; 0C650  d242
    andi.w  #$1ffe, d1                              ; 0C652  02411ffe
    move.w  d0, (a1, d1.w)                          ; 0C656  33801000
    move.w  #$0, ccr                                ; 0C65A  44fc0000
loc_0C65E:
    rts                                             ; 0C65E  4e75
