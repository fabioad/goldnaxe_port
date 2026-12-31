; ====================================================================================================
; Golden Axe (Sega System 16B) - Bonus dos gnomos: acampamento a noite
; ROM do 68000: $018AA a $019AB
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Bonus dos gnomos; relogio em $ECC0.
fase_bonus:
    clr.b   $ec3c.w                                 ; 018AA  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 018AE  31fcec40ec3e
    move.b  #$1, $ecc0.w                            ; 018B4  11fc0001ecc0  bonus_dos_gnomos
    bclr.b  #$5, $ec18.w                            ; 018BA  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 018C0  7000
    jsr     espera_quadro                           ; 018C2  4eb900003c90  Espera a interrupcao de quadro.
    moveq   #$0, d0                                 ; 018C8  7000
    move.w  d0, $ed52.w                             ; 018CA  31c0ed52
    move.l  d0, $e500.w                             ; 018CE  21c0e500  montarias_livres
    move.l  d0, $e504.w                             ; 018D2  21c0e504
    move.l  d0, $e508.w                             ; 018D6  21c0e508
    move.l  d0, $e50c.w                             ; 018DA  21c0e50c
    move.b  d0, $ec9f.w                             ; 018DE  11c0ec9f  magia_em_curso
    move.w  d0, $ed48.w                             ; 018E2  31c0ed48
    move.w  d0, $ec2a.w                             ; 018E6  31c0ec2a  contador_de_quadros
    move.w  d0, $ec2c.w                             ; 018EA  31c0ec2c
    jsr     sub_039B2                               ; 018EE  4eb9000039b2
    jsr     sub_03F48                               ; 018F4  4eb900003f48
    jsr     sub_039E4                               ; 018FA  4eb9000039e4
    jsr     sub_03A0A                               ; 01900  4eb900003a0a
    bsr.w   sub_01C4C                               ; 01906  61000344
    bsr.w   sub_01C90                               ; 0190A  61000384
    jsr     aparicao_bonus                          ; 0190E  4eb90000c1c8  Usa a tabela $38EF6.
    btst.b  #$0, $ec28.w                            ; 01914  08380000ec28
    beq.b   loc_01922                               ; 0191A  6706
    jsr     cria_jogador_1                          ; 0191C  4eb90000a700
loc_01922:
    btst.b  #$0, $ec29.w                            ; 01922  08380000ec29
    beq.b   loc_01930                               ; 01928  6706
    jsr     cria_jogador_2                          ; 0192A  4eb90000a738
loc_01930:
    btst.b  #$1, $ec28.w                            ; 01930  08380001ec28
    beq.b   loc_0193E                               ; 01936  6706
    jsr     sub_025FC                               ; 01938  4eb9000025fc
loc_0193E:
    btst.b  #$1, $ec29.w                            ; 0193E  08380001ec29
    beq.b   loc_0194C                               ; 01944  6706
    jsr     sub_025E4                               ; 01946  4eb9000025e4
loc_0194C:
    bclr.b  #$4, $ec28.w                            ; 0194C  08b80004ec28
    beq.b   loc_01962                               ; 01952  670e
    cmpi.b  #$5, $ed4a.w                            ; 01954  0c380005ed4a  fase
    bcc.b   loc_01962                               ; 0195A  6406
    bset.b  #$3, $ec28.w                            ; 0195C  08f80003ec28
loc_01962:
    bclr.b  #$4, $ec29.w                            ; 01962  08b80004ec29
    beq.b   loc_01978                               ; 01968  670e
    cmpi.b  #$5, $ed4a.w                            ; 0196A  0c380005ed4a  fase
    bcc.b   loc_01978                               ; 01970  6406
    bset.b  #$3, $ec29.w                            ; 01972  08f80003ec29
loc_01978:
    jsr     aparicao_le_tabela                      ; 01978  4eb90000c274  Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos                        ; 0197E  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     ciclos_de_paleta                        ; 01984  4eb900037d36  Tres ciclos por fase, indice em $67E90.
    bsr.w   transicao_preenche                      ; 0198A  61000020  Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5, $ec18.w                            ; 0198E  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 01994  7000
    jsr     espera_quadro                           ; 01996  4eb900003c90  Espera a interrupcao de quadro.
    moveq   #$c6, d0                                ; 0199C  70c6
    jsr     toca_som                                ; 0199E  4eb900003616  Poe o comando D0 na fila $EC40.
    bsr.w   transicao_abre                          ; 019A4  61000062  Abre a janela retangular.
    bra.w   loc_01124                               ; 019A8  6000f77a
