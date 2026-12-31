* Golden Axe (Sega System 16B): Fase: encerramento e passagem para mapa e bonus
* $01806 a $018A9

* Decide entre bonus, mapa e final.
fim_de_fase:
    bclr.b  #$5,$ec26.w                                 ; 01806
    bsr.w   transicao_fecha                             ; 0180C Fecha a janela retangular.
    cmpi.b  #$4,$ed4a.w                                 ; 01810 fase
    bcc.b   loc_01856                                   ; 01816
    lea.l   $c000.w,a0                                  ; 01818 objetos
    lea.l   $c200.w,a1                                  ; 0181C objeto_jogador2
    move.b  $70(a0),$e038.w                             ; 01820
    move.b  $70(a1),$e0b8.w                             ; 01826
    tst.b   $ecc0.w                                     ; 0182C bonus_dos_gnomos
    beq.b   fase_bonus                                  ; 01830
    bclr.b  #$5,$ec18.w                                 ; 01832 controle_de_video
    moveq   #$0,d0                                      ; 01838
    jsr     espera_quadro.l                             ; 0183A Espera a interrupcao de quadro.
    move.w  $ed36.w,-(a7)                               ; 01840
    jsr     tela_mapa.l                                 ; 01844 Mapa entre fases.
    move.w  (a7)+,$ed36.w                               ; 0184A
    addq.b  #$1,$ed4a.w                                 ; 0184E fase
    bra.w   tela_fase                                   ; 01852
loc_01856:
    bclr.b  #$5,$ec18.w                                 ; 01856 controle_de_video
    moveq   #$0,d0                                      ; 0185C
    jsr     espera_quadro.l                             ; 0185E Espera a interrupcao de quadro.
    cmpi.b  #$1,$ec28.w                                 ; 01864
    bne.b   loc_01876                                   ; 0186A
    lea.l   $e000.w,a4                                  ; 0186C jogador1
    jsr     sub_06A58.l                                 ; 01870
loc_01876:
    cmpi.b  #$1,$ec29.w                                 ; 01876
    bne.b   loc_01888                                   ; 0187C
    lea.l   $e080.w,a4                                  ; 0187E jogador2
    jsr     sub_06A58.l                                 ; 01882
loc_01888:
    jsr     tela_mapa.l                                 ; 01888 Mapa entre fases.
    jsr     tela_final.l                                ; 0188E Final do jogo.
    jsr     tela_ranking.l                              ; 01894 Ranking.
    move.b  #$1,$ec26.w                                 ; 0189A
    bsr.w   transicao_fecha                             ; 018A0 Fecha a janela retangular.
    jmp     laco_da_atracao.l                           ; 018A4
