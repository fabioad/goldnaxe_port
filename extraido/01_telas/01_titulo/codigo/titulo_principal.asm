; ====================================================================================================
; Golden Axe (Sega System 16B) - Titulo: rotina principal
; ROM do 68000: $00710 a $00753
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Tela do titulo.
tela_titulo:
    jsr     prepara_titulo                          ; 00710  4eb9000053d8  Cria os objetos do titulo.
    bset.b  #$5, $ec18.w                            ; 00716  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 0071C  7000
    jsr     espera_quadro                           ; 0071E  4eb900003c90  Espera a interrupcao de quadro.
loc_00724:
    jsr     sub_03F04                               ; 00724  4eb900003f04
    bsr.w   sub_01E7C                               ; 0072A  61001750
    jsr     laco_dos_objetos                        ; 0072E  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0, d0                                 ; 00734  7000
    jsr     espera_quadro                           ; 00736  4eb900003c90  Espera a interrupcao de quadro.
    jsr     laco_do_titulo                          ; 0073C  4eb900005580  Laco do titulo.
    addq.w  #$1, $ec2a.w                            ; 00742  5278ec2a  contador_de_quadros
    tst.b   $ec2c.w                                 ; 00746  4a38ec2c
    beq.b   loc_00724                               ; 0074A  67d8
    bsr.w   transicao_fecha                         ; 0074C  6100127e  Fecha a janela retangular.
    bra.w   sub_00650                               ; 00750  6000fefe
