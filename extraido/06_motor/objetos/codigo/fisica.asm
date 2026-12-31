; ====================================================================================================
; Golden Axe (Sega System 16B) - Fisica: velocidade, aceleracao, gravidade e aleatorio
; ROM do 68000: $0458E a $046AF
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
integra_posicao:
    bsr.b   integra_x                               ; 0458E  6104
    bsr.b   integra_z                               ; 04590  6110
    bra.b   integra_y                               ; 04592  601c

; --------------------------------------------------------------------------------
integra_x:
    move.w  $40(a6), d0                             ; 04594  302e0040  vel_x
    ext.l   d0                                      ; 04598  48c0
    lsl.l   #$8, d0                                 ; 0459A  e188
    add.l   d0, $10(a6)                             ; 0459C  d1ae0010  x
    rts                                             ; 045A0  4e75

; --------------------------------------------------------------------------------
integra_z:
    move.w  $46(a6), d0                             ; 045A2  302e0046  vel_z
    ext.l   d0                                      ; 045A6  48c0
    lsl.l   #$8, d0                                 ; 045A8  e188
    add.l   d0, $14(a6)                             ; 045AA  d1ae0014  z
    rts                                             ; 045AE  4e75

; --------------------------------------------------------------------------------
integra_y:
    move.w  $4c(a6), d0                             ; 045B0  302e004c  vel_y
    ext.l   d0                                      ; 045B4  48c0
    lsl.l   #$8, d0                                 ; 045B6  e188
    add.l   d0, $18(a6)                             ; 045B8  d1ae0018  y
    rts                                             ; 045BC  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_045BE:
    bsr.b   acelera_x                               ; 045BE  6104  Leva a velocidade X ate o alvo +$44 com passo +$42.
    bsr.b   acelera_z                               ; 045C0  6116  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    bra.b   sub_045EC                               ; 045C2  6028

; --------------------------------------------------------------------------------
; Leva a velocidade X ate o alvo +$44 com passo +$42.
acelera_x:
    move.w  $40(a6), d0                             ; 045C4  302e0040  vel_x
    move.w  $42(a6), d1                             ; 045C8  322e0042  acel_x
    move.w  $44(a6), d2                             ; 045CC  342e0044  alvo_vel_x
    bsr.b   sub_04600                               ; 045D0  612e
    move.w  d0, $40(a6)                             ; 045D2  3d400040  vel_x
    rts                                             ; 045D6  4e75

; --------------------------------------------------------------------------------
; Leva a velocidade Z ate o alvo +$4A com passo +$48.
acelera_z:
    move.w  $46(a6), d0                             ; 045D8  302e0046  vel_z
    move.w  $48(a6), d1                             ; 045DC  322e0048  acel_z
    move.w  $4a(a6), d2                             ; 045E0  342e004a  alvo_vel_z
    bsr.b   sub_04600                               ; 045E4  611a
    move.w  d0, $46(a6)                             ; 045E6  3d400046  vel_z
    rts                                             ; 045EA  4e75

; --------------------------------------------------------------------------------
sub_045EC:
    move.w  $4c(a6), d0                             ; 045EC  302e004c  vel_y
    move.w  $4e(a6), d1                             ; 045F0  322e004e
    move.w  $50(a6), d2                             ; 045F4  342e0050
    bsr.b   sub_04600                               ; 045F8  6106
    move.w  d0, $4c(a6)                             ; 045FA  3d40004c  vel_y
    rts                                             ; 045FE  4e75

; --------------------------------------------------------------------------------
sub_04600:
    addi.w  #$4000, d0                              ; 04600  06404000
    addi.w  #$4000, d2                              ; 04604  06424000
    cmp.w   d0, d2                                  ; 04608  b440
    beq.b   loc_04620                               ; 0460A  6714
    bcc.b   loc_04618                               ; 0460C  640a
    sub.w   d1, d0                                  ; 0460E  9041
    cmp.w   d2, d0                                  ; 04610  b042
    bcc.b   loc_04620                               ; 04612  640c
    move.w  d2, d0                                  ; 04614  3002
    bra.b   loc_04620                               ; 04616  6008
loc_04618:
    add.w   d1, d0                                  ; 04618  d041
    cmp.w   d0, d2                                  ; 0461A  b440
    bcc.b   loc_04620                               ; 0461C  6402
    move.w  d2, d0                                  ; 0461E  3002
loc_04620:
    subi.w  #$4000, d0                              ; 04620  04404000
    rts                                             ; 04624  4e75

; --------------------------------------------------------------------------------
; Soma $40 a velocidade Y, com teto em $800.
gravidade:
    move.w  $4c(a6), d0                             ; 04626  302e004c  vel_y
    add.w   #$40, d0                                ; 0462A  d07c0040
    bmi.b   loc_0463A                               ; 0462E  6b0a
    cmpi.w  #$800, d0                               ; 04630  0c400800
    bcs.b   loc_0463A                               ; 04634  6504
    move.w  #$800, d0                               ; 04636  303c0800
loc_0463A:
    move.w  d0, $4c(a6)                             ; 0463A  3d40004c  vel_y
    rts                                             ; 0463E  4e75

; --------------------------------------------------------------------------------
; Soma $10 a velocidade Y, com teto em $200.
gravidade_leve:
    move.w  $4c(a6), d0                             ; 04640  302e004c  vel_y
    add.w   #$10, d0                                ; 04644  d07c0010
    bmi.b   loc_04654                               ; 04648  6b0a
    cmpi.w  #$200, d0                               ; 0464A  0c400200
    bcs.b   loc_04654                               ; 0464E  6504
    move.w  #$200, d0                               ; 04650  303c0200
loc_04654:
    move.w  d0, $4c(a6)                             ; 04654  3d40004c  vel_y
    rts                                             ; 04658  4e75

; --------------------------------------------------------------------------------
; Gerador pseudoaleatorio.
aleatorio:
    move.l  $ec14.w, d1                             ; 0465A  2238ec14
    bne.b   loc_04666                               ; 0465E  6606
    move.l  #$2a6d365a, d1                          ; 04660  223c2a6d365a
loc_04666:
    move.l  d1, d0                                  ; 04666  2001
    asl.l   #$2, d1                                 ; 04668  e581
    add.l   d0, d1                                  ; 0466A  d280
    asl.l   #$3, d1                                 ; 0466C  e781
    add.l   d0, d1                                  ; 0466E  d280
    move.w  d1, d0                                  ; 04670  3001
    swap    d1                                      ; 04672  4841
    add.w   d1, d0                                  ; 04674  d041
    move.w  d0, d1                                  ; 04676  3200
    swap    d1                                      ; 04678  4841
    move.l  d1, $ec14.w                             ; 0467A  21c1ec14
    rts                                             ; 0467E  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_04680:
    lea.l   $10000.l, a0                            ; 04680  41f900010000
    move.w  $ec2a.w, d0                             ; 04686  3038ec2a  contador_de_quadros
    moveq   #$0, d1                                 ; 0468A  7200
    move.b  $8(a6), d1                              ; 0468C  122e0008  numero_do_slot
    lsl.w   #$8, d1                                 ; 04690  e149
    add.w   d0, d1                                  ; 04692  d240
    add.w   d1, d1                                  ; 04694  d241
    move.w  (a0, d1.w), d0                          ; 04696  30301000
    rts                                             ; 0469A  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0469C
    dc.w    $4E71,$4E71                                 ; 046AC
