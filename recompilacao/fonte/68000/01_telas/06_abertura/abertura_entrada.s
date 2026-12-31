* Golden Axe (Sega System 16B): Entradas da tabela de atracao para a abertura e o aviso do FBI
* $00754 a $00763
    jmp     tela_abertura.l                             ; 00754
    jsr     tela_aviso_fbi.l                            ; 0075A Copia os dois blocos de $652FE e segura a imagem por 240 quadros.
    bra.w   sub_00650                                   ; 00760
