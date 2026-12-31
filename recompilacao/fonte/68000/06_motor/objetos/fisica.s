* Golden Axe (Sega System 16B): Fisica: velocidade, aceleracao, gravidade e aleatorio
* $0458E a $046AF

* Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
integra_posicao:
    bsr.b   integra_x                                   ; 0458E
    bsr.b   integra_z                                   ; 04590
    bra.b   integra_y                                   ; 04592

integra_x:
    move.w  $40(a6),d0                                  ; 04594 vel_x
    ext.l   d0                                          ; 04598
    lsl.l   #$8,d0                                      ; 0459A
    add.l   d0,$10(a6)                                  ; 0459C x
    rts                                                 ; 045A0

integra_z:
    move.w  $46(a6),d0                                  ; 045A2 vel_z
    ext.l   d0                                          ; 045A6
    lsl.l   #$8,d0                                      ; 045A8
    add.l   d0,$14(a6)                                  ; 045AA z
    rts                                                 ; 045AE

integra_y:
    move.w  $4c(a6),d0                                  ; 045B0 vel_y
    ext.l   d0                                          ; 045B4
    lsl.l   #$8,d0                                      ; 045B6
    add.l   d0,$18(a6)                                  ; 045B8 y
    rts                                                 ; 045BC

sub_045BE:
    bsr.b   acelera_x                                   ; 045BE Leva a velocidade X ate o alvo +$44 com passo +$42.
    bsr.b   acelera_z                                   ; 045C0 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    bra.b   sub_045EC                                   ; 045C2

* Leva a velocidade X ate o alvo +$44 com passo +$42.
acelera_x:
    move.w  $40(a6),d0                                  ; 045C4 vel_x
    move.w  $42(a6),d1                                  ; 045C8 acel_x
    move.w  $44(a6),d2                                  ; 045CC alvo_vel_x
    bsr.b   sub_04600                                   ; 045D0
    move.w  d0,$40(a6)                                  ; 045D2 vel_x
    rts                                                 ; 045D6

* Leva a velocidade Z ate o alvo +$4A com passo +$48.
acelera_z:
    move.w  $46(a6),d0                                  ; 045D8 vel_z
    move.w  $48(a6),d1                                  ; 045DC acel_z
    move.w  $4a(a6),d2                                  ; 045E0 alvo_vel_z
    bsr.b   sub_04600                                   ; 045E4
    move.w  d0,$46(a6)                                  ; 045E6 vel_z
    rts                                                 ; 045EA

sub_045EC:
    move.w  $4c(a6),d0                                  ; 045EC vel_y
    move.w  $4e(a6),d1                                  ; 045F0
    move.w  $50(a6),d2                                  ; 045F4
    bsr.b   sub_04600                                   ; 045F8
    move.w  d0,$4c(a6)                                  ; 045FA vel_y
    rts                                                 ; 045FE

sub_04600:
    addi.w  #$4000,d0                                   ; 04600
    addi.w  #$4000,d2                                   ; 04604
    cmp.w   d0,d2                                       ; 04608
    beq.b   loc_04620                                   ; 0460A
    bcc.b   loc_04618                                   ; 0460C
    sub.w   d1,d0                                       ; 0460E
    cmp.w   d2,d0                                       ; 04610
    bcc.b   loc_04620                                   ; 04612
    move.w  d2,d0                                       ; 04614
    bra.b   loc_04620                                   ; 04616
loc_04618:
    add.w   d1,d0                                       ; 04618
    cmp.w   d0,d2                                       ; 0461A
    bcc.b   loc_04620                                   ; 0461C
    move.w  d2,d0                                       ; 0461E
loc_04620:
    subi.w  #$4000,d0                                   ; 04620
    rts                                                 ; 04624

* Soma $40 a velocidade Y, com teto em $800.
gravidade:
    move.w  $4c(a6),d0                                  ; 04626 vel_y
    dc.w    $D07C,$0040                                 ; 0462A add.w #$40, d0
    bmi.b   loc_0463A                                   ; 0462E
    cmpi.w  #$800,d0                                    ; 04630
    bcs.b   loc_0463A                                   ; 04634
    move.w  #$800,d0                                    ; 04636
loc_0463A:
    move.w  d0,$4c(a6)                                  ; 0463A vel_y
    rts                                                 ; 0463E

* Soma $10 a velocidade Y, com teto em $200.
gravidade_leve:
    move.w  $4c(a6),d0                                  ; 04640 vel_y
    dc.w    $D07C,$0010                                 ; 04644 add.w #$10, d0
    bmi.b   loc_04654                                   ; 04648
    cmpi.w  #$200,d0                                    ; 0464A
    bcs.b   loc_04654                                   ; 0464E
    move.w  #$200,d0                                    ; 04650
loc_04654:
    move.w  d0,$4c(a6)                                  ; 04654 vel_y
    rts                                                 ; 04658

* Gerador pseudoaleatorio.
aleatorio:
    move.l  $ec14.w,d1                                  ; 0465A
    bne.b   loc_04666                                   ; 0465E
    move.l  #$2a6d365a,d1                               ; 04660
loc_04666:
    move.l  d1,d0                                       ; 04666
    asl.l   #$2,d1                                      ; 04668
    add.l   d0,d1                                       ; 0466A
    asl.l   #$3,d1                                      ; 0466C
    add.l   d0,d1                                       ; 0466E
    move.w  d1,d0                                       ; 04670
    swap    d1                                          ; 04672
    add.w   d1,d0                                       ; 04674
    move.w  d0,d1                                       ; 04676
    swap    d1                                          ; 04678
    move.l  d1,$ec14.w                                  ; 0467A
    rts                                                 ; 0467E
    lea.l   loc_10000.l,a0                              ; 04680
    move.w  $ec2a.w,d0                                  ; 04686 contador_de_quadros
    moveq   #$0,d1                                      ; 0468A
    move.b  $8(a6),d1                                   ; 0468C numero_do_slot
    lsl.w   #$8,d1                                      ; 04690
    add.w   d0,d1                                       ; 04692
    add.w   d1,d1                                       ; 04694
    move.w  (a0,d1.w),d0                                ; 04696
    rts                                                 ; 0469A
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0469C
    dc.w    $4E71,$4E71                                 ; 046AC
