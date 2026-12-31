* Golden Axe (Sega System 16B): Titulo: letras que voam, espada e sangue
* $053D8 a $05977

* Cria os objetos do titulo.
prepara_titulo:
    move.w  #$747,$ec22.w                               ; 053D8
    move.w  #$bcf,$ec24.w                               ; 053DE
    moveq   #$0,d0                                      ; 053E4
    move.w  d0,$ec2a.w                                  ; 053E6 contador_de_quadros
    move.b  d0,$ec2c.w                                  ; 053EA
    move.b  #$3,$ec95.w                                 ; 053EE banco_de_tiles
    move.w  #$1100,$ecf4.w                              ; 053F4
    move.w  #$2222,$ecf6.w                              ; 053FA
    move.w  #$1000,$ed32.w                              ; 05400 camera_x
    move.w  #$1000,$ed36.w                              ; 05406
    move.w  #$190,$ece8.w                               ; 0540C
    move.w  d0,$ecea.w                                  ; 05412
    move.w  d0,$ed28.w                                  ; 05416
    move.w  d0,$ed2c.w                                  ; 0541A
    move.w  d0,$ed20.w                                  ; 0541E
    move.w  d0,$ed24.w                                  ; 05422
    move.w  #$c0,$ece2.w                                ; 05426
    move.w  #$c0,$ece4.w                                ; 0542C
    lea.l   loc_058F8(pc),a0                            ; 05432
    lea.l   $140010.l,a1                                ; 05436
    moveq   #$17,d0                                     ; 0543C
loc_0543E:
    move.w  (a0)+,(a1)+                                 ; 0543E
    dbra    d0,loc_0543E                                ; 05440
    lea.l   loc_058E8(pc),a0                            ; 05444
    lea.l   $140720.l,a1                                ; 05448
    moveq   #$7,d0                                      ; 0544E
loc_05450:
    move.w  (a0),$10(a1)                                ; 05450
    move.w  (a0)+,(a1)+                                 ; 05454
    dbra    d0,loc_05450                                ; 05456
    lea.l   loc_64396.l,a0                              ; 0545A
    bsr.w   sub_0586A                                   ; 05460
    bsr.w   sub_0586A                                   ; 05464
    bsr.w   sub_0586A                                   ; 05468
    bsr.w   sub_0586A                                   ; 0546C
    lea.l   $c000.w,a6                                  ; 05470 objetos
    lea.l   loc_058C4(pc),a2                            ; 05474
    moveq   #$0,d6                                      ; 05478
    moveq   #$8,d7                                      ; 0547A
loc_0547C:
    move.w  #$8000,$0.w(a6)                             ; 0547C flags
    lea.l   letra_do_titulo_a(pc),a0                    ; 05482 letra_do_titulo_a
    move.l  a0,$2(a6)                                   ; 05486 manipulador
    move.w  (a2)+,$6(a6)                                ; 0548A quadro
    move.b  #$81,$b(a6)                                 ; 0548E paleta
    move.b  #$81,$d(a6)                                 ; 05494
    move.b  #$2,$9(a6)                                  ; 0549A ordem_de_desenho
    move.b  d6,$22(a6)                                  ; 054A0 estado
    jsr     aloca_paleta.l                              ; 054A4 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.w  (a2)+,$46(a6)                               ; 054AA vel_z
    move.w  #$58,d0                                     ; 054AE
    move.w  #$0,d1                                      ; 054B2
    move.w  #$1168,d2                                   ; 054B6
    move.w  #$1000,d3                                   ; 054BA
    move.w  #$10d0,d4                                   ; 054BE
    jsr     sub_0799A.l                                 ; 054C2
    move.w  $64(a6),d2                                  ; 054C8 espera
    sub.w   $2c(a6),d2                                  ; 054CC x_base
    asl.w   #$4,d2                                      ; 054D0
    move.w  d2,$40(a6)                                  ; 054D2 vel_x
    move.w  #$47,$58(a6)                                ; 054D6 colisao
    move.w  d6,d1                                       ; 054DC
    move.w  #$39,d0                                     ; 054DE
loc_054E2:
    add.w   d0,$58(a6)                                  ; 054E2 colisao
    dbra    d1,loc_054E2                                ; 054E6
    lea.l   $80(a6),a6                                  ; 054EA objeto_acoplado
    addq.w  #$1,d6                                      ; 054EE
    dbra    d7,loc_0547C                                ; 054F0
    move.w  #$8000,$0.w(a6)                             ; 054F4 flags
    lea.l   sombra_do_titulo(pc),a0                     ; 054FA sombra_do_titulo
    move.l  a0,$2(a6)                                   ; 054FE manipulador
    move.w  #$0,$6(a6)                                  ; 05502 quadro
    move.b  #$1,$b(a6)                                  ; 05508 paleta
    move.w  #$10a1,$10(a6)                              ; 0550E x
    move.w  #$1000,$14(a6)                              ; 05514 z
    move.w  #$10a1,$18(a6)                              ; 0551A y
    jsr     aloca_paleta.l                              ; 05520 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.w  #$f800,$4c(a6)                              ; 05526 vel_y
    move.w  #$20,$4e(a6)                                ; 0552C
    move.w  #$80,$50(a6)                                ; 05532
    move.l  #$140720,$38(a6)                            ; 05538 registro_de_ia
    lea.l   $70(a6),a1                                  ; 05540 energia
    lea.l   loc_058E8(pc),a0                            ; 05544
    moveq   #$7,d0                                      ; 05548
loc_0554A:
    move.w  (a0)+,(a1)+                                 ; 0554A
    dbra    d0,loc_0554A                                ; 0554C
    lea.l   $80(a6),a6                                  ; 05550 objeto_acoplado
    addq.w  #$1,d6                                      ; 05554
    lea.l   sangue_do_titulo(pc),a0                     ; 05556 sangue_do_titulo
    move.w  #$3bf,d0                                    ; 0555A
    move.b  #$48,d1                                     ; 0555E
    bsr.w   sub_055D2                                   ; 05562
    move.b  #$20,$e(a6)                                 ; 05566
    move.w  #$10a3,$10(a6)                              ; 0556C x
    move.w  #$1000,$14(a6)                              ; 05572 z
    move.w  #$1030,$18(a6)                              ; 05578 y
    rts                                                 ; 0557E

* Laco do titulo.
laco_do_titulo:
    lea.l   $c480.w,a2                                  ; 05580
    cmpi.w  #$1,-$56(a2)                                ; 05584
    bcs.b   loc_055D0                                   ; 0558A
    cmpi.w  #$19,-$56(a2)                               ; 0558C
    bcc.b   loc_055D0                                   ; 05592
    bchg.b  #$0,$40(a2)                                 ; 05594
    beq.b   loc_055D0                                   ; 0559A
    lea.l   $70(a2),a0                                  ; 0559C
    movea.l $38(a2),a1                                  ; 055A0
    moveq   #$7,d7                                      ; 055A4
loc_055A6:
    move.w  (a0),d0                                     ; 055A6
    bchg.b  #$e,d0                                      ; 055A8
    beq.b   loc_055B2                                   ; 055AC
    subi.w  #$100,d0                                    ; 055AE
loc_055B2:
    bchg.b  #$d,d0                                      ; 055B2
    beq.b   loc_055BC                                   ; 055B6
    subi.w  #$10,d0                                     ; 055B8
loc_055BC:
    bchg.b  #$c,d0                                      ; 055BC
    beq.b   loc_055C4                                   ; 055C0
    subq.w  #$1,d0                                      ; 055C2
loc_055C4:
    move.w  d0,(a0)+                                    ; 055C4
    move.w  d0,$10(a1)                                  ; 055C6
    move.w  d0,(a1)+                                    ; 055CA
    dbra    d7,loc_055A6                                ; 055CC
loc_055D0:
    rts                                                 ; 055D0

sub_055D2:
    move.w  #$8000,$0.w(a6)                             ; 055D2 flags
    move.l  a0,$2(a6)                                   ; 055D8 manipulador
    move.w  d0,$6(a6)                                   ; 055DC quadro
    move.b  d1,$b(a6)                                   ; 055E0 paleta
    move.b  #$81,$d(a6)                                 ; 055E4
    move.b  #$2,$9(a6)                                  ; 055EA ordem_de_desenho
    move.b  d6,$22(a6)                                  ; 055F0 estado
    jmp     aloca_paleta.l                              ; 055F4

* Manipulador de objeto.
letra_do_titulo_a:
    move.w  #$8,d0                                      ; 055FA
    move.w  #$8,d2                                      ; 055FE
    move.w  #$80,d3                                     ; 05602
    move.w  $68(a6),d4                                  ; 05606 caixa
    jsr     sub_0796C.l                                 ; 0560A
    bgt.w   loc_0580A                                   ; 05610
    blt.b   loc_0562A                                   ; 05614
    move.w  $58(a6),d0                                  ; 05616 colisao
    addq.w  #$8,d0                                      ; 0561A
    not.b   d0                                          ; 0561C
    lsr.b   #$2,d0                                      ; 0561E
    move.b  d0,$e(a6)                                   ; 05620
    jmp     desenha_centro.l                            ; 05624
loc_0562A:
    clr.w   $5e(a6)                                     ; 0562A
    clr.w   $56(a6)                                     ; 0562E
    move.w  #$10a0,$64(a6)                              ; 05632 espera
    move.w  #$18,$58(a6)                                ; 05638 colisao
    move.w  #$100,$5c(a6)                               ; 0563E
    move.w  #$8,$62(a6)                                 ; 05644
    move.w  #$a0,$52(a6)                                ; 0564A
    lea.l   letra_do_titulo_b(pc),a0                    ; 05650 letra_do_titulo_b
    move.l  a0,$2(a6)                                   ; 05654 manipulador

* Manipulador de objeto.
letra_do_titulo_b:
    cmpi.w  #$88,$52(a6)                                ; 05658
    beq.b   loc_05664                                   ; 0565E
    subq.w  #$1,$52(a6)                                 ; 05660
loc_05664:
    cmpi.w  #$400,$5c(a6)                               ; 05664
    beq.b   loc_056A0                                   ; 0566A
    jsr     sub_07B1A.l                                 ; 0566C
    move.b  #$2,$9(a6)                                  ; 05672 ordem_de_desenho
    move.w  $5c(a6),d0                                  ; 05678
    btst.b  #$8,d0                                      ; 0567C
    beq.b   loc_05688                                   ; 05680
    move.b  #$1,$9(a6)                                  ; 05682 ordem_de_desenho
loc_05688:
    dc.w    $907C,$0080                                 ; 05688 sub.w #$80, d0
    btst.b  #$8,d0                                      ; 0568C
    beq.b   loc_05694                                   ; 05690
    not.b   d0                                          ; 05692
loc_05694:
    lsr.b   #$3,d0                                      ; 05694
    move.b  d0,$e(a6)                                   ; 05696
    jmp     desenha_centro.l                            ; 0569A
loc_056A0:
    move.w  #$9a,d0                                     ; 056A0
    move.w  $46(a6),d1                                  ; 056A4 vel_z
    move.w  $10(a6),d2                                  ; 056A8 x
    move.w  $14(a6),d3                                  ; 056AC z
    move.w  $18(a6),d4                                  ; 056B0 y
    jsr     sub_0799A.l                                 ; 056B4
    move.w  $64(a6),d2                                  ; 056BA espera
    sub.w   $2c(a6),d2                                  ; 056BE x_base
    asl.w   #$4,d2                                      ; 056C2
    move.w  d2,$40(a6)                                  ; 056C4 vel_x
    clr.w   $58(a6)                                     ; 056C8 colisao
    lea.l   letra_do_titulo_c(pc),a0                    ; 056CC letra_do_titulo_c
    move.l  a0,$2(a6)                                   ; 056D0 manipulador

* Manipulador de objeto.
letra_do_titulo_c:
    bchg.b  #$0,$48(a6)                                 ; 056D4 acel_z
    bne.b   loc_056EE                                   ; 056DA
    addq.b  #$1,$e(a6)                                  ; 056DC
    cmpi.b  #$17,$e(a6)                                 ; 056E0
    bcs.b   loc_056EE                                   ; 056E6
    move.b  #$17,$e(a6)                                 ; 056E8
loc_056EE:
    move.w  #$8,d0                                      ; 056EE
    move.w  #$ff88,d2                                   ; 056F2
    move.w  #$0,d3                                      ; 056F6
    move.w  $6e(a6),d4                                  ; 056FA
    jsr     sub_0796C.l                                 ; 056FE
    blt.b   loc_0570C                                   ; 05704
    jmp     desenha_centro.l                            ; 05706
loc_0570C:
    move.b  #$12,$b(a6)                                 ; 0570C paleta
    jsr     libera_paleta.l                             ; 05712 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 05718 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   letra_do_titulo_d(pc),a0                    ; 0571E letra_do_titulo_d
    move.l  a0,$2(a6)                                   ; 05722 manipulador
    bra.b   loc_05782                                   ; 05726

* Manipulador de objeto.
letra_do_titulo_d:
    addq.w  #$1,$2a(a6)                                 ; 05728
    cmpi.w  #$2,$2a(a6)                                 ; 0572C
    bne.b   loc_05748                                   ; 05732
    move.b  #$81,$b(a6)                                 ; 05734 paleta
    jsr     libera_paleta.l                             ; 0573A Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 05740 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.b   loc_05782                                   ; 05746
loc_05748:
    move.w  $c42a.w,d7                                  ; 05748
    cmpi.b  #$8,$22(a6)                                 ; 0574C estado
    bne.b   loc_05756                                   ; 05752
    subq.w  #$1,d7                                      ; 05754
loc_05756:
    cmpi.w  #$23,d7                                     ; 05756
    bcs.b   loc_05762                                   ; 0575A
    jmp     oculta_sprite.l                             ; 0575C
loc_05762:
    cmpi.w  #$16,d7                                     ; 05762
    blt.b   loc_05782                                   ; 05766
    beq.b   loc_0577E                                   ; 05768
    addq.b  #$2,$e(a6)                                  ; 0576A
    cmpi.b  #$18,$e(a6)                                 ; 0576E
    bcs.b   loc_05782                                   ; 05774
    move.b  #$17,$e(a6)                                 ; 05776
    bra.b   loc_05782                                   ; 0577C
loc_0577E:
    clr.b   $e(a6)                                      ; 0577E
loc_05782:
    jsr     aloca_paleta.l                              ; 05782 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta.l                             ; 05788 Libera a linha de paleta do objeto.
    jmp     desenha_centro.l                            ; 0578E

* Manipulador de objeto.
sombra_do_titulo:
    cmpi.w  #$24,-$56(a6)                               ; 05794
    beq.b   loc_057AC                                   ; 0579A
    bhi.b   loc_057B2                                   ; 0579C
    cmpi.w  #$200,$ece8.w                               ; 0579E
    beq.b   loc_057B2                                   ; 057A4
    addq.w  #$1,$ece8.w                                 ; 057A6
    bra.b   loc_057C0                                   ; 057AA
loc_057AC:
    move.w  #$467,$6(a6)                                ; 057AC quadro
loc_057B2:
    cmpi.w  #$1,-$56(a6)                                ; 057B2
    bcs.b   loc_057C0                                   ; 057B8
    jsr     sub_045EC.l                                 ; 057BA
loc_057C0:
    move.w  $18(a6),-(a7)                               ; 057C0 y
    move.w  $ecea.w,$18(a6)                             ; 057C4 y
    jsr     integra_y.l                                 ; 057CA
    move.w  $18(a6),$ecea.w                             ; 057D0 y
    move.w  (a7)+,$18(a6)                               ; 057D6 y
    cmpi.w  #$24,-$56(a2)                               ; 057DA
    bcs.b   loc_05804                                   ; 057E0
    lea.l   loc_058B4(pc),a1                            ; 057E2
    move.b  $4a(a6),d0                                  ; 057E6 alvo_vel_z
    addq.b  #$1,$4a(a6)                                 ; 057EA alvo_vel_z
    andi.w  #$f,d0                                      ; 057EE
    move.b  (a1,d0.w),$b(a6)                            ; 057F2 paleta
    jsr     aloca_paleta.l                              ; 057F8 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta.l                             ; 057FE Libera a linha de paleta do objeto.
loc_05804:
    jmp     desenha_centro.l                            ; 05804
loc_0580A:
    rts                                                 ; 0580A

* Manipulador de objeto.
sangue_do_titulo:
    cmpi.w  #$1e,-$d6(a6)                               ; 0580C
    bcs.b   loc_0580A                                   ; 05812
    cmpi.w  #$12c,-$d6(a6)                              ; 05814
    bcs.b   loc_05822                                   ; 0581A
    move.b  #$ff,$ec2c.w                                ; 0581C
loc_05822:
    tst.b   $e(a6)                                      ; 05822
    bne.b   loc_05860                                   ; 05826
    lea.l   $110d34.l,a1                                ; 05828
    move.w  #$82fb,d0                                   ; 0582E
    moveq   #$8,d1                                      ; 05832
loc_05834:
    move.w  d0,(a1)+                                    ; 05834
    addq.w  #$1,d0                                      ; 05836
    dbra    d1,loc_05834                                ; 05838
    lea.l   loc_05918(pc),a0                            ; 0583C
    lea.l   $110c68.l,a1                                ; 05840
    moveq   #$3,d7                                      ; 05846
loc_05848:
    moveq   #$9,d6                                      ; 05848
loc_0584A:
    move.w  (a0)+,d0                                    ; 0584A
    addi.w  #$84cc,d0                                   ; 0584C
    move.w  d0,(a1)+                                    ; 05850
    dbra    d6,loc_0584A                                ; 05852
    lea.l   $6c(a1),a1                                  ; 05856
    dbra    d7,loc_05848                                ; 0585A
    bra.b   loc_05864                                   ; 0585E
loc_05860:
    subq.b  #$8,$e(a6)                                  ; 05860
loc_05864:
    jmp     desenha_base_centro.l                       ; 05864

sub_0586A:
    lea.l   $100000.l,a1                                ; 0586A
    adda.w  (a0)+,a1                                    ; 05870
    move.l  (a0)+,d7                                    ; 05872
    move.w  d7,d6                                       ; 05874
    swap    d7                                          ; 05876
loc_05878:
    swap    d7                                          ; 05878
    movea.l a1,a2                                       ; 0587A
loc_0587C:
    move.w  (a0)+,(a1)+                                 ; 0587C
    dbra    d7,loc_0587C                                ; 0587E
    lea.l   $80(a2),a1                                  ; 05882
    move.w  d6,d7                                       ; 05886
    swap    d7                                          ; 05888
    dbra    d7,loc_05878                                ; 0588A
    rts                                                 ; 0588E
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 05890
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 058A0
    dc.w    $4E71,$4E71                                 ; 058B0
loc_058B4:
    dc.w    $8102,$0304,$0506,$0708,$090A,$0B0C,$1212,$1212; 058B4
loc_058C4:
    dc.w    $0416,$101C,$0417,$103D,$0418,$105E,$0419,$107F; 058C4
    dc.w    $041A,$10A0,$041B,$10BD,$041C,$10E0,$041D,$1105; 058D4
    dc.w    $041A,$112A                                 ; 058E4
loc_058E8:
    dc.w    $1CA6,$6CA7,$1DB7,$6DB8,$1EC8,$6EC9,$1FD9,$6FDA; 058E8
loc_058F8:
    dc.w    $0000,$FFFF,$0FFF,$FFFF,$FFFF,$FFFF,$FFFF,$FFFF; 058F8
    dc.w    $FFFF,$0F00,$0F77,$0F99,$0FBB,$0FDD,$0FEE,$0FFF; 05908
loc_05918:
    dc.w    $0000,$0001,$0002,$0003,$0004,$0005,$0006,$0007; 05918
    dc.w    $0008,$0009,$000A,$000B,$000C,$000D,$000E,$000F; 05928
    dc.w    $0010,$0011,$0012,$0013,$0014,$0015,$0016,$0017; 05938
    dc.w    $0018,$0019,$001A,$001B,$001C,$001D,$001E,$001F; 05948
    dc.w    $0020,$0021,$0022,$0023,$0024,$0025,$0024,$0026; 05958
    dc.b    'GOLDEN AXE '                               ; 05968
    dc.b    $00                                         ; 05973
    dc.w    $4E71,$4E71                                 ; 05974
