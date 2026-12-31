* Golden Axe (Sega System 16B): Game over: rotina principal
* $01AD0 a $01B9B

* Game over.
tela_game_over:
    jsr     sub_03962.l                                 ; 01AD0
    moveq   #$1,d0                                      ; 01AD6
    bsr.b   sub_01B18                                   ; 01AD8
    move.b  #$1,$ecc2.w                                 ; 01ADA
    bsr.w   sub_020A4                                   ; 01AE0
    move.b  #$c4,d0                                     ; 01AE4
    jsr     toca_som.l                                  ; 01AE8 Poe o comando D0 na fila $EC40.
    bsr.w   sub_01C4C                                   ; 01AEE
    move.w  #$5a,d0                                     ; 01AF2
    jsr     espera_quadro.l                             ; 01AF6 Espera a interrupcao de quadro.
    bsr.w   transicao_fecha                             ; 01AFC Fecha a janela retangular.
    clr.b   $ecc2.w                                     ; 01B00
    jsr     tela_ranking.l                              ; 01B04 Ranking.
    move.b  #$1,$ec26.w                                 ; 01B0A
    bsr.w   transicao_fecha                             ; 01B10 Fecha a janela retangular.
    bra.w   laco_da_atracao                             ; 01B14

sub_01B18:
    move.w  #$40,$ec9c.w                                ; 01B18
    move.w  d0,-(a7)                                    ; 01B1E
loc_01B20:
    subq.w  #$1,$ec9c.w                                 ; 01B20
    move.w  $ec9c.w,d0                                  ; 01B24
    jsr     toca_som.l                                  ; 01B28 Poe o comando D0 na fila $EC40.
    move.w  (a7),d0                                     ; 01B2E
    jsr     espera_quadro.l                             ; 01B30 Espera a interrupcao de quadro.
    cmpi.w  #$20,$ec9c.w                                ; 01B36
    bhi.b   loc_01B20                                   ; 01B3C
    move.w  (a7)+,d0                                    ; 01B3E
    moveq   #$0,d0                                      ; 01B40
    jsr     toca_som.l                                  ; 01B42 Poe o comando D0 na fila $EC40.
    moveq   #$40,d0                                     ; 01B48
    jmp     toca_som.l                                  ; 01B4A
    clr.w   $ec2c.w                                     ; 01B50
    bsr.w   sub_01F30                                   ; 01B54
loc_01B58:
    moveq   #$0,d0                                      ; 01B58
    jsr     espera_quadro.l                             ; 01B5A Espera a interrupcao de quadro.
    bsr.w   sub_01B9C                                   ; 01B60
    jsr     laco_dos_objetos.l                          ; 01B64 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     sub_0C736.l                                 ; 01B6A
    cmpi.b  #$4,$ec2c.w                                 ; 01B70
    bcs.b   loc_01B58                                   ; 01B76
    bra.w   laco_da_atracao                             ; 01B78

sub_01B7C:
    moveq   #$3,d2                                      ; 01B7C
loc_01B7E:
    rol.w   #$4,d0                                      ; 01B7E
    move.w  d0,d1                                       ; 01B80
    andi.w  #$f,d1                                      ; 01B82
    cmpi.w  #$a,d1                                      ; 01B86
    bcs.b   loc_01B90                                   ; 01B8A
    dc.w    $D27C,$0007                                 ; 01B8C add.w #$7, d1
loc_01B90:
    dc.w    $D27C,$0430                                 ; 01B90 add.w #$430, d1
    move.w  d1,(a0)+                                    ; 01B94
    dbra    d2,loc_01B7E                                ; 01B96
    rts                                                 ; 01B9A
