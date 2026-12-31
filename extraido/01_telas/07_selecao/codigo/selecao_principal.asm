; ====================================================================================================
; Golden Axe (Sega System 16B) - Selecao de personagem: rotina principal e contagem
; ROM do 68000: $00CEA a $00F55
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Selecao de personagem com contagem de 15 segundos.
tela_selecao:
    lea.l   $ff00.w, a7                             ; 00CEA  4ff8ff00
    move.w  #$2300, sr                              ; 00CEE  46fc2300
    bsr.w   sub_01C1A                               ; 00CF2  61000f26
    clr.w   $ed4a.w                                 ; 00CF6  4278ed4a  fase
    bclr.b  #$5, $ec18.w                            ; 00CFA  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00D00  7000
    jsr     espera_quadro                           ; 00D02  4eb900003c90  Espera a interrupcao de quadro.
    bsr.w   sub_00980                               ; 00D08  6100fc76
    btst.b  #$6, $ec1b.w                            ; 00D0C  08380006ec1b
    bne.w   loc_00D7C                               ; 00D12  66000068
    bset.b  #$5, $ec18.w                            ; 00D16  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00D1C  7000
    jsr     espera_quadro                           ; 00D1E  4eb900003c90  Espera a interrupcao de quadro.
loc_00D24:
    bsr.w   sub_01CCC                               ; 00D24  61000fa6
    move.b  $e020.w, d0                             ; 00D28  1038e020
    move.b  $e01e.w, d1                             ; 00D2C  1238e01e
    not.b   d0                                      ; 00D30  4600
    and.w   d1, d0                                  ; 00D32  c041
    move.w  d0, d1                                  ; 00D34  3200
    andi.w  #$7, d0                                 ; 00D36  02400007
    bne.b   loc_00D6E                               ; 00D3A  6632
    andi.w  #$f0, d1                                ; 00D3C  024100f0
    beq.b   loc_00D52                               ; 00D40  6710
    addq.b  #$1, $ed4a.w                            ; 00D42  5238ed4a  fase
    cmpi.b  #$5, $ed4a.w                            ; 00D46  0c380005ed4a  fase
    bcs.b   loc_00D52                               ; 00D4C  6504
    clr.b   $ed4a.w                                 ; 00D4E  4238ed4a  fase
loc_00D52:
    lea.l   $110756.l, a0                           ; 00D52  41f900110756
    move.w  #$231, d0                               ; 00D58  303c0231
    add.b   $ed4a.w, d0                             ; 00D5C  d038ed4a  fase
    move.w  d0, (a0)                                ; 00D60  3080
    moveq   #$0, d0                                 ; 00D62  7000
    jsr     espera_quadro                           ; 00D64  4eb900003c90  Espera a interrupcao de quadro.
    bra.w   loc_00D24                               ; 00D6A  6000ffb8
loc_00D6E:
    bclr.b  #$5, $ec18.w                            ; 00D6E  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00D74  7000
    jsr     espera_quadro                           ; 00D76  4eb900003c90  Espera a interrupcao de quadro.
loc_00D7C:
    bsr.w   sub_01C90                               ; 00D7C  61000f12
    bsr.w   sub_020FC                               ; 00D80  6100137a
    btst.b  #$0, $ec28.w                            ; 00D84  08380000ec28
    beq.b   loc_00D90                               ; 00D8A  6704
    bsr.w   sub_022BA                               ; 00D8C  6100152c
loc_00D90:
    btst.b  #$0, $ec29.w                            ; 00D90  08380000ec29
    beq.b   loc_00D9C                               ; 00D96  6704
    bsr.w   sub_022CC                               ; 00D98  61001532
loc_00D9C:
    move.b  #$15, $ec2c.w                           ; 00D9C  11fc0015ec2c
    jsr     laco_dos_objetos                        ; 00DA2  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    bsr.w   transicao_preenche                      ; 00DA8  61000c02  Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5, $ec18.w                            ; 00DAC  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00DB2  7000
    jsr     espera_quadro                           ; 00DB4  4eb900003c90  Espera a interrupcao de quadro.
    move.b  #$c5, d0                                ; 00DBA  103c00c5
    jsr     toca_som                                ; 00DBE  4eb900003616  Poe o comando D0 na fila $EC40.
    bsr.w   transicao_abre                          ; 00DC4  61000c42  Abre a janela retangular.
loc_00DC8:
    btst.b  #$0, $ec28.w                            ; 00DC8  08380000ec28
    bne.b   loc_00DE6                               ; 00DCE  6616
    btst.b  #$4, $ec96.w                            ; 00DD0  08380004ec96
    bne.b   loc_00DE6                               ; 00DD6  660e
    bsr.w   sub_00EAA                               ; 00DD8  610000d0
    bcs.b   loc_00DE6                               ; 00DDC  6508
    bsr.w   sub_00F0C                               ; 00DDE  6100012c
    bsr.w   sub_022BA                               ; 00DE2  610014d6
loc_00DE6:
    btst.b  #$0, $ec29.w                            ; 00DE6  08380000ec29
    bne.b   loc_00E04                               ; 00DEC  6616
    btst.b  #$5, $ec96.w                            ; 00DEE  08380005ec96
    bne.b   loc_00E04                               ; 00DF4  660e
    bsr.w   sub_00EAA                               ; 00DF6  610000b2
    bcs.b   loc_00E04                               ; 00DFA  6508
    bsr.w   sub_00ED4                               ; 00DFC  610000d6
    bsr.w   sub_022CC                               ; 00E00  610014ca
loc_00E04:
    bsr.w   sub_01CCC                               ; 00E04  61000ec6
    jsr     laco_dos_objetos                        ; 00E08  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    move.b  $ec2c.w, d0                             ; 00E0E  1038ec2c
    addq.b  #$1, $ec2d.w                            ; 00E12  5238ec2d
    cmpi.b  #$3c, $ec2d.w                           ; 00E16  0c38003cec2d
    bcs.b   loc_00E28                               ; 00E1C  650a
    moveq   #$1, d1                                 ; 00E1E  7201
    sbcd.b  d1, d0                                  ; 00E20  8101
    bcs.b   loc_00E38                               ; 00E22  6514
    clr.b   $ec2d.w                                 ; 00E24  4238ec2d
loc_00E28:
    move.b  d0, $ec2c.w                             ; 00E28  11c0ec2c
    moveq   #$0, d0                                 ; 00E2C  7000
    jsr     espera_quadro                           ; 00E2E  4eb900003c90  Espera a interrupcao de quadro.
    bra.w   loc_00DC8                               ; 00E34  6000ff92
loc_00E38:
    bsr.w   sub_02372                               ; 00E38  61001538
loc_00E3C:
    jsr     laco_dos_objetos                        ; 00E3C  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0, d0                                 ; 00E42  7000
    jsr     espera_quadro                           ; 00E44  4eb900003c90  Espera a interrupcao de quadro.
    lea.l   $ffffc04c.l, a0                         ; 00E4A  41f9ffffc04c
    moveq   #$5, d0                                 ; 00E50  7005
loc_00E52:
    tst.b   (a0)                                    ; 00E52  4a10
    bne.b   loc_00E3C                               ; 00E54  66e6
    lea.l   $80(a0), a0                             ; 00E56  41e80080
    dbra    d0, loc_00E52                           ; 00E5A  51c8fff6
    move.w  #$40, $ec9c.w                           ; 00E5E  31fc0040ec9c
    bsr.w   transicao_fecha                         ; 00E64  61000b66  Fecha a janela retangular.
    btst.b  #$0, $ec28.w                            ; 00E68  08380000ec28
    beq.b   loc_00E76                               ; 00E6E  6706
    move.b  #$1, $e030.w                            ; 00E70  11fc0001e030  nivel_da_magia
loc_00E76:
    btst.b  #$0, $ec29.w                            ; 00E76  08380000ec29
    beq.b   loc_00E84                               ; 00E7C  6706
    move.b  #$1, $e0b0.w                            ; 00E7E  11fc0001e0b0
loc_00E84:
    bset.b  #$6, $ec26.w                            ; 00E84  08f80006ec26
    bra.w   tela_fase                               ; 00E8A  600000ca

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_00E8E:
    move.w  d1, d2                                  ; 00E8E  3401
loc_00E90:
    ror.l   #$4, d0                                 ; 00E90  e898
    dbra    d2, loc_00E90                           ; 00E92  51cafffc
loc_00E96:
    rol.l   #$4, d0                                 ; 00E96  e998
    move.b  d0, d2                                  ; 00E98  1400
    andi.w  #$f, d2                                 ; 00E9A  0242000f
    addi.w  #$30, d2                                ; 00E9E  06420030
    move.w  d2, (a0)+                               ; 00EA2  30c2
    dbra    d1, loc_00E96                           ; 00EA4  51c9fff0
    rts                                             ; 00EA8  4e75

; --------------------------------------------------------------------------------
sub_00EAA:
    bsr.b   sub_00EB8                               ; 00EAA  610c
    bcs.b   loc_00ED2                               ; 00EAC  6524
    move.b  d1, $ec00.w                             ; 00EAE  11c1ec00
    move.w  #$0, ccr                                ; 00EB2  44fc0000
    rts                                             ; 00EB6  4e75

; --------------------------------------------------------------------------------
sub_00EB8:
    moveq   #$0, d7                                 ; 00EB8  7e00
    tst.b   $ec1a.w                                 ; 00EBA  4a38ec1a
    beq.b   loc_00ECC                               ; 00EBE  670c
    moveq   #$1, d7                                 ; 00EC0  7e01
    btst.b  #$0, $ec1b.w                            ; 00EC2  08380000ec1b
    bne.b   loc_00ECC                               ; 00EC8  6602
    moveq   #$2, d7                                 ; 00ECA  7e02
loc_00ECC:
    move.b  $ec00.w, d1                             ; 00ECC  1238ec00
    sub.b   d7, d1                                  ; 00ED0  9207
loc_00ED2:
    rts                                             ; 00ED2  4e75

; --------------------------------------------------------------------------------
sub_00ED4:
    btst.b  #$0, $ec26.w                            ; 00ED4  08380000ec26
    bne.b   loc_00EF4                               ; 00EDA  6618
    move.b  #$3, $c43035.l                          ; 00EDC  13fc000300c43035
    btst.b  #$4, $ec29.w                            ; 00EE4  08380004ec29
    beq.b   loc_00EF4                               ; 00EEA  6708
    move.b  #$3, $c43035.l                          ; 00EEC  13fc000300c43035
loc_00EF4:
    move.b  #$1, $ec29.w                            ; 00EF4  11fc0001ec29
    move.b  $ec19.w, $e098.w                        ; 00EFA  11f8ec19e098  frascos_p2
    move.b  #$1, $e09a.w                            ; 00F00  11fc0001e09a
    clr.l   $e090.w                                 ; 00F06  42b8e090
    bra.b   loc_00F42                               ; 00F0A  6036

; --------------------------------------------------------------------------------
sub_00F0C:
    btst.b  #$0, $ec26.w                            ; 00F0C  08380000ec26
    bne.b   loc_00F2C                               ; 00F12  6618
    move.b  #$1, $c43035.l                          ; 00F14  13fc000100c43035
    btst.b  #$4, $ec28.w                            ; 00F1C  08380004ec28
    beq.b   loc_00F2C                               ; 00F22  6708
    move.b  #$1, $c43035.l                          ; 00F24  13fc000100c43035
loc_00F2C:
    move.b  #$1, $ec28.w                            ; 00F2C  11fc0001ec28
    move.b  $ec19.w, $e018.w                        ; 00F32  11f8ec19e018  frascos_p1
    move.b  #$1, $e01a.w                            ; 00F38  11fc0001e01a
    clr.l   $e010.w                                 ; 00F3E  42b8e010
loc_00F42:
    moveq   #$0, d0                                 ; 00F42  7000
    move.b  d0, $ec09.w                             ; 00F44  11c0ec09
    move.b  d0, $ec0a.w                             ; 00F48  11c0ec0a
    move.b  d0, $ec0d.w                             ; 00F4C  11c0ec0d
    move.b  d0, $ec0e.w                             ; 00F50  11c0ec0e
    rts                                             ; 00F54  4e75
