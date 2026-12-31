* Golden Axe (Sega System 16B): Tela de propaganda: rotina principal
* $00764 a $00797

* Tela de propaganda.
tela_propaganda:
    move.w  #$12c,$ec2a.w                               ; 00764 contador_de_quadros
    bsr.w   sub_01F9E                                   ; 0076A
    bset.b  #$5,$ec18.w                                 ; 0076E controle_de_video
    moveq   #$0,d0                                      ; 00774
    jsr     espera_quadro.l                             ; 00776 Espera a interrupcao de quadro.
loc_0077C:
    jsr     sub_03F04.l                                 ; 0077C
    bsr.w   sub_01E7C                                   ; 00782
    moveq   #$0,d0                                      ; 00786
    jsr     espera_quadro.l                             ; 00788 Espera a interrupcao de quadro.
    subq.w  #$1,$ec2a.w                                 ; 0078E contador_de_quadros
    bcc.b   loc_0077C                                   ; 00792
    bra.w   sub_00650                                   ; 00794
