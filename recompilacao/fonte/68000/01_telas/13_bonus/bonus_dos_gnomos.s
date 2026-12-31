* Golden Axe (Sega System 16B): Bonus dos gnomos: acampamento a noite
* $018AA a $019AB

* Bonus dos gnomos; relogio em $ECC0.
fase_bonus:
    clr.b   $ec3c.w                                     ; 018AA
    move.w  #$ec40,$ec3e.w                              ; 018AE
    move.b  #$1,$ecc0.w                                 ; 018B4 bonus_dos_gnomos
    bclr.b  #$5,$ec18.w                                 ; 018BA controle_de_video
    moveq   #$0,d0                                      ; 018C0
    jsr     espera_quadro.l                             ; 018C2 Espera a interrupcao de quadro.
    moveq   #$0,d0                                      ; 018C8
    move.w  d0,$ed52.w                                  ; 018CA
    move.l  d0,$e500.w                                  ; 018CE montarias_livres
    move.l  d0,$e504.w                                  ; 018D2
    move.l  d0,$e508.w                                  ; 018D6
    move.l  d0,$e50c.w                                  ; 018DA
    move.b  d0,$ec9f.w                                  ; 018DE magia_em_curso
    move.w  d0,$ed48.w                                  ; 018E2
    move.w  d0,$ec2a.w                                  ; 018E6 contador_de_quadros
    move.w  d0,$ec2c.w                                  ; 018EA
    jsr     sub_039B2.l                                 ; 018EE
    jsr     sub_03F48.l                                 ; 018F4
    jsr     sub_039E4.l                                 ; 018FA
    jsr     sub_03A0A.l                                 ; 01900
    bsr.w   sub_01C4C                                   ; 01906
    bsr.w   sub_01C90                                   ; 0190A
    jsr     aparicao_bonus.l                            ; 0190E Usa a tabela $38EF6.
    btst.b  #$0,$ec28.w                                 ; 01914
    beq.b   loc_01922                                   ; 0191A
    jsr     cria_jogador_1.l                            ; 0191C
loc_01922:
    btst.b  #$0,$ec29.w                                 ; 01922
    beq.b   loc_01930                                   ; 01928
    jsr     cria_jogador_2.l                            ; 0192A
loc_01930:
    btst.b  #$1,$ec28.w                                 ; 01930
    beq.b   loc_0193E                                   ; 01936
    jsr     sub_025FC.l                                 ; 01938
loc_0193E:
    btst.b  #$1,$ec29.w                                 ; 0193E
    beq.b   loc_0194C                                   ; 01944
    jsr     sub_025E4.l                                 ; 01946
loc_0194C:
    bclr.b  #$4,$ec28.w                                 ; 0194C
    beq.b   loc_01962                                   ; 01952
    cmpi.b  #$5,$ed4a.w                                 ; 01954 fase
    bcc.b   loc_01962                                   ; 0195A
    bset.b  #$3,$ec28.w                                 ; 0195C
loc_01962:
    bclr.b  #$4,$ec29.w                                 ; 01962
    beq.b   loc_01978                                   ; 01968
    cmpi.b  #$5,$ed4a.w                                 ; 0196A fase
    bcc.b   loc_01978                                   ; 01970
    bset.b  #$3,$ec29.w                                 ; 01972
loc_01978:
    jsr     aparicao_le_tabela.l                        ; 01978 Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos.l                          ; 0197E 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     ciclos_de_paleta.l                          ; 01984 Tres ciclos por fase, indice em $67E90.
    bsr.w   transicao_preenche                          ; 0198A Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5,$ec18.w                                 ; 0198E controle_de_video
    moveq   #$0,d0                                      ; 01994
    jsr     espera_quadro.l                             ; 01996 Espera a interrupcao de quadro.
    moveq   #-$3a,d0                                    ; 0199C
    jsr     toca_som.l                                  ; 0199E Poe o comando D0 na fila $EC40.
    bsr.w   transicao_abre                              ; 019A4 Abre a janela retangular.
    bra.w   loc_01124                                   ; 019A8
