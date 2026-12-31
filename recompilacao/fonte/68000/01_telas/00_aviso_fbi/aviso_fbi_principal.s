* Golden Axe (Sega System 16B): Aviso do FBI: Winners Dont Use Drugs
* $37022 a $370B7

* Copia os dois blocos de $652FE e segura a imagem por 240 quadros.
tela_aviso_fbi:
    bclr.b  #$5,$ec18.w                                 ; 37022 controle_de_video
    moveq   #$0,d0                                      ; 37028
    jsr     espera_quadro.l                             ; 3702A Espera a interrupcao de quadro.
    moveq   #$0,d0                                      ; 37030
    move.w  d0,$ec2a.w                                  ; 37032 contador_de_quadros
    move.b  d0,$ec2c.w                                  ; 37036
    move.w  d0,$ecf4.w                                  ; 3703A
    move.w  d0,$ecf6.w                                  ; 3703E
    move.w  d0,$ece2.w                                  ; 37042
    move.w  d0,$ece4.w                                  ; 37046
    move.w  d0,$ece8.w                                  ; 3704A
    move.w  d0,$ecea.w                                  ; 3704E
    move.w  #$6987,$140000.l                            ; 37052
    lea.l   loc_652FE.l,a0                              ; 3705A
    bsr.w   sub_37092                                   ; 37060
    bsr.w   sub_37092                                   ; 37064
    jsr     transicao_preenche.l                        ; 37068 Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5,$ec18.w                                 ; 3706E controle_de_video
    moveq   #$0,d0                                      ; 37074
    jsr     espera_quadro.l                             ; 37076 Espera a interrupcao de quadro.
    jsr     transicao_abre.l                            ; 3707C Abre a janela retangular.
    move.w  #$f0,d0                                     ; 37082
    jsr     espera_quadro.l                             ; 37086 Espera a interrupcao de quadro.
    jmp     transicao_fecha.l                           ; 3708C

sub_37092:
    lea.l   $100000.l,a1                                ; 37092
    adda.w  (a0)+,a1                                    ; 37098
    move.l  (a0)+,d7                                    ; 3709A
    move.w  d7,d6                                       ; 3709C
    swap    d7                                          ; 3709E
loc_370A0:
    swap    d7                                          ; 370A0
    movea.l a1,a2                                       ; 370A2
loc_370A4:
    move.w  (a0)+,(a1)+                                 ; 370A4
    dbra    d7,loc_370A4                                ; 370A6
    lea.l   $80(a2),a1                                  ; 370AA
    move.w  d6,d7                                       ; 370AE
    swap    d7                                          ; 370B0
    dbra    d7,loc_370A0                                ; 370B2
    rts                                                 ; 370B6
