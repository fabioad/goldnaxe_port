; ====================================================================================================
; Golden Axe (Sega System 16B) - Tela de propaganda: rotina principal
; ROM do 68000: $00764 a $00797
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Tela de propaganda.
tela_propaganda:
    move.w  #$12c, $ec2a.w                          ; 00764  31fc012cec2a  contador_de_quadros
    bsr.w   sub_01F9E                               ; 0076A  61001832
    bset.b  #$5, $ec18.w                            ; 0076E  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00774  7000
    jsr     espera_quadro                           ; 00776  4eb900003c90  Espera a interrupcao de quadro.
loc_0077C:
    jsr     sub_03F04                               ; 0077C  4eb900003f04
    bsr.w   sub_01E7C                               ; 00782  610016f8
    moveq   #$0, d0                                 ; 00786  7000
    jsr     espera_quadro                           ; 00788  4eb900003c90  Espera a interrupcao de quadro.
    subq.w  #$1, $ec2a.w                            ; 0078E  5378ec2a  contador_de_quadros
    bcc.b   loc_0077C                               ; 00792  64e8
    bra.w   sub_00650                               ; 00794  6000feba
