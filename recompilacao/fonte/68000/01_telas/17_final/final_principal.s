* Golden Axe (Sega System 16B): Final: fliperama, desfile de personagens e creditos
* $3652E a $37021

* Final do jogo.
tela_final:
    bclr.b  #$5,$ec18.w                                 ; 3652E controle_de_video
    moveq   #$0,d0                                      ; 36534
    jsr     espera_quadro.l                             ; 36536 Espera a interrupcao de quadro.
    move.b  #$cc,d0                                     ; 3653C
    jsr     toca_som.l                                  ; 36540 Poe o comando D0 na fila $EC40.
    move.b  #$1,$ec95.w                                 ; 36546 banco_de_tiles
    jsr     sub_03962.l                                 ; 3654C
    jsr     sub_0399E.l                                 ; 36552
    jsr     sub_039B2.l                                 ; 36558
    jsr     sub_03C64.l                                 ; 3655E
    jsr     sub_03F48.l                                 ; 36564
    jsr     sub_039E4.l                                 ; 3656A
    jsr     sub_03A0A.l                                 ; 36570
    jsr     sub_01C4C.l                                 ; 36576
    moveq   #$0,d0                                      ; 3657C
    move.l  d0,$ec14.w                                  ; 3657E
    move.w  d0,$ec2a.w                                  ; 36582 contador_de_quadros
    move.w  d0,$ec2c.w                                  ; 36586
    move.w  d0,$ed48.w                                  ; 3658A
    move.w  #$1000,$ed32.w                              ; 3658E camera_x
    move.w  #$1000,$ed36.w                              ; 36594
    jsr     sub_03D3A.l                                 ; 3659A
    move.w  #$500,$140000.l                             ; 365A0
    lea.l   loc_36B16(pc),a0                            ; 365A8
    lea.l   $140010.l,a1                                ; 365AC
    move.l  (a0)+,(a1)+                                 ; 365B2
    move.l  (a0)+,(a1)+                                 ; 365B4
    move.l  (a0)+,(a1)+                                 ; 365B6
    move.l  (a0),(a1)                                   ; 365B8
    lea.l   loc_6F130.l,a0                              ; 365BA
    moveq   #$8,d5                                      ; 365C0
loc_365C2:
    bsr.w   sub_36AD8                                   ; 365C2
    dbra    d5,loc_365C2                                ; 365C6
    bsr.w   sub_3678A                                   ; 365CA
    bsr.w   sub_3671C                                   ; 365CE
    lea.l   loc_36CAC(pc),a0                            ; 365D2
    move.l  a0,$ed56.w                                  ; 365D6
    jsr     laco_dos_objetos.l                          ; 365DA 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     transicao_preenche.l                        ; 365E0 Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5,$ec18.w                                 ; 365E6 controle_de_video
    moveq   #$0,d0                                      ; 365EC
    jsr     espera_quadro.l                             ; 365EE Espera a interrupcao de quadro.
    jsr     transicao_abre.l                            ; 365F4 Abre a janela retangular.
loc_365FA:
    bsr.w   sub_3685C                                   ; 365FA
    jsr     laco_dos_objetos.l                          ; 365FE 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    cmpi.w  #$b4,$ec2a.w                                ; 36604 contador_de_quadros
    bcc.b   loc_3661A                                   ; 3660A
    addq.w  #$1,$ec2a.w                                 ; 3660C contador_de_quadros
    moveq   #$0,d0                                      ; 36610
    jsr     espera_quadro.l                             ; 36612 Espera a interrupcao de quadro.
    bra.b   loc_36624                                   ; 36618
loc_3661A:
    moveq   #$0,d1                                      ; 3661A
    bsr.w   sub_366F4                                   ; 3661C
    bne.w   loc_366CA                                   ; 36620
loc_36624:
    cmpi.w  #$654,$ec2a.w                               ; 36624 contador_de_quadros
    bcs.b   loc_365FA                                   ; 3662A
    bne.b   loc_3663C                                   ; 3662C
    move.w  #$1300,$ed36.w                              ; 3662E
    jsr     sub_03D3A.l                                 ; 36634
    bra.b   loc_365FA                                   ; 3663A
loc_3663C:
    cmpi.w  #$c99,$ec2a.w                               ; 3663C contador_de_quadros
    bcs.b   loc_365FA                                   ; 36642
    lea.l   loc_36B26(pc),a0                            ; 36644
    lea.l   $11013f.l,a1                                ; 36648
    moveq   #$13,d2                                     ; 3664E
loc_36650:
    move.b  (a0)+,(a1)                                  ; 36650
    addq.w  #$2,a1                                      ; 36652
    moveq   #$7,d1                                      ; 36654
    bsr.w   sub_366F4                                   ; 36656
    bne.w   loc_366CA                                   ; 3665A
    dbra    d2,loc_36650                                ; 3665E
    moveq   #$13,d1                                     ; 36662
    bsr.w   sub_366F4                                   ; 36664
    bne.w   loc_366CA                                   ; 36668
    lea.l   loc_36B4C(pc),a0                            ; 3666C
    lea.l   $11024e.l,a1                                ; 36670
    moveq   #$3,d7                                      ; 36676
loc_36678:
    moveq   #$9,d6                                      ; 36678
loc_3667A:
    move.w  (a0)+,d0                                    ; 3667A
    addi.w  #$2cc,d0                                    ; 3667C
    move.w  d0,(a1)+                                    ; 36680
    dbra    d6,loc_3667A                                ; 36682
    lea.l   $6c(a1),a1                                  ; 36686
    dbra    d7,loc_36678                                ; 3668A
    moveq   #$13,d1                                     ; 3668E
    bsr.w   sub_366F4                                   ; 36690
    bne.w   loc_366CA                                   ; 36694
    lea.l   loc_36B3A(pc),a0                            ; 36698
    lea.l   $11044d.l,a1                                ; 3669C
    moveq   #$11,d2                                     ; 366A2
loc_366A4:
    move.b  (a0)+,(a1)                                  ; 366A4
    addq.w  #$2,a1                                      ; 366A6
    moveq   #$7,d1                                      ; 366A8
    bsr.w   sub_366F4                                   ; 366AA
    bne.w   loc_366CA                                   ; 366AE
    dbra    d2,loc_366A4                                ; 366B2
loc_366B6:
    moveq   #$0,d1                                      ; 366B6
    bsr.b   sub_366F4                                   ; 366B8
    bne.b   loc_366CA                                   ; 366BA
    cmpi.w  #$e10,$ec2a.w                               ; 366BC contador_de_quadros
    bcs.b   loc_366B6                                   ; 366C2
    move.w  #$40,$ec9c.w                                ; 366C4
loc_366CA:
    subq.w  #$1,$ec9c.w                                 ; 366CA
    move.w  $ec9c.w,d0                                  ; 366CE
    jsr     toca_som.l                                  ; 366D2 Poe o comando D0 na fila $EC40.
    moveq   #$3,d0                                      ; 366D8
    jsr     espera_quadro.l                             ; 366DA Espera a interrupcao de quadro.
    cmpi.w  #$20,$ec9c.w                                ; 366E0
    bgt.b   loc_366CA                                   ; 366E6
    move.b  #$0,d0                                      ; 366E8
    jsr     toca_som.l                                  ; 366EC Poe o comando D0 na fila $EC40.
    rts                                                 ; 366F2

sub_366F4:
    addq.w  #$1,$ec2a.w                                 ; 366F4 contador_de_quadros
    moveq   #$0,d0                                      ; 366F8
    jsr     espera_quadro.l                             ; 366FA Espera a interrupcao de quadro.
    dbra    d1,sub_366F4                                ; 36700
    tst.b   $ec1a.w                                     ; 36704
    beq.b   loc_36710                                   ; 36708
    tst.b   $ec00.w                                     ; 3670A
    beq.b   loc_3671A                                   ; 3670E
loc_36710:
    move.b  $ec96.w,d0                                  ; 36710
    not.b   d0                                          ; 36714
    andi.b  #$30,d0                                     ; 36716
loc_3671A:
    rts                                                 ; 3671A

sub_3671C:
    lea.l   $c180.w,a6                                  ; 3671C
    move.w  #$8000,$0.w(a6)                             ; 36720 flags
    lea.l   fumaca_do_final(pc),a0                      ; 36726 fumaca_do_final
    move.l  a0,$2(a6)                                   ; 3672A manipulador
    move.b  #$1,$d(a6)                                  ; 3672E
    move.b  #$2,$9(a6)                                  ; 36734 ordem_de_desenho
    move.w  #$109c,$2c(a6)                              ; 3673A x_base
    move.w  #$c84,$30(a6)                               ; 36740 z_base
    move.w  #$12f8,$34(a6)                              ; 36746 y_base
    lea.l   script_36B9C(pc),a0                         ; 3674C script_36B9C
    move.l  a0,$28(a6)                                  ; 36750 script
    clr.b   $23(a6)                                     ; 36754 passo_do_script
    move.b  #$1,$24(a6)                                 ; 36758 duracao_do_passo
    move.b  #$60,$b(a6)                                 ; 3675E paleta
    jmp     aloca_paleta.l                              ; 36764

* Manipulador de objeto.
fumaca_do_final:
    cmpi.w  #$73,$ec2a.w                                ; 3676A contador_de_quadros
    bcc.b   loc_36778                                   ; 36770
    jmp     oculta_sprite.l                             ; 36772
loc_36778:
    jsr     restaura_posicao.l                          ; 36778 Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando.l                   ; 3677E Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 36784

sub_3678A:
    lea.l   $c000.w,a6                                  ; 3678A objetos
    lea.l   loc_36BBC(pc),a2                            ; 3678E
    moveq   #$2,d7                                      ; 36792
loc_36794:
    move.w  #$8000,$0.w(a6)                             ; 36794 flags
    lea.l   criancas_do_final(pc),a0                    ; 3679A criancas_do_final
    move.l  a0,$2(a6)                                   ; 3679E manipulador
    move.b  #$1,$d(a6)                                  ; 367A2
    move.b  #$2,$9(a6)                                  ; 367A8 ordem_de_desenho
    move.w  (a2)+,$2c(a6)                               ; 367AE x_base
    move.w  (a2)+,$30(a6)                               ; 367B2 z_base
    move.w  (a2)+,$34(a6)                               ; 367B6 y_base
    move.l  (a2)+,$28(a6)                               ; 367BA script
    move.l  (a2)+,$38(a6)                               ; 367BE registro_de_ia
    move.w  (a2)+,$42(a6)                               ; 367C2 acel_x
    move.w  (a2)+,$44(a6)                               ; 367C6 alvo_vel_x
    move.b  (a2)+,$b(a6)                                ; 367CA paleta
    move.b  (a2)+,$22(a6)                               ; 367CE estado
    clr.b   $23(a6)                                     ; 367D2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 367D6 duracao_do_passo
    jsr     aloca_paleta.l                              ; 367DC Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6),a6                                  ; 367E2 objeto_acoplado
    dbra    d7,loc_36794                                ; 367E6
    rts                                                 ; 367EA

* Manipulador de objeto.
criancas_do_final:
    jsr     restaura_posicao.l                          ; 367EC Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 367F2 passo_do_script
    bne.b   loc_3681C                                   ; 367F6
    cmpi.b  #$2,$24(a6)                                 ; 367F8 duracao_do_passo
    bne.b   loc_3681C                                   ; 367FE
    bset.b  #$7,$22(a6)                                 ; 36800 estado
    bne.b   loc_3681C                                   ; 36806
    move.l  $38(a6),$28(a6)                             ; 36808 registro_de_ia; script
    move.b  #$1,$24(a6)                                 ; 3680E duracao_do_passo
    move.w  $42(a6),$40(a6)                             ; 36814 acel_x; vel_x
    bra.b   loc_3684A                                   ; 3681A
loc_3681C:
    cmpi.w  #$17e0,$10(a6)                              ; 3681C x
    bcs.b   loc_3684A                                   ; 36822
    bset.b  #$6,$22(a6)                                 ; 36824 estado
    bne.b   loc_3684A                                   ; 3682A
    move.w  $44(a6),$40(a6)                             ; 3682C alvo_vel_x; vel_x
    move.w  #$1000,$10(a6)                              ; 36832 x
    move.w  #$1112,$14(a6)                              ; 36838 z
    move.w  #$1300,$18(a6)                              ; 3683E y
    move.b  #$1f,$e(a6)                                 ; 36844
loc_3684A:
    jsr     integra_x.l                                 ; 3684A
    jsr     script_simples_salvando.l                   ; 36850 Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 36856

sub_3685C:
    lea.l   $c200.w,a6                                  ; 3685C objeto_jogador2
    movea.l $ed56.w,a2                                  ; 36860
    cmpi.w  #$ffff,(a2)                                 ; 36864
    beq.b   loc_3688A                                   ; 36868
    move.w  $ec2a.w,d0                                  ; 3686A contador_de_quadros
    cmpi.w  #$8c,d0                                     ; 3686E
    bcs.b   loc_3688A                                   ; 36872
    andi.w  #$3f,d0                                     ; 36874
    bne.b   loc_3688A                                   ; 36878
    moveq   #$e,d2                                      ; 3687A
loc_3687C:
    tst.w   $0.w(a6)                                    ; 3687C flags
    bpl.b   loc_3688C                                   ; 36880
    lea.l   $80(a6),a6                                  ; 36882 objeto_acoplado
    dbra    d2,loc_3687C                                ; 36886
loc_3688A:
    rts                                                 ; 3688A
loc_3688C:
    move.w  #$8000,$0.w(a6)                             ; 3688C flags
    lea.l   desfile_final_a(pc),a0                      ; 36892 desfile_final_a
    move.l  a0,$2(a6)                                   ; 36896 manipulador
    move.b  #$2,$9(a6)                                  ; 3689A ordem_de_desenho
    move.b  #$1,$d(a6)                                  ; 368A0
    move.b  (a2)+,$b(a6)                                ; 368A6 paleta
    moveq   #$0,d0                                      ; 368AA
    move.b  (a2)+,d0                                    ; 368AC
    cmpi.b  #$a0,d0                                     ; 368AE
    bcs.b   loc_368BA                                   ; 368B2
    move.b  #$80,$22(a6)                                ; 368B4 estado
loc_368BA:
    dc.w    $D07C,$00B4                                 ; 368BA add.w #$b4, d0
    move.w  d0,$44(a6)                                  ; 368BE alvo_vel_x
    move.l  (a2)+,$28(a6)                               ; 368C2 script
    move.l  (a2)+,$38(a6)                               ; 368C6 registro_de_ia
    clr.b   $23(a6)                                     ; 368CA passo_do_script
    move.b  #$1,$24(a6)                                 ; 368CE duracao_do_passo
    move.b  #$1f,$e(a6)                                 ; 368D4
    move.w  #$10a0,$2c(a6)                              ; 368DA x_base
    move.w  #$c90,$30(a6)                               ; 368E0 z_base
    move.w  #$12e8,$34(a6)                              ; 368E6 y_base
    move.l  a2,$ed56.w                                  ; 368EC
    jsr     aleatorio.l                                 ; 368F0 Gerador pseudoaleatorio.
    ror.w   #$4,d1                                      ; 368F6
    andi.w  #$3ff,d1                                    ; 368F8
    subi.w  #$200,d1                                    ; 368FC
    move.w  d1,$40(a6)                                  ; 36900 vel_x
    move.w  #$40,$46(a6)                                ; 36904 vel_z
    tst.w   d1                                          ; 3690A
    bpl.b   loc_36910                                   ; 3690C
    neg.w   d1                                          ; 3690E
loc_36910:
    lsr.w   #$2,d1                                      ; 36910
    sub.w   d1,$46(a6)                                  ; 36912 vel_z
    move.w  #$fe00,$4c(a6)                              ; 36916 vel_y
    move.w  #$20,$4e(a6)                                ; 3691C
    move.w  #$600,$50(a6)                               ; 36922
    tst.w   $40(a6)                                     ; 36928 vel_x
    bpl.b   loc_36934                                   ; 3692C
    move.b  #$80,$c(a6)                                 ; 3692E direcao(b7)/costas(b4)
loc_36934:
    jmp     aloca_paleta.l                              ; 36934

* Manipulador de objeto.
desfile_final_a:
    tst.b   $22(a6)                                     ; 3693A estado
    bpl.b   loc_3694C                                   ; 3693E
    tst.w   $44(a6)                                     ; 36940 alvo_vel_x
    beq.b   loc_3694C                                   ; 36944
    subq.w  #$1,$44(a6)                                 ; 36946 alvo_vel_x
    rts                                                 ; 3694A
loc_3694C:
    jsr     restaura_posicao.l                          ; 3694C Volta a posicao base antes do deslocamento do script.
    subq.b  #$1,$e(a6)                                  ; 36952
    bpl.b   loc_3695C                                   ; 36956
    clr.b   $e(a6)                                      ; 36958
loc_3695C:
    jsr     sub_045EC.l                                 ; 3695C
    jsr     integra_posicao.l                           ; 36962 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    cmpi.w  #$1318,$18(a6)                              ; 36968 y
    bcs.b   loc_36998                                   ; 3696E
    clr.w   $40(a6)                                     ; 36970 vel_x
    clr.w   $46(a6)                                     ; 36974 vel_z
    move.w  #$1318,$18(a6)                              ; 36978 y
    tst.b   $22(a6)                                     ; 3697E estado
    bpl.b   loc_36992                                   ; 36982
    addq.b  #$1,$4a(a6)                                 ; 36984 alvo_vel_z
    cmpi.b  #$1e,$4a(a6)                                ; 36988 alvo_vel_z
    beq.b   loc_369B8                                   ; 3698E
    bra.b   loc_36998                                   ; 36990
loc_36992:
    subq.w  #$1,$44(a6)                                 ; 36992 alvo_vel_x
    beq.b   loc_369B8                                   ; 36996
loc_36998:
    bsr.w   script_simples_do_final                     ; 36998 Copia do interpretador curto com deslocamento reduzido na segunda cena.
    cmpi.w  #$1318,$34(a6)                              ; 3699C y_base
    bcc.b   loc_369AC                                   ; 369A2
    btst.b  #$0,$ec2b.w                                 ; 369A4 contador_de_quadros_baixo
    beq.b   loc_369B2                                   ; 369AA
loc_369AC:
    jmp     desenha_base_centro.l                       ; 369AC
loc_369B2:
    jmp     oculta_sprite.l                             ; 369B2
loc_369B8:
    lea.l   desfile_final_b(pc),a0                      ; 369B8 desfile_final_b
    move.l  a0,$2(a6)                                   ; 369BC manipulador
    move.l  $38(a6),$28(a6)                             ; 369C0 registro_de_ia; script
    clr.b   $23(a6)                                     ; 369C6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 369CA duracao_do_passo
    move.w  #$180,$40(a6)                               ; 369D0 vel_x
    clr.b   $c(a6)                                      ; 369D6 direcao(b7)/costas(b4)
    bra.b   loc_36A20                                   ; 369DA

* Manipulador de objeto.
desfile_final_b:
    jsr     restaura_posicao.l                          ; 369DC Volta a posicao base antes do deslocamento do script.
    tst.b   $22(a6)                                     ; 369E2 estado
    bpl.b   loc_369F2                                   ; 369E6
    cmpi.w  #$1800,$10(a6)                              ; 369E8 x
    bcs.b   loc_36A20                                   ; 369EE
    bra.b   loc_369FA                                   ; 369F0
loc_369F2:
    cmpi.w  #$1800,$10(a6)                              ; 369F2 x
    bcs.b   loc_36A20                                   ; 369F8
loc_369FA:
    bset.b  #$6,$22(a6)                                 ; 369FA estado
    bne.b   loc_36A20                                   ; 36A00
    move.w  #$80,$40(a6)                                ; 36A02 vel_x
    move.w  #$1000,$10(a6)                              ; 36A08 x
    move.w  #$1112,$14(a6)                              ; 36A0E z
    move.w  #$1300,$18(a6)                              ; 36A14 y
    move.b  #$1f,$e(a6)                                 ; 36A1A
loc_36A20:
    jsr     integra_x.l                                 ; 36A20
    bsr.w   script_simples_do_final                     ; 36A26 Copia do interpretador curto com deslocamento reduzido na segunda cena.
    jmp     desenha_base_centro.l                       ; 36A2A

* Copia do interpretador curto com deslocamento reduzido na segunda cena.
script_simples_do_final:
    move.w  $10(a6),$2c(a6)                             ; 36A30 x; x_base
    move.w  $14(a6),$30(a6)                             ; 36A36 z; z_base
    move.w  $18(a6),$34(a6)                             ; 36A3C y; y_base
    movea.l $28(a6),a0                                  ; 36A42 script
    moveq   #$0,d0                                      ; 36A46
    move.b  $23(a6),d0                                  ; 36A48 passo_do_script
    subq.b  #$1,$24(a6)                                 ; 36A4C duracao_do_passo
    beq.b   loc_36A5A                                   ; 36A50
    addq.l  #$3,a0                                      ; 36A52
    bsr.w   sub_36ACA                                   ; 36A54
    bra.b   loc_36A6A                                   ; 36A58
loc_36A5A:
    addq.w  #$1,d0                                      ; 36A5A
    cmp.w   (a0)+,d0                                    ; 36A5C
    bcs.b   loc_36A62                                   ; 36A5E
    moveq   #$0,d0                                      ; 36A60
loc_36A62:
    bsr.w   sub_36ACA                                   ; 36A62
    move.b  (a0)+,$24(a6)                               ; 36A66 duracao_do_passo
loc_36A6A:
    bclr.b  #$0,$0.w(a6)                                ; 36A6A flags
    bclr.b  #$1,$0.w(a6)                                ; 36A70 flags
    move.b  (a0)+,d0                                    ; 36A76
    or.b    d0,$0.w(a6)                                 ; 36A78 flags
    move.w  (a0)+,d0                                    ; 36A7C
    move.w  (a0)+,d1                                    ; 36A7E
    cmpi.w  #$1300,$ed36.w                              ; 36A80
    bne.b   loc_36A8C                                   ; 36A86
    asr.w   #$1,d0                                      ; 36A88
    asr.w   #$1,d1                                      ; 36A8A
loc_36A8C:
    btst.b  #$7,$c(a6)                                  ; 36A8C direcao(b7)/costas(b4)
    beq.b   loc_36A9C                                   ; 36A92
    bchg.b  #$0,$0.w(a6)                                ; 36A94 flags
    neg.w   d0                                          ; 36A9A
loc_36A9C:
    btst.b  #$5,$c(a6)                                  ; 36A9C direcao(b7)/costas(b4)
    beq.b   loc_36AAC                                   ; 36AA2
    bchg.b  #$1,$0.w(a6)                                ; 36AA4 flags
    neg.w   d1                                          ; 36AAA
loc_36AAC:
    move.w  d0,$2e(a6)                                  ; 36AAC
    add.w   $10(a6),d0                                  ; 36AB0 x
    move.w  d0,$10(a6)                                  ; 36AB4 x
    move.w  d1,$36(a6)                                  ; 36AB8
    add.w   $18(a6),d1                                  ; 36ABC y
    move.w  d1,$18(a6)                                  ; 36AC0 y
    move.w  (a0),$6(a6)                                 ; 36AC4 quadro
    rts                                                 ; 36AC8

sub_36ACA:
    move.b  d0,$23(a6)                                  ; 36ACA passo_do_script
    add.w   d0,d0                                       ; 36ACE
    add.w   d0,d0                                       ; 36AD0
    add.w   d0,d0                                       ; 36AD2
    adda.w  d0,a0                                       ; 36AD4
    rts                                                 ; 36AD6

sub_36AD8:
    lea.l   $100000.l,a1                                ; 36AD8
    adda.w  (a0)+,a1                                    ; 36ADE
    move.l  (a0)+,d7                                    ; 36AE0
    move.w  d7,d6                                       ; 36AE2
    swap    d7                                          ; 36AE4
loc_36AE6:
    swap    d7                                          ; 36AE6
    movea.l a1,a2                                       ; 36AE8
loc_36AEA:
    move.w  (a0)+,(a1)+                                 ; 36AEA
    dbra    d7,loc_36AEA                                ; 36AEC
    lea.l   $80(a2),a1                                  ; 36AF0
    move.w  d6,d7                                       ; 36AF4
    swap    d7                                          ; 36AF6
    dbra    d7,loc_36AE6                                ; 36AF8
    rts                                                 ; 36AFC
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 36AFE
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 36B0E
loc_36B16:
    dc.w    $0500,$0F00,$0F77,$0F99,$0FBB,$0FDD,$0FEE,$0FFF; 36B16
loc_36B26:
    dc.b    'PRESENTED FOR YOU BY'                      ; 36B26
loc_36B3A:
    dc.b    ' SEE YOU NEXT GAME'                        ; 36B3A
loc_36B4C:
    dc.w    $0000,$0001,$0002,$0003,$0004,$0005,$0006,$0007; 36B4C
    dc.w    $0008,$0009,$000A,$000B,$000C,$000D,$000E,$000F; 36B5C
    dc.w    $0010,$0011,$0012,$0013,$0014,$0015,$0016,$0017; 36B6C
    dc.w    $0018,$0019,$001A,$001B,$001C,$001D,$001E,$001F; 36B7C
    dc.w    $0020,$0021,$0022,$0023,$0024,$0025,$0024,$0026; 36B8C
script_36B9C:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $02,$01,$00,$00,$FF,$EA,$02,$34                     ; dur 2 dx 0 dy -22 quadro 564
    dc.b    $04,$01,$00,$00,$FF,$FB,$02,$32                     ; dur 4 dx 0 dy -5 quadro 562
    dc.b    $04,$01,$00,$00,$FF,$FB,$02,$33                     ; dur 4 dx 0 dy -5 quadro 563
    dc.w    $3D7C,$1318,$0018                           ; 36BB6
loc_36BBC:
    dc.w    $10AC,$0C86,$1318,$0003,$6BF8,$0003,$6C46,$0188; 36BBC
    dc.w    $0088,$8A00,$10A0,$0C86,$1318,$0003,$6C12,$0003; 36BCC
    dc.w    $6C68,$0178,$0078,$8B01,$1094,$0C86,$1318,$0003; 36BDC
    dc.w    $6C2C,$0003,$6C8A,$0180,$0080,$8C02         ; 36BEC
script_36BF8:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $FF,$00,$00,$06,$00,$00,$04,$22                     ; dur 255 dx 6 dy 0 quadro 1058
    dc.b    $78,$00,$00,$00,$00,$00,$04,$21                     ; dur 120 dx 0 dy 0 quadro 1057
    dc.b    $28,$00,$00,$06,$00,$00,$04,$22                     ; dur 40 dx 6 dy 0 quadro 1058
script_36C12:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $FF,$00,$00,$00,$00,$00,$04,$28                     ; dur 255 dx 0 dy 0 quadro 1064
    dc.b    $78,$00,$00,$01,$00,$00,$04,$27                     ; dur 120 dx 1 dy 0 quadro 1063
    dc.b    $28,$00,$00,$00,$00,$00,$04,$28                     ; dur 40 dx 0 dy 0 quadro 1064
script_36C2C:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $FF,$00,$FF,$EC,$00,$05,$04,$2E                     ; dur 255 dx -20 dy 5 quadro 1070
    dc.b    $78,$00,$00,$00,$00,$00,$04,$2D                     ; dur 120 dx 0 dy 0 quadro 1069
    dc.b    $28,$00,$FF,$EC,$00,$05,$04,$2E                     ; dur 40 dx -20 dy 5 quadro 1070
script_36C46:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$00,$00,$00,$00,$00,$04,$26                     ; dur 6 dx 0 dy 0 quadro 1062
    dc.b    $06,$00,$00,$00,$00,$00,$04,$23                     ; dur 6 dx 0 dy 0 quadro 1059
    dc.b    $06,$00,$00,$00,$00,$00,$04,$24                     ; dur 6 dx 0 dy 0 quadro 1060
    dc.b    $06,$00,$00,$00,$00,$00,$04,$25                     ; dur 6 dx 0 dy 0 quadro 1061
script_36C68:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $05,$00,$00,$00,$00,$00,$04,$2C                     ; dur 5 dx 0 dy 0 quadro 1068
    dc.b    $05,$00,$00,$00,$00,$00,$04,$29                     ; dur 5 dx 0 dy 0 quadro 1065
    dc.b    $05,$00,$00,$00,$00,$00,$04,$2A                     ; dur 5 dx 0 dy 0 quadro 1066
    dc.b    $05,$00,$00,$00,$00,$00,$04,$2B                     ; dur 5 dx 0 dy 0 quadro 1067
script_36C8A:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$32                     ; dur 6 dx -20 dy 0 quadro 1074
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$2F                     ; dur 6 dx -20 dy 0 quadro 1071
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$30                     ; dur 6 dx -20 dy 0 quadro 1072
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$31                     ; dur 6 dx -20 dy 0 quadro 1073
loc_36CAC:
    dc.w    $1A6E,$0003,$6D26,$0003,$6D38,$7846,$0003,$6D6A; 36CAC
    dc.w    $0003,$6D7C,$3850,$0003,$6E2E,$0003,$6E40,$2369; 36CBC
    dc.w    $0003,$6EB6,$0003,$6EC0,$6228,$0003,$6DAE,$0003; 36CCC
    dc.w    $6DC0,$4428,$0003,$6EE2,$0003,$6EEC,$6F5A,$0003; 36CDC
    dc.w    $6DF2,$0003,$6DFC,$3D64,$0003,$6F0E,$0003,$6F28; 36CEC
    dc.w    $8814,$0003,$6E72,$0003,$6E84,$13D2,$0003,$6F6A; 36CFC
    dc.w    $0003,$6F74,$14BE,$0003,$6FA6,$0003,$6FB0,$15FF; 36D0C
    dc.w    $0003,$6FE2,$0003,$6FEC,$FFFF               ; 36D1C
script_36D26:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$FF,$F8,$00,$02,$00,$7B                     ; dur 16 dx -8 dy 2 quadro 123
    dc.b    $20,$01,$FF,$FE,$00,$05,$00,$A3                     ; dur 32 dx -2 dy 5 quadro 163
script_36D38:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$00,$89                     ; dur 6 dx 0 dy 0 quadro 137
    dc.b    $06,$01,$FF,$FA,$00,$00,$00,$8A                     ; dur 6 dx -6 dy 0 quadro 138
    dc.b    $06,$01,$FF,$FD,$00,$00,$00,$8B                     ; dur 6 dx -3 dy 0 quadro 139
    dc.b    $06,$01,$00,$00,$00,$00,$00,$8C                     ; dur 6 dx 0 dy 0 quadro 140
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$8D                     ; dur 6 dx -8 dy 0 quadro 141
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$8E                     ; dur 6 dx -5 dy 0 quadro 142
script_36D6A:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$00,$02,$00,$02,$03,$D9                     ; dur 16 dx 2 dy 2 quadro 985
    dc.b    $20,$01,$00,$04,$00,$02,$03,$DA                     ; dur 32 dx 4 dy 2 quadro 986
script_36D7C:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D2                     ; dur 6 dx 2 dy 0 quadro 978
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D3                     ; dur 6 dx 2 dy 0 quadro 979
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D4                     ; dur 6 dx 2 dy 0 quadro 980
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D5                     ; dur 6 dx 2 dy 0 quadro 981
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D6                     ; dur 6 dx 2 dy 0 quadro 982
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D7                     ; dur 6 dx 2 dy 0 quadro 983
script_36DAE:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $06,$01,$00,$00,$00,$00,$02,$FC                     ; dur 6 dx 0 dy 0 quadro 764
    dc.b    $0C,$01,$00,$00,$00,$00,$02,$FB                     ; dur 12 dx 0 dy 0 quadro 763
script_36DC0:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$02,$C8                     ; dur 6 dx 0 dy 0 quadro 712
    dc.b    $06,$01,$00,$01,$00,$00,$02,$C9                     ; dur 6 dx 1 dy 0 quadro 713
    dc.b    $06,$01,$00,$06,$00,$00,$02,$CA                     ; dur 6 dx 6 dy 0 quadro 714
    dc.b    $06,$01,$00,$01,$00,$00,$02,$CB                     ; dur 6 dx 1 dy 0 quadro 715
    dc.b    $06,$01,$00,$00,$00,$00,$02,$CC                     ; dur 6 dx 0 dy 0 quadro 716
    dc.b    $06,$01,$00,$05,$00,$00,$02,$CD                     ; dur 6 dx 5 dy 0 quadro 717
script_36DF2:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $10,$01,$00,$08,$00,$00,$03,$17                     ; dur 16 dx 8 dy 0 quadro 791
script_36DFC:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $03,$01,$00,$00,$00,$00,$03,$1D                     ; dur 3 dx 0 dy 0 quadro 797
    dc.b    $03,$01,$00,$00,$00,$00,$03,$1E                     ; dur 3 dx 0 dy 0 quadro 798
    dc.b    $06,$01,$00,$00,$00,$00,$03,$1F                     ; dur 6 dx 0 dy 0 quadro 799
    dc.b    $03,$01,$00,$00,$00,$00,$03,$20                     ; dur 3 dx 0 dy 0 quadro 800
    dc.b    $03,$01,$00,$00,$00,$00,$03,$21                     ; dur 3 dx 0 dy 0 quadro 801
    dc.b    $06,$01,$00,$00,$00,$00,$03,$22                     ; dur 6 dx 0 dy 0 quadro 802
script_36E2E:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $0A,$01,$FF,$F9,$00,$06,$01,$0F                     ; dur 10 dx -7 dy 6 quadro 271
    dc.b    $0A,$01,$FF,$F8,$00,$06,$01,$0E                     ; dur 10 dx -8 dy 6 quadro 270
script_36E40:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$00,$F7                     ; dur 6 dx 0 dy 0 quadro 247
    dc.b    $06,$01,$00,$00,$00,$00,$00,$F8                     ; dur 6 dx 0 dy 0 quadro 248
    dc.b    $06,$01,$00,$00,$00,$00,$00,$F9                     ; dur 6 dx 0 dy 0 quadro 249
    dc.b    $06,$01,$00,$00,$00,$00,$00,$FA                     ; dur 6 dx 0 dy 0 quadro 250
    dc.b    $06,$01,$00,$00,$00,$00,$00,$FB                     ; dur 6 dx 0 dy 0 quadro 251
    dc.b    $06,$01,$00,$00,$00,$00,$00,$FC                     ; dur 6 dx 0 dy 0 quadro 252
script_36E72:
* script de 8 bytes por passo, 2 passos
    dc.w    2
    dc.b    $10,$01,$00,$00,$00,$05,$04,$40                     ; dur 16 dx 0 dy 5 quadro 1088
    dc.b    $20,$01,$FF,$FF,$00,$06,$04,$41                     ; dur 32 dx -1 dy 6 quadro 1089
script_36E84:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$00,$00,$00,$06,$04,$3E                     ; dur 8 dx 0 dy 6 quadro 1086
    dc.b    $08,$01,$FF,$FF,$00,$05,$04,$3F                     ; dur 8 dx -1 dy 5 quadro 1087
    dc.b    $08,$01,$00,$00,$00,$05,$04,$40                     ; dur 8 dx 0 dy 5 quadro 1088
    dc.b    $08,$01,$FF,$FF,$00,$06,$04,$41                     ; dur 8 dx -1 dy 6 quadro 1089
    dc.b    $08,$01,$00,$00,$00,$03,$04,$42                     ; dur 8 dx 0 dy 3 quadro 1090
    dc.b    $08,$01,$FF,$FF,$00,$02,$04,$43                     ; dur 8 dx -1 dy 2 quadro 1091
script_36EB6:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$01,$FF,$FC,$00,$00,$00,$CB                     ; dur 12 dx -4 dy 0 quadro 203
script_36EC0:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$BD                     ; dur 6 dx -8 dy 0 quadro 189
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$C2                     ; dur 6 dx -8 dy 0 quadro 194
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$BE                     ; dur 6 dx -8 dy 0 quadro 190
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$C3                     ; dur 6 dx -8 dy 0 quadro 195
script_36EE2:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$02,$7D                     ; dur 8 dx 5 dy 0 quadro 637
script_36EEC:
* script de 8 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$02,$00,$00,$02,$6D                     ; dur 6 dx 2 dy 0 quadro 621
    dc.b    $06,$01,$FF,$FB,$00,$00,$02,$6E                     ; dur 6 dx -5 dy 0 quadro 622
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$02,$6F                     ; dur 6 dx -2 dy -2 quadro 623
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$02,$70                     ; dur 6 dx -5 dy -2 quadro 624
script_36F0E:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0F,$01,$FF,$FC,$00,$01,$01,$FD                     ; dur 15 dx -4 dy 1 quadro 509
    dc.b    $0F,$01,$00,$00,$00,$01,$01,$FE                     ; dur 15 dx 0 dy 1 quadro 510
    dc.b    $3C,$01,$FF,$FC,$00,$01,$01,$FD                     ; dur 60 dx -4 dy 1 quadro 509
script_36F28:
* script de 8 bytes por passo, 8 passos
    dc.w    8
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EA                     ; dur 2 dx -2 dy -1 quadro 490
    dc.b    $02,$01,$FF,$FE,$00,$00,$01,$EB                     ; dur 2 dx -2 dy 0 quadro 491
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EC                     ; dur 2 dx -2 dy -1 quadro 492
    dc.b    $04,$01,$FF,$FF,$FF,$FD,$01,$ED                     ; dur 4 dx -1 dy -3 quadro 493
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EC                     ; dur 2 dx -2 dy -1 quadro 492
    dc.b    $02,$01,$FF,$FE,$00,$00,$01,$EB                     ; dur 2 dx -2 dy 0 quadro 491
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EA                     ; dur 2 dx -2 dy -1 quadro 490
    dc.b    $04,$01,$FF,$FE,$FF,$FD,$01,$E9                     ; dur 4 dx -2 dy -3 quadro 489
script_36F6A:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$00,$00,$00,$00,$00,$0E                     ; dur 1 dx 0 dy 0 quadro 14
script_36F74:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$00,$00,$00,$00,$20                     ; dur 6 dx 0 dy 0 quadro 32
    dc.b    $06,$01,$FF,$FE,$00,$00,$00,$21                     ; dur 6 dx -2 dy 0 quadro 33
    dc.b    $06,$01,$FF,$FE,$00,$00,$00,$22                     ; dur 6 dx -2 dy 0 quadro 34
    dc.b    $06,$01,$00,$00,$00,$00,$00,$23                     ; dur 6 dx 0 dy 0 quadro 35
    dc.b    $06,$01,$00,$01,$00,$00,$00,$24                     ; dur 6 dx 1 dy 0 quadro 36
    dc.b    $06,$01,$FF,$FE,$00,$00,$00,$25                     ; dur 6 dx -2 dy 0 quadro 37
script_36FA6:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$FF,$00,$00,$01,$37                     ; dur 1 dx -1 dy 0 quadro 311
script_36FB0:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$01,$46                     ; dur 4 dx 0 dy 0 quadro 326
    dc.b    $04,$01,$00,$00,$00,$00,$01,$47                     ; dur 4 dx 0 dy 0 quadro 327
    dc.b    $04,$01,$00,$00,$00,$00,$01,$48                     ; dur 4 dx 0 dy 0 quadro 328
    dc.b    $04,$01,$00,$00,$00,$00,$01,$49                     ; dur 4 dx 0 dy 0 quadro 329
    dc.b    $04,$01,$00,$00,$00,$00,$01,$4A                     ; dur 4 dx 0 dy 0 quadro 330
    dc.b    $04,$01,$00,$00,$00,$00,$01,$4B                     ; dur 4 dx 0 dy 0 quadro 331
script_36FE2:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$FB,$00,$00,$03,$74                     ; dur 1 dx -5 dy 0 quadro 884
script_36FEC:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$03,$86                     ; dur 4 dx 0 dy 0 quadro 902
    dc.b    $04,$01,$FF,$FD,$00,$00,$03,$87                     ; dur 4 dx -3 dy 0 quadro 903
    dc.b    $04,$01,$FF,$FE,$00,$02,$03,$88                     ; dur 4 dx -2 dy 2 quadro 904
    dc.b    $04,$01,$00,$00,$00,$00,$03,$89                     ; dur 4 dx 0 dy 0 quadro 905
    dc.b    $04,$01,$FF,$FD,$00,$00,$03,$8A                     ; dur 4 dx -3 dy 0 quadro 906
    dc.b    $04,$01,$FF,$FE,$00,$02,$03,$8B                     ; dur 4 dx -2 dy 2 quadro 907
    dc.w    $4E71,$4E71                                 ; 3701E
