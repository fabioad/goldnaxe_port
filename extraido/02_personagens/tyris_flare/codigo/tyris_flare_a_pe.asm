; ====================================================================================================
; Golden Axe (Sega System 16B) - Tyris Flare a pe: estados, golpes e scripts
; ROM do 68000: $10C7E a $12133
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_tyris_flare:
    move.b  #$14, $b(a6)                            ; 10C7E  1d7c0014000b  paleta
    lea.l   $10ce4(pc), a0                          ; 10C84  41fa005e  tyris_flare
    move.l  a0, $2(a6)                              ; 10C88  2d480002  manipulador
    lea.l   $1192a(pc), a0                          ; 10C8C  41fa0c9c  script_1192A
    tst.b   $ecc0.w                                 ; 10C90  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_10CAC                               ; 10C94  6716
    lea.l   $12112(pc), a0                          ; 10C96  41fa147a  script_12112
    move.b  #$20, $22(a6)                           ; 10C9A  1d7c00200022  estado
    tst.b   $8(a6)                                  ; 10CA0  4a2e0008  numero_do_slot
    beq.b   loc_10CAC                               ; 10CA4  6706
    move.b  #$80, $c(a6)                            ; 10CA6  1d7c0080000c  direcao(b7)/costas(b4)
loc_10CAC:
    move.l  a0, $28(a6)                             ; 10CAC  2d480028  script
    move.b  #$0, $71(a6)                            ; 10CB0  1d7c00000071
    move.b  #$78, $26(a6)                           ; 10CB6  1d7c00780026  temporizador
    move.b  #$7f, $73(a6)                           ; 10CBC  1d7c007f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 10CC2  1d7c007f0072  golpes_que_recebe
    move.b  #$9, $31(a5)                            ; 10CC8  1b7c00090031
    jsr     aloca_paleta                            ; 10CCE  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   tyris_flare                             ; 10CD4  610e
    moveq   #$16, d0                                ; 10CD6  7016
    jsr     cria_arma                               ; 10CD8  4eb90000aeb0  Cria o objeto da arma no slot seguinte.
    jmp     sub_0C660                               ; 10CDE  4ef90000c660

; --------------------------------------------------------------------------------
tyris_flare:
    tst.b   $ec9f.w                                 ; 10CE4  4a38ec9f  magia_em_curso
    beq.b   loc_10CF8                               ; 10CE8  670e
    cmpi.b  #$2, $ec9f.w                            ; 10CEA  0c380002ec9f  magia_em_curso
    beq.b   loc_10CF8                               ; 10CF0  6706
    jmp     desenha_base_centro                     ; 10CF2  4ef9000041fa
loc_10CF8:
    jsr     restaura_posicao                        ; 10CF8  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 10CFE  08ae0007000d
    bclr.b  #$2, $0(a6)                             ; 10D04  08ae00020000  flags
    beq.b   loc_10D36                               ; 10D0A  672a
    lea.l   $1213e.l, a0                            ; 10D0C  41f90001213e
    cmpi.b  #$1, $1(a6)                             ; 10D12  0c2e00010001
    beq.b   loc_10D2E                               ; 10D18  6714
    lea.l   $12d8a.l, a0                            ; 10D1A  41f900012d8a
    cmpi.b  #$2, $1(a6)                             ; 10D20  0c2e00020001
    beq.b   loc_10D2E                               ; 10D26  6706
    lea.l   $138c6.l, a0                            ; 10D28  41f9000138c6
loc_10D2E:
    jsr     (a0)                                    ; 10D2E  4e90
    movea.l $2(a6), a0                              ; 10D30  206e0002  manipulador
    jmp     (a0)                                    ; 10D34  4ed0
loc_10D36:
    movea.w $38(a6), a5                             ; 10D36  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 10D3A  4a2e0079  golpe_recebido
    beq.b   loc_10D56                               ; 10D3E  6716
    lea.l   $1187e(pc), a0                          ; 10D40  41fa0b3c  tabela_de_reacoes_tyris
    moveq   #$0, d0                                 ; 10D44  7000
    move.b  $79(a6), d0                             ; 10D46  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 10D4A  5340
    add.w   d0, d0                                  ; 10D4C  d040
    add.w   d0, d0                                  ; 10D4E  d040
    movea.l (a0, d0.w), a0                          ; 10D50  20700000
    jsr     (a0)                                    ; 10D54  4e90
loc_10D56:
    btst.b  #$3, $0(a6)                             ; 10D56  082e00030000  flags
    bne.b   loc_10D7A                               ; 10D5C  661c
    cmpi.b  #$13, $22(a6)                           ; 10D5E  0c2e00130022  estado
    beq.b   loc_10D7A                               ; 10D64  6714
    cmpi.w  #$1500, $54(a6)                         ; 10D66  0c6e15000054  altura_do_chao
    bcs.b   loc_10D7A                               ; 10D6C  650c
    cmpi.w  #$1400, $18(a6)                         ; 10D6E  0c6e14000018  y
    bcs.b   loc_10D7A                               ; 10D74  6504
    bsr.w   sub_116DA                               ; 10D76  61000962
loc_10D7A:
    move.b  $1e(a5), d6                             ; 10D7A  1c2d001e
    move.b  $20(a5), d7                             ; 10D7E  1e2d0020
    not.b   d7                                      ; 10D82  4607
    and.b   d6, d7                                  ; 10D84  ce06
    lea.l   $117fa(pc), a0                          ; 10D86  41fa0a72  tabela_de_estados_tyris
    moveq   #$0, d0                                 ; 10D8A  7000
    move.b  $22(a6), d0                             ; 10D8C  102e0022  estado
    add.w   d0, d0                                  ; 10D90  d040
    add.w   d0, d0                                  ; 10D92  d040
    movea.l (a0, d0.w), a0                          ; 10D94  20700000
    jmp     (a0)                                    ; 10D98  4ed0
loc_10D9A:
    move.b  #$0, $22(a6)                            ; 10D9A  1d7c00000022  estado
    lea.l   $1192a(pc), a0                          ; 10DA0  41fa0b88  script_1192A
    move.l  a0, $28(a6)                             ; 10DA4  2d480028  script
    clr.b   $23(a6)                                 ; 10DA8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 10DAC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 10DB2  7000
    move.w  d0, $40(a6)                             ; 10DB4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 10DB8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 10DBC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 10DC0  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 10DC4  7c00
    moveq   #$0, d7                                 ; 10DC6  7e00

; --------------------------------------------------------------------------------
tyris_estado_00_parado:
    bsr.w   sub_111FC                               ; 10DC8  61000432
    bcc.w   loc_1133C                               ; 10DCC  6400056e
    btst.b  #$1, d7                                 ; 10DD0  08070001
    bne.w   loc_11222                               ; 10DD4  6600044c
    btst.b  #$2, d7                                 ; 10DD8  08070002
    beq.b   loc_10DE8                               ; 10DDC  670a
    btst.b  #$4, $58(a6)                            ; 10DDE  082e00040058  colisao
    bne.w   loc_11032                               ; 10DE4  6600024c
loc_10DE8:
    andi.w  #$f0, d6                                ; 10DE8  024600f0
    bne.w   loc_10DF4                               ; 10DEC  66000006
    bra.w   loc_11750                               ; 10DF0  6000095e
loc_10DF4:
    move.b  #$1, $22(a6)                            ; 10DF4  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 10DFA  422e0023  passo_do_script
    move.b  #$4, $24(a6)                            ; 10DFE  1d7c00040024  duracao_do_passo

; --------------------------------------------------------------------------------
tyris_estado_01_andando:
    bsr.w   sub_111FC                               ; 10E04  610003f6
    bcc.w   loc_1133C                               ; 10E08  64000532
    tst.b   $2d(a5)                                 ; 10E0C  4a2d002d
    bne.w   loc_10F16                               ; 10E10  66000104
    btst.b  #$1, d7                                 ; 10E14  08070001
    bne.w   loc_11222                               ; 10E18  66000408
    btst.b  #$2, d7                                 ; 10E1C  08070002
    beq.b   loc_10E2C                               ; 10E20  670a
    btst.b  #$4, $58(a6)                            ; 10E22  082e00040058  colisao
    bne.w   loc_11032                               ; 10E28  66000208
loc_10E2C:
    move.w  #$80, d0                                ; 10E2C  303c0080
    move.w  d0, $42(a6)                             ; 10E30  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 10E34  3d400048  acel_z
    andi.w  #$f0, d6                                ; 10E38  024600f0
    bne.b   loc_10E70                               ; 10E3C  6632
    btst.b  #$6, $ec26.w                            ; 10E3E  08380006ec26
    bne.b   loc_10E4E                               ; 10E44  6608
    subq.b  #$1, $25(a6)                            ; 10E46  532e0025
    beq.w   loc_10D9A                               ; 10E4A  6700ff4e
loc_10E4E:
    moveq   #$0, d0                                 ; 10E4E  7000
    move.w  d0, $44(a6)                             ; 10E50  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 10E54  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 10E58  4a6e0040  vel_x
    bne.w   loc_11750                               ; 10E5C  660008f2
    tst.w   $46(a6)                                 ; 10E60  4a6e0046  vel_z
    bne.w   loc_11750                               ; 10E64  660008ea
    addq.b  #$1, $24(a6)                            ; 10E68  522e0024  duracao_do_passo
    bra.w   loc_11750                               ; 10E6C  600008e2
loc_10E70:
    move.b  #$3c, $25(a6)                           ; 10E70  1d7c003c0025
    move.b  d6, d0                                  ; 10E76  1006
    andi.b  #$c0, d0                                ; 10E78  020000c0
    beq.b   loc_10EB6                               ; 10E7C  6738
    move.b  d6, d0                                  ; 10E7E  1006
    andi.b  #$30, d0                                ; 10E80  02000030
    beq.b   loc_10ED8                               ; 10E84  6752
    move.w  #$5a, d0                                ; 10E86  303c005a
    move.w  d0, $42(a6)                             ; 10E8A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 10E8E  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 10E92  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 10E98  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 10E9E  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 10EA4  08060004
    bne.b   loc_10EE8                               ; 10EA8  663e
    neg.w   $4a(a6)                                 ; 10EAA  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 10EAE  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_10EE8                               ; 10EB4  6032
loc_10EB6:
    clr.w   $44(a6)                                 ; 10EB6  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 10EBA  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 10EC0  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 10EC6  08060004
    bne.b   loc_10EFE                               ; 10ECA  6632
    neg.w   $4a(a6)                                 ; 10ECC  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 10ED0  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_10EFE                               ; 10ED6  6026
loc_10ED8:
    bset.b  #$4, $c(a6)                             ; 10ED8  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 10EDE  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 10EE2  3d7cfe800044  alvo_vel_x
loc_10EE8:
    bset.b  #$7, $c(a6)                             ; 10EE8  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 10EEE  08060007
    bne.b   loc_10EFE                               ; 10EF2  660a
    neg.w   $44(a6)                                 ; 10EF4  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 10EF8  08ae0007000c  direcao(b7)/costas(b4)
loc_10EFE:
    lea.l   $11942(pc), a0                          ; 10EFE  41fa0a42  script_11942
    btst.b  #$4, $c(a6)                             ; 10F02  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_10F0E                               ; 10F08  6604
    lea.l   $11996(pc), a0                          ; 10F0A  41fa0a8a  script_11996
loc_10F0E:
    move.l  a0, $28(a6)                             ; 10F0E  2d480028  script
    bra.w   loc_11750                               ; 10F12  6000083c
loc_10F16:
    move.b  #$2, $22(a6)                            ; 10F16  1d7c00020022  estado
    moveq   #$0, d0                                 ; 10F1C  7000
    move.w  d0, $46(a6)                             ; 10F1E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 10F22  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 10F26  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 10F2A  1d7c00010024  duracao_do_passo
    lea.l   $119ea(pc), a0                          ; 10F30  41fa0ab8  script_119EA
    move.l  a0, $28(a6)                             ; 10F34  2d480028  script

; --------------------------------------------------------------------------------
tyris_estado_02_correndo:
    bsr.w   sub_111FC                               ; 10F38  610002c2
    bcc.w   loc_1133C                               ; 10F3C  640003fe
    btst.b  #$1, d7                                 ; 10F40  08070001
    bne.w   loc_10FB8                               ; 10F44  66000072
    btst.b  #$2, d7                                 ; 10F48  08070002
    beq.b   loc_10F6A                               ; 10F4C  671c
    btst.b  #$4, $58(a6)                            ; 10F4E  082e00040058  colisao
    beq.b   loc_10F6A                               ; 10F54  6714
    move.w  #$100, d0                               ; 10F56  303c0100
    tst.w   $40(a6)                                 ; 10F5A  4a6e0040  vel_x
    bpl.b   loc_10F62                               ; 10F5E  6a02
    neg.w   d0                                      ; 10F60  4440
loc_10F62:
    move.w  d0, $40(a6)                             ; 10F62  3d400040  vel_x
    bra.w   loc_1102A                               ; 10F66  600000c2
loc_10F6A:
    move.b  $58(a6), d0                             ; 10F6A  102e0058  colisao
    andi.w  #$c0, d0                                ; 10F6E  024000c0
    bne.w   loc_10D9A                               ; 10F72  6600fe26
    andi.w  #$f0, d6                                ; 10F76  024600f0
    move.w  #$80, $42(a6)                           ; 10F7A  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 10F80  0c460080
    beq.b   loc_10FA8                               ; 10F84  6722
    cmpi.w  #$40, d6                                ; 10F86  0c460040
    beq.b   loc_10F98                               ; 10F8A  670c
    lea.l   $11942(pc), a0                          ; 10F8C  41fa09b4  script_11942
    move.l  a0, $28(a6)                             ; 10F90  2d480028  script
    bra.w   loc_10DF4                               ; 10F94  6000fe5e
loc_10F98:
    bclr.b  #$7, $c(a6)                             ; 10F98  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 10F9E  3d7c04000044  alvo_vel_x
    bra.w   loc_11750                               ; 10FA4  600007aa
loc_10FA8:
    bset.b  #$7, $c(a6)                             ; 10FA8  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 10FAE  3d7cfc000044  alvo_vel_x
    bra.w   loc_11750                               ; 10FB4  6000079a
loc_10FB8:
    move.b  #$3, $22(a6)                            ; 10FB8  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 10FBE  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 10FC4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 10FC8  1d7c00010024  duracao_do_passo
    lea.l   $11e4a(pc), a0                          ; 10FCE  41fa0e7a  script_11E4A
    move.l  a0, $28(a6)                             ; 10FD2  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 10FD6  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 10FDC  422e0025

; --------------------------------------------------------------------------------
tyris_estado_03_ataque_correndo:
    btst.b  #$4, $58(a6)                            ; 10FE0  082e00040058  colisao
    bne.b   loc_11012                               ; 10FE6  662a
    tst.b   $25(a6)                                 ; 10FE8  4a2e0025
    bne.b   loc_11006                               ; 10FEC  6618
    move.b  $58(a6), d0                             ; 10FEE  102e0058  colisao
    andi.w  #$c0, d0                                ; 10FF2  024000c0
    bne.b   loc_11006                               ; 10FF6  660e
    moveq   #$1, d5                                 ; 10FF8  7a01
    move.l  a5, -(a7)                               ; 10FFA  2f0d
    moveq   #$0, d0                                 ; 10FFC  7000
    movea.l (a7)+, a5                               ; 10FFE  2a5f
    tst.b   d0                                      ; 11000  4a00
    beq.w   loc_11750                               ; 11002  6700074c
loc_11006:
    clr.w   $40(a6)                                 ; 11006  426e0040  vel_x
    clr.w   $44(a6)                                 ; 1100A  426e0044  alvo_vel_x
    bra.w   loc_11750                               ; 1100E  60000740
loc_11012:
    move.b  #$80, d6                                ; 11012  1c3c0080
    moveq   #$0, d7                                 ; 11016  7e00
    btst.b  #$7, $c(a6)                             ; 11018  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_10DF4                               ; 1101E  6600fdd4
    move.b  #$40, d6                                ; 11022  1c3c0040
    bra.w   loc_10DF4                               ; 11026  6000fdcc
loc_1102A:
    move.b  #$5, $22(a6)                            ; 1102A  1d7c00050022  estado
    bra.b   loc_11038                               ; 11030  6006
loc_11032:
    move.b  #$4, $22(a6)                            ; 11032  1d7c00040022  estado
loc_11038:
    lea.l   $11e62(pc), a0                          ; 11038  41fa0e28  script_11E62
    move.l  a0, $28(a6)                             ; 1103C  2d480028  script
    move.b  #$7, $24(a6)                            ; 11040  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 11046  7000
    move.b  d0, $23(a6)                             ; 11048  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1104C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 11050  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 11054  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 11058  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1105C  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 11060  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 11064  08ae00040058  colisao

; --------------------------------------------------------------------------------
tyris_estado_04_salto:
    cmpi.b  #$1, $23(a6)                            ; 1106A  0c2e00010023  passo_do_script
    bcs.w   loc_11750                               ; 11070  650006de
    bne.b   loc_110C0                               ; 11074  664a
    cmpi.b  #$1, $24(a6)                            ; 11076  0c2e00010024  duracao_do_passo
    bne.w   loc_11750                               ; 1107C  660006d2
    move.w  #$fa00, d0                              ; 11080  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 11084  0c2e00040022  estado
    beq.b   loc_11090                               ; 1108A  6704
    move.w  #$f800, d0                              ; 1108C  303cf800
loc_11090:
    move.w  d0, $4c(a6)                             ; 11090  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 11094  024600c0
    beq.w   loc_11750                               ; 11098  670006b6
    move.w  #$ff00, d1                              ; 1109C  323cff00
    bset.b  #$7, $c(a6)                             ; 110A0  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 110A6  08060007
    bne.b   loc_110B4                               ; 110AA  6608
    bclr.b  #$7, $c(a6)                             ; 110AC  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 110B2  4441
loc_110B4:
    move.w  d1, $40(a6)                             ; 110B4  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 110B8  3d410044  alvo_vel_x
    bra.w   loc_11750                               ; 110BC  60000692
loc_110C0:
    btst.b  #$4, $58(a6)                            ; 110C0  082e00040058  colisao
    bne.b   loc_1111A                               ; 110C6  6652
    move.b  #$ff, $24(a6)                           ; 110C8  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 110CE  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 110D4  4a2e004c  vel_y
    bmi.b   loc_110E0                               ; 110D8  6b06
    move.b  #$3, $23(a6)                            ; 110DA  1d7c00030023  passo_do_script
loc_110E0:
    btst.b  #$1, d7                                 ; 110E0  08070001
    bne.w   loc_11158                               ; 110E4  66000072
loc_110E8:
    clr.w   $44(a6)                                 ; 110E8  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 110EC  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 110F2  024600c0
    beq.w   loc_11750                               ; 110F6  67000658
    move.w  #$ff00, d1                              ; 110FA  323cff00
    bset.b  #$7, $c(a6)                             ; 110FE  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 11104  08060007
    bne.b   loc_11112                               ; 11108  6608
    bclr.b  #$7, $c(a6)                             ; 1110A  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 11110  4441
loc_11112:
    move.w  d1, $44(a6)                             ; 11112  3d410044  alvo_vel_x
    bra.w   loc_11750                               ; 11116  60000638
loc_1111A:
    cmpi.b  #$4, $23(a6)                            ; 1111A  0c2e00040023  passo_do_script
    beq.b   loc_1114A                               ; 11120  6728
loc_11122:
    move.b  #$4, $22(a6)                            ; 11122  1d7c00040022  estado
    lea.l   $11e62(pc), a0                          ; 11128  41fa0d38  script_11E62
    move.l  a0, $28(a6)                             ; 1112C  2d480028  script
    move.b  #$4, $23(a6)                            ; 11130  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 11136  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1113C  7000
    move.w  d0, $40(a6)                             ; 1113E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 11142  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 11146  3d400044  alvo_vel_x
loc_1114A:
    cmpi.b  #$1, $24(a6)                            ; 1114A  0c2e00010024  duracao_do_passo
    beq.w   loc_10D9A                               ; 11150  6700fc48
    bra.w   loc_11750                               ; 11154  600005fa
loc_11158:
    moveq   #$90, d0                                ; 11158  7090
    jsr     toca_som                                ; 1115A  4eb900003616  Poe o comando D0 na fila $EC40.
    move.b  #$1d, $22(a6)                           ; 11160  1d7c001d0022  estado
    lea.l   $11eaa(pc), a0                          ; 11166  41fa0d42  script_11EAA
    move.l  a0, $28(a6)                             ; 1116A  2d480028  script
    move.b  #$1, $24(a6)                            ; 1116E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 11174  7000
    move.b  d0, $25(a6)                             ; 11176  1d400025
    cmpi.b  #$2, $23(a6)                            ; 1117A  0c2e00020023  passo_do_script
    beq.b   loc_11184                               ; 11180  6702
    moveq   #$1, d0                                 ; 11182  7001
loc_11184:
    move.b  d0, $23(a6)                             ; 11184  1d400023  passo_do_script

; --------------------------------------------------------------------------------
tyris_estado_29_ataque_no_salto:
    btst.b  #$1, d6                                 ; 11188  08060001
    bne.b   loc_11194                               ; 1118C  6606
    move.b  #$1, $25(a6)                            ; 1118E  1d7c00010025
loc_11194:
    btst.b  #$4, $58(a6)                            ; 11194  082e00040058  colisao
    bne.w   loc_11122                               ; 1119A  6600ff86
    tst.b   $23(a6)                                 ; 1119E  4a2e0023  passo_do_script
    bne.w   loc_11750                               ; 111A2  660005ac
    cmpi.b  #$2, $24(a6)                            ; 111A6  0c2e00020024  duracao_do_passo
    bne.w   loc_11750                               ; 111AC  660005a2
    tst.b   $25(a6)                                 ; 111B0  4a2e0025
    bne.b   loc_111C4                               ; 111B4  660e
    move.w  $54(a6), d0                             ; 111B6  302e0054  altura_do_chao
    sub.w   $18(a6), d0                             ; 111BA  906e0018  y
    cmpi.w  #$50, d0                                ; 111BE  0c400050
    bcc.b   loc_111D6                               ; 111C2  6412
loc_111C4:
    move.b  #$4, $22(a6)                            ; 111C4  1d7c00040022  estado
    lea.l   $11e62(pc), a0                          ; 111CA  41fa0c96  script_11E62
    move.l  a0, $28(a6)                             ; 111CE  2d480028  script
    bra.w   loc_110C0                               ; 111D2  6000feec
loc_111D6:
    move.b  #$1e, $22(a6)                           ; 111D6  1d7c001e0022  estado
    lea.l   $11ee4(pc), a0                          ; 111DC  41fa0d06  script_11EE4
    move.l  a0, $28(a6)                             ; 111E0  2d480028  script
    clr.b   $23(a6)                                 ; 111E4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 111E8  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
tyris_estado_30_ataque_descendente:
    btst.b  #$4, $58(a6)                            ; 111EE  082e00040058  colisao
    bne.w   loc_11122                               ; 111F4  6600ff2c
    bra.w   loc_110E8                               ; 111F8  6000feee

; --------------------------------------------------------------------------------
sub_111FC:
    btst.b  #$0, d7                                 ; 111FC  08070000
    beq.b   loc_1121C                               ; 11200  671a
    btst.b  #$4, $58(a6)                            ; 11202  082e00040058  colisao
    beq.b   loc_1121C                               ; 11208  6712
    tst.b   $30(a5)                                 ; 1120A  4a2d0030
    beq.b   loc_1121C                               ; 1120E  670c
    tst.b   $ec9f.w                                 ; 11210  4a38ec9f  magia_em_curso
    bne.b   loc_1121C                               ; 11214  6606
    jmp     magia_tyris                             ; 11216  4ef9000077be
loc_1121C:
    move.w  #$1, ccr                                ; 1121C  44fc0001
    rts                                             ; 11220  4e75
loc_11222:
    andi.w  #$6, d7                                 ; 11222  02470006
    cmpi.b  #$6, d7                                 ; 11226  0c070006
    beq.w   loc_112B4                               ; 1122A  67000088
    lea.l   $118ae(pc), a1                          ; 1122E  43fa067e  tabela_de_alcance_dos_golpes_tyris
    jsr     jogador_escolhe_ataque                  ; 11232  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $118ca(pc), a0                          ; 11238  41fa0690  tabela_de_golpes_tyris
    add.w   d3, d3                                  ; 1123C  d643
    add.w   d3, d3                                  ; 1123E  d643
    movea.l (a0, d3.w), a0                          ; 11240  20703000
    jmp     (a0)                                    ; 11244  4ed0

; --------------------------------------------------------------------------------
tyris_golpe_0:
    move.b  #$90, $3e(a6)                           ; 11246  1d7c0090003e  som_do_golpe
    cmpi.b  #$15, $22(a6)                           ; 1124C  0c2e00150022  estado
    beq.b   tyris_golpe_1                           ; 11252  670c
    move.b  #$14, $22(a6)                           ; 11254  1d7c00140022  estado
    lea.l   $11a3e(pc), a0                          ; 1125A  41fa07e2  script_11A3E
    bra.b   loc_112CA                               ; 1125E  606a

; --------------------------------------------------------------------------------
tyris_golpe_1:
    move.b  #$16, $22(a6)                           ; 11260  1d7c00160022  estado
    lea.l   $11b62(pc), a0                          ; 11266  41fa08fa  script_11B62
    bra.b   loc_112CA                               ; 1126A  605e

; --------------------------------------------------------------------------------
tyris_golpe_2:
    move.b  #$17, $22(a6)                           ; 1126C  1d7c00170022  estado
    lea.l   $11bcc(pc), a0                          ; 11272  41fa0958  script_11BCC
    bra.b   loc_112CA                               ; 11276  6052

; --------------------------------------------------------------------------------
tyris_golpe_3:
    move.b  #$18, $22(a6)                           ; 11278  1d7c00180022  estado
    lea.l   $11c2c(pc), a0                          ; 1127E  41fa09ac  script_11C2C
    bra.b   loc_112CA                               ; 11282  6046

; --------------------------------------------------------------------------------
tyris_golpe_4:
    move.b  #$90, $3e(a6)                           ; 11284  1d7c0090003e  som_do_golpe
    move.b  #$19, $22(a6)                           ; 1128A  1d7c00190022  estado
    lea.l   $11c80(pc), a0                          ; 11290  41fa09ee  script_11C80
    bra.b   loc_112CA                               ; 11294  6034

; --------------------------------------------------------------------------------
tyris_golpe_5:
    move.b  #$1a, $22(a6)                           ; 11296  1d7c001a0022  estado
    lea.l   $11ce0(pc), a0                          ; 1129C  41fa0a42  script_11CE0
    bra.b   loc_112CA                               ; 112A0  6028

; --------------------------------------------------------------------------------
tyris_golpe_6:
    move.b  #$1b, $22(a6)                           ; 112A2  1d7c001b0022  estado
    bset.b  #$7, $d(a6)                             ; 112A8  08ee0007000d
    lea.l   $11d4c(pc), a0                          ; 112AE  41fa0a9c  script_11D4C
    bra.b   loc_112CA                               ; 112B2  6016
loc_112B4:
    move.b  #$be, $3e(a6)                           ; 112B4  1d7c00be003e  som_do_golpe
    move.b  #$1c, $22(a6)                           ; 112BA  1d7c001c0022  estado
    bchg.b  #$7, $c(a6)                             ; 112C0  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $11da0(pc), a0                          ; 112C6  41fa0ad8  script_11DA0
loc_112CA:
    move.l  a0, $28(a6)                             ; 112CA  2d480028  script
    move.b  #$1, $24(a6)                            ; 112CE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 112D4  7000
    move.b  d0, $23(a6)                             ; 112D6  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 112DA  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 112DE  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 112E2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 112E6  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 112EA  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 112EE  3d40004a  alvo_vel_z
    bra.b   tyris_estado_20_golpe_1                 ; 112F2  6006

; --------------------------------------------------------------------------------
tyris_estado_27_arremesso:
    bset.b  #$7, $d(a6)                             ; 112F4  08ee0007000d

; --------------------------------------------------------------------------------
tyris_estado_20_golpe_1:
    tst.b   $23(a6)                                 ; 112FA  4a2e0023  passo_do_script
    bne.w   loc_11750                               ; 112FE  66000450
    cmpi.b  #$2, $24(a6)                            ; 11302  0c2e00020024  duracao_do_passo
    bcs.w   loc_11750                               ; 11308  65000446
    beq.w   loc_10D9A                               ; 1130C  6700fa8c
    bsr.w   sub_111FC                               ; 11310  6100feea
    bcc.w   loc_1133C                               ; 11314  64000026
    btst.b  #$1, d7                                 ; 11318  08070001
    bne.w   loc_11222                               ; 1131C  6600ff04
    btst.b  #$2, d7                                 ; 11320  08070002
    beq.b   loc_11330                               ; 11324  670a
    btst.b  #$4, $58(a6)                            ; 11326  082e00040058  colisao
    bne.w   loc_11032                               ; 1132C  6600fd04
loc_11330:
    andi.w  #$f0, d6                                ; 11330  024600f0
    bne.w   loc_10DF4                               ; 11334  6600fabe
    bra.w   loc_11750                               ; 11338  60000416
loc_1133C:
    move.b  #$2, $ec9f.w                            ; 1133C  11fc0002ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 11342  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 11348  1d7c001f0022  estado
    lea.l   $118ee(pc), a0                          ; 1134E  41fa059e  script_118EE
    bra.w   loc_112CA                               ; 11352  6000ff76

; --------------------------------------------------------------------------------
tyris_estado_31_lancando_magia:
    tst.b   $ec9f.w                                 ; 11356  4a38ec9f  magia_em_curso
    bne.w   loc_11750                               ; 1135A  660003f4
    clr.b   $30(a5)                                 ; 1135E  422d0030
    bra.w   loc_10D9A                               ; 11362  6000fa36

; --------------------------------------------------------------------------------
tyris_reacao_00:
    btst.b  #$4, $58(a6)                            ; 11366  082e00040058  colisao
    beq.w   tyris_reacao_04                         ; 1136C  670000ac
    moveq   #$91, d0                                ; 11370  7091
    tst.b   $7b(a6)                                 ; 11372  4a2e007b  vulnerabilidade
    bne.b   tyris_reacao_01                         ; 11376  660c
    move.b  #$6, $22(a6)                            ; 11378  1d7c00060022  estado
    lea.l   $11efe(pc), a0                          ; 1137E  41fa0b7e  script_11EFE
    bra.b   loc_113C6                               ; 11382  6042

; --------------------------------------------------------------------------------
tyris_reacao_01:
    moveq   #$91, d0                                ; 11384  7091
    move.b  #$2, $79(a6)                            ; 11386  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 1138C  1d7c00070022  estado
    lea.l   $11f22(pc), a0                          ; 11392  41fa0b8e  script_11F22
    bra.b   loc_113C6                               ; 11396  602e

; --------------------------------------------------------------------------------
tyris_reacao_02:
    btst.b  #$4, $58(a6)                            ; 11398  082e00040058  colisao
    beq.w   tyris_reacao_04                         ; 1139E  6700007a
    moveq   #$94, d0                                ; 113A2  7094
    move.b  #$8, $22(a6)                            ; 113A4  1d7c00080022  estado
    lea.l   $11f52(pc), a0                          ; 113AA  41fa0ba6  script_11F52
    bra.b   loc_113C6                               ; 113AE  6016

; --------------------------------------------------------------------------------
tyris_reacao_03:
    btst.b  #$4, $58(a6)                            ; 113B0  082e00040058  colisao
    beq.w   tyris_reacao_04                         ; 113B6  67000062
    moveq   #$94, d0                                ; 113BA  7094
    move.b  #$9, $22(a6)                            ; 113BC  1d7c00090022  estado
    lea.l   $11f52(pc), a0                          ; 113C2  41fa0b8e  script_11F52
loc_113C6:
    move.b  $79(a6), $7b(a6)                        ; 113C6  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 113CC  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 113D0  2d480028  script
    jsr     toca_som                                ; 113D4  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 113DA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 113DE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 113E4  7000
    move.w  d0, $40(a6)                             ; 113E6  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 113EA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 113EE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 113F2  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 113F6  102e007a
    jmp     desconta_energia                        ; 113FA  4ef90000c726

; --------------------------------------------------------------------------------
tyris_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 11400  4a2e0023  passo_do_script
    bne.w   loc_11750                               ; 11404  6600034a
    cmpi.b  #$2, $24(a6)                            ; 11408  0c2e00020024  duracao_do_passo
    bne.w   loc_11750                               ; 1140E  66000340
    clr.b   $7b(a6)                                 ; 11412  422e007b  vulnerabilidade
    bra.w   loc_10D9A                               ; 11416  6000f982

; --------------------------------------------------------------------------------
tyris_reacao_04:
    move.b  #$ff, $79(a6)                           ; 1141A  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 11420  1d7c000a0022  estado
    lea.l   $11f76(pc), a0                          ; 11426  41fa0b4e  script_11F76
    bra.b   loc_1143C                               ; 1142A  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1142C:
    move.b  #$ff, $79(a6)                           ; 1142C  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 11432  1d7c000b0022  estado
    lea.l   $11f76(pc), a0                          ; 11438  41fa0b3c  script_11F76
loc_1143C:
    move.b  $79(a6), $7b(a6)                        ; 1143C  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 11442  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 11446  2d480028  script
    clr.b   $23(a6)                                 ; 1144A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1144E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 11454  7000
    move.w  d0, $46(a6)                             ; 11456  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1145A  3d40004a  alvo_vel_z
    move.w  #$fe80, d1                              ; 1145E  323cfe80
    btst.b  #$7, $c(a6)                             ; 11462  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1146C                               ; 11468  6702
    neg.w   d1                                      ; 1146A  4441
loc_1146C:
    move.w  #$fc00, $4c(a6)                         ; 1146C  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 11472  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 11476  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1147A  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 11480  102e007a
    jsr     desconta_energia                        ; 11484  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 1148A  7095
    tst.b   $70(a6)                                 ; 1148C  4a2e0070  energia
    bne.b   loc_1149E                               ; 11490  660c
    moveq   #$47, d0                                ; 11492  7047
    btst.b  #$0, $ec2a.w                            ; 11494  08380000ec2a  contador_de_quadros
    bne.b   loc_1149E                               ; 1149A  6602
    moveq   #$48, d0                                ; 1149C  7048
loc_1149E:
    jmp     toca_som                                ; 1149E  4ef900003616

; --------------------------------------------------------------------------------
tyris_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 114A4  082e00040058  colisao
    bne.w   loc_11658                               ; 114AA  660001ac
    bra.w   loc_11750                               ; 114AE  600002a0

; --------------------------------------------------------------------------------
tyris_reacao_11:
    btst.b  #$4, $58(a6)                            ; 114B2  082e00040058  colisao
    beq.w   tyris_reacao_04                         ; 114B8  6700ff60
    moveq   #$a1, d0                                ; 114BC  70a1
    move.b  #$ff, $79(a6)                           ; 114BE  1d7c00ff0079  golpe_recebido
    move.b  #$11, $22(a6)                           ; 114C4  1d7c00110022  estado
    lea.l   $1207e(pc), a0                          ; 114CA  41fa0bb2  script_1207E
    bra.w   loc_113C6                               ; 114CE  6000fef6

; --------------------------------------------------------------------------------
tyris_estado_17_atingido_por_magia:
    tst.b   $23(a6)                                 ; 114D2  4a2e0023  passo_do_script
    bne.w   loc_11750                               ; 114D6  66000278
    cmpi.b  #$2, $24(a6)                            ; 114DA  0c2e00020024  duracao_do_passo
    bne.w   loc_11750                               ; 114E0  6600026e
    move.b  #$a, $22(a6)                            ; 114E4  1d7c000a0022  estado
    lea.l   $1209a(pc), a0                          ; 114EA  41fa0bae  script_1209A
    move.l  a0, $28(a6)                             ; 114EE  2d480028  script
    clr.b   $23(a6)                                 ; 114F2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 114F6  1d7c00010024  duracao_do_passo
    move.w  #$ff00, $4c(a6)                         ; 114FC  3d7cff00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 11502  08ae00040058  colisao
    clr.w   $1a(a6)                                 ; 11508  426e001a
    rts                                             ; 1150C  4e75

; --------------------------------------------------------------------------------
tyris_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 1150E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 11514  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 11518  1d7c000c0022  estado
    lea.l   $11fbe(pc), a0                          ; 1151E  41fa0a9e  script_11FBE
    move.l  a0, $28(a6)                             ; 11522  2d480028  script
    clr.b   $23(a6)                                 ; 11526  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 1152A  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 11530  7000
    move.w  d0, $40(a6)                             ; 11532  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 11536  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1153A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1153E  3d40004a  alvo_vel_z
    rts                                             ; 11542  4e75

; --------------------------------------------------------------------------------
tyris_estado_12_agarrado_e_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 11544  0c2e00040023  passo_do_script
    beq.b   loc_11586                               ; 1154A  673a
    bcs.w   loc_11750                               ; 1154C  65000202
    btst.b  #$4, $58(a6)                            ; 11550  082e00040058  colisao
    beq.w   loc_11750                               ; 11556  670001f8
    moveq   #$4, d0                                 ; 1155A  7004
    jsr     desconta_energia                        ; 1155C  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 11562  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 11568  4a2e0070  energia
    bne.w   loc_11658                               ; 1156C  660000ea
    moveq   #$47, d0                                ; 11570  7047
    btst.b  #$0, $ec2a.w                            ; 11572  08380000ec2a  contador_de_quadros
    bne.b   loc_1157C                               ; 11578  6602
    moveq   #$48, d0                                ; 1157A  7048
loc_1157C:
    jsr     toca_som                                ; 1157C  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_11658                               ; 11582  600000d4
loc_11586:
    move.w  #$ffc0, d0                              ; 11586  303cffc0
    move.w  #$fd00, d1                              ; 1158A  323cfd00
    btst.b  #$7, $c(a6)                             ; 1158E  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1159A                               ; 11594  6704
    neg.w   d0                                      ; 11596  4440
    neg.w   d1                                      ; 11598  4441
loc_1159A:
    add.w   d0, $10(a6)                             ; 1159A  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 1159E  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 115A4  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 115AA  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 115AE  3d410044  alvo_vel_x
    bra.w   loc_11750                               ; 115B2  6000019c

; --------------------------------------------------------------------------------
tyris_reacao_09:
    move.b  #$ff, $7b(a6)                           ; 115B6  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 115BC  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 115C0  1d7c000f0022  estado
    lea.l   $1201e(pc), a0                          ; 115C6  41fa0a56  script_1201E
    move.l  a0, $28(a6)                             ; 115CA  2d480028  script
    clr.b   $23(a6)                                 ; 115CE  422e0023  passo_do_script
    move.b  #$7, $24(a6)                            ; 115D2  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 115D8  7000
    move.w  d0, $40(a6)                             ; 115DA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 115DE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 115E2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 115E6  3d40004a  alvo_vel_z
    rts                                             ; 115EA  4e75

; --------------------------------------------------------------------------------
tyris_estado_15_arremessado_pelo_gigante:
    cmpi.b  #$3, $23(a6)                            ; 115EC  0c2e00030023  passo_do_script
    beq.b   loc_11628                               ; 115F2  6734
    bcs.w   loc_11750                               ; 115F4  6500015a
    btst.b  #$4, $58(a6)                            ; 115F8  082e00040058  colisao
    beq.w   loc_11750                               ; 115FE  67000150
    moveq   #$10, d0                                ; 11602  7010
    jsr     desconta_energia                        ; 11604  4eb90000c726  Desconta D0 da energia +$70.
    tst.b   $70(a6)                                 ; 1160A  4a2e0070  energia
    bne.w   loc_11658                               ; 1160E  66000048
    moveq   #$47, d0                                ; 11612  7047
    btst.b  #$0, $ec2a.w                            ; 11614  08380000ec2a  contador_de_quadros
    bne.b   loc_1161E                               ; 1161A  6602
    moveq   #$48, d0                                ; 1161C  7048
loc_1161E:
    jsr     toca_som                                ; 1161E  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_11658                               ; 11624  60000032
loc_11628:
    move.w  #$ffe8, d0                              ; 11628  303cffe8
    move.w  #$ff80, d1                              ; 1162C  323cff80
    btst.b  #$7, $c(a6)                             ; 11630  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1163C                               ; 11636  6704
    neg.w   d0                                      ; 11638  4440
    neg.w   d1                                      ; 1163A  4441
loc_1163C:
    add.w   d0, $10(a6)                             ; 1163C  d16e0010  x
    subi.w  #$68, $18(a6)                           ; 11640  046e00680018  y
    move.w  #$fc00, $4c(a6)                         ; 11646  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 1164C  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 11650  3d410044  alvo_vel_x
    bra.w   loc_11750                               ; 11654  600000fa
loc_11658:
    move.b  #$1, $eca5.w                            ; 11658  11fc0001eca5
    tst.b   $70(a6)                                 ; 1165E  4a2e0070  energia
    beq.w   sub_116DA                               ; 11662  67000076
    move.b  #$ff, $7b(a6)                           ; 11666  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1166C  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 11670  1d7c00120022  estado
    lea.l   $120ca(pc), a0                          ; 11676  41fa0a52  script_120CA
    move.l  a0, $28(a6)                             ; 1167A  2d480028  script
    clr.b   $23(a6)                                 ; 1167E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 11682  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 11688  7000
    move.w  d0, $40(a6)                             ; 1168A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1168E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 11692  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 11696  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 1169A  7097
    jmp     toca_som                                ; 1169C  4ef900003616

; --------------------------------------------------------------------------------
tyris_estado_18_levantando:
    tst.b   $23(a6)                                 ; 116A2  4a2e0023  passo_do_script
    bne.w   loc_11750                               ; 116A6  660000a8
    cmpi.b  #$2, $24(a6)                            ; 116AA  0c2e00020024  duracao_do_passo
    bne.w   loc_11750                               ; 116B0  6600009e
    move.b  #$78, $26(a6)                           ; 116B4  1d7c00780026  temporizador
    clr.b   $7b(a6)                                 ; 116BA  422e007b  vulnerabilidade
    bra.w   loc_10D9A                               ; 116BE  6000f6da

; --------------------------------------------------------------------------------
tyris_estado_32_dormindo_no_bonus:
    cmpi.b  #$5a, $ecc0.w                           ; 116C2  0c38005aecc0  bonus_dos_gnomos
    bcc.b   tyris_estado_18_levantando              ; 116C8  64d8
    move.b  #$1, $23(a6)                            ; 116CA  1d7c00010023  passo_do_script
    move.b  #$2, $24(a6)                            ; 116D0  1d7c00020024  duracao_do_passo
    bra.w   loc_11750                               ; 116D6  60000078

; --------------------------------------------------------------------------------
sub_116DA:
    jsr     sub_0A824                               ; 116DA  4eb90000a824
    clr.b   $70(a6)                                 ; 116E0  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 116E4  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 116EA  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 116EE  1d7c00130022  estado
    lea.l   $120fa(pc), a0                          ; 116F4  41fa0a04  script_120FA
    move.l  a0, $28(a6)                             ; 116F8  2d480028  script
    clr.b   $23(a6)                                 ; 116FC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 11700  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 11706  7000
    move.w  d0, $40(a6)                             ; 11708  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1170C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 11710  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 11714  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 11718  7097
    jmp     toca_som                                ; 1171A  4ef900003616

; --------------------------------------------------------------------------------
tyris_estado_19_morrendo:
    tst.b   $23(a6)                                 ; 11720  4a2e0023  passo_do_script
    bne.w   loc_11750                               ; 11724  6600002a
    cmpi.b  #$2, $24(a6)                            ; 11728  0c2e00020024  duracao_do_passo
    bne.w   loc_11750                               ; 1172E  66000020
    jsr     libera_paleta                           ; 11732  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 11738  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 1173C  306d001c
    bset.b  #$5, (a0)                               ; 11740  08d00005
    jsr     oculta_sprite                           ; 11744  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 1174A  426e0000  flags
    rts                                             ; 1174E  4e75
loc_11750:
    jsr     acelera_x                               ; 11750  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 11756  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1175C  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 11762  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 11768  4eb90000af7a
    jsr     colisao_cenario                         ; 1176E  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 11774  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 1177A  4eb90000a938  Toca +$3E no segundo passo do script.
    tst.b   $26(a6)                                 ; 11780  4a2e0026  temporizador
    beq.b   loc_1178E                               ; 11784  6708
    subq.b  #$1, $26(a6)                            ; 11786  532e0026  temporizador
    clr.l   $6c(a6)                                 ; 1178A  42ae006c
loc_1178E:
    cmpi.b  #$1b, $22(a6)                           ; 1178E  0c2e001b0022  estado
    beq.b   loc_117B8                               ; 11794  6722
    jsr     aplica_golpe                            ; 11796  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 1179C  4a00
    beq.b   loc_117C6                               ; 1179E  6726
    cmpi.b  #$14, $22(a6)                           ; 117A0  0c2e00140022  estado
    bne.b   loc_117B8                               ; 117A6  6610
    move.b  #$15, $22(a6)                           ; 117A8  1d7c00150022  estado
    lea.l   $11ae8(pc), a0                          ; 117AE  41fa0338  script_11AE8
    move.l  a0, $28(a6)                             ; 117B2  2d480028  script
    bra.b   loc_117C6                               ; 117B6  600e
loc_117B8:
    cmpi.b  #$3, $22(a6)                            ; 117B8  0c2e00030022  estado
    bne.b   loc_117C6                               ; 117BE  6606
    move.b  #$1, $25(a6)                            ; 117C0  1d7c00010025
loc_117C6:
    cmpi.b  #$13, $22(a6)                           ; 117C6  0c2e00130022  estado
    bne.b   loc_117DC                               ; 117CC  660e
    btst.b  #$2, $24(a6)                            ; 117CE  082e00020024  duracao_do_passo
    beq.b   loc_117DC                               ; 117D4  6706
    jmp     oculta_sprite                           ; 117D6  4ef900004400
loc_117DC:
    jmp     desenha_base_centro                     ; 117DC  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 117E2
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 117F2

tabela_de_estados_tyris:            ; 117FA
    dc.l    tyris_estado_00_parado                      ; [00] $10DC8
    dc.l    tyris_estado_01_andando                     ; [01] $10E04
    dc.l    tyris_estado_02_correndo                    ; [02] $10F38
    dc.l    tyris_estado_03_ataque_correndo             ; [03] $10FE0
    dc.l    tyris_estado_04_salto                       ; [04] $1106A
    dc.l    tyris_estado_04_salto                       ; [05] $1106A
    dc.l    tyris_estado_06_atingido_1                  ; [06] $11400
    dc.l    tyris_estado_06_atingido_1                  ; [07] $11400
    dc.l    tyris_estado_06_atingido_1                  ; [08] $11400
    dc.l    tyris_estado_06_atingido_1                  ; [09] $11400
    dc.l    tyris_estado_10_derrubado_1                 ; [10] $114A4
    dc.l    tyris_estado_10_derrubado_1                 ; [11] $114A4
    dc.l    tyris_estado_12_agarrado_e_arremessado      ; [12] $11544
    dc.l    tyris_estado_12_agarrado_e_arremessado      ; [13] $11544
    dc.l    tyris_estado_12_agarrado_e_arremessado      ; [14] $11544
    dc.l    tyris_estado_15_arremessado_pelo_gigante    ; [15] $115EC
    dc.l    tyris_estado_12_agarrado_e_arremessado      ; [16] $11544
    dc.l    tyris_estado_17_atingido_por_magia          ; [17] $114D2
    dc.l    tyris_estado_18_levantando                  ; [18] $116A2
    dc.l    tyris_estado_19_morrendo                    ; [19] $11720
    dc.l    tyris_estado_20_golpe_1                     ; [20] $112FA
    dc.l    tyris_estado_20_golpe_1                     ; [21] $112FA
    dc.l    tyris_estado_20_golpe_1                     ; [22] $112FA
    dc.l    tyris_estado_20_golpe_1                     ; [23] $112FA
    dc.l    tyris_estado_20_golpe_1                     ; [24] $112FA
    dc.l    tyris_estado_20_golpe_1                     ; [25] $112FA
    dc.l    tyris_estado_20_golpe_1                     ; [26] $112FA
    dc.l    tyris_estado_27_arremesso                   ; [27] $112F4
    dc.l    tyris_estado_20_golpe_1                     ; [28] $112FA
    dc.l    tyris_estado_29_ataque_no_salto             ; [29] $11188
    dc.l    tyris_estado_30_ataque_descendente          ; [30] $111EE
    dc.l    tyris_estado_31_lancando_magia              ; [31] $11356
    dc.l    tyris_estado_32_dormindo_no_bonus           ; [32] $116C2

tabela_de_reacoes_tyris:            ; 1187E
    dc.l    tyris_reacao_00                             ; [00] $11366
    dc.l    tyris_reacao_01                             ; [01] $11384
    dc.l    tyris_reacao_02                             ; [02] $11398
    dc.l    tyris_reacao_03                             ; [03] $113B0
    dc.l    tyris_reacao_04                             ; [04] $1141A
    dc.l    tyris_reacao_04                             ; [05] $1141A
    dc.l    tyris_reacao_06                             ; [06] $1150E
    dc.l    tyris_reacao_06                             ; [07] $1150E
    dc.l    tyris_reacao_06                             ; [08] $1150E
    dc.l    tyris_reacao_09                             ; [09] $115B6
    dc.l    tyris_reacao_06                             ; [10] $1150E
    dc.l    tyris_reacao_11                             ; [11] $114B2
tabela_de_alcance_dos_golpes_tyris:            ; 118AE
    dc.l    script_11A3E                                ; [00] $11A3E
    dc.l    script_11B62                                ; [01] $11B62
    dc.l    script_11BCC                                ; [02] $11BCC
    dc.l    script_11C2C                                ; [03] $11C2C
    dc.l    script_11C80                                ; [04] $11C80
    dc.l    script_11CE0                                ; [05] $11CE0
    dc.l    script_11D4C                                ; [06] $11D4C
tabela_de_golpes_tyris:            ; 118CA
    dc.l    tyris_golpe_0                               ; [00] $11246
    dc.l    tyris_golpe_1                               ; [01] $11260
    dc.l    tyris_golpe_2                               ; [02] $1126C
    dc.l    tyris_golpe_3                               ; [03] $11278
    dc.l    tyris_golpe_4                               ; [04] $11284
    dc.l    tyris_golpe_5                               ; [05] $11296
    dc.l    tyris_golpe_6                               ; [06] $112A2
    dc.w    $0000,$00FF,$0000,$0000                     ; 118E6

script_118EE:                    ; 118EE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx  -10  dy    0  quadro  834   caixa [2, 18, -50, 0]
    ; dur   6  flags 1  dx   -4  dy    0  quadro  833   caixa [-4, 12, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  834   caixa [2, 18, -50, 0]
    ; dur 255  flags 1  dx  -10  dy    0  quadro  834   caixa [2, 18, -50, 0]
    dc.b    $FF,$01,$FF,$F6,$00,$00,$02,$12,$CE,$00,$03,$42
    dc.b    $06,$01,$FF,$FC,$00,$00,$FC,$0C,$CE,$00,$03,$41
    dc.b    $FF,$01,$FF,$F6,$00,$00,$02,$12,$CE,$00,$03,$42
    dc.b    $FF,$01,$FF,$F6,$00,$00,$02,$12,$CE,$00,$03,$42
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11920

script_1192A:                    ; 1192A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -1  dy    0  quadro  311   caixa [-7, 9, -50, 0]
    dc.b    $01,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11938

script_11942:                    ; 11942  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    0  quadro  299   caixa [-10, 6, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  300   caixa [-8, 8, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    2  quadro  301   caixa [-7, 9, -52, -2]
    ; dur   6  flags 1  dx    0  dy    2  quadro  302   caixa [-8, 8, -52, -2]
    ; dur   6  flags 1  dx   -2  dy    1  quadro  303   caixa [-6, 10, -51, -1]
    ; dur   6  flags 1  dx    2  dy    0  quadro  304   caixa [-10, 6, -50, 0]
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$2B
    dc.b    $06,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$2C
    dc.b    $06,$01,$FF,$FF,$00,$02,$F9,$09,$CC,$FE,$01,$2D
    dc.b    $06,$01,$00,$00,$00,$02,$F8,$08,$CC,$FE,$01,$2E
    dc.b    $06,$01,$FF,$FE,$00,$01,$FA,$0A,$CD,$FF,$01,$2F
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$30
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1198C

script_11996:                    ; 11996  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy   -3  quadro  305   caixa [-10, 6, -47, 3]
    ; dur   6  flags 1  dx    3  dy   -3  quadro  306   caixa [-11, 5, -47, 3]
    ; dur   6  flags 1  dx    0  dy   -1  quadro  307   caixa [-8, 8, -49, 1]
    ; dur   6  flags 1  dx    1  dy    0  quadro  308   caixa [-9, 7, -50, 0]
    ; dur   6  flags 1  dx    2  dy    1  quadro  309   caixa [-10, 6, -51, -1]
    ; dur   6  flags 1  dx    2  dy    0  quadro  310   caixa [-10, 6, -50, 0]
    dc.b    $06,$01,$00,$02,$FF,$FD,$F6,$06,$D1,$03,$01,$31
    dc.b    $06,$01,$00,$03,$FF,$FD,$F5,$05,$D1,$03,$01,$32
    dc.b    $06,$01,$00,$00,$FF,$FF,$F8,$08,$CF,$01,$01,$33
    dc.b    $06,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$34
    dc.b    $06,$01,$00,$02,$00,$01,$F6,$06,$CD,$FF,$01,$35
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$36
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 119E0

script_119EA:                    ; 119EA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  326   caixa [-8, 8, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  327   caixa [-8, 8, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  328   caixa [-8, 8, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  329   caixa [-8, 8, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  330   caixa [-8, 8, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  331   caixa [-8, 8, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$46
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$47
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$48
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$49
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$4A
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$4B
    dc.w    $FFFF,$0102,$0004,$002E,$D0E8               ; 11A34

script_11A3E:                    ; 11A3E  script de 12 bytes por passo, 10 passos
    dc.w    10
    ; dur  60  flags 1  dx   -1  dy    0  quadro  312   caixa [-7, 9, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  312   caixa [-7, 9, -50, 0]
    ; dur   4  flags 1  dx   -1  dy    0  quadro  313   caixa [-7, 9, -50, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  314   caixa [-13, 3, -50, 0]
    ; dur   1  flags 1  dx   -3  dy    0  quadro  315   caixa [-5, 11, -50, 0]
    ; dur   3  flags 1  dx   -3  dy    0  quadro  315   caixa [-5, 11, -50, 0]
    ; dur   2  flags 1  dx   -3  dy    0  quadro  315   caixa [-5, 11, -50, 0]
    ; dur   2  flags 1  dx    5  dy    0  quadro  314   caixa [-13, 3, -50, 0]
    ; dur   2  flags 1  dx   -1  dy    0  quadro  313   caixa [-7, 9, -50, 0]
    ; dur   3  flags 1  dx   -1  dy    0  quadro  312   caixa [-7, 9, -50, 0]
    dc.b    $3C,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$39
    dc.b    $04,$01,$00,$05,$00,$00,$F3,$03,$CE,$00,$01,$3A
    dc.b    $01,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B
    dc.b    $03,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B
    dc.b    $02,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B
    dc.b    $02,$01,$00,$05,$00,$00,$F3,$03,$CE,$00,$01,$3A
    dc.b    $02,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$39
    dc.b    $03,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$816F,$09D6; 11AB8
    dc.w    $8170,$1CE8,$8170,$1CE8,$8000,$0000,$8000,$0000; 11AC8
    dc.w    $8000,$0000,$8000,$0000,$0102,$0004,$002E,$D0E8; 11AD8

script_11AE8:                    ; 11AE8  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -3  dy    0  quadro  316   caixa [-5, 11, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  312   caixa [-7, 9, -50, 0]
    ; dur   4  flags 1  dx   -1  dy    0  quadro  313   caixa [-7, 9, -50, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro  314   caixa [-13, 3, -50, 0]
    ; dur   1  flags 1  dx   -3  dy    0  quadro  315   caixa [-5, 11, -50, 0]
    ; dur   3  flags 1  dx   -3  dy    0  quadro  315   caixa [-5, 11, -50, 0]
    ; dur   6  flags 1  dx   -3  dy    0  quadro  316   caixa [-5, 11, -50, 0]
    dc.b    $3C,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3C
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$39
    dc.b    $04,$01,$00,$05,$00,$00,$F3,$03,$CE,$00,$01,$3A
    dc.b    $01,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B
    dc.b    $03,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B
    dc.b    $06,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3C
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$816F,$09D6; 11B3E
    dc.w    $8170,$1CE8,$8170,$1CE8,$8171,$02E8,$0202,$0003; 11B4E
    dc.w    $0022,$C4E0                                 ; 11B5E

script_11B62:                    ; 11B62  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx   -1  dy    0  quadro  312   caixa [-7, 9, -50, 0]
    ; dur   6  flags 1  dx   -3  dy    0  quadro  317   caixa [-5, 11, -50, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  318   caixa [-10, 6, -50, 0]
    ; dur   1  flags 1  dx   15  dy    0  quadro  319   caixa [-23, -7, -50, 0]
    ; dur   2  flags 1  dx   15  dy    0  quadro  319   caixa [-23, -7, -50, 0]
    ; dur   4  flags 1  dx   -1  dy    0  quadro  312   caixa [-7, 9, -50, 0]
    dc.b    $3C,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38
    dc.b    $06,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3D
    dc.b    $04,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$3E
    dc.b    $01,$01,$00,$0F,$00,$00,$E9,$F9,$CE,$00,$01,$3F
    dc.b    $02,$01,$00,$0F,$00,$00,$E9,$F9,$CE,$00,$01,$3F
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38
    dc.w    $8000,$0000,$8000,$0000,$8172,$00E5,$8173,$11E3; 11BAC
    dc.w    $8173,$11E3,$8174,$18C4,$0302,$0003,$001E,$CEE2; 11BBC

script_11BCC:                    ; 11BCC  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -5  dy    1  quadro  362   caixa [-3, 13, -51, -1]
    ; dur   6  flags 1  dx   -5  dy    1  quadro  362   caixa [5, 5, -1, -1]
    ; dur   4  flags 1  dx   -1  dy    1  quadro  363   caixa [1, 1, -1, -1]
    ; dur   1  flags 1  dx   -1  dy    1  quadro  364   caixa [1, 1, -1, -1]
    ; dur   7  flags 1  dx   -1  dy    1  quadro  364   caixa [1, 1, -1, -1]
    ; dur   6  flags 1  dx   -1  dy    1  quadro  363   caixa [1, 1, -1, -1]
    ; dur   4  flags 1  dx   -5  dy    1  quadro  362   caixa [5, 5, -1, -1]
    dc.b    $3C,$01,$FF,$FB,$00,$01,$FD,$0D,$CD,$FF,$01,$6A
    dc.b    $06,$01,$FF,$FB,$00,$01,$05,$05,$FF,$FF,$01,$6A
    dc.b    $04,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B
    dc.b    $01,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C
    dc.b    $07,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C
    dc.b    $06,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B
    dc.b    $04,$01,$FF,$FB,$00,$01,$05,$05,$FF,$FF,$01,$6A
    dc.w    $FFFF,$0402,$0002,$001E,$CEE2               ; 11C22

script_11C2C:                    ; 11C2C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx   -5  dy    1  quadro  362   caixa [-3, 13, -51, -1]
    ; dur   4  flags 1  dx   -1  dy    1  quadro  363   caixa [1, 1, -1, -1]
    ; dur   1  flags 1  dx   -1  dy    1  quadro  364   caixa [1, 1, -1, -1]
    ; dur   7  flags 1  dx   -1  dy    1  quadro  364   caixa [1, 1, -1, -1]
    ; dur   6  flags 1  dx   -1  dy    1  quadro  363   caixa [1, 1, -1, -1]
    ; dur   4  flags 1  dx   -5  dy    1  quadro  362   caixa [5, 5, -1, -1]
    dc.b    $3C,$01,$FF,$FB,$00,$01,$FD,$0D,$CD,$FF,$01,$6A
    dc.b    $04,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B
    dc.b    $01,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C
    dc.b    $07,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C
    dc.b    $06,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B
    dc.b    $04,$01,$FF,$FB,$00,$01,$05,$05,$FF,$FF,$01,$6A
    dc.w    $FFFF,$0504,$0003,$0024,$DAE2               ; 11C76

script_11C80:                    ; 11C80  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   4  flags 1  dx   -1  dy    0  quadro  311   caixa [-7, 9, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  311   caixa [-7, 9, -50, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro  320   caixa [-10, 6, -50, 0]
    ; dur   1  flags 1  dx   12  dy    0  quadro  321   caixa [-20, -4, -50, 0]
    ; dur  15  flags 1  dx   12  dy    0  quadro  321   caixa [-20, -4, -50, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro  320   caixa [-10, 6, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro  311   caixa [-7, 9, -50, 0]
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37
    dc.b    $04,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$40
    dc.b    $01,$01,$00,$0C,$00,$00,$EC,$FC,$CE,$00,$01,$41
    dc.b    $0F,$01,$00,$0C,$00,$00,$EC,$FC,$CE,$00,$01,$41
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$40
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37
    dc.w    $FFFF,$0604,$0004,$0020,$D8F0               ; 11CD6

script_11CE0:                    ; 11CE0  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx   -1  dy    0  quadro  311   caixa [-7, 9, -50, 0]
    ; dur   4  flags 1  dx   -1  dy    1  quadro  322   caixa [-7, 9, -51, -1]
    ; dur   4  flags 1  dx   15  dy   -1  quadro  323   caixa [-23, -7, -49, 1]
    ; dur   4  flags 1  dx   16  dy   -1  quadro  324   caixa [-24, -8, -49, 1]
    ; dur   1  flags 1  dx   16  dy   -1  quadro  325   caixa [-24, -8, -49, 1]
    ; dur  15  flags 1  dx   16  dy   -1  quadro  325   caixa [-24, -8, -49, 1]
    ; dur   8  flags 1  dx   16  dy   -1  quadro  324   caixa [-24, -8, -49, 1]
    ; dur   8  flags 1  dx   15  dy   -1  quadro  323   caixa [-23, -7, -49, 1]
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37
    dc.b    $04,$01,$FF,$FF,$00,$01,$F9,$09,$CD,$FF,$01,$42
    dc.b    $04,$01,$00,$0F,$FF,$FF,$E9,$F9,$CF,$01,$01,$43
    dc.b    $04,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$44
    dc.b    $01,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$45
    dc.b    $0F,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$45
    dc.b    $08,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$44
    dc.b    $08,$01,$00,$0F,$FF,$FF,$E9,$F9,$CF,$01,$01,$43
    dc.w    $FFFF,$0104,$0001,$0020,$D800               ; 11D42

script_11D4C:                    ; 11D4C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   11  dy    0  quadro  336   caixa [-11, -11, 0, 0]
    ; dur  12  flags 1  dx    7  dy    1  quadro  332   caixa [-7, -7, -1, -1]
    ; dur  12  flags 1  dx   -1  dy    1  quadro  333   caixa [1, 1, -1, -1]
    ; dur  24  flags 1  dx   -1  dy    1  quadro  334   caixa [1, 1, -1, -1]
    ; dur   8  flags 1  dx    1  dy    1  quadro  335   caixa [-1, -1, -1, -1]
    ; dur   8  flags 1  dx   11  dy    0  quadro  336   caixa [-11, -11, 0, 0]
    dc.b    $1E,$01,$00,$0B,$00,$00,$F5,$F5,$00,$00,$01,$50
    dc.b    $0C,$01,$00,$07,$00,$01,$F9,$F9,$FF,$FF,$01,$4C
    dc.b    $0C,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$4D
    dc.b    $18,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$4E
    dc.b    $08,$01,$00,$01,$00,$01,$FF,$FF,$FF,$FF,$01,$4F
    dc.b    $08,$01,$00,$0B,$00,$00,$F5,$F5,$00,$00,$01,$50
    dc.w    $FFFF,$0508,$0006,$F01A,$C4DC               ; 11D96

script_11DA0:                    ; 11DA0  script de 12 bytes por passo, 10 passos
    dc.w    10
    ; dur   4  flags 1  dx   -1  dy    0  quadro  311   caixa [-7, 9, -50, 0]
    ; dur   6  flags 0  dx    5  dy    0  quadro  348   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx    8  dy    0  quadro  349   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx   27  dy    0  quadro  350   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx   29  dy    0  quadro  351   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx   30  dy    0  quadro  352   caixa [-10, 6, -50, 0]
    ; dur   1  flags 0  dx   39  dy    0  quadro  353   caixa [-22, -6, -50, 0]
    ; dur   5  flags 0  dx   39  dy    0  quadro  353   caixa [-22, -6, -50, 0]
    ; dur  10  flags 0  dx   39  dy    0  quadro  353   caixa [-22, -6, -50, 0]
    ; dur   8  flags 0  dx   23  dy   -1  quadro  354   caixa [-22, -6, -49, 1]
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37
    dc.b    $06,$00,$00,$05,$00,$00,$FA,$0A,$CE,$00,$01,$5C
    dc.b    $06,$00,$00,$08,$00,$00,$FA,$0A,$CE,$00,$01,$5D
    dc.b    $06,$00,$00,$1B,$00,$00,$FA,$0A,$CE,$00,$01,$5E
    dc.b    $06,$00,$00,$1D,$00,$00,$FA,$0A,$CE,$00,$01,$5F
    dc.b    $06,$00,$00,$1E,$00,$00,$F6,$06,$CE,$00,$01,$60
    dc.b    $01,$00,$00,$27,$00,$00,$EA,$FA,$CE,$00,$01,$61
    dc.b    $05,$00,$00,$27,$00,$00,$EA,$FA,$CE,$00,$01,$61
    dc.b    $0A,$00,$00,$27,$00,$00,$EA,$FA,$CE,$00,$01,$61
    dc.b    $08,$00,$00,$17,$FF,$FF,$EA,$FA,$CF,$01,$01,$62
    dc.w    $8000,$0000,$8000,$0000,$0175,$F0CB,$0176,$F8C7; 11E1A
    dc.w    $0177,$FEC5,$0178,$F1C2,$0179,$06D9,$0179,$06D9; 11E2A
    dc.w    $8000,$0000,$8000,$0000,$0504,$0000,$0010,$E8F8; 11E3A

script_11E4A:                    ; 11E4A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy  -16  quadro  343   caixa [-6, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$FF,$F0,$FA,$0A,$CE,$00,$01,$57
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11E58

script_11E62:                    ; 11E62  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    1  dy    0  quadro  337   caixa [-6, 10, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro  338   caixa [-6, 10, -50, 0]
    ; dur  60  flags 1  dx   -4  dy    6  quadro  339   caixa [-6, 10, -50, 0]
    ; dur  60  flags 1  dx    8  dy    0  quadro  340   caixa [-6, 10, -50, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro  337   caixa [-6, 10, -50, 0]
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$01,$51
    dc.b    $04,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$01,$52
    dc.b    $3C,$01,$FF,$FC,$00,$06,$FA,$0A,$CE,$00,$01,$53
    dc.b    $3C,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$01,$54
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$01,$51
    dc.w    $FFFF,$0506,$0002,$0024,$BA00               ; 11EA0

script_11EAA:                    ; 11EAA  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 1  dx   14  dy   -7  quadro  341   caixa [-6, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  340   caixa [-6, 10, -50, 0]
    ; dur   4  flags 1  dx   14  dy   -7  quadro  341   caixa [-6, 10, -50, 0]
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$01,$55
    dc.b    $04,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$01,$54
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$01,$55
    dc.w    $8000,$0000,$805C,$EFCE,$805D,$11FE,$0510,$0000; 11ED0
    dc.w    $0810,$E200                                 ; 11EE0

script_11EE4:                    ; 11EE4  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy    0  quadro  342   caixa [-6, 10, -50, 0]
    dc.b    $FF,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$01,$56
    dc.w    $8000,$0000,$0000,$00FF,$0000,$0000         ; 11EF2

script_11EFE:                    ; 11EFE  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    1  dy    0  quadro  345   caixa [-9, 7, -50, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro  344   caixa [-9, 7, -50, 0]
    dc.b    $3C,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$59
    dc.b    $08,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11F18

script_11F22:                    ; 11F22  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    3  dy    0  quadro  346   caixa [-11, 5, -50, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro  344   caixa [-9, 7, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro  345   caixa [-9, 7, -50, 0]
    dc.b    $3C,$01,$00,$03,$00,$00,$F5,$05,$CE,$00,$01,$5A
    dc.b    $08,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58
    dc.b    $04,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$59
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11F48

script_11F52:                    ; 11F52  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    3  dy    0  quadro  346   caixa [-11, 5, -50, 0]
    ; dur   8  flags 1  dx    8  dy    0  quadro  347   caixa [-16, 0, -50, 0]
    dc.b    $3C,$01,$00,$03,$00,$00,$F5,$05,$CE,$00,$01,$5A
    dc.b    $08,$01,$00,$08,$00,$00,$F0,$00,$CE,$00,$01,$5B
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11F6C

script_11F76:                    ; 11F76  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx  -20  dy    4  quadro  359   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro  344   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  365   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -20  dy    0  quadro  366   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -20  dy    0  quadro  366   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67
    dc.b    $08,$01,$00,$01,$00,$00,$00,$00,$00,$00,$01,$58
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$6D
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$01,$6E
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$01,$6E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11FB4

script_11FBE:                    ; 11FBE  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -29  dy    0  quadro  346   caixa [0, 0, 0, 0]
    ; dur  12  flags 0  dx    2  dy  -16  quadro  355   caixa [0, 0, 0, 0]
    ; dur  24  flags 0  dx    2  dy   -6  quadro  356   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx  -12  dy   -2  quadro  357   caixa [0, 0, 0, 0]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro  358   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx   32  dy    0  quadro  358   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx   32  dy    0  quadro  358   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$E3,$00,$00,$00,$00,$00,$00,$01,$5A
    dc.b    $0C,$00,$00,$02,$FF,$F0,$00,$00,$00,$00,$01,$63
    dc.b    $18,$00,$00,$02,$FF,$FA,$00,$00,$00,$00,$01,$64
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$00,$00,$00,$00,$01,$65
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$00,$00,$00,$00,$01,$66
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$01,$66
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$01,$66
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 12014

script_1201E:                    ; 1201E  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   6  flags 1  dx  -16  dy    0  quadro  344   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx  -16  dy    0  quadro  344   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx  -16  dy  -40  quadro  345   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx  -24  dy  -64  quadro  356   caixa [0, 0, 0, 0]
    ; dur  10  flags 1  dx    0  dy   40  quadro  356   caixa [0, 0, 0, 0]
    ; dur  10  flags 1  dx   -8  dy   48  quadro  357   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -32  dy    0  quadro  358   caixa [0, 0, 0, 0]
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$01,$58
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$01,$58
    dc.b    $06,$01,$FF,$F0,$FF,$D8,$00,$00,$00,$00,$01,$59
    dc.b    $01,$01,$FF,$E8,$FF,$C0,$00,$00,$00,$00,$01,$64
    dc.b    $0A,$01,$00,$00,$00,$28,$00,$00,$00,$00,$01,$64
    dc.b    $0A,$01,$FF,$F8,$00,$30,$00,$00,$00,$00,$01,$65
    dc.b    $FF,$01,$FF,$E0,$00,$00,$00,$00,$00,$00,$01,$66
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 12074

script_1207E:                    ; 1207E  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   7  flags 1  dx    0  dy    0  quadro  347   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    0  dy    0  quadro  347   caixa [0, 0, 0, 0]
    dc.b    $07,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$5B
    dc.b    $01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$5B
    dc.w    $FFFF                                       ; 12098

script_1209A:                    ; 1209A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  12  flags 1  dx  -20  dy    4  quadro  359   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    1  dy    0  quadro  344   caixa [-9, 7, -50, 0]
    ; dur 255  flags 1  dx    1  dy    0  quadro  344   caixa [-9, 7, -50, 0]
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67
    dc.b    $FF,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58
    dc.b    $FF,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 120C0

script_120CA:                    ; 120CA  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    4  quadro  361   caixa [0, 0, 0, 0]
    ; dur  60  flags 1  dx  -20  dy    4  quadro  359   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    4  quadro  360   caixa [0, 0, 0, 0]
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$01,$69
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$01,$68
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 120F0

script_120FA:                    ; 120FA  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx  -20  dy    4  quadro  359   caixa [0, 0, 0, 0]
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 12108

script_12112:                    ; 12112  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    4  quadro  361   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    4  quadro  831   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    4  quadro  360   caixa [0, 0, 0, 0]
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$01,$69
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$03,$3F
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$01,$68
