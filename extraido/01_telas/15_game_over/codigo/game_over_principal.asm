; ====================================================================================================
; Golden Axe (Sega System 16B) - Game over: rotina principal
; ROM do 68000: $01AD0 a $01B9B
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Game over.
tela_game_over:
    jsr     sub_03962                               ; 01AD0  4eb900003962
    moveq   #$1, d0                                 ; 01AD6  7001
    bsr.b   sub_01B18                               ; 01AD8  613e
    move.b  #$1, $ecc2.w                            ; 01ADA  11fc0001ecc2
    bsr.w   sub_020A4                               ; 01AE0  610005c2
    move.b  #$c4, d0                                ; 01AE4  103c00c4
    jsr     toca_som                                ; 01AE8  4eb900003616  Poe o comando D0 na fila $EC40.
    bsr.w   sub_01C4C                               ; 01AEE  6100015c
    move.w  #$5a, d0                                ; 01AF2  303c005a
    jsr     espera_quadro                           ; 01AF6  4eb900003c90  Espera a interrupcao de quadro.
    bsr.w   transicao_fecha                         ; 01AFC  6100fece  Fecha a janela retangular.
    clr.b   $ecc2.w                                 ; 01B00  4238ecc2
    jsr     tela_ranking                            ; 01B04  4eb90000484a  Ranking.
    move.b  #$1, $ec26.w                            ; 01B0A  11fc0001ec26
    bsr.w   transicao_fecha                         ; 01B10  6100feba  Fecha a janela retangular.
    bra.w   laco_da_atracao                         ; 01B14  6000eb36

; --------------------------------------------------------------------------------
sub_01B18:
    move.w  #$40, $ec9c.w                           ; 01B18  31fc0040ec9c
    move.w  d0, -(a7)                               ; 01B1E  3f00
loc_01B20:
    subq.w  #$1, $ec9c.w                            ; 01B20  5378ec9c
    move.w  $ec9c.w, d0                             ; 01B24  3038ec9c
    jsr     toca_som                                ; 01B28  4eb900003616  Poe o comando D0 na fila $EC40.
    move.w  (a7), d0                                ; 01B2E  3017
    jsr     espera_quadro                           ; 01B30  4eb900003c90  Espera a interrupcao de quadro.
    cmpi.w  #$20, $ec9c.w                           ; 01B36  0c780020ec9c
    bhi.b   loc_01B20                               ; 01B3C  62e2
    move.w  (a7)+, d0                               ; 01B3E  301f
    moveq   #$0, d0                                 ; 01B40  7000
    jsr     toca_som                                ; 01B42  4eb900003616  Poe o comando D0 na fila $EC40.
    moveq   #$40, d0                                ; 01B48  7040
    jmp     toca_som                                ; 01B4A  4ef900003616

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_01B50:
    clr.w   $ec2c.w                                 ; 01B50  4278ec2c
    bsr.w   sub_01F30                               ; 01B54  610003da
loc_01B58:
    moveq   #$0, d0                                 ; 01B58  7000
    jsr     espera_quadro                           ; 01B5A  4eb900003c90  Espera a interrupcao de quadro.
    bsr.w   sub_01B9C                               ; 01B60  6100003a
    jsr     laco_dos_objetos                        ; 01B64  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     sub_0C736                               ; 01B6A  4eb90000c736
    cmpi.b  #$4, $ec2c.w                            ; 01B70  0c380004ec2c
    bcs.b   loc_01B58                               ; 01B76  65e0
    bra.w   laco_da_atracao                         ; 01B78  6000ead2

; --------------------------------------------------------------------------------
sub_01B7C:
    moveq   #$3, d2                                 ; 01B7C  7403
loc_01B7E:
    rol.w   #$4, d0                                 ; 01B7E  e958
    move.w  d0, d1                                  ; 01B80  3200
    andi.w  #$f, d1                                 ; 01B82  0241000f
    cmpi.w  #$a, d1                                 ; 01B86  0c41000a
    bcs.b   loc_01B90                               ; 01B8A  6504
    add.w   #$7, d1                                 ; 01B8C  d27c0007
loc_01B90:
    add.w   #$430, d1                               ; 01B90  d27c0430
    move.w  d1, (a0)+                               ; 01B94  30c1
    dbra    d2, loc_01B7E                           ; 01B96  51caffe6
    rts                                             ; 01B9A  4e75
