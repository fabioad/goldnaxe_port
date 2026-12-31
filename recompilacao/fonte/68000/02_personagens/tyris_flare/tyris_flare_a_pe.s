* Golden Axe (Sega System 16B): Tyris Flare a pe: estados, golpes e scripts
* $10C7E a $12133

cria_tyris_flare:
    move.b  #$14,$b(a6)                                 ; 10C7E paleta
    lea.l   tyris_flare(pc),a0                          ; 10C84 tyris_flare
    move.l  a0,$2(a6)                                   ; 10C88 manipulador
    lea.l   script_1192A(pc),a0                         ; 10C8C script_1192A
    tst.b   $ecc0.w                                     ; 10C90 bonus_dos_gnomos
    beq.b   loc_10CAC                                   ; 10C94
    lea.l   script_12112(pc),a0                         ; 10C96 script_12112
    move.b  #$20,$22(a6)                                ; 10C9A estado
    tst.b   $8(a6)                                      ; 10CA0 numero_do_slot
    beq.b   loc_10CAC                                   ; 10CA4
    move.b  #$80,$c(a6)                                 ; 10CA6 direcao(b7)/costas(b4)
loc_10CAC:
    move.l  a0,$28(a6)                                  ; 10CAC script
    move.b  #$0,$71(a6)                                 ; 10CB0
    move.b  #$78,$26(a6)                                ; 10CB6 temporizador
    move.b  #$7f,$73(a6)                                ; 10CBC golpes_que_da
    move.b  #$7f,$72(a6)                                ; 10CC2 golpes_que_recebe
    move.b  #$9,$31(a5)                                 ; 10CC8
    jsr     aloca_paleta.l                              ; 10CCE Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   tyris_flare                                 ; 10CD4
    moveq   #$16,d0                                     ; 10CD6
    jsr     cria_arma.l                                 ; 10CD8 Cria o objeto da arma no slot seguinte.
    jmp     sub_0C660.l                                 ; 10CDE

tyris_flare:
    tst.b   $ec9f.w                                     ; 10CE4 magia_em_curso
    beq.b   loc_10CF8                                   ; 10CE8
    cmpi.b  #$2,$ec9f.w                                 ; 10CEA magia_em_curso
    beq.b   loc_10CF8                                   ; 10CF0
    jmp     desenha_base_centro.l                       ; 10CF2
loc_10CF8:
    jsr     restaura_posicao.l                          ; 10CF8 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 10CFE
    bclr.b  #$2,$0.w(a6)                                ; 10D04 flags
    beq.b   loc_10D36                                   ; 10D0A
    lea.l   sub_1213E.l,a0                              ; 10D0C
    cmpi.b  #$1,$1(a6)                                  ; 10D12
    beq.b   loc_10D2E                                   ; 10D18
    lea.l   sub_12D8A.l,a0                              ; 10D1A
    cmpi.b  #$2,$1(a6)                                  ; 10D20
    beq.b   loc_10D2E                                   ; 10D26
    lea.l   sub_138C6.l,a0                              ; 10D28
loc_10D2E:
    jsr     (a0)                                        ; 10D2E
    movea.l $2(a6),a0                                   ; 10D30 manipulador
    jmp     (a0)                                        ; 10D34
loc_10D36:
    movea.w $38(a6),a5                                  ; 10D36 registro_de_ia
    tst.b   $79(a6)                                     ; 10D3A golpe_recebido
    beq.b   loc_10D56                                   ; 10D3E
    lea.l   tabela_de_reacoes_tyris(pc),a0              ; 10D40 tabela_de_reacoes_tyris
    moveq   #$0,d0                                      ; 10D44
    move.b  $79(a6),d0                                  ; 10D46 golpe_recebido
    subq.w  #$1,d0                                      ; 10D4A
    add.w   d0,d0                                       ; 10D4C
    add.w   d0,d0                                       ; 10D4E
    movea.l (a0,d0.w),a0                                ; 10D50
    jsr     (a0)                                        ; 10D54
loc_10D56:
    btst.b  #$3,$0.w(a6)                                ; 10D56 flags
    bne.b   loc_10D7A                                   ; 10D5C
    cmpi.b  #$13,$22(a6)                                ; 10D5E estado
    beq.b   loc_10D7A                                   ; 10D64
    cmpi.w  #$1500,$54(a6)                              ; 10D66 altura_do_chao
    bcs.b   loc_10D7A                                   ; 10D6C
    cmpi.w  #$1400,$18(a6)                              ; 10D6E y
    bcs.b   loc_10D7A                                   ; 10D74
    bsr.w   sub_116DA                                   ; 10D76
loc_10D7A:
    move.b  $1e(a5),d6                                  ; 10D7A
    move.b  $20(a5),d7                                  ; 10D7E
    not.b   d7                                          ; 10D82
    and.b   d6,d7                                       ; 10D84
    lea.l   tabela_de_estados_tyris(pc),a0              ; 10D86 tabela_de_estados_tyris
    moveq   #$0,d0                                      ; 10D8A
    move.b  $22(a6),d0                                  ; 10D8C estado
    add.w   d0,d0                                       ; 10D90
    add.w   d0,d0                                       ; 10D92
    movea.l (a0,d0.w),a0                                ; 10D94
    jmp     (a0)                                        ; 10D98
loc_10D9A:
    move.b  #$0,$22(a6)                                 ; 10D9A estado
    lea.l   script_1192A(pc),a0                         ; 10DA0 script_1192A
    move.l  a0,$28(a6)                                  ; 10DA4 script
    clr.b   $23(a6)                                     ; 10DA8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 10DAC duracao_do_passo
    moveq   #$0,d0                                      ; 10DB2
    move.w  d0,$40(a6)                                  ; 10DB4 vel_x
    move.w  d0,$44(a6)                                  ; 10DB8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 10DBC vel_z
    move.w  d0,$4a(a6)                                  ; 10DC0 alvo_vel_z
    moveq   #$0,d6                                      ; 10DC4
    moveq   #$0,d7                                      ; 10DC6

tyris_estado_00_parado:
    bsr.w   sub_111FC                                   ; 10DC8
    bcc.w   loc_1133C                                   ; 10DCC
    btst.b  #$1,d7                                      ; 10DD0
    bne.w   loc_11222                                   ; 10DD4
    btst.b  #$2,d7                                      ; 10DD8
    beq.b   loc_10DE8                                   ; 10DDC
    btst.b  #$4,$58(a6)                                 ; 10DDE colisao
    bne.w   loc_11032                                   ; 10DE4
loc_10DE8:
    andi.w  #$f0,d6                                     ; 10DE8
    bne.w   loc_10DF4                                   ; 10DEC
    bra.w   loc_11750                                   ; 10DF0
loc_10DF4:
    move.b  #$1,$22(a6)                                 ; 10DF4 estado
    clr.b   $23(a6)                                     ; 10DFA passo_do_script
    move.b  #$4,$24(a6)                                 ; 10DFE duracao_do_passo

tyris_estado_01_andando:
    bsr.w   sub_111FC                                   ; 10E04
    bcc.w   loc_1133C                                   ; 10E08
    tst.b   $2d(a5)                                     ; 10E0C
    bne.w   loc_10F16                                   ; 10E10
    btst.b  #$1,d7                                      ; 10E14
    bne.w   loc_11222                                   ; 10E18
    btst.b  #$2,d7                                      ; 10E1C
    beq.b   loc_10E2C                                   ; 10E20
    btst.b  #$4,$58(a6)                                 ; 10E22 colisao
    bne.w   loc_11032                                   ; 10E28
loc_10E2C:
    move.w  #$80,d0                                     ; 10E2C
    move.w  d0,$42(a6)                                  ; 10E30 acel_x
    move.w  d0,$48(a6)                                  ; 10E34 acel_z
    andi.w  #$f0,d6                                     ; 10E38
    bne.b   loc_10E70                                   ; 10E3C
    btst.b  #$6,$ec26.w                                 ; 10E3E
    bne.b   loc_10E4E                                   ; 10E44
    subq.b  #$1,$25(a6)                                 ; 10E46
    beq.w   loc_10D9A                                   ; 10E4A
loc_10E4E:
    moveq   #$0,d0                                      ; 10E4E
    move.w  d0,$44(a6)                                  ; 10E50 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 10E54 alvo_vel_z
    tst.w   $40(a6)                                     ; 10E58 vel_x
    bne.w   loc_11750                                   ; 10E5C
    tst.w   $46(a6)                                     ; 10E60 vel_z
    bne.w   loc_11750                                   ; 10E64
    addq.b  #$1,$24(a6)                                 ; 10E68 duracao_do_passo
    bra.w   loc_11750                                   ; 10E6C
loc_10E70:
    move.b  #$3c,$25(a6)                                ; 10E70
    move.b  d6,d0                                       ; 10E76
    andi.b  #$c0,d0                                     ; 10E78
    beq.b   loc_10EB6                                   ; 10E7C
    move.b  d6,d0                                       ; 10E7E
    andi.b  #$30,d0                                     ; 10E80
    beq.b   loc_10ED8                                   ; 10E84
    move.w  #$5a,d0                                     ; 10E86
    move.w  d0,$42(a6)                                  ; 10E8A acel_x
    move.w  d0,$48(a6)                                  ; 10E8E acel_z
    move.w  #$fef0,$44(a6)                              ; 10E92 alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 10E98 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 10E9E direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 10EA4
    bne.b   loc_10EE8                                   ; 10EA8
    neg.w   $4a(a6)                                     ; 10EAA alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 10EAE direcao(b7)/costas(b4)
    bra.b   loc_10EE8                                   ; 10EB4
loc_10EB6:
    clr.w   $44(a6)                                     ; 10EB6 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 10EBA alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 10EC0 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 10EC6
    bne.b   loc_10EFE                                   ; 10ECA
    neg.w   $4a(a6)                                     ; 10ECC alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 10ED0 direcao(b7)/costas(b4)
    bra.b   loc_10EFE                                   ; 10ED6
loc_10ED8:
    bset.b  #$4,$c(a6)                                  ; 10ED8 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 10EDE alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 10EE2 alvo_vel_x
loc_10EE8:
    bset.b  #$7,$c(a6)                                  ; 10EE8 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 10EEE
    bne.b   loc_10EFE                                   ; 10EF2
    neg.w   $44(a6)                                     ; 10EF4 alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 10EF8 direcao(b7)/costas(b4)
loc_10EFE:
    lea.l   script_11942(pc),a0                         ; 10EFE script_11942
    btst.b  #$4,$c(a6)                                  ; 10F02 direcao(b7)/costas(b4)
    bne.b   loc_10F0E                                   ; 10F08
    lea.l   script_11996(pc),a0                         ; 10F0A script_11996
loc_10F0E:
    move.l  a0,$28(a6)                                  ; 10F0E script
    bra.w   loc_11750                                   ; 10F12
loc_10F16:
    move.b  #$2,$22(a6)                                 ; 10F16 estado
    moveq   #$0,d0                                      ; 10F1C
    move.w  d0,$46(a6)                                  ; 10F1E vel_z
    move.w  d0,$4a(a6)                                  ; 10F22 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 10F26 passo_do_script
    move.b  #$1,$24(a6)                                 ; 10F2A duracao_do_passo
    lea.l   script_119EA(pc),a0                         ; 10F30 script_119EA
    move.l  a0,$28(a6)                                  ; 10F34 script

tyris_estado_02_correndo:
    bsr.w   sub_111FC                                   ; 10F38
    bcc.w   loc_1133C                                   ; 10F3C
    btst.b  #$1,d7                                      ; 10F40
    bne.w   loc_10FB8                                   ; 10F44
    btst.b  #$2,d7                                      ; 10F48
    beq.b   loc_10F6A                                   ; 10F4C
    btst.b  #$4,$58(a6)                                 ; 10F4E colisao
    beq.b   loc_10F6A                                   ; 10F54
    move.w  #$100,d0                                    ; 10F56
    tst.w   $40(a6)                                     ; 10F5A vel_x
    bpl.b   loc_10F62                                   ; 10F5E
    neg.w   d0                                          ; 10F60
loc_10F62:
    move.w  d0,$40(a6)                                  ; 10F62 vel_x
    bra.w   loc_1102A                                   ; 10F66
loc_10F6A:
    move.b  $58(a6),d0                                  ; 10F6A colisao
    andi.w  #$c0,d0                                     ; 10F6E
    bne.w   loc_10D9A                                   ; 10F72
    andi.w  #$f0,d6                                     ; 10F76
    move.w  #$80,$42(a6)                                ; 10F7A acel_x
    cmpi.w  #$80,d6                                     ; 10F80
    beq.b   loc_10FA8                                   ; 10F84
    cmpi.w  #$40,d6                                     ; 10F86
    beq.b   loc_10F98                                   ; 10F8A
    lea.l   script_11942(pc),a0                         ; 10F8C script_11942
    move.l  a0,$28(a6)                                  ; 10F90 script
    bra.w   loc_10DF4                                   ; 10F94
loc_10F98:
    bclr.b  #$7,$c(a6)                                  ; 10F98 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 10F9E alvo_vel_x
    bra.w   loc_11750                                   ; 10FA4
loc_10FA8:
    bset.b  #$7,$c(a6)                                  ; 10FA8 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 10FAE alvo_vel_x
    bra.w   loc_11750                                   ; 10FB4
loc_10FB8:
    move.b  #$3,$22(a6)                                 ; 10FB8 estado
    move.w  #$fd00,$4c(a6)                              ; 10FBE vel_y
    clr.b   $23(a6)                                     ; 10FC4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 10FC8 duracao_do_passo
    lea.l   script_11E4A(pc),a0                         ; 10FCE script_11E4A
    move.l  a0,$28(a6)                                  ; 10FD2 script
    bclr.b  #$4,$58(a6)                                 ; 10FD6 colisao
    clr.b   $25(a6)                                     ; 10FDC

tyris_estado_03_ataque_correndo:
    btst.b  #$4,$58(a6)                                 ; 10FE0 colisao
    bne.b   loc_11012                                   ; 10FE6
    tst.b   $25(a6)                                     ; 10FE8
    bne.b   loc_11006                                   ; 10FEC
    move.b  $58(a6),d0                                  ; 10FEE colisao
    andi.w  #$c0,d0                                     ; 10FF2
    bne.b   loc_11006                                   ; 10FF6
    moveq   #$1,d5                                      ; 10FF8
    move.l  a5,-(a7)                                    ; 10FFA
    moveq   #$0,d0                                      ; 10FFC
    movea.l (a7)+,a5                                    ; 10FFE
    tst.b   d0                                          ; 11000
    beq.w   loc_11750                                   ; 11002
loc_11006:
    clr.w   $40(a6)                                     ; 11006 vel_x
    clr.w   $44(a6)                                     ; 1100A alvo_vel_x
    bra.w   loc_11750                                   ; 1100E
loc_11012:
    move.b  #$80,d6                                     ; 11012
    moveq   #$0,d7                                      ; 11016
    btst.b  #$7,$c(a6)                                  ; 11018 direcao(b7)/costas(b4)
    bne.w   loc_10DF4                                   ; 1101E
    move.b  #$40,d6                                     ; 11022
    bra.w   loc_10DF4                                   ; 11026
loc_1102A:
    move.b  #$5,$22(a6)                                 ; 1102A estado
    bra.b   loc_11038                                   ; 11030
loc_11032:
    move.b  #$4,$22(a6)                                 ; 11032 estado
loc_11038:
    lea.l   script_11E62(pc),a0                         ; 11038 script_11E62
    move.l  a0,$28(a6)                                  ; 1103C script
    move.b  #$7,$24(a6)                                 ; 11040 duracao_do_passo
    moveq   #$0,d0                                      ; 11046
    move.b  d0,$23(a6)                                  ; 11048 passo_do_script
    move.w  d0,$40(a6)                                  ; 1104C vel_x
    move.w  d0,$42(a6)                                  ; 11050 acel_x
    move.w  d0,$44(a6)                                  ; 11054 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 11058 vel_z
    move.w  d0,$48(a6)                                  ; 1105C acel_z
    move.w  d0,$4a(a6)                                  ; 11060 alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 11064 colisao

tyris_estado_04_salto:
    cmpi.b  #$1,$23(a6)                                 ; 1106A passo_do_script
    bcs.w   loc_11750                                   ; 11070
    bne.b   loc_110C0                                   ; 11074
    cmpi.b  #$1,$24(a6)                                 ; 11076 duracao_do_passo
    bne.w   loc_11750                                   ; 1107C
    move.w  #$fa00,d0                                   ; 11080
    cmpi.b  #$4,$22(a6)                                 ; 11084 estado
    beq.b   loc_11090                                   ; 1108A
    move.w  #$f800,d0                                   ; 1108C
loc_11090:
    move.w  d0,$4c(a6)                                  ; 11090 vel_y
    andi.w  #$c0,d6                                     ; 11094
    beq.w   loc_11750                                   ; 11098
    move.w  #$ff00,d1                                   ; 1109C
    bset.b  #$7,$c(a6)                                  ; 110A0 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 110A6
    bne.b   loc_110B4                                   ; 110AA
    bclr.b  #$7,$c(a6)                                  ; 110AC direcao(b7)/costas(b4)
    neg.w   d1                                          ; 110B2
loc_110B4:
    move.w  d1,$40(a6)                                  ; 110B4 vel_x
    move.w  d1,$44(a6)                                  ; 110B8 alvo_vel_x
    bra.w   loc_11750                                   ; 110BC
loc_110C0:
    btst.b  #$4,$58(a6)                                 ; 110C0 colisao
    bne.b   loc_1111A                                   ; 110C6
    move.b  #$ff,$24(a6)                                ; 110C8 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 110CE passo_do_script
    tst.b   $4c(a6)                                     ; 110D4 vel_y
    bmi.b   loc_110E0                                   ; 110D8
    move.b  #$3,$23(a6)                                 ; 110DA passo_do_script
loc_110E0:
    btst.b  #$1,d7                                      ; 110E0
    bne.w   loc_11158                                   ; 110E4
loc_110E8:
    clr.w   $44(a6)                                     ; 110E8 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 110EC acel_x
    andi.w  #$c0,d6                                     ; 110F2
    beq.w   loc_11750                                   ; 110F6
    move.w  #$ff00,d1                                   ; 110FA
    bset.b  #$7,$c(a6)                                  ; 110FE direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 11104
    bne.b   loc_11112                                   ; 11108
    bclr.b  #$7,$c(a6)                                  ; 1110A direcao(b7)/costas(b4)
    neg.w   d1                                          ; 11110
loc_11112:
    move.w  d1,$44(a6)                                  ; 11112 alvo_vel_x
    bra.w   loc_11750                                   ; 11116
loc_1111A:
    cmpi.b  #$4,$23(a6)                                 ; 1111A passo_do_script
    beq.b   loc_1114A                                   ; 11120
loc_11122:
    move.b  #$4,$22(a6)                                 ; 11122 estado
    lea.l   script_11E62(pc),a0                         ; 11128 script_11E62
    move.l  a0,$28(a6)                                  ; 1112C script
    move.b  #$4,$23(a6)                                 ; 11130 passo_do_script
    move.b  #$7,$24(a6)                                 ; 11136 duracao_do_passo
    moveq   #$0,d0                                      ; 1113C
    move.w  d0,$40(a6)                                  ; 1113E vel_x
    move.w  d0,$42(a6)                                  ; 11142 acel_x
    move.w  d0,$44(a6)                                  ; 11146 alvo_vel_x
loc_1114A:
    cmpi.b  #$1,$24(a6)                                 ; 1114A duracao_do_passo
    beq.w   loc_10D9A                                   ; 11150
    bra.w   loc_11750                                   ; 11154
loc_11158:
    moveq   #-$70,d0                                    ; 11158
    jsr     toca_som.l                                  ; 1115A Poe o comando D0 na fila $EC40.
    move.b  #$1d,$22(a6)                                ; 11160 estado
    lea.l   script_11EAA(pc),a0                         ; 11166 script_11EAA
    move.l  a0,$28(a6)                                  ; 1116A script
    move.b  #$1,$24(a6)                                 ; 1116E duracao_do_passo
    moveq   #$0,d0                                      ; 11174
    move.b  d0,$25(a6)                                  ; 11176
    cmpi.b  #$2,$23(a6)                                 ; 1117A passo_do_script
    beq.b   loc_11184                                   ; 11180
    moveq   #$1,d0                                      ; 11182
loc_11184:
    move.b  d0,$23(a6)                                  ; 11184 passo_do_script

tyris_estado_29_ataque_no_salto:
    btst.b  #$1,d6                                      ; 11188
    bne.b   loc_11194                                   ; 1118C
    move.b  #$1,$25(a6)                                 ; 1118E
loc_11194:
    btst.b  #$4,$58(a6)                                 ; 11194 colisao
    bne.w   loc_11122                                   ; 1119A
    tst.b   $23(a6)                                     ; 1119E passo_do_script
    bne.w   loc_11750                                   ; 111A2
    cmpi.b  #$2,$24(a6)                                 ; 111A6 duracao_do_passo
    bne.w   loc_11750                                   ; 111AC
    tst.b   $25(a6)                                     ; 111B0
    bne.b   loc_111C4                                   ; 111B4
    move.w  $54(a6),d0                                  ; 111B6 altura_do_chao
    sub.w   $18(a6),d0                                  ; 111BA y
    cmpi.w  #$50,d0                                     ; 111BE
    bcc.b   loc_111D6                                   ; 111C2
loc_111C4:
    move.b  #$4,$22(a6)                                 ; 111C4 estado
    lea.l   script_11E62(pc),a0                         ; 111CA script_11E62
    move.l  a0,$28(a6)                                  ; 111CE script
    bra.w   loc_110C0                                   ; 111D2
loc_111D6:
    move.b  #$1e,$22(a6)                                ; 111D6 estado
    lea.l   script_11EE4(pc),a0                         ; 111DC script_11EE4
    move.l  a0,$28(a6)                                  ; 111E0 script
    clr.b   $23(a6)                                     ; 111E4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 111E8 duracao_do_passo

tyris_estado_30_ataque_descendente:
    btst.b  #$4,$58(a6)                                 ; 111EE colisao
    bne.w   loc_11122                                   ; 111F4
    bra.w   loc_110E8                                   ; 111F8

sub_111FC:
    btst.b  #$0,d7                                      ; 111FC
    beq.b   loc_1121C                                   ; 11200
    btst.b  #$4,$58(a6)                                 ; 11202 colisao
    beq.b   loc_1121C                                   ; 11208
    tst.b   $30(a5)                                     ; 1120A
    beq.b   loc_1121C                                   ; 1120E
    tst.b   $ec9f.w                                     ; 11210 magia_em_curso
    bne.b   loc_1121C                                   ; 11214
    jmp     magia_tyris.l                               ; 11216
loc_1121C:
    move.w  #$1,ccr                                     ; 1121C
    rts                                                 ; 11220
loc_11222:
    andi.w  #$6,d7                                      ; 11222
    cmpi.b  #$6,d7                                      ; 11226
    beq.w   loc_112B4                                   ; 1122A
    lea.l   tabela_de_alcance_dos_golpes_tyris(pc),a1   ; 1122E tabela_de_alcance_dos_golpes_tyris
    jsr     jogador_escolhe_ataque.l                    ; 11232 Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_tyris(pc),a0               ; 11238 tabela_de_golpes_tyris
    add.w   d3,d3                                       ; 1123C
    add.w   d3,d3                                       ; 1123E
    movea.l (a0,d3.w),a0                                ; 11240
    jmp     (a0)                                        ; 11244

tyris_golpe_0:
    move.b  #$90,$3e(a6)                                ; 11246 som_do_golpe
    cmpi.b  #$15,$22(a6)                                ; 1124C estado
    beq.b   tyris_golpe_1                               ; 11252
    move.b  #$14,$22(a6)                                ; 11254 estado
    lea.l   script_11A3E(pc),a0                         ; 1125A script_11A3E
    bra.b   loc_112CA                                   ; 1125E

tyris_golpe_1:
    move.b  #$16,$22(a6)                                ; 11260 estado
    lea.l   script_11B62(pc),a0                         ; 11266 script_11B62
    bra.b   loc_112CA                                   ; 1126A

tyris_golpe_2:
    move.b  #$17,$22(a6)                                ; 1126C estado
    lea.l   script_11BCC(pc),a0                         ; 11272 script_11BCC
    bra.b   loc_112CA                                   ; 11276

tyris_golpe_3:
    move.b  #$18,$22(a6)                                ; 11278 estado
    lea.l   script_11C2C(pc),a0                         ; 1127E script_11C2C
    bra.b   loc_112CA                                   ; 11282

tyris_golpe_4:
    move.b  #$90,$3e(a6)                                ; 11284 som_do_golpe
    move.b  #$19,$22(a6)                                ; 1128A estado
    lea.l   script_11C80(pc),a0                         ; 11290 script_11C80
    bra.b   loc_112CA                                   ; 11294

tyris_golpe_5:
    move.b  #$1a,$22(a6)                                ; 11296 estado
    lea.l   script_11CE0(pc),a0                         ; 1129C script_11CE0
    bra.b   loc_112CA                                   ; 112A0

tyris_golpe_6:
    move.b  #$1b,$22(a6)                                ; 112A2 estado
    bset.b  #$7,$d(a6)                                  ; 112A8
    lea.l   script_11D4C(pc),a0                         ; 112AE script_11D4C
    bra.b   loc_112CA                                   ; 112B2
loc_112B4:
    move.b  #$be,$3e(a6)                                ; 112B4 som_do_golpe
    move.b  #$1c,$22(a6)                                ; 112BA estado
    bchg.b  #$7,$c(a6)                                  ; 112C0 direcao(b7)/costas(b4)
    lea.l   script_11DA0(pc),a0                         ; 112C6 script_11DA0
loc_112CA:
    move.l  a0,$28(a6)                                  ; 112CA script
    move.b  #$1,$24(a6)                                 ; 112CE duracao_do_passo
    moveq   #$0,d0                                      ; 112D4
    move.b  d0,$23(a6)                                  ; 112D6 passo_do_script
    move.w  d0,$40(a6)                                  ; 112DA vel_x
    move.w  d0,$42(a6)                                  ; 112DE acel_x
    move.w  d0,$44(a6)                                  ; 112E2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 112E6 vel_z
    move.w  d0,$48(a6)                                  ; 112EA acel_z
    move.w  d0,$4a(a6)                                  ; 112EE alvo_vel_z
    bra.b   tyris_estado_20_golpe_1                     ; 112F2

tyris_estado_27_arremesso:
    bset.b  #$7,$d(a6)                                  ; 112F4

tyris_estado_20_golpe_1:
    tst.b   $23(a6)                                     ; 112FA passo_do_script
    bne.w   loc_11750                                   ; 112FE
    cmpi.b  #$2,$24(a6)                                 ; 11302 duracao_do_passo
    bcs.w   loc_11750                                   ; 11308
    beq.w   loc_10D9A                                   ; 1130C
    bsr.w   sub_111FC                                   ; 11310
    bcc.w   loc_1133C                                   ; 11314
    btst.b  #$1,d7                                      ; 11318
    bne.w   loc_11222                                   ; 1131C
    btst.b  #$2,d7                                      ; 11320
    beq.b   loc_11330                                   ; 11324
    btst.b  #$4,$58(a6)                                 ; 11326 colisao
    bne.w   loc_11032                                   ; 1132C
loc_11330:
    andi.w  #$f0,d6                                     ; 11330
    bne.w   loc_10DF4                                   ; 11334
    bra.w   loc_11750                                   ; 11338
loc_1133C:
    move.b  #$2,$ec9f.w                                 ; 1133C magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 11342
    move.b  #$1f,$22(a6)                                ; 11348 estado
    lea.l   script_118EE(pc),a0                         ; 1134E script_118EE
    bra.w   loc_112CA                                   ; 11352

tyris_estado_31_lancando_magia:
    tst.b   $ec9f.w                                     ; 11356 magia_em_curso
    bne.w   loc_11750                                   ; 1135A
    clr.b   $30(a5)                                     ; 1135E
    bra.w   loc_10D9A                                   ; 11362

tyris_reacao_00:
    btst.b  #$4,$58(a6)                                 ; 11366 colisao
    beq.w   tyris_reacao_04                             ; 1136C
    moveq   #-$6f,d0                                    ; 11370
    tst.b   $7b(a6)                                     ; 11372 vulnerabilidade
    bne.b   tyris_reacao_01                             ; 11376
    move.b  #$6,$22(a6)                                 ; 11378 estado
    lea.l   script_11EFE(pc),a0                         ; 1137E script_11EFE
    bra.b   loc_113C6                                   ; 11382

tyris_reacao_01:
    moveq   #-$6f,d0                                    ; 11384
    move.b  #$2,$79(a6)                                 ; 11386 golpe_recebido
    move.b  #$7,$22(a6)                                 ; 1138C estado
    lea.l   script_11F22(pc),a0                         ; 11392 script_11F22
    bra.b   loc_113C6                                   ; 11396

tyris_reacao_02:
    btst.b  #$4,$58(a6)                                 ; 11398 colisao
    beq.w   tyris_reacao_04                             ; 1139E
    moveq   #-$6c,d0                                    ; 113A2
    move.b  #$8,$22(a6)                                 ; 113A4 estado
    lea.l   script_11F52(pc),a0                         ; 113AA script_11F52
    bra.b   loc_113C6                                   ; 113AE

tyris_reacao_03:
    btst.b  #$4,$58(a6)                                 ; 113B0 colisao
    beq.w   tyris_reacao_04                             ; 113B6
    moveq   #-$6c,d0                                    ; 113BA
    move.b  #$9,$22(a6)                                 ; 113BC estado
    lea.l   script_11F52(pc),a0                         ; 113C2 script_11F52
loc_113C6:
    move.b  $79(a6),$7b(a6)                             ; 113C6 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 113CC golpe_recebido
    move.l  a0,$28(a6)                                  ; 113D0 script
    jsr     toca_som.l                                  ; 113D4 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 113DA passo_do_script
    move.b  #$1,$24(a6)                                 ; 113DE duracao_do_passo
    moveq   #$0,d0                                      ; 113E4
    move.w  d0,$40(a6)                                  ; 113E6 vel_x
    move.w  d0,$44(a6)                                  ; 113EA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 113EE vel_z
    move.w  d0,$4a(a6)                                  ; 113F2 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 113F6
    jmp     desconta_energia.l                          ; 113FA

tyris_estado_06_atingido_1:
    tst.b   $23(a6)                                     ; 11400 passo_do_script
    bne.w   loc_11750                                   ; 11404
    cmpi.b  #$2,$24(a6)                                 ; 11408 duracao_do_passo
    bne.w   loc_11750                                   ; 1140E
    clr.b   $7b(a6)                                     ; 11412 vulnerabilidade
    bra.w   loc_10D9A                                   ; 11416

tyris_reacao_04:
    move.b  #$ff,$79(a6)                                ; 1141A golpe_recebido
    move.b  #$a,$22(a6)                                 ; 11420 estado
    lea.l   script_11F76(pc),a0                         ; 11426 script_11F76
    bra.b   loc_1143C                                   ; 1142A
    move.b  #$ff,$79(a6)                                ; 1142C golpe_recebido
    move.b  #$b,$22(a6)                                 ; 11432 estado
    lea.l   script_11F76(pc),a0                         ; 11438 script_11F76
loc_1143C:
    move.b  $79(a6),$7b(a6)                             ; 1143C golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 11442 golpe_recebido
    move.l  a0,$28(a6)                                  ; 11446 script
    clr.b   $23(a6)                                     ; 1144A passo_do_script
    move.b  #$1,$24(a6)                                 ; 1144E duracao_do_passo
    moveq   #$0,d0                                      ; 11454
    move.w  d0,$46(a6)                                  ; 11456 vel_z
    move.w  d0,$4a(a6)                                  ; 1145A alvo_vel_z
    move.w  #$fe80,d1                                   ; 1145E
    btst.b  #$7,$c(a6)                                  ; 11462 direcao(b7)/costas(b4)
    beq.b   loc_1146C                                   ; 11468
    neg.w   d1                                          ; 1146A
loc_1146C:
    move.w  #$fc00,$4c(a6)                              ; 1146C vel_y
    move.w  d1,$40(a6)                                  ; 11472 vel_x
    move.w  d1,$44(a6)                                  ; 11476 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1147A colisao
    move.b  $7a(a6),d0                                  ; 11480
    jsr     desconta_energia.l                          ; 11484 Desconta D0 da energia +$70.
    moveq   #-$6b,d0                                    ; 1148A
    tst.b   $70(a6)                                     ; 1148C energia
    bne.b   loc_1149E                                   ; 11490
    moveq   #$47,d0                                     ; 11492
    btst.b  #$0,$ec2a.w                                 ; 11494 contador_de_quadros
    bne.b   loc_1149E                                   ; 1149A
    moveq   #$48,d0                                     ; 1149C
loc_1149E:
    jmp     toca_som.l                                  ; 1149E

tyris_estado_10_derrubado_1:
    btst.b  #$4,$58(a6)                                 ; 114A4 colisao
    bne.w   loc_11658                                   ; 114AA
    bra.w   loc_11750                                   ; 114AE

tyris_reacao_11:
    btst.b  #$4,$58(a6)                                 ; 114B2 colisao
    beq.w   tyris_reacao_04                             ; 114B8
    moveq   #-$5f,d0                                    ; 114BC
    move.b  #$ff,$79(a6)                                ; 114BE golpe_recebido
    move.b  #$11,$22(a6)                                ; 114C4 estado
    lea.l   script_1207E(pc),a0                         ; 114CA script_1207E
    bra.w   loc_113C6                                   ; 114CE

tyris_estado_17_atingido_por_magia:
    tst.b   $23(a6)                                     ; 114D2 passo_do_script
    bne.w   loc_11750                                   ; 114D6
    cmpi.b  #$2,$24(a6)                                 ; 114DA duracao_do_passo
    bne.w   loc_11750                                   ; 114E0
    move.b  #$a,$22(a6)                                 ; 114E4 estado
    lea.l   script_1209A(pc),a0                         ; 114EA script_1209A
    move.l  a0,$28(a6)                                  ; 114EE script
    clr.b   $23(a6)                                     ; 114F2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 114F6 duracao_do_passo
    move.w  #$ff00,$4c(a6)                              ; 114FC vel_y
    bclr.b  #$4,$58(a6)                                 ; 11502 colisao
    clr.w   $1a(a6)                                     ; 11508
    rts                                                 ; 1150C

tyris_reacao_06:
    move.b  #$ff,$7b(a6)                                ; 1150E vulnerabilidade
    clr.b   $79(a6)                                     ; 11514 golpe_recebido
    move.b  #$c,$22(a6)                                 ; 11518 estado
    lea.l   script_11FBE(pc),a0                         ; 1151E script_11FBE
    move.l  a0,$28(a6)                                  ; 11522 script
    clr.b   $23(a6)                                     ; 11526 passo_do_script
    move.b  #$d,$24(a6)                                 ; 1152A duracao_do_passo
    moveq   #$0,d0                                      ; 11530
    move.w  d0,$40(a6)                                  ; 11532 vel_x
    move.w  d0,$44(a6)                                  ; 11536 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1153A vel_z
    move.w  d0,$4a(a6)                                  ; 1153E alvo_vel_z
    rts                                                 ; 11542

tyris_estado_12_agarrado_e_arremessado:
    cmpi.b  #$4,$23(a6)                                 ; 11544 passo_do_script
    beq.b   loc_11586                                   ; 1154A
    bcs.w   loc_11750                                   ; 1154C
    btst.b  #$4,$58(a6)                                 ; 11550 colisao
    beq.w   loc_11750                                   ; 11556
    moveq   #$4,d0                                      ; 1155A
    jsr     desconta_energia.l                          ; 1155C Desconta D0 da energia +$70.
    bchg.b  #$7,$c(a6)                                  ; 11562 direcao(b7)/costas(b4)
    tst.b   $70(a6)                                     ; 11568 energia
    bne.w   loc_11658                                   ; 1156C
    moveq   #$47,d0                                     ; 11570
    btst.b  #$0,$ec2a.w                                 ; 11572 contador_de_quadros
    bne.b   loc_1157C                                   ; 11578
    moveq   #$48,d0                                     ; 1157A
loc_1157C:
    jsr     toca_som.l                                  ; 1157C Poe o comando D0 na fila $EC40.
    bra.w   loc_11658                                   ; 11582
loc_11586:
    move.w  #$ffc0,d0                                   ; 11586
    move.w  #$fd00,d1                                   ; 1158A
    btst.b  #$7,$c(a6)                                  ; 1158E direcao(b7)/costas(b4)
    beq.b   loc_1159A                                   ; 11594
    neg.w   d0                                          ; 11596
    neg.w   d1                                          ; 11598
loc_1159A:
    add.w   d0,$10(a6)                                  ; 1159A x
    subi.w  #$30,$18(a6)                                ; 1159E y
    move.w  #$fe00,$4c(a6)                              ; 115A4 vel_y
    move.w  d1,$40(a6)                                  ; 115AA vel_x
    move.w  d1,$44(a6)                                  ; 115AE alvo_vel_x
    bra.w   loc_11750                                   ; 115B2

tyris_reacao_09:
    move.b  #$ff,$7b(a6)                                ; 115B6 vulnerabilidade
    clr.b   $79(a6)                                     ; 115BC golpe_recebido
    move.b  #$f,$22(a6)                                 ; 115C0 estado
    lea.l   script_1201E(pc),a0                         ; 115C6 script_1201E
    move.l  a0,$28(a6)                                  ; 115CA script
    clr.b   $23(a6)                                     ; 115CE passo_do_script
    move.b  #$7,$24(a6)                                 ; 115D2 duracao_do_passo
    moveq   #$0,d0                                      ; 115D8
    move.w  d0,$40(a6)                                  ; 115DA vel_x
    move.w  d0,$44(a6)                                  ; 115DE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 115E2 vel_z
    move.w  d0,$4a(a6)                                  ; 115E6 alvo_vel_z
    rts                                                 ; 115EA

tyris_estado_15_arremessado_pelo_gigante:
    cmpi.b  #$3,$23(a6)                                 ; 115EC passo_do_script
    beq.b   loc_11628                                   ; 115F2
    bcs.w   loc_11750                                   ; 115F4
    btst.b  #$4,$58(a6)                                 ; 115F8 colisao
    beq.w   loc_11750                                   ; 115FE
    moveq   #$10,d0                                     ; 11602
    jsr     desconta_energia.l                          ; 11604 Desconta D0 da energia +$70.
    tst.b   $70(a6)                                     ; 1160A energia
    bne.w   loc_11658                                   ; 1160E
    moveq   #$47,d0                                     ; 11612
    btst.b  #$0,$ec2a.w                                 ; 11614 contador_de_quadros
    bne.b   loc_1161E                                   ; 1161A
    moveq   #$48,d0                                     ; 1161C
loc_1161E:
    jsr     toca_som.l                                  ; 1161E Poe o comando D0 na fila $EC40.
    bra.w   loc_11658                                   ; 11624
loc_11628:
    move.w  #$ffe8,d0                                   ; 11628
    move.w  #$ff80,d1                                   ; 1162C
    btst.b  #$7,$c(a6)                                  ; 11630 direcao(b7)/costas(b4)
    beq.b   loc_1163C                                   ; 11636
    neg.w   d0                                          ; 11638
    neg.w   d1                                          ; 1163A
loc_1163C:
    add.w   d0,$10(a6)                                  ; 1163C x
    subi.w  #$68,$18(a6)                                ; 11640 y
    move.w  #$fc00,$4c(a6)                              ; 11646 vel_y
    move.w  d1,$40(a6)                                  ; 1164C vel_x
    move.w  d1,$44(a6)                                  ; 11650 alvo_vel_x
    bra.w   loc_11750                                   ; 11654
loc_11658:
    move.b  #$1,$eca5.w                                 ; 11658
    tst.b   $70(a6)                                     ; 1165E energia
    beq.w   sub_116DA                                   ; 11662
    move.b  #$ff,$7b(a6)                                ; 11666 vulnerabilidade
    clr.b   $79(a6)                                     ; 1166C golpe_recebido
    move.b  #$12,$22(a6)                                ; 11670 estado
    lea.l   script_120CA(pc),a0                         ; 11676 script_120CA
    move.l  a0,$28(a6)                                  ; 1167A script
    clr.b   $23(a6)                                     ; 1167E passo_do_script
    move.b  #$1,$24(a6)                                 ; 11682 duracao_do_passo
    moveq   #$0,d0                                      ; 11688
    move.w  d0,$40(a6)                                  ; 1168A vel_x
    move.w  d0,$44(a6)                                  ; 1168E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 11692 vel_z
    move.w  d0,$4a(a6)                                  ; 11696 alvo_vel_z
    moveq   #-$69,d0                                    ; 1169A
    jmp     toca_som.l                                  ; 1169C

tyris_estado_18_levantando:
    tst.b   $23(a6)                                     ; 116A2 passo_do_script
    bne.w   loc_11750                                   ; 116A6
    cmpi.b  #$2,$24(a6)                                 ; 116AA duracao_do_passo
    bne.w   loc_11750                                   ; 116B0
    move.b  #$78,$26(a6)                                ; 116B4 temporizador
    clr.b   $7b(a6)                                     ; 116BA vulnerabilidade
    bra.w   loc_10D9A                                   ; 116BE

tyris_estado_32_dormindo_no_bonus:
    cmpi.b  #$5a,$ecc0.w                                ; 116C2 bonus_dos_gnomos
    bcc.b   tyris_estado_18_levantando                  ; 116C8
    move.b  #$1,$23(a6)                                 ; 116CA passo_do_script
    move.b  #$2,$24(a6)                                 ; 116D0 duracao_do_passo
    bra.w   loc_11750                                   ; 116D6

sub_116DA:
    jsr     sub_0A824.l                                 ; 116DA
    clr.b   $70(a6)                                     ; 116E0 energia
    move.b  #$ff,$7b(a6)                                ; 116E4 vulnerabilidade
    clr.b   $79(a6)                                     ; 116EA golpe_recebido
    move.b  #$13,$22(a6)                                ; 116EE estado
    lea.l   script_120FA(pc),a0                         ; 116F4 script_120FA
    move.l  a0,$28(a6)                                  ; 116F8 script
    clr.b   $23(a6)                                     ; 116FC passo_do_script
    move.b  #$1,$24(a6)                                 ; 11700 duracao_do_passo
    moveq   #$0,d0                                      ; 11706
    move.w  d0,$40(a6)                                  ; 11708 vel_x
    move.w  d0,$44(a6)                                  ; 1170C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 11710 vel_z
    move.w  d0,$4a(a6)                                  ; 11714 alvo_vel_z
    moveq   #-$69,d0                                    ; 11718
    jmp     toca_som.l                                  ; 1171A

tyris_estado_19_morrendo:
    tst.b   $23(a6)                                     ; 11720 passo_do_script
    bne.w   loc_11750                                   ; 11724
    cmpi.b  #$2,$24(a6)                                 ; 11728 duracao_do_passo
    bne.w   loc_11750                                   ; 1172E
    jsr     libera_paleta.l                             ; 11732 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 11738 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 1173C
    bset.b  #$5,(a0)                                    ; 11740
    jsr     oculta_sprite.l                             ; 11744 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 1174A flags
    rts                                                 ; 1174E
loc_11750:
    jsr     acelera_x.l                                 ; 11750 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 11756 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1175C Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 11762 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 11768
    jsr     colisao_cenario.l                           ; 1176E Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 11774 Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 1177A Toca +$3E no segundo passo do script.
    tst.b   $26(a6)                                     ; 11780 temporizador
    beq.b   loc_1178E                                   ; 11784
    subq.b  #$1,$26(a6)                                 ; 11786 temporizador
    clr.l   $6c(a6)                                     ; 1178A
loc_1178E:
    cmpi.b  #$1b,$22(a6)                                ; 1178E estado
    beq.b   loc_117B8                                   ; 11794
    jsr     aplica_golpe.l                              ; 11796 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 1179C
    beq.b   loc_117C6                                   ; 1179E
    cmpi.b  #$14,$22(a6)                                ; 117A0 estado
    bne.b   loc_117B8                                   ; 117A6
    move.b  #$15,$22(a6)                                ; 117A8 estado
    lea.l   script_11AE8(pc),a0                         ; 117AE script_11AE8
    move.l  a0,$28(a6)                                  ; 117B2 script
    bra.b   loc_117C6                                   ; 117B6
loc_117B8:
    cmpi.b  #$3,$22(a6)                                 ; 117B8 estado
    bne.b   loc_117C6                                   ; 117BE
    move.b  #$1,$25(a6)                                 ; 117C0
loc_117C6:
    cmpi.b  #$13,$22(a6)                                ; 117C6 estado
    bne.b   loc_117DC                                   ; 117CC
    btst.b  #$2,$24(a6)                                 ; 117CE duracao_do_passo
    beq.b   loc_117DC                                   ; 117D4
    jmp     oculta_sprite.l                             ; 117D6
loc_117DC:
    jmp     desenha_base_centro.l                       ; 117DC
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 117E2
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 117F2
tabela_de_estados_tyris:
    dc.l    tyris_estado_00_parado
    dc.l    tyris_estado_01_andando
    dc.l    tyris_estado_02_correndo
    dc.l    tyris_estado_03_ataque_correndo
    dc.l    tyris_estado_04_salto
    dc.l    tyris_estado_04_salto
    dc.l    tyris_estado_06_atingido_1
    dc.l    tyris_estado_06_atingido_1
    dc.l    tyris_estado_06_atingido_1
    dc.l    tyris_estado_06_atingido_1
    dc.l    tyris_estado_10_derrubado_1
    dc.l    tyris_estado_10_derrubado_1
    dc.l    tyris_estado_12_agarrado_e_arremessado
    dc.l    tyris_estado_12_agarrado_e_arremessado
    dc.l    tyris_estado_12_agarrado_e_arremessado
    dc.l    tyris_estado_15_arremessado_pelo_gigante
    dc.l    tyris_estado_12_agarrado_e_arremessado
    dc.l    tyris_estado_17_atingido_por_magia
    dc.l    tyris_estado_18_levantando
    dc.l    tyris_estado_19_morrendo
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_27_arremesso
    dc.l    tyris_estado_20_golpe_1
    dc.l    tyris_estado_29_ataque_no_salto
    dc.l    tyris_estado_30_ataque_descendente
    dc.l    tyris_estado_31_lancando_magia
    dc.l    tyris_estado_32_dormindo_no_bonus
tabela_de_reacoes_tyris:
    dc.l    tyris_reacao_00
    dc.l    tyris_reacao_01
    dc.l    tyris_reacao_02
    dc.l    tyris_reacao_03
    dc.l    tyris_reacao_04
    dc.l    tyris_reacao_04
    dc.l    tyris_reacao_06
    dc.l    tyris_reacao_06
    dc.l    tyris_reacao_06
    dc.l    tyris_reacao_09
    dc.l    tyris_reacao_06
    dc.l    tyris_reacao_11
tabela_de_alcance_dos_golpes_tyris:
    dc.w    $0001,$1A3E,$0001,$1B62,$0001,$1BCC,$0001,$1C2C; 118AE
    dc.w    $0001,$1C80,$0001,$1CE0,$0001,$1D4C         ; 118BE
tabela_de_golpes_tyris:
    dc.l    tyris_golpe_0
    dc.l    tyris_golpe_1
    dc.l    tyris_golpe_2
    dc.l    tyris_golpe_3
    dc.l    tyris_golpe_4
    dc.l    tyris_golpe_5
    dc.l    tyris_golpe_6
    dc.w    $0000,$00FF,$0000,$0000                     ; 118E6
script_118EE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$FF,$F6,$00,$00,$02,$12,$CE,$00,$03,$42     ; dur 255 dx -10 dy 0 quadro 834
    dc.b    $06,$01,$FF,$FC,$00,$00,$FC,$0C,$CE,$00,$03,$41     ; dur 6 dx -4 dy 0 quadro 833
    dc.b    $FF,$01,$FF,$F6,$00,$00,$02,$12,$CE,$00,$03,$42     ; dur 255 dx -10 dy 0 quadro 834
    dc.b    $FF,$01,$FF,$F6,$00,$00,$02,$12,$CE,$00,$03,$42     ; dur 255 dx -10 dy 0 quadro 834
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11920
script_1192A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37     ; dur 1 dx -1 dy 0 quadro 311
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11938
script_11942:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$2B     ; dur 6 dx 2 dy 0 quadro 299
    dc.b    $06,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$2C     ; dur 6 dx 0 dy 0 quadro 300
    dc.b    $06,$01,$FF,$FF,$00,$02,$F9,$09,$CC,$FE,$01,$2D     ; dur 6 dx -1 dy 2 quadro 301
    dc.b    $06,$01,$00,$00,$00,$02,$F8,$08,$CC,$FE,$01,$2E     ; dur 6 dx 0 dy 2 quadro 302
    dc.b    $06,$01,$FF,$FE,$00,$01,$FA,$0A,$CD,$FF,$01,$2F     ; dur 6 dx -2 dy 1 quadro 303
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$30     ; dur 6 dx 2 dy 0 quadro 304
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1198C
script_11996:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $06,$01,$00,$02,$FF,$FD,$F6,$06,$D1,$03,$01,$31     ; dur 6 dx 2 dy -3 quadro 305
    dc.b    $06,$01,$00,$03,$FF,$FD,$F5,$05,$D1,$03,$01,$32     ; dur 6 dx 3 dy -3 quadro 306
    dc.b    $06,$01,$00,$00,$FF,$FF,$F8,$08,$CF,$01,$01,$33     ; dur 6 dx 0 dy -1 quadro 307
    dc.b    $06,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$34     ; dur 6 dx 1 dy 0 quadro 308
    dc.b    $06,$01,$00,$02,$00,$01,$F6,$06,$CD,$FF,$01,$35     ; dur 6 dx 2 dy 1 quadro 309
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$36     ; dur 6 dx 2 dy 0 quadro 310
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 119E0
script_119EA:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$46     ; dur 4 dx 0 dy 0 quadro 326
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$47     ; dur 4 dx 0 dy 0 quadro 327
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$48     ; dur 4 dx 0 dy 0 quadro 328
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$49     ; dur 4 dx 0 dy 0 quadro 329
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$4A     ; dur 4 dx 0 dy 0 quadro 330
    dc.b    $04,$01,$00,$00,$00,$00,$F8,$08,$CE,$00,$01,$4B     ; dur 4 dx 0 dy 0 quadro 331
    dc.w    $FFFF,$0102,$0004,$002E,$D0E8               ; 11A34
script_11A3E:
* script de 12 bytes por passo, 10 passos
    dc.w    10
    dc.b    $3C,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38     ; dur 60 dx -1 dy 0 quadro 312
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38     ; dur 6 dx -1 dy 0 quadro 312
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$39     ; dur 4 dx -1 dy 0 quadro 313
    dc.b    $04,$01,$00,$05,$00,$00,$F3,$03,$CE,$00,$01,$3A     ; dur 4 dx 5 dy 0 quadro 314
    dc.b    $01,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B     ; dur 1 dx -3 dy 0 quadro 315
    dc.b    $03,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B     ; dur 3 dx -3 dy 0 quadro 315
    dc.b    $02,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B     ; dur 2 dx -3 dy 0 quadro 315
    dc.b    $02,$01,$00,$05,$00,$00,$F3,$03,$CE,$00,$01,$3A     ; dur 2 dx 5 dy 0 quadro 314
    dc.b    $02,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$39     ; dur 2 dx -1 dy 0 quadro 313
    dc.b    $03,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38     ; dur 3 dx -1 dy 0 quadro 312
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$816F,$09D6; 11AB8
    dc.w    $8170,$1CE8,$8170,$1CE8,$8000,$0000,$8000,$0000; 11AC8
    dc.w    $8000,$0000,$8000,$0000,$0102,$0004,$002E,$D0E8; 11AD8
script_11AE8:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3C     ; dur 60 dx -3 dy 0 quadro 316
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38     ; dur 6 dx -1 dy 0 quadro 312
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$39     ; dur 4 dx -1 dy 0 quadro 313
    dc.b    $04,$01,$00,$05,$00,$00,$F3,$03,$CE,$00,$01,$3A     ; dur 4 dx 5 dy 0 quadro 314
    dc.b    $01,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B     ; dur 1 dx -3 dy 0 quadro 315
    dc.b    $03,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3B     ; dur 3 dx -3 dy 0 quadro 315
    dc.b    $06,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3C     ; dur 6 dx -3 dy 0 quadro 316
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$816F,$09D6; 11B3E
    dc.w    $8170,$1CE8,$8170,$1CE8,$8171,$02E8,$0202,$0003; 11B4E
    dc.w    $0022,$C4E0                                 ; 11B5E
script_11B62:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38     ; dur 60 dx -1 dy 0 quadro 312
    dc.b    $06,$01,$FF,$FD,$00,$00,$FB,$0B,$CE,$00,$01,$3D     ; dur 6 dx -3 dy 0 quadro 317
    dc.b    $04,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$3E     ; dur 4 dx 2 dy 0 quadro 318
    dc.b    $01,$01,$00,$0F,$00,$00,$E9,$F9,$CE,$00,$01,$3F     ; dur 1 dx 15 dy 0 quadro 319
    dc.b    $02,$01,$00,$0F,$00,$00,$E9,$F9,$CE,$00,$01,$3F     ; dur 2 dx 15 dy 0 quadro 319
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$38     ; dur 4 dx -1 dy 0 quadro 312
    dc.w    $8000,$0000,$8000,$0000,$8172,$00E5,$8173,$11E3; 11BAC
    dc.w    $8173,$11E3,$8174,$18C4,$0302,$0003,$001E,$CEE2; 11BBC
script_11BCC:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $3C,$01,$FF,$FB,$00,$01,$FD,$0D,$CD,$FF,$01,$6A     ; dur 60 dx -5 dy 1 quadro 362
    dc.b    $06,$01,$FF,$FB,$00,$01,$05,$05,$FF,$FF,$01,$6A     ; dur 6 dx -5 dy 1 quadro 362
    dc.b    $04,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B     ; dur 4 dx -1 dy 1 quadro 363
    dc.b    $01,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C     ; dur 1 dx -1 dy 1 quadro 364
    dc.b    $07,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C     ; dur 7 dx -1 dy 1 quadro 364
    dc.b    $06,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B     ; dur 6 dx -1 dy 1 quadro 363
    dc.b    $04,$01,$FF,$FB,$00,$01,$05,$05,$FF,$FF,$01,$6A     ; dur 4 dx -5 dy 1 quadro 362
    dc.w    $FFFF,$0402,$0002,$001E,$CEE2               ; 11C22
script_11C2C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $3C,$01,$FF,$FB,$00,$01,$FD,$0D,$CD,$FF,$01,$6A     ; dur 60 dx -5 dy 1 quadro 362
    dc.b    $04,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B     ; dur 4 dx -1 dy 1 quadro 363
    dc.b    $01,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C     ; dur 1 dx -1 dy 1 quadro 364
    dc.b    $07,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6C     ; dur 7 dx -1 dy 1 quadro 364
    dc.b    $06,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$6B     ; dur 6 dx -1 dy 1 quadro 363
    dc.b    $04,$01,$FF,$FB,$00,$01,$05,$05,$FF,$FF,$01,$6A     ; dur 4 dx -5 dy 1 quadro 362
    dc.w    $FFFF,$0504,$0003,$0024,$DAE2               ; 11C76
script_11C80:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37     ; dur 4 dx -1 dy 0 quadro 311
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37     ; dur 6 dx -1 dy 0 quadro 311
    dc.b    $04,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$40     ; dur 4 dx 2 dy 0 quadro 320
    dc.b    $01,$01,$00,$0C,$00,$00,$EC,$FC,$CE,$00,$01,$41     ; dur 1 dx 12 dy 0 quadro 321
    dc.b    $0F,$01,$00,$0C,$00,$00,$EC,$FC,$CE,$00,$01,$41     ; dur 15 dx 12 dy 0 quadro 321
    dc.b    $06,$01,$00,$02,$00,$00,$F6,$06,$CE,$00,$01,$40     ; dur 6 dx 2 dy 0 quadro 320
    dc.b    $06,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37     ; dur 6 dx -1 dy 0 quadro 311
    dc.w    $FFFF,$0604,$0004,$0020,$D8F0               ; 11CD6
script_11CE0:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37     ; dur 4 dx -1 dy 0 quadro 311
    dc.b    $04,$01,$FF,$FF,$00,$01,$F9,$09,$CD,$FF,$01,$42     ; dur 4 dx -1 dy 1 quadro 322
    dc.b    $04,$01,$00,$0F,$FF,$FF,$E9,$F9,$CF,$01,$01,$43     ; dur 4 dx 15 dy -1 quadro 323
    dc.b    $04,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$44     ; dur 4 dx 16 dy -1 quadro 324
    dc.b    $01,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$45     ; dur 1 dx 16 dy -1 quadro 325
    dc.b    $0F,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$45     ; dur 15 dx 16 dy -1 quadro 325
    dc.b    $08,$01,$00,$10,$FF,$FF,$E8,$F8,$CF,$01,$01,$44     ; dur 8 dx 16 dy -1 quadro 324
    dc.b    $08,$01,$00,$0F,$FF,$FF,$E9,$F9,$CF,$01,$01,$43     ; dur 8 dx 15 dy -1 quadro 323
    dc.w    $FFFF,$0104,$0001,$0020,$D800               ; 11D42
script_11D4C:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$00,$0B,$00,$00,$F5,$F5,$00,$00,$01,$50     ; dur 30 dx 11 dy 0 quadro 336
    dc.b    $0C,$01,$00,$07,$00,$01,$F9,$F9,$FF,$FF,$01,$4C     ; dur 12 dx 7 dy 1 quadro 332
    dc.b    $0C,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$4D     ; dur 12 dx -1 dy 1 quadro 333
    dc.b    $18,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$4E     ; dur 24 dx -1 dy 1 quadro 334
    dc.b    $08,$01,$00,$01,$00,$01,$FF,$FF,$FF,$FF,$01,$4F     ; dur 8 dx 1 dy 1 quadro 335
    dc.b    $08,$01,$00,$0B,$00,$00,$F5,$F5,$00,$00,$01,$50     ; dur 8 dx 11 dy 0 quadro 336
    dc.w    $FFFF,$0508,$0006,$F01A,$C4DC               ; 11D96
script_11DA0:
* script de 12 bytes por passo, 10 passos
    dc.w    10
    dc.b    $04,$01,$FF,$FF,$00,$00,$F9,$09,$CE,$00,$01,$37     ; dur 4 dx -1 dy 0 quadro 311
    dc.b    $06,$00,$00,$05,$00,$00,$FA,$0A,$CE,$00,$01,$5C     ; dur 6 dx 5 dy 0 quadro 348
    dc.b    $06,$00,$00,$08,$00,$00,$FA,$0A,$CE,$00,$01,$5D     ; dur 6 dx 8 dy 0 quadro 349
    dc.b    $06,$00,$00,$1B,$00,$00,$FA,$0A,$CE,$00,$01,$5E     ; dur 6 dx 27 dy 0 quadro 350
    dc.b    $06,$00,$00,$1D,$00,$00,$FA,$0A,$CE,$00,$01,$5F     ; dur 6 dx 29 dy 0 quadro 351
    dc.b    $06,$00,$00,$1E,$00,$00,$F6,$06,$CE,$00,$01,$60     ; dur 6 dx 30 dy 0 quadro 352
    dc.b    $01,$00,$00,$27,$00,$00,$EA,$FA,$CE,$00,$01,$61     ; dur 1 dx 39 dy 0 quadro 353
    dc.b    $05,$00,$00,$27,$00,$00,$EA,$FA,$CE,$00,$01,$61     ; dur 5 dx 39 dy 0 quadro 353
    dc.b    $0A,$00,$00,$27,$00,$00,$EA,$FA,$CE,$00,$01,$61     ; dur 10 dx 39 dy 0 quadro 353
    dc.b    $08,$00,$00,$17,$FF,$FF,$EA,$FA,$CF,$01,$01,$62     ; dur 8 dx 23 dy -1 quadro 354
    dc.w    $8000,$0000,$8000,$0000,$0175,$F0CB,$0176,$F8C7; 11E1A
    dc.w    $0177,$FEC5,$0178,$F1C2,$0179,$06D9,$0179,$06D9; 11E2A
    dc.w    $8000,$0000,$8000,$0000,$0504,$0000,$0010,$E8F8; 11E3A
script_11E4A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$00,$FF,$F0,$FA,$0A,$CE,$00,$01,$57     ; dur 8 dx 0 dy -16 quadro 343
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11E58
script_11E62:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$01,$51     ; dur 8 dx 1 dy 0 quadro 337
    dc.b    $04,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$01,$52     ; dur 4 dx 1 dy 0 quadro 338
    dc.b    $3C,$01,$FF,$FC,$00,$06,$FA,$0A,$CE,$00,$01,$53     ; dur 60 dx -4 dy 6 quadro 339
    dc.b    $3C,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$01,$54     ; dur 60 dx 8 dy 0 quadro 340
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$01,$51     ; dur 8 dx 1 dy 0 quadro 337
    dc.w    $FFFF,$0506,$0002,$0024,$BA00               ; 11EA0
script_11EAA:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$01,$55     ; dur 4 dx 14 dy -7 quadro 341
    dc.b    $04,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$01,$54     ; dur 4 dx 8 dy 0 quadro 340
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$01,$55     ; dur 4 dx 14 dy -7 quadro 341
    dc.w    $8000,$0000,$805C,$EFCE,$805D,$11FE,$0510,$0000; 11ED0
    dc.w    $0810,$E200                                 ; 11EE0
script_11EE4:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$01,$56     ; dur 255 dx 0 dy 0 quadro 342
    dc.w    $8000,$0000,$0000,$00FF,$0000,$0000         ; 11EF2
script_11EFE:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$59     ; dur 60 dx 1 dy 0 quadro 345
    dc.b    $08,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58     ; dur 8 dx 1 dy 0 quadro 344
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11F18
script_11F22:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $3C,$01,$00,$03,$00,$00,$F5,$05,$CE,$00,$01,$5A     ; dur 60 dx 3 dy 0 quadro 346
    dc.b    $08,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58     ; dur 8 dx 1 dy 0 quadro 344
    dc.b    $04,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$59     ; dur 4 dx 1 dy 0 quadro 345
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11F48
script_11F52:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $3C,$01,$00,$03,$00,$00,$F5,$05,$CE,$00,$01,$5A     ; dur 60 dx 3 dy 0 quadro 346
    dc.b    $08,$01,$00,$08,$00,$00,$F0,$00,$CE,$00,$01,$5B     ; dur 8 dx 8 dy 0 quadro 347
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11F6C
script_11F76:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67     ; dur 12 dx -20 dy 4 quadro 359
    dc.b    $08,$01,$00,$01,$00,$00,$00,$00,$00,$00,$01,$58     ; dur 8 dx 1 dy 0 quadro 344
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$6D     ; dur 8 dx 0 dy 0 quadro 365
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$01,$6E     ; dur 255 dx -20 dy 0 quadro 366
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$01,$6E     ; dur 255 dx -20 dy 0 quadro 366
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 11FB4
script_11FBE:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $0C,$01,$FF,$E3,$00,$00,$00,$00,$00,$00,$01,$5A     ; dur 12 dx -29 dy 0 quadro 346
    dc.b    $0C,$00,$00,$02,$FF,$F0,$00,$00,$00,$00,$01,$63     ; dur 12 dx 2 dy -16 quadro 355
    dc.b    $18,$00,$00,$02,$FF,$FA,$00,$00,$00,$00,$01,$64     ; dur 24 dx 2 dy -6 quadro 356
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$00,$00,$00,$00,$01,$65     ; dur 8 dx -12 dy -2 quadro 357
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$00,$00,$00,$00,$01,$66     ; dur 1 dx -32 dy -48 quadro 358
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$01,$66     ; dur 255 dx 32 dy 0 quadro 358
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$01,$66     ; dur 255 dx 32 dy 0 quadro 358
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 12014
script_1201E:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$01,$58     ; dur 6 dx -16 dy 0 quadro 344
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$01,$58     ; dur 6 dx -16 dy 0 quadro 344
    dc.b    $06,$01,$FF,$F0,$FF,$D8,$00,$00,$00,$00,$01,$59     ; dur 6 dx -16 dy -40 quadro 345
    dc.b    $01,$01,$FF,$E8,$FF,$C0,$00,$00,$00,$00,$01,$64     ; dur 1 dx -24 dy -64 quadro 356
    dc.b    $0A,$01,$00,$00,$00,$28,$00,$00,$00,$00,$01,$64     ; dur 10 dx 0 dy 40 quadro 356
    dc.b    $0A,$01,$FF,$F8,$00,$30,$00,$00,$00,$00,$01,$65     ; dur 10 dx -8 dy 48 quadro 357
    dc.b    $FF,$01,$FF,$E0,$00,$00,$00,$00,$00,$00,$01,$66     ; dur 255 dx -32 dy 0 quadro 358
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 12074
script_1207E:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $07,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$5B     ; dur 7 dx 0 dy 0 quadro 347
    dc.b    $01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$5B     ; dur 1 dx 0 dy 0 quadro 347
    dc.w    $FFFF                                       ; 12098
script_1209A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67     ; dur 12 dx -20 dy 4 quadro 359
    dc.b    $FF,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58     ; dur 255 dx 1 dy 0 quadro 344
    dc.b    $FF,$01,$00,$01,$00,$00,$F7,$07,$CE,$00,$01,$58     ; dur 255 dx 1 dy 0 quadro 344
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 120C0
script_120CA:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$01,$69     ; dur 8 dx 0 dy 4 quadro 361
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67     ; dur 60 dx -20 dy 4 quadro 359
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$01,$68     ; dur 8 dx 0 dy 4 quadro 360
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 120F0
script_120FA:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$01,$67     ; dur 60 dx -20 dy 4 quadro 359
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 12108
script_12112:
    dc.w    $0003,$0801,$0000,$0004,$0000,$0000,$0169,$0801; 12112
    dc.w    $0000,$0004,$0000,$0000,$033F,$0801,$0000,$0004; 12122
    dc.w    $0000                                       ; 12132
