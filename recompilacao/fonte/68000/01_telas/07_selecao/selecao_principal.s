* Golden Axe (Sega System 16B): Selecao de personagem: rotina principal e contagem
* $00CEA a $00F55

* Selecao de personagem com contagem de 15 segundos.
tela_selecao:
    lea.l   $ff00.w,a7                                  ; 00CEA
    move.w  #$2300,sr                                   ; 00CEE
    bsr.w   sub_01C1A                                   ; 00CF2
    clr.w   $ed4a.w                                     ; 00CF6 fase
    bclr.b  #$5,$ec18.w                                 ; 00CFA controle_de_video
    moveq   #$0,d0                                      ; 00D00
    jsr     espera_quadro.l                             ; 00D02 Espera a interrupcao de quadro.
    bsr.w   sub_00980                                   ; 00D08
    btst.b  #$6,$ec1b.w                                 ; 00D0C
    bne.w   loc_00D7C                                   ; 00D12
    bset.b  #$5,$ec18.w                                 ; 00D16 controle_de_video
    moveq   #$0,d0                                      ; 00D1C
    jsr     espera_quadro.l                             ; 00D1E Espera a interrupcao de quadro.
loc_00D24:
    bsr.w   sub_01CCC                                   ; 00D24
    move.b  $e020.w,d0                                  ; 00D28
    move.b  $e01e.w,d1                                  ; 00D2C
    not.b   d0                                          ; 00D30
    and.w   d1,d0                                       ; 00D32
    move.w  d0,d1                                       ; 00D34
    andi.w  #$7,d0                                      ; 00D36
    bne.b   loc_00D6E                                   ; 00D3A
    andi.w  #$f0,d1                                     ; 00D3C
    beq.b   loc_00D52                                   ; 00D40
    addq.b  #$1,$ed4a.w                                 ; 00D42 fase
    cmpi.b  #$5,$ed4a.w                                 ; 00D46 fase
    bcs.b   loc_00D52                                   ; 00D4C
    clr.b   $ed4a.w                                     ; 00D4E fase
loc_00D52:
    lea.l   $110756.l,a0                                ; 00D52
    move.w  #$231,d0                                    ; 00D58
    add.b   $ed4a.w,d0                                  ; 00D5C fase
    move.w  d0,(a0)                                     ; 00D60
    moveq   #$0,d0                                      ; 00D62
    jsr     espera_quadro.l                             ; 00D64 Espera a interrupcao de quadro.
    bra.w   loc_00D24                                   ; 00D6A
loc_00D6E:
    bclr.b  #$5,$ec18.w                                 ; 00D6E controle_de_video
    moveq   #$0,d0                                      ; 00D74
    jsr     espera_quadro.l                             ; 00D76 Espera a interrupcao de quadro.
loc_00D7C:
    bsr.w   sub_01C90                                   ; 00D7C
    bsr.w   sub_020FC                                   ; 00D80
    btst.b  #$0,$ec28.w                                 ; 00D84
    beq.b   loc_00D90                                   ; 00D8A
    bsr.w   sub_022BA                                   ; 00D8C
loc_00D90:
    btst.b  #$0,$ec29.w                                 ; 00D90
    beq.b   loc_00D9C                                   ; 00D96
    bsr.w   sub_022CC                                   ; 00D98
loc_00D9C:
    move.b  #$15,$ec2c.w                                ; 00D9C
    jsr     laco_dos_objetos.l                          ; 00DA2 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    bsr.w   transicao_preenche                          ; 00DA8 Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5,$ec18.w                                 ; 00DAC controle_de_video
    moveq   #$0,d0                                      ; 00DB2
    jsr     espera_quadro.l                             ; 00DB4 Espera a interrupcao de quadro.
    move.b  #$c5,d0                                     ; 00DBA
    jsr     toca_som.l                                  ; 00DBE Poe o comando D0 na fila $EC40.
    bsr.w   transicao_abre                              ; 00DC4 Abre a janela retangular.
loc_00DC8:
    btst.b  #$0,$ec28.w                                 ; 00DC8
    bne.b   loc_00DE6                                   ; 00DCE
    btst.b  #$4,$ec96.w                                 ; 00DD0
    bne.b   loc_00DE6                                   ; 00DD6
    bsr.w   sub_00EAA                                   ; 00DD8
    bcs.b   loc_00DE6                                   ; 00DDC
    bsr.w   sub_00F0C                                   ; 00DDE
    bsr.w   sub_022BA                                   ; 00DE2
loc_00DE6:
    btst.b  #$0,$ec29.w                                 ; 00DE6
    bne.b   loc_00E04                                   ; 00DEC
    btst.b  #$5,$ec96.w                                 ; 00DEE
    bne.b   loc_00E04                                   ; 00DF4
    bsr.w   sub_00EAA                                   ; 00DF6
    bcs.b   loc_00E04                                   ; 00DFA
    bsr.w   sub_00ED4                                   ; 00DFC
    bsr.w   sub_022CC                                   ; 00E00
loc_00E04:
    bsr.w   sub_01CCC                                   ; 00E04
    jsr     laco_dos_objetos.l                          ; 00E08 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    move.b  $ec2c.w,d0                                  ; 00E0E
    addq.b  #$1,$ec2d.w                                 ; 00E12
    cmpi.b  #$3c,$ec2d.w                                ; 00E16
    bcs.b   loc_00E28                                   ; 00E1C
    moveq   #$1,d1                                      ; 00E1E
    sbcd    d1,d0                                       ; 00E20
    bcs.b   loc_00E38                                   ; 00E22
    clr.b   $ec2d.w                                     ; 00E24
loc_00E28:
    move.b  d0,$ec2c.w                                  ; 00E28
    moveq   #$0,d0                                      ; 00E2C
    jsr     espera_quadro.l                             ; 00E2E Espera a interrupcao de quadro.
    bra.w   loc_00DC8                                   ; 00E34
loc_00E38:
    bsr.w   sub_02372                                   ; 00E38
loc_00E3C:
    jsr     laco_dos_objetos.l                          ; 00E3C 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0,d0                                      ; 00E42
    jsr     espera_quadro.l                             ; 00E44 Espera a interrupcao de quadro.
    lea.l   $ffffc04c.l,a0                              ; 00E4A
    moveq   #$5,d0                                      ; 00E50
loc_00E52:
    tst.b   (a0)                                        ; 00E52
    bne.b   loc_00E3C                                   ; 00E54
    lea.l   $80(a0),a0                                  ; 00E56
    dbra    d0,loc_00E52                                ; 00E5A
    move.w  #$40,$ec9c.w                                ; 00E5E
    bsr.w   transicao_fecha                             ; 00E64 Fecha a janela retangular.
    btst.b  #$0,$ec28.w                                 ; 00E68
    beq.b   loc_00E76                                   ; 00E6E
    move.b  #$1,$e030.w                                 ; 00E70 nivel_da_magia
loc_00E76:
    btst.b  #$0,$ec29.w                                 ; 00E76
    beq.b   loc_00E84                                   ; 00E7C
    move.b  #$1,$e0b0.w                                 ; 00E7E
loc_00E84:
    bset.b  #$6,$ec26.w                                 ; 00E84
    bra.w   tela_fase                                   ; 00E8A
    move.w  d1,d2                                       ; 00E8E
loc_00E90:
    ror.l   #$4,d0                                      ; 00E90
    dbra    d2,loc_00E90                                ; 00E92
loc_00E96:
    rol.l   #$4,d0                                      ; 00E96
    move.b  d0,d2                                       ; 00E98
    andi.w  #$f,d2                                      ; 00E9A
    addi.w  #$30,d2                                     ; 00E9E
    move.w  d2,(a0)+                                    ; 00EA2
    dbra    d1,loc_00E96                                ; 00EA4
    rts                                                 ; 00EA8

sub_00EAA:
    bsr.b   sub_00EB8                                   ; 00EAA
    bcs.b   loc_00ED2                                   ; 00EAC
    move.b  d1,$ec00.w                                  ; 00EAE
    move.w  #$0,ccr                                     ; 00EB2
    rts                                                 ; 00EB6

sub_00EB8:
    moveq   #$0,d7                                      ; 00EB8
    tst.b   $ec1a.w                                     ; 00EBA
    beq.b   loc_00ECC                                   ; 00EBE
    moveq   #$1,d7                                      ; 00EC0
    btst.b  #$0,$ec1b.w                                 ; 00EC2
    bne.b   loc_00ECC                                   ; 00EC8
    moveq   #$2,d7                                      ; 00ECA
loc_00ECC:
    move.b  $ec00.w,d1                                  ; 00ECC
    sub.b   d7,d1                                       ; 00ED0
loc_00ED2:
    rts                                                 ; 00ED2

sub_00ED4:
    btst.b  #$0,$ec26.w                                 ; 00ED4
    bne.b   loc_00EF4                                   ; 00EDA
    move.b  #$3,$c43035.l                               ; 00EDC
    btst.b  #$4,$ec29.w                                 ; 00EE4
    beq.b   loc_00EF4                                   ; 00EEA
    move.b  #$3,$c43035.l                               ; 00EEC
loc_00EF4:
    move.b  #$1,$ec29.w                                 ; 00EF4
    move.b  $ec19.w,$e098.w                             ; 00EFA frascos_p2
    move.b  #$1,$e09a.w                                 ; 00F00
    clr.l   $e090.w                                     ; 00F06
    bra.b   loc_00F42                                   ; 00F0A

sub_00F0C:
    btst.b  #$0,$ec26.w                                 ; 00F0C
    bne.b   loc_00F2C                                   ; 00F12
    move.b  #$1,$c43035.l                               ; 00F14
    btst.b  #$4,$ec28.w                                 ; 00F1C
    beq.b   loc_00F2C                                   ; 00F22
    move.b  #$1,$c43035.l                               ; 00F24
loc_00F2C:
    move.b  #$1,$ec28.w                                 ; 00F2C
    move.b  $ec19.w,$e018.w                             ; 00F32 frascos_p1
    move.b  #$1,$e01a.w                                 ; 00F38
    clr.l   $e010.w                                     ; 00F3E
loc_00F42:
    moveq   #$0,d0                                      ; 00F42
    move.b  d0,$ec09.w                                  ; 00F44
    move.b  d0,$ec0a.w                                  ; 00F48
    move.b  d0,$ec0d.w                                  ; 00F4C
    move.b  d0,$ec0e.w                                  ; 00F50
    rts                                                 ; 00F54
