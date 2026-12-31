; ====================================================================================================
; Golden Axe (Sega System 16B) - Fase: encerramento e passagem para mapa e bonus
; ROM do 68000: $01806 a $018A9
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Decide entre bonus, mapa e final.
fim_de_fase:
    bclr.b  #$5, $ec26.w                            ; 01806  08b80005ec26
    bsr.w   transicao_fecha                         ; 0180C  610001be  Fecha a janela retangular.
    cmpi.b  #$4, $ed4a.w                            ; 01810  0c380004ed4a  fase
    bcc.b   loc_01856                               ; 01816  643e
    lea.l   $c000.w, a0                             ; 01818  41f8c000  objetos
    lea.l   $c200.w, a1                             ; 0181C  43f8c200  objeto_jogador2
    move.b  $70(a0), $e038.w                        ; 01820  11e80070e038
    move.b  $70(a1), $e0b8.w                        ; 01826  11e90070e0b8
    tst.b   $ecc0.w                                 ; 0182C  4a38ecc0  bonus_dos_gnomos
    beq.b   fase_bonus                              ; 01830  6778
    bclr.b  #$5, $ec18.w                            ; 01832  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 01838  7000
    jsr     espera_quadro                           ; 0183A  4eb900003c90  Espera a interrupcao de quadro.
    move.w  $ed36.w, -(a7)                          ; 01840  3f38ed36
    jsr     tela_mapa                               ; 01844  4eb90000710a  Mapa entre fases.
    move.w  (a7)+, $ed36.w                          ; 0184A  31dfed36
    addq.b  #$1, $ed4a.w                            ; 0184E  5238ed4a  fase
    bra.w   tela_fase                               ; 01852  6000f702
loc_01856:
    bclr.b  #$5, $ec18.w                            ; 01856  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 0185C  7000
    jsr     espera_quadro                           ; 0185E  4eb900003c90  Espera a interrupcao de quadro.
    cmpi.b  #$1, $ec28.w                            ; 01864  0c380001ec28
    bne.b   loc_01876                               ; 0186A  660a
    lea.l   $e000.w, a4                             ; 0186C  49f8e000  jogador1
    jsr     sub_06A58                               ; 01870  4eb900006a58
loc_01876:
    cmpi.b  #$1, $ec29.w                            ; 01876  0c380001ec29
    bne.b   loc_01888                               ; 0187C  660a
    lea.l   $e080.w, a4                             ; 0187E  49f8e080  jogador2
    jsr     sub_06A58                               ; 01882  4eb900006a58
loc_01888:
    jsr     tela_mapa                               ; 01888  4eb90000710a  Mapa entre fases.
    jsr     tela_final                              ; 0188E  4eb90003652e  Final do jogo.
    jsr     tela_ranking                            ; 01894  4eb90000484a  Ranking.
    move.b  #$1, $ec26.w                            ; 0189A  11fc0001ec26
    bsr.w   transicao_fecha                         ; 018A0  6100012a  Fecha a janela retangular.
    jmp     laco_da_atracao                         ; 018A4  4ef90000064c
