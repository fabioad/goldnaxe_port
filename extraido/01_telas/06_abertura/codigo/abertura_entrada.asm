; ====================================================================================================
; Golden Axe (Sega System 16B) - Entradas da tabela de atracao para a abertura e o aviso do FBI
; ROM do 68000: $00754 a $00763
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_00754:
    jmp     tela_abertura                           ; 00754  4ef9000370b8

; --------------------------------------------------------------------------------
sub_0075A:
    jsr     tela_aviso_fbi                          ; 0075A  4eb900037022  Copia os dois blocos de $652FE e segura a imagem por 240 quadros.
    bra.w   sub_00650                               ; 00760  6000feee
