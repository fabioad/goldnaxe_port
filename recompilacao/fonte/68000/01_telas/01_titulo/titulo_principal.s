* Golden Axe (Sega System 16B): Titulo: rotina principal
* $00710 a $00753

* Tela do titulo.
tela_titulo:
    jsr     prepara_titulo.l                            ; 00710 Cria os objetos do titulo.
    bset.b  #$5,$ec18.w                                 ; 00716 controle_de_video
    moveq   #$0,d0                                      ; 0071C
    jsr     espera_quadro.l                             ; 0071E Espera a interrupcao de quadro.
loc_00724:
    jsr     sub_03F04.l                                 ; 00724
    bsr.w   sub_01E7C                                   ; 0072A
    jsr     laco_dos_objetos.l                          ; 0072E 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0,d0                                      ; 00734
    jsr     espera_quadro.l                             ; 00736 Espera a interrupcao de quadro.
    jsr     laco_do_titulo.l                            ; 0073C Laco do titulo.
    addq.w  #$1,$ec2a.w                                 ; 00742 contador_de_quadros
    tst.b   $ec2c.w                                     ; 00746
    beq.b   loc_00724                                   ; 0074A
    bsr.w   transicao_fecha                             ; 0074C Fecha a janela retangular.
    bra.w   sub_00650                                   ; 00750
