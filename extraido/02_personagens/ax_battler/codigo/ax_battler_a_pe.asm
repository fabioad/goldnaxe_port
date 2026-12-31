; ====================================================================================================
; Golden Axe (Sega System 16B) - Ax Battler a pe: estados, golpes e scripts
; ROM do 68000: $0D398 a $0E87F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_ax_battler:
    move.b  #$13, $b(a6)                            ; 0D398  1d7c0013000b  paleta
    lea.l   $d3fe(pc), a0                           ; 0D39E  41fa005e  ax_battler
    move.l  a0, $2(a6)                              ; 0D3A2  2d480002  manipulador
    lea.l   $dfea(pc), a0                           ; 0D3A6  41fa0c42  script_0DFEA
    tst.b   $ecc0.w                                 ; 0D3AA  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_0D3C6                               ; 0D3AE  6716
    lea.l   $e854(pc), a0                           ; 0D3B0  41fa14a2  script_0E854
    move.b  #$20, $22(a6)                           ; 0D3B4  1d7c00200022  estado
    tst.b   $8(a6)                                  ; 0D3BA  4a2e0008  numero_do_slot
    beq.b   loc_0D3C6                               ; 0D3BE  6706
    move.b  #$80, $c(a6)                            ; 0D3C0  1d7c0080000c  direcao(b7)/costas(b4)
loc_0D3C6:
    move.l  a0, $28(a6)                             ; 0D3C6  2d480028  script
    move.b  #$0, $71(a6)                            ; 0D3CA  1d7c00000071
    move.b  #$78, $26(a6)                           ; 0D3D0  1d7c00780026  temporizador
    move.b  #$7f, $73(a6)                           ; 0D3D6  1d7c007f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 0D3DC  1d7c007f0072  golpes_que_recebe
    move.b  #$6, $31(a5)                            ; 0D3E2  1b7c00060031
    jsr     aloca_paleta                            ; 0D3E8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   ax_battler                              ; 0D3EE  610e  Manipulador: golpe recebido, queda, controle e estado.
    moveq   #$16, d0                                ; 0D3F0  7016
    jsr     cria_arma                               ; 0D3F2  4eb90000aeb0  Cria o objeto da arma no slot seguinte.
    jmp     sub_0C660                               ; 0D3F8  4ef90000c660

; --------------------------------------------------------------------------------
; Manipulador: golpe recebido, queda, controle e estado.
ax_battler:
    tst.b   $ec9f.w                                 ; 0D3FE  4a38ec9f  magia_em_curso
    beq.b   loc_0D412                               ; 0D402  670e
    cmpi.b  #$1, $ec9f.w                            ; 0D404  0c380001ec9f  magia_em_curso
    beq.b   loc_0D412                               ; 0D40A  6706
    jmp     desenha_base_centro                     ; 0D40C  4ef9000041fa
loc_0D412:
    jsr     restaura_posicao                        ; 0D412  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 0D418  08ae0007000d
    bclr.b  #$2, $0(a6)                             ; 0D41E  08ae00020000  flags
    beq.b   loc_0D450                               ; 0D424  672a
    lea.l   $e880.l, a0                             ; 0D426  41f90000e880
    cmpi.b  #$1, $1(a6)                             ; 0D42C  0c2e00010001
    beq.b   loc_0D448                               ; 0D432  6714
    lea.l   $f4cc.l, a0                             ; 0D434  41f90000f4cc
    cmpi.b  #$2, $1(a6)                             ; 0D43A  0c2e00020001
    beq.b   loc_0D448                               ; 0D440  6706
    lea.l   $1007a.l, a0                            ; 0D442  41f90001007a
loc_0D448:
    jsr     (a0)                                    ; 0D448  4e90
    movea.l $2(a6), a0                              ; 0D44A  206e0002  manipulador
    jmp     (a0)                                    ; 0D44E  4ed0
loc_0D450:
    movea.w $38(a6), a5                             ; 0D450  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 0D454  4a2e0079  golpe_recebido
    beq.b   loc_0D470                               ; 0D458  6716
    lea.l   $df7a(pc), a0                           ; 0D45A  41fa0b1e  tabela_de_reacoes_ax
    moveq   #$0, d0                                 ; 0D45E  7000
    move.b  $79(a6), d0                             ; 0D460  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 0D464  5340
    add.w   d0, d0                                  ; 0D466  d040
    add.w   d0, d0                                  ; 0D468  d040
    movea.l (a0, d0.w), a0                          ; 0D46A  20700000
    jsr     (a0)                                    ; 0D46E  4e90
loc_0D470:
    btst.b  #$3, $0(a6)                             ; 0D470  082e00030000  flags
    bne.b   loc_0D494                               ; 0D476  661c
    cmpi.b  #$13, $22(a6)                           ; 0D478  0c2e00130022  estado
    beq.b   loc_0D494                               ; 0D47E  6714
    cmpi.w  #$1500, $54(a6)                         ; 0D480  0c6e15000054  altura_do_chao
    bcs.b   loc_0D494                               ; 0D486  650c
    cmpi.w  #$1400, $18(a6)                         ; 0D488  0c6e14000018  y
    bcs.b   loc_0D494                               ; 0D48E  6504
    bsr.w   sub_0DDD6                               ; 0D490  61000944
loc_0D494:
    move.b  $1e(a5), d6                             ; 0D494  1c2d001e
    move.b  $20(a5), d7                             ; 0D498  1e2d0020
    not.b   d7                                      ; 0D49C  4607
    and.b   d6, d7                                  ; 0D49E  ce06
    lea.l   $def6(pc), a0                           ; 0D4A0  41fa0a54  tabela_de_estados_ax
    moveq   #$0, d0                                 ; 0D4A4  7000
    move.b  $22(a6), d0                             ; 0D4A6  102e0022  estado
    add.w   d0, d0                                  ; 0D4AA  d040
    add.w   d0, d0                                  ; 0D4AC  d040
    movea.l (a0, d0.w), a0                          ; 0D4AE  20700000
    jmp     (a0)                                    ; 0D4B2  4ed0
loc_0D4B4:
    move.b  #$0, $22(a6)                            ; 0D4B4  1d7c00000022  estado
    lea.l   $dfea(pc), a0                           ; 0D4BA  41fa0b2e  script_0DFEA
    move.l  a0, $28(a6)                             ; 0D4BE  2d480028  script
    clr.b   $23(a6)                                 ; 0D4C2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0D4C6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0D4CC  7000
    move.w  d0, $40(a6)                             ; 0D4CE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0D4D2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0D4D6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0D4DA  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 0D4DE  7c00
    moveq   #$0, d7                                 ; 0D4E0  7e00

; --------------------------------------------------------------------------------
ax_estado_00_parado:
    bsr.w   jogador_quer_magia                      ; 0D4E2  61000432  Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                               ; 0D4E6  6400056e
    btst.b  #$1, d7                                 ; 0D4EA  08070001
    bne.w   loc_0D93C                               ; 0D4EE  6600044c
    btst.b  #$2, d7                                 ; 0D4F2  08070002
    beq.b   loc_0D502                               ; 0D4F6  670a
    btst.b  #$4, $58(a6)                            ; 0D4F8  082e00040058  colisao
    bne.w   loc_0D74C                               ; 0D4FE  6600024c
loc_0D502:
    andi.w  #$f0, d6                                ; 0D502  024600f0
    bne.w   loc_0D50E                               ; 0D506  66000006
    bra.w   loc_0DE4C                               ; 0D50A  60000940
loc_0D50E:
    move.b  #$1, $22(a6)                            ; 0D50E  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 0D514  422e0023  passo_do_script
    move.b  #$4, $24(a6)                            ; 0D518  1d7c00040024  duracao_do_passo

; --------------------------------------------------------------------------------
ax_estado_01_andando:
    bsr.w   jogador_quer_magia                      ; 0D51E  610003f6  Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                               ; 0D522  64000532
    tst.b   $2d(a5)                                 ; 0D526  4a2d002d
    bne.w   loc_0D630                               ; 0D52A  66000104
    btst.b  #$1, d7                                 ; 0D52E  08070001
    bne.w   loc_0D93C                               ; 0D532  66000408
    btst.b  #$2, d7                                 ; 0D536  08070002
    beq.b   loc_0D546                               ; 0D53A  670a
    btst.b  #$4, $58(a6)                            ; 0D53C  082e00040058  colisao
    bne.w   loc_0D74C                               ; 0D542  66000208
loc_0D546:
    move.w  #$80, d0                                ; 0D546  303c0080
    move.w  d0, $42(a6)                             ; 0D54A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 0D54E  3d400048  acel_z
    andi.w  #$f0, d6                                ; 0D552  024600f0
    bne.b   loc_0D58A                               ; 0D556  6632
    btst.b  #$6, $ec26.w                            ; 0D558  08380006ec26
    bne.b   loc_0D568                               ; 0D55E  6608
    subq.b  #$1, $25(a6)                            ; 0D560  532e0025
    beq.w   loc_0D4B4                               ; 0D564  6700ff4e
loc_0D568:
    moveq   #$0, d0                                 ; 0D568  7000
    move.w  d0, $44(a6)                             ; 0D56A  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 0D56E  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 0D572  4a6e0040  vel_x
    bne.w   loc_0DE4C                               ; 0D576  660008d4
    tst.w   $46(a6)                                 ; 0D57A  4a6e0046  vel_z
    bne.w   loc_0DE4C                               ; 0D57E  660008cc
    addq.b  #$1, $24(a6)                            ; 0D582  522e0024  duracao_do_passo
    bra.w   loc_0DE4C                               ; 0D586  600008c4
loc_0D58A:
    move.b  #$3c, $25(a6)                           ; 0D58A  1d7c003c0025
    move.b  d6, d0                                  ; 0D590  1006
    andi.b  #$c0, d0                                ; 0D592  020000c0
    beq.b   loc_0D5D0                               ; 0D596  6738
    move.b  d6, d0                                  ; 0D598  1006
    andi.b  #$30, d0                                ; 0D59A  02000030
    beq.b   loc_0D5F2                               ; 0D59E  6752
    move.w  #$5a, d0                                ; 0D5A0  303c005a
    move.w  d0, $42(a6)                             ; 0D5A4  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 0D5A8  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 0D5AC  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 0D5B2  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 0D5B8  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 0D5BE  08060004
    bne.b   loc_0D602                               ; 0D5C2  663e
    neg.w   $4a(a6)                                 ; 0D5C4  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 0D5C8  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_0D602                               ; 0D5CE  6032
loc_0D5D0:
    clr.w   $44(a6)                                 ; 0D5D0  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 0D5D4  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 0D5DA  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 0D5E0  08060004
    bne.b   loc_0D618                               ; 0D5E4  6632
    neg.w   $4a(a6)                                 ; 0D5E6  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 0D5EA  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_0D618                               ; 0D5F0  6026
loc_0D5F2:
    bset.b  #$4, $c(a6)                             ; 0D5F2  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 0D5F8  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 0D5FC  3d7cfe800044  alvo_vel_x
loc_0D602:
    bset.b  #$7, $c(a6)                             ; 0D602  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0D608  08060007
    bne.b   loc_0D618                               ; 0D60C  660a
    neg.w   $44(a6)                                 ; 0D60E  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 0D612  08ae0007000c  direcao(b7)/costas(b4)
loc_0D618:
    lea.l   $e03e(pc), a0                           ; 0D618  41fa0a24  script_0E03E
    btst.b  #$4, $c(a6)                             ; 0D61C  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_0D628                               ; 0D622  6604
    lea.l   $e092(pc), a0                           ; 0D624  41fa0a6c  script_0E092
loc_0D628:
    move.l  a0, $28(a6)                             ; 0D628  2d480028  script
    bra.w   loc_0DE4C                               ; 0D62C  6000081e
loc_0D630:
    move.b  #$2, $22(a6)                            ; 0D630  1d7c00020022  estado
    moveq   #$0, d0                                 ; 0D636  7000
    move.w  d0, $46(a6)                             ; 0D638  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0D63C  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 0D640  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0D644  1d7c00010024  duracao_do_passo
    lea.l   $e0e6(pc), a0                           ; 0D64A  41fa0a9a  script_0E0E6
    move.l  a0, $28(a6)                             ; 0D64E  2d480028  script

; --------------------------------------------------------------------------------
ax_estado_02_correndo:
    bsr.w   jogador_quer_magia                      ; 0D652  610002c2  Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                               ; 0D656  640003fe
    btst.b  #$1, d7                                 ; 0D65A  08070001
    bne.w   loc_0D6D2                               ; 0D65E  66000072
    btst.b  #$2, d7                                 ; 0D662  08070002
    beq.b   loc_0D684                               ; 0D666  671c
    btst.b  #$4, $58(a6)                            ; 0D668  082e00040058  colisao
    beq.b   loc_0D684                               ; 0D66E  6714
    move.w  #$100, d0                               ; 0D670  303c0100
    tst.w   $40(a6)                                 ; 0D674  4a6e0040  vel_x
    bpl.b   loc_0D67C                               ; 0D678  6a02
    neg.w   d0                                      ; 0D67A  4440
loc_0D67C:
    move.w  d0, $40(a6)                             ; 0D67C  3d400040  vel_x
    bra.w   loc_0D744                               ; 0D680  600000c2
loc_0D684:
    move.b  $58(a6), d0                             ; 0D684  102e0058  colisao
    andi.w  #$c0, d0                                ; 0D688  024000c0
    bne.w   loc_0D4B4                               ; 0D68C  6600fe26
    andi.w  #$f0, d6                                ; 0D690  024600f0
    move.w  #$80, $42(a6)                           ; 0D694  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 0D69A  0c460080
    beq.b   loc_0D6C2                               ; 0D69E  6722
    cmpi.w  #$40, d6                                ; 0D6A0  0c460040
    beq.b   loc_0D6B2                               ; 0D6A4  670c
    lea.l   $e03e(pc), a0                           ; 0D6A6  41fa0996  script_0E03E
    move.l  a0, $28(a6)                             ; 0D6AA  2d480028  script
    bra.w   loc_0D50E                               ; 0D6AE  6000fe5e
loc_0D6B2:
    bclr.b  #$7, $c(a6)                             ; 0D6B2  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 0D6B8  3d7c04000044  alvo_vel_x
    bra.w   loc_0DE4C                               ; 0D6BE  6000078c
loc_0D6C2:
    bset.b  #$7, $c(a6)                             ; 0D6C2  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 0D6C8  3d7cfc000044  alvo_vel_x
    bra.w   loc_0DE4C                               ; 0D6CE  6000077c
loc_0D6D2:
    move.b  #$3, $22(a6)                            ; 0D6D2  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 0D6D8  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 0D6DE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0D6E2  1d7c00010024  duracao_do_passo
    lea.l   $e580(pc), a0                           ; 0D6E8  41fa0e96  script_0E580
    move.l  a0, $28(a6)                             ; 0D6EC  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 0D6F0  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 0D6F6  422e0025

; --------------------------------------------------------------------------------
ax_estado_03_ataque_correndo:
    btst.b  #$4, $58(a6)                            ; 0D6FA  082e00040058  colisao
    bne.b   loc_0D72C                               ; 0D700  662a
    tst.b   $25(a6)                                 ; 0D702  4a2e0025
    bne.b   loc_0D720                               ; 0D706  6618
    move.b  $58(a6), d0                             ; 0D708  102e0058  colisao
    andi.w  #$c0, d0                                ; 0D70C  024000c0
    bne.b   loc_0D720                               ; 0D710  660e
    moveq   #$1, d5                                 ; 0D712  7a01
    move.l  a5, -(a7)                               ; 0D714  2f0d
    moveq   #$0, d0                                 ; 0D716  7000
    movea.l (a7)+, a5                               ; 0D718  2a5f
    tst.b   d0                                      ; 0D71A  4a00
    beq.w   loc_0DE4C                               ; 0D71C  6700072e
loc_0D720:
    clr.w   $40(a6)                                 ; 0D720  426e0040  vel_x
    clr.w   $44(a6)                                 ; 0D724  426e0044  alvo_vel_x
    bra.w   loc_0DE4C                               ; 0D728  60000722
loc_0D72C:
    move.b  #$80, d6                                ; 0D72C  1c3c0080
    moveq   #$0, d7                                 ; 0D730  7e00
    btst.b  #$7, $c(a6)                             ; 0D732  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_0D50E                               ; 0D738  6600fdd4
    move.b  #$40, d6                                ; 0D73C  1c3c0040
    bra.w   loc_0D50E                               ; 0D740  6000fdcc
loc_0D744:
    move.b  #$5, $22(a6)                            ; 0D744  1d7c00050022  estado
    bra.b   loc_0D752                               ; 0D74A  6006
loc_0D74C:
    move.b  #$4, $22(a6)                            ; 0D74C  1d7c00040022  estado
loc_0D752:
    lea.l   $e598(pc), a0                           ; 0D752  41fa0e44  script_0E598
    move.l  a0, $28(a6)                             ; 0D756  2d480028  script
    move.b  #$7, $24(a6)                            ; 0D75A  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 0D760  7000
    move.b  d0, $23(a6)                             ; 0D762  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 0D766  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0D76A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0D76E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0D772  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 0D776  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 0D77A  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 0D77E  08ae00040058  colisao

; --------------------------------------------------------------------------------
ax_estado_04_salto:
    cmpi.b  #$1, $23(a6)                            ; 0D784  0c2e00010023  passo_do_script
    bcs.w   loc_0DE4C                               ; 0D78A  650006c0
    bne.b   loc_0D7DA                               ; 0D78E  664a
    cmpi.b  #$1, $24(a6)                            ; 0D790  0c2e00010024  duracao_do_passo
    bne.w   loc_0DE4C                               ; 0D796  660006b4
    move.w  #$fa00, d0                              ; 0D79A  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 0D79E  0c2e00040022  estado
    beq.b   loc_0D7AA                               ; 0D7A4  6704
    move.w  #$f800, d0                              ; 0D7A6  303cf800
loc_0D7AA:
    move.w  d0, $4c(a6)                             ; 0D7AA  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 0D7AE  024600c0
    beq.w   loc_0DE4C                               ; 0D7B2  67000698
    move.w  #$ff00, d1                              ; 0D7B6  323cff00
    bset.b  #$7, $c(a6)                             ; 0D7BA  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0D7C0  08060007
    bne.b   loc_0D7CE                               ; 0D7C4  6608
    bclr.b  #$7, $c(a6)                             ; 0D7C6  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 0D7CC  4441
loc_0D7CE:
    move.w  d1, $40(a6)                             ; 0D7CE  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 0D7D2  3d410044  alvo_vel_x
    bra.w   loc_0DE4C                               ; 0D7D6  60000674
loc_0D7DA:
    btst.b  #$4, $58(a6)                            ; 0D7DA  082e00040058  colisao
    bne.b   loc_0D834                               ; 0D7E0  6652
    move.b  #$ff, $24(a6)                           ; 0D7E2  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 0D7E8  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 0D7EE  4a2e004c  vel_y
    bmi.b   loc_0D7FA                               ; 0D7F2  6b06
    move.b  #$3, $23(a6)                            ; 0D7F4  1d7c00030023  passo_do_script
loc_0D7FA:
    btst.b  #$1, d7                                 ; 0D7FA  08070001
    bne.w   loc_0D872                               ; 0D7FE  66000072
loc_0D802:
    clr.w   $44(a6)                                 ; 0D802  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 0D806  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 0D80C  024600c0
    beq.w   loc_0DE4C                               ; 0D810  6700063a
    move.w  #$ff00, d1                              ; 0D814  323cff00
    bset.b  #$7, $c(a6)                             ; 0D818  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0D81E  08060007
    bne.b   loc_0D82C                               ; 0D822  6608
    bclr.b  #$7, $c(a6)                             ; 0D824  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 0D82A  4441
loc_0D82C:
    move.w  d1, $44(a6)                             ; 0D82C  3d410044  alvo_vel_x
    bra.w   loc_0DE4C                               ; 0D830  6000061a
loc_0D834:
    cmpi.b  #$4, $23(a6)                            ; 0D834  0c2e00040023  passo_do_script
    beq.b   loc_0D864                               ; 0D83A  6728
loc_0D83C:
    move.b  #$4, $22(a6)                            ; 0D83C  1d7c00040022  estado
    lea.l   $e598(pc), a0                           ; 0D842  41fa0d54  script_0E598
    move.l  a0, $28(a6)                             ; 0D846  2d480028  script
    move.b  #$4, $23(a6)                            ; 0D84A  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 0D850  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 0D856  7000
    move.w  d0, $40(a6)                             ; 0D858  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0D85C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0D860  3d400044  alvo_vel_x
loc_0D864:
    cmpi.b  #$1, $24(a6)                            ; 0D864  0c2e00010024  duracao_do_passo
    beq.w   loc_0D4B4                               ; 0D86A  6700fc48
    bra.w   loc_0DE4C                               ; 0D86E  600005dc
loc_0D872:
    moveq   #$90, d0                                ; 0D872  7090
    jsr     toca_som                                ; 0D874  4eb900003616  Poe o comando D0 na fila $EC40.
    move.b  #$1d, $22(a6)                           ; 0D87A  1d7c001d0022  estado
    lea.l   $e5e0(pc), a0                           ; 0D880  41fa0d5e  script_0E5E0
    move.l  a0, $28(a6)                             ; 0D884  2d480028  script
    move.b  #$1, $24(a6)                            ; 0D888  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0D88E  7000
    move.b  d0, $25(a6)                             ; 0D890  1d400025
    cmpi.b  #$2, $23(a6)                            ; 0D894  0c2e00020023  passo_do_script
    beq.b   loc_0D89E                               ; 0D89A  6702
    moveq   #$1, d0                                 ; 0D89C  7001
loc_0D89E:
    move.b  d0, $23(a6)                             ; 0D89E  1d400023  passo_do_script

; --------------------------------------------------------------------------------
ax_estado_29_ataque_no_salto:
    btst.b  #$1, d6                                 ; 0D8A2  08060001
    bne.b   loc_0D8AE                               ; 0D8A6  6606
    move.b  #$1, $25(a6)                            ; 0D8A8  1d7c00010025
loc_0D8AE:
    btst.b  #$4, $58(a6)                            ; 0D8AE  082e00040058  colisao
    bne.w   loc_0D83C                               ; 0D8B4  6600ff86
    tst.b   $23(a6)                                 ; 0D8B8  4a2e0023  passo_do_script
    bne.w   loc_0DE4C                               ; 0D8BC  6600058e
    cmpi.b  #$2, $24(a6)                            ; 0D8C0  0c2e00020024  duracao_do_passo
    bne.w   loc_0DE4C                               ; 0D8C6  66000584
    tst.b   $25(a6)                                 ; 0D8CA  4a2e0025
    bne.b   loc_0D8DE                               ; 0D8CE  660e
    move.w  $54(a6), d0                             ; 0D8D0  302e0054  altura_do_chao
    sub.w   $18(a6), d0                             ; 0D8D4  906e0018  y
    cmpi.w  #$50, d0                                ; 0D8D8  0c400050
    bcc.b   loc_0D8F0                               ; 0D8DC  6412
loc_0D8DE:
    move.b  #$4, $22(a6)                            ; 0D8DE  1d7c00040022  estado
    lea.l   $e598(pc), a0                           ; 0D8E4  41fa0cb2  script_0E598
    move.l  a0, $28(a6)                             ; 0D8E8  2d480028  script
    bra.w   loc_0D7DA                               ; 0D8EC  6000feec
loc_0D8F0:
    move.b  #$1e, $22(a6)                           ; 0D8F0  1d7c001e0022  estado
    lea.l   $e61a(pc), a0                           ; 0D8F6  41fa0d22  script_0E61A
    move.l  a0, $28(a6)                             ; 0D8FA  2d480028  script
    clr.b   $23(a6)                                 ; 0D8FE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0D902  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
ax_estado_30_ataque_descendente:
    btst.b  #$4, $58(a6)                            ; 0D908  082e00040058  colisao
    bne.w   loc_0D83C                               ; 0D90E  6600ff2c
    bra.w   loc_0D802                               ; 0D912  6000feee

; --------------------------------------------------------------------------------
; Botao de magia com frascos disponiveis.
jogador_quer_magia:
    btst.b  #$0, d7                                 ; 0D916  08070000
    beq.b   loc_0D936                               ; 0D91A  671a
    btst.b  #$4, $58(a6)                            ; 0D91C  082e00040058  colisao
    beq.b   loc_0D936                               ; 0D922  6712
    tst.b   $30(a5)                                 ; 0D924  4a2d0030
    beq.b   loc_0D936                               ; 0D928  670c
    tst.b   $ec9f.w                                 ; 0D92A  4a38ec9f  magia_em_curso
    bne.b   loc_0D936                               ; 0D92E  6606
    jmp     magia_ax                                ; 0D930  4ef9000077b8
loc_0D936:
    move.w  #$1, ccr                                ; 0D936  44fc0001
    rts                                             ; 0D93A  4e75
loc_0D93C:
    andi.w  #$6, d7                                 ; 0D93C  02470006
    cmpi.b  #$6, d7                                 ; 0D940  0c070006
    beq.w   loc_0D9CE                               ; 0D944  67000088
    lea.l   $dfaa(pc), a1                           ; 0D948  43fa0660  tabela_de_alcance_dos_golpes_ax
    jsr     jogador_escolhe_ataque                  ; 0D94C  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $dfc6(pc), a0                           ; 0D952  41fa0672  tabela_de_golpes_ax
    add.w   d3, d3                                  ; 0D956  d643
    add.w   d3, d3                                  ; 0D958  d643
    movea.l (a0, d3.w), a0                          ; 0D95A  20703000
    jmp     (a0)                                    ; 0D95E  4ed0

; --------------------------------------------------------------------------------
ax_golpe_0:
    move.b  #$90, $3e(a6)                           ; 0D960  1d7c0090003e  som_do_golpe
    cmpi.b  #$15, $22(a6)                           ; 0D966  0c2e00150022  estado
    beq.b   ax_golpe_1                              ; 0D96C  670c
    move.b  #$14, $22(a6)                           ; 0D96E  1d7c00140022  estado
    lea.l   $e13a(pc), a0                           ; 0D974  41fa07c4  script_0E13A
    bra.b   loc_0D9E4                               ; 0D978  606a

; --------------------------------------------------------------------------------
ax_golpe_1:
    move.b  #$16, $22(a6)                           ; 0D97A  1d7c00160022  estado
    lea.l   $e25e(pc), a0                           ; 0D980  41fa08dc  script_0E25E
    bra.b   loc_0D9E4                               ; 0D984  605e

; --------------------------------------------------------------------------------
ax_golpe_2:
    move.b  #$17, $22(a6)                           ; 0D986  1d7c00170022  estado
    lea.l   $e2d8(pc), a0                           ; 0D98C  41fa094a  script_0E2D8
    bra.b   loc_0D9E4                               ; 0D990  6052

; --------------------------------------------------------------------------------
ax_golpe_3:
    move.b  #$18, $22(a6)                           ; 0D992  1d7c00180022  estado
    lea.l   $e338(pc), a0                           ; 0D998  41fa099e  script_0E338
    bra.b   loc_0D9E4                               ; 0D99C  6046

; --------------------------------------------------------------------------------
ax_golpe_4:
    move.b  #$90, $3e(a6)                           ; 0D99E  1d7c0090003e  som_do_golpe
    move.b  #$19, $22(a6)                           ; 0D9A4  1d7c00190022  estado
    lea.l   $e38c(pc), a0                           ; 0D9AA  41fa09e0  script_0E38C
    bra.b   loc_0D9E4                               ; 0D9AE  6034

; --------------------------------------------------------------------------------
ax_golpe_5:
    move.b  #$1a, $22(a6)                           ; 0D9B0  1d7c001a0022  estado
    lea.l   $e416(pc), a0                           ; 0D9B6  41fa0a5e  script_0E416
    bra.b   loc_0D9E4                               ; 0D9BA  6028

; --------------------------------------------------------------------------------
ax_golpe_6:
    move.b  #$1b, $22(a6)                           ; 0D9BC  1d7c001b0022  estado
    bset.b  #$7, $d(a6)                             ; 0D9C2  08ee0007000d
    lea.l   $e482(pc), a0                           ; 0D9C8  41fa0ab8  script_0E482
    bra.b   loc_0D9E4                               ; 0D9CC  6016
loc_0D9CE:
    move.b  #$be, $3e(a6)                           ; 0D9CE  1d7c00be003e  som_do_golpe
    move.b  #$1c, $22(a6)                           ; 0D9D4  1d7c001c0022  estado
    bchg.b  #$7, $c(a6)                             ; 0D9DA  086e0007000c  direcao(b7)/costas(b4)
    lea.l   $e4d6(pc), a0                           ; 0D9E0  41fa0af4  script_0E4D6
loc_0D9E4:
    move.l  a0, $28(a6)                             ; 0D9E4  2d480028  script
    move.b  #$1, $24(a6)                            ; 0D9E8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0D9EE  7000
    move.b  d0, $23(a6)                             ; 0D9F0  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 0D9F4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0D9F8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0D9FC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0DA00  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 0DA04  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 0DA08  3d40004a  alvo_vel_z
    bra.b   ax_estado_20_golpe_1                    ; 0DA0C  6006

; --------------------------------------------------------------------------------
ax_estado_27_arremesso:
    bset.b  #$7, $d(a6)                             ; 0DA0E  08ee0007000d

; --------------------------------------------------------------------------------
ax_estado_20_golpe_1:
    tst.b   $23(a6)                                 ; 0DA14  4a2e0023  passo_do_script
    bne.w   loc_0DE4C                               ; 0DA18  66000432
    cmpi.b  #$2, $24(a6)                            ; 0DA1C  0c2e00020024  duracao_do_passo
    bcs.w   loc_0DE4C                               ; 0DA22  65000428
    beq.w   loc_0D4B4                               ; 0DA26  6700fa8c
    bsr.w   jogador_quer_magia                      ; 0DA2A  6100feea  Botao de magia com frascos disponiveis.
    bcc.w   loc_0DA56                               ; 0DA2E  64000026
    btst.b  #$1, d7                                 ; 0DA32  08070001
    bne.w   loc_0D93C                               ; 0DA36  6600ff04
    btst.b  #$2, d7                                 ; 0DA3A  08070002
    beq.b   loc_0DA4A                               ; 0DA3E  670a
    btst.b  #$4, $58(a6)                            ; 0DA40  082e00040058  colisao
    bne.w   loc_0D74C                               ; 0DA46  6600fd04
loc_0DA4A:
    andi.w  #$f0, d6                                ; 0DA4A  024600f0
    bne.w   loc_0D50E                               ; 0DA4E  6600fabe
    bra.w   loc_0DE4C                               ; 0DA52  600003f8
loc_0DA56:
    move.b  #$1, $ec9f.w                            ; 0DA56  11fc0001ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 0DA5C  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 0DA62  1d7c001f0022  estado
    lea.l   $e002(pc), a0                           ; 0DA68  41fa0598  script_0E002
    bra.w   loc_0D9E4                               ; 0DA6C  6000ff76

; --------------------------------------------------------------------------------
ax_estado_31_lancando_magia:
    tst.b   $ec9f.w                                 ; 0DA70  4a38ec9f  magia_em_curso
    bne.w   loc_0DE4C                               ; 0DA74  660003d6
    clr.b   $30(a5)                                 ; 0DA78  422d0030
    bra.w   loc_0D4B4                               ; 0DA7C  6000fa36

; --------------------------------------------------------------------------------
ax_reacao_00:
    btst.b  #$4, $58(a6)                            ; 0DA80  082e00040058  colisao
    beq.w   ax_reacao_04                            ; 0DA86  670000ac
    moveq   #$91, d0                                ; 0DA8A  7091
    tst.b   $7b(a6)                                 ; 0DA8C  4a2e007b  vulnerabilidade
    bne.b   ax_reacao_01                            ; 0DA90  660c
    move.b  #$6, $22(a6)                            ; 0DA92  1d7c00060022  estado
    lea.l   $e634(pc), a0                           ; 0DA98  41fa0b9a  script_0E634
    bra.b   loc_0DAE0                               ; 0DA9C  6042

; --------------------------------------------------------------------------------
ax_reacao_01:
    moveq   #$91, d0                                ; 0DA9E  7091
    move.b  #$2, $79(a6)                            ; 0DAA0  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 0DAA6  1d7c00070022  estado
    lea.l   $e664(pc), a0                           ; 0DAAC  41fa0bb6  script_0E664
    bra.b   loc_0DAE0                               ; 0DAB0  602e

; --------------------------------------------------------------------------------
ax_reacao_02:
    btst.b  #$4, $58(a6)                            ; 0DAB2  082e00040058  colisao
    beq.w   ax_reacao_04                            ; 0DAB8  6700007a
    moveq   #$94, d0                                ; 0DABC  7094
    move.b  #$8, $22(a6)                            ; 0DABE  1d7c00080022  estado
    lea.l   $e694(pc), a0                           ; 0DAC4  41fa0bce  script_0E694
    bra.b   loc_0DAE0                               ; 0DAC8  6016

; --------------------------------------------------------------------------------
ax_reacao_03:
    btst.b  #$4, $58(a6)                            ; 0DACA  082e00040058  colisao
    beq.w   ax_reacao_04                            ; 0DAD0  67000062
    moveq   #$94, d0                                ; 0DAD4  7094
    move.b  #$9, $22(a6)                            ; 0DAD6  1d7c00090022  estado
    lea.l   $e694(pc), a0                           ; 0DADC  41fa0bb6  script_0E694
loc_0DAE0:
    move.b  $79(a6), $7b(a6)                        ; 0DAE0  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 0DAE6  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 0DAEA  2d480028  script
    jsr     toca_som                                ; 0DAEE  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 0DAF4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0DAF8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0DAFE  7000
    move.w  d0, $40(a6)                             ; 0DB00  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0DB04  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0DB08  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0DB0C  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 0DB10  102e007a
    jmp     desconta_energia                        ; 0DB14  4ef90000c726

; --------------------------------------------------------------------------------
ax_estado_06_atingido_1:
    tst.b   $23(a6)                                 ; 0DB1A  4a2e0023  passo_do_script
    bne.w   loc_0DE4C                               ; 0DB1E  6600032c
    cmpi.b  #$2, $24(a6)                            ; 0DB22  0c2e00020024  duracao_do_passo
    bne.w   loc_0DE4C                               ; 0DB28  66000322
    clr.b   $7b(a6)                                 ; 0DB2C  422e007b  vulnerabilidade
    bra.w   loc_0D4B4                               ; 0DB30  6000f982

; --------------------------------------------------------------------------------
ax_reacao_04:
    move.b  #$ff, $79(a6)                           ; 0DB34  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 0DB3A  1d7c000a0022  estado
    lea.l   $e6b8(pc), a0                           ; 0DB40  41fa0b76  script_0E6B8
    bra.b   loc_0DB56                               ; 0DB44  6010

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0DB46:
    move.b  #$ff, $79(a6)                           ; 0DB46  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 0DB4C  1d7c000b0022  estado
    lea.l   $e6b8(pc), a0                           ; 0DB52  41fa0b64  script_0E6B8
loc_0DB56:
    move.b  $79(a6), $7b(a6)                        ; 0DB56  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 0DB5C  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 0DB60  2d480028  script
    clr.b   $23(a6)                                 ; 0DB64  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0DB68  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0DB6E  7000
    move.w  d0, $46(a6)                             ; 0DB70  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0DB74  3d40004a  alvo_vel_z
    move.w  #$fe80, d1                              ; 0DB78  323cfe80
    btst.b  #$7, $c(a6)                             ; 0DB7C  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0DB86                               ; 0DB82  6702
    neg.w   d1                                      ; 0DB84  4441
loc_0DB86:
    move.w  #$fc00, $4c(a6)                         ; 0DB86  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 0DB8C  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 0DB90  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 0DB94  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 0DB9A  102e007a
    jsr     desconta_energia                        ; 0DB9E  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 0DBA4  7095
    tst.b   $70(a6)                                 ; 0DBA6  4a2e0070  energia
    bne.b   loc_0DBAE                               ; 0DBAA  6602
    moveq   #$4c, d0                                ; 0DBAC  704c
loc_0DBAE:
    jmp     toca_som                                ; 0DBAE  4ef900003616

; --------------------------------------------------------------------------------
ax_estado_10_derrubado_1:
    btst.b  #$4, $58(a6)                            ; 0DBB4  082e00040058  colisao
    bne.w   loc_0DD54                               ; 0DBBA  66000198
    bra.w   loc_0DE4C                               ; 0DBBE  6000028c

; --------------------------------------------------------------------------------
ax_reacao_11:
    btst.b  #$4, $58(a6)                            ; 0DBC2  082e00040058  colisao
    beq.w   ax_reacao_04                            ; 0DBC8  6700ff6a
    moveq   #$a1, d0                                ; 0DBCC  70a1
    move.b  #$ff, $79(a6)                           ; 0DBCE  1d7c00ff0079  golpe_recebido
    move.b  #$11, $22(a6)                           ; 0DBD4  1d7c00110022  estado
    lea.l   $e7c0(pc), a0                           ; 0DBDA  41fa0be4  script_0E7C0
    bra.w   loc_0DAE0                               ; 0DBDE  6000ff00

; --------------------------------------------------------------------------------
ax_estado_17_atingido_por_magia:
    tst.b   $23(a6)                                 ; 0DBE2  4a2e0023  passo_do_script
    bne.w   loc_0DE4C                               ; 0DBE6  66000264
    cmpi.b  #$2, $24(a6)                            ; 0DBEA  0c2e00020024  duracao_do_passo
    bne.w   loc_0DE4C                               ; 0DBF0  6600025a
    move.b  #$a, $22(a6)                            ; 0DBF4  1d7c000a0022  estado
    lea.l   $e7dc(pc), a0                           ; 0DBFA  41fa0be0  script_0E7DC
    move.l  a0, $28(a6)                             ; 0DBFE  2d480028  script
    clr.b   $23(a6)                                 ; 0DC02  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0DC06  1d7c00010024  duracao_do_passo
    move.w  #$ff00, $4c(a6)                         ; 0DC0C  3d7cff00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 0DC12  08ae00040058  colisao
    clr.w   $1a(a6)                                 ; 0DC18  426e001a
    rts                                             ; 0DC1C  4e75

; --------------------------------------------------------------------------------
ax_reacao_06:
    move.b  #$ff, $7b(a6)                           ; 0DC1E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0DC24  422e0079  golpe_recebido
    move.b  #$c, $22(a6)                            ; 0DC28  1d7c000c0022  estado
    lea.l   $e700(pc), a0                           ; 0DC2E  41fa0ad0  script_0E700
    move.l  a0, $28(a6)                             ; 0DC32  2d480028  script
    clr.b   $23(a6)                                 ; 0DC36  422e0023  passo_do_script
    move.b  #$d, $24(a6)                            ; 0DC3A  1d7c000d0024  duracao_do_passo
    moveq   #$0, d0                                 ; 0DC40  7000
    move.w  d0, $40(a6)                             ; 0DC42  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0DC46  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0DC4A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0DC4E  3d40004a  alvo_vel_z
    rts                                             ; 0DC52  4e75

; --------------------------------------------------------------------------------
ax_estado_12_agarrado_e_arremessado:
    cmpi.b  #$4, $23(a6)                            ; 0DC54  0c2e00040023  passo_do_script
    beq.b   loc_0DC8C                               ; 0DC5A  6730
    bcs.w   loc_0DE4C                               ; 0DC5C  650001ee
    btst.b  #$4, $58(a6)                            ; 0DC60  082e00040058  colisao
    beq.w   loc_0DE4C                               ; 0DC66  670001e4
    moveq   #$4, d0                                 ; 0DC6A  7004
    jsr     desconta_energia                        ; 0DC6C  4eb90000c726  Desconta D0 da energia +$70.
    bchg.b  #$7, $c(a6)                             ; 0DC72  086e0007000c  direcao(b7)/costas(b4)
    tst.b   $70(a6)                                 ; 0DC78  4a2e0070  energia
    bne.w   loc_0DD54                               ; 0DC7C  660000d6
    moveq   #$4c, d0                                ; 0DC80  704c
    jsr     toca_som                                ; 0DC82  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_0DD54                               ; 0DC88  600000ca
loc_0DC8C:
    move.w  #$ffc0, d0                              ; 0DC8C  303cffc0
    move.w  #$fd00, d1                              ; 0DC90  323cfd00
    btst.b  #$7, $c(a6)                             ; 0DC94  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0DCA0                               ; 0DC9A  6704
    neg.w   d0                                      ; 0DC9C  4440
    neg.w   d1                                      ; 0DC9E  4441
loc_0DCA0:
    add.w   d0, $10(a6)                             ; 0DCA0  d16e0010  x
    subi.w  #$30, $18(a6)                           ; 0DCA4  046e00300018  y
    move.w  #$fe00, $4c(a6)                         ; 0DCAA  3d7cfe00004c  vel_y
    move.w  d1, $40(a6)                             ; 0DCB0  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 0DCB4  3d410044  alvo_vel_x
    bra.w   loc_0DE4C                               ; 0DCB8  60000192

; --------------------------------------------------------------------------------
ax_reacao_09:
    move.b  #$ff, $7b(a6)                           ; 0DCBC  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0DCC2  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 0DCC6  1d7c000f0022  estado
    lea.l   $e760(pc), a0                           ; 0DCCC  41fa0a92  script_0E760
    move.l  a0, $28(a6)                             ; 0DCD0  2d480028  script
    clr.b   $23(a6)                                 ; 0DCD4  422e0023  passo_do_script
    move.b  #$7, $24(a6)                            ; 0DCD8  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 0DCDE  7000
    move.w  d0, $40(a6)                             ; 0DCE0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0DCE4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0DCE8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0DCEC  3d40004a  alvo_vel_z
    rts                                             ; 0DCF0  4e75

; --------------------------------------------------------------------------------
ax_estado_15_arremessado_pelo_gigante:
    cmpi.b  #$3, $23(a6)                            ; 0DCF2  0c2e00030023  passo_do_script
    beq.b   loc_0DD24                               ; 0DCF8  672a
    bcs.w   loc_0DE4C                               ; 0DCFA  65000150
    btst.b  #$4, $58(a6)                            ; 0DCFE  082e00040058  colisao
    beq.w   loc_0DE4C                               ; 0DD04  67000146
    moveq   #$10, d0                                ; 0DD08  7010
    jsr     desconta_energia                        ; 0DD0A  4eb90000c726  Desconta D0 da energia +$70.
    tst.b   $70(a6)                                 ; 0DD10  4a2e0070  energia
    bne.w   loc_0DD54                               ; 0DD14  6600003e
    moveq   #$4c, d0                                ; 0DD18  704c
    jsr     toca_som                                ; 0DD1A  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_0DD54                               ; 0DD20  60000032
loc_0DD24:
    move.w  #$ffe8, d0                              ; 0DD24  303cffe8
    move.w  #$ff80, d1                              ; 0DD28  323cff80
    btst.b  #$7, $c(a6)                             ; 0DD2C  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_0DD38                               ; 0DD32  6704
    neg.w   d0                                      ; 0DD34  4440
    neg.w   d1                                      ; 0DD36  4441
loc_0DD38:
    add.w   d0, $10(a6)                             ; 0DD38  d16e0010  x
    subi.w  #$68, $18(a6)                           ; 0DD3C  046e00680018  y
    move.w  #$fc00, $4c(a6)                         ; 0DD42  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 0DD48  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 0DD4C  3d410044  alvo_vel_x
    bra.w   loc_0DE4C                               ; 0DD50  600000fa
loc_0DD54:
    move.b  #$1, $eca5.w                            ; 0DD54  11fc0001eca5
    tst.b   $70(a6)                                 ; 0DD5A  4a2e0070  energia
    beq.w   sub_0DDD6                               ; 0DD5E  67000076
    move.b  #$ff, $7b(a6)                           ; 0DD62  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0DD68  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 0DD6C  1d7c00120022  estado
    lea.l   $e80c(pc), a0                           ; 0DD72  41fa0a98  script_0E80C
    move.l  a0, $28(a6)                             ; 0DD76  2d480028  script
    clr.b   $23(a6)                                 ; 0DD7A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0DD7E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0DD84  7000
    move.w  d0, $40(a6)                             ; 0DD86  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0DD8A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0DD8E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0DD92  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 0DD96  7097
    jmp     toca_som                                ; 0DD98  4ef900003616

; --------------------------------------------------------------------------------
ax_estado_18_levantando:
    tst.b   $23(a6)                                 ; 0DD9E  4a2e0023  passo_do_script
    bne.w   loc_0DE4C                               ; 0DDA2  660000a8
    cmpi.b  #$2, $24(a6)                            ; 0DDA6  0c2e00020024  duracao_do_passo
    bne.w   loc_0DE4C                               ; 0DDAC  6600009e
    move.b  #$78, $26(a6)                           ; 0DDB0  1d7c00780026  temporizador
    clr.b   $7b(a6)                                 ; 0DDB6  422e007b  vulnerabilidade
    bra.w   loc_0D4B4                               ; 0DDBA  6000f6f8

; --------------------------------------------------------------------------------
ax_estado_32_dormindo_no_bonus:
    cmpi.b  #$5a, $ecc0.w                           ; 0DDBE  0c38005aecc0  bonus_dos_gnomos
    bcc.b   ax_estado_18_levantando                 ; 0DDC4  64d8
    move.b  #$1, $23(a6)                            ; 0DDC6  1d7c00010023  passo_do_script
    move.b  #$2, $24(a6)                            ; 0DDCC  1d7c00020024  duracao_do_passo
    bra.w   loc_0DE4C                               ; 0DDD2  60000078

; --------------------------------------------------------------------------------
sub_0DDD6:
    jsr     sub_0A824                               ; 0DDD6  4eb90000a824
    clr.b   $70(a6)                                 ; 0DDDC  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 0DDE0  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0DDE6  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 0DDEA  1d7c00130022  estado
    lea.l   $e83c(pc), a0                           ; 0DDF0  41fa0a4a  script_0E83C
    move.l  a0, $28(a6)                             ; 0DDF4  2d480028  script
    clr.b   $23(a6)                                 ; 0DDF8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0DDFC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0DE02  7000
    move.w  d0, $40(a6)                             ; 0DE04  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0DE08  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0DE0C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0DE10  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 0DE14  7097
    jmp     toca_som                                ; 0DE16  4ef900003616

; --------------------------------------------------------------------------------
ax_estado_19_morrendo:
    tst.b   $23(a6)                                 ; 0DE1C  4a2e0023  passo_do_script
    bne.w   loc_0DE4C                               ; 0DE20  6600002a
    cmpi.b  #$2, $24(a6)                            ; 0DE24  0c2e00020024  duracao_do_passo
    bne.w   loc_0DE4C                               ; 0DE2A  66000020
    jsr     libera_paleta                           ; 0DE2E  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 0DE34  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 0DE38  306d001c
    bset.b  #$5, (a0)                               ; 0DE3C  08d00005
    jsr     oculta_sprite                           ; 0DE40  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 0DE46  426e0000  flags
    rts                                             ; 0DE4A  4e75
loc_0DE4C:
    jsr     acelera_x                               ; 0DE4C  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 0DE52  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 0DE58  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 0DE5E  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 0DE64  4eb90000af7a
    jsr     colisao_cenario                         ; 0DE6A  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 0DE70  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 0DE76  4eb90000a938  Toca +$3E no segundo passo do script.
    tst.b   $26(a6)                                 ; 0DE7C  4a2e0026  temporizador
    beq.b   loc_0DE8A                               ; 0DE80  6708
    subq.b  #$1, $26(a6)                            ; 0DE82  532e0026  temporizador
    clr.l   $6c(a6)                                 ; 0DE86  42ae006c
loc_0DE8A:
    cmpi.b  #$1b, $22(a6)                           ; 0DE8A  0c2e001b0022  estado
    beq.b   loc_0DEB4                               ; 0DE90  6722
    jsr     aplica_golpe                            ; 0DE92  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 0DE98  4a00
    beq.b   loc_0DEC2                               ; 0DE9A  6726
    cmpi.b  #$14, $22(a6)                           ; 0DE9C  0c2e00140022  estado
    bne.b   loc_0DEB4                               ; 0DEA2  6610
    move.b  #$15, $22(a6)                           ; 0DEA4  1d7c00150022  estado
    lea.l   $e1e4(pc), a0                           ; 0DEAA  41fa0338  script_0E1E4
    move.l  a0, $28(a6)                             ; 0DEAE  2d480028  script
    bra.b   loc_0DEC2                               ; 0DEB2  600e
loc_0DEB4:
    cmpi.b  #$3, $22(a6)                            ; 0DEB4  0c2e00030022  estado
    bne.b   loc_0DEC2                               ; 0DEBA  6606
    move.b  #$1, $25(a6)                            ; 0DEBC  1d7c00010025
loc_0DEC2:
    cmpi.b  #$13, $22(a6)                           ; 0DEC2  0c2e00130022  estado
    bne.b   loc_0DED8                               ; 0DEC8  660e
    btst.b  #$2, $24(a6)                            ; 0DECA  082e00020024  duracao_do_passo
    beq.b   loc_0DED8                               ; 0DED0  6706
    jmp     oculta_sprite                           ; 0DED2  4ef900004400
loc_0DED8:
    jmp     desenha_base_centro                     ; 0DED8  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0DEDE
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0DEEE

tabela_de_estados_ax:            ; 0DEF6
    dc.l    ax_estado_00_parado                         ; [00] $0D4E2
    dc.l    ax_estado_01_andando                        ; [01] $0D51E
    dc.l    ax_estado_02_correndo                       ; [02] $0D652
    dc.l    ax_estado_03_ataque_correndo                ; [03] $0D6FA
    dc.l    ax_estado_04_salto                          ; [04] $0D784
    dc.l    ax_estado_04_salto                          ; [05] $0D784
    dc.l    ax_estado_06_atingido_1                     ; [06] $0DB1A
    dc.l    ax_estado_06_atingido_1                     ; [07] $0DB1A
    dc.l    ax_estado_06_atingido_1                     ; [08] $0DB1A
    dc.l    ax_estado_06_atingido_1                     ; [09] $0DB1A
    dc.l    ax_estado_10_derrubado_1                    ; [10] $0DBB4
    dc.l    ax_estado_10_derrubado_1                    ; [11] $0DBB4
    dc.l    ax_estado_12_agarrado_e_arremessado         ; [12] $0DC54
    dc.l    ax_estado_12_agarrado_e_arremessado         ; [13] $0DC54
    dc.l    ax_estado_12_agarrado_e_arremessado         ; [14] $0DC54
    dc.l    ax_estado_15_arremessado_pelo_gigante       ; [15] $0DCF2
    dc.l    ax_estado_12_agarrado_e_arremessado         ; [16] $0DC54
    dc.l    ax_estado_17_atingido_por_magia             ; [17] $0DBE2
    dc.l    ax_estado_18_levantando                     ; [18] $0DD9E
    dc.l    ax_estado_19_morrendo                       ; [19] $0DE1C
    dc.l    ax_estado_20_golpe_1                        ; [20] $0DA14
    dc.l    ax_estado_20_golpe_1                        ; [21] $0DA14
    dc.l    ax_estado_20_golpe_1                        ; [22] $0DA14
    dc.l    ax_estado_20_golpe_1                        ; [23] $0DA14
    dc.l    ax_estado_20_golpe_1                        ; [24] $0DA14
    dc.l    ax_estado_20_golpe_1                        ; [25] $0DA14
    dc.l    ax_estado_20_golpe_1                        ; [26] $0DA14
    dc.l    ax_estado_27_arremesso                      ; [27] $0DA0E
    dc.l    ax_estado_20_golpe_1                        ; [28] $0DA14
    dc.l    ax_estado_29_ataque_no_salto                ; [29] $0D8A2
    dc.l    ax_estado_30_ataque_descendente             ; [30] $0D908
    dc.l    ax_estado_31_lancando_magia                 ; [31] $0DA70
    dc.l    ax_estado_32_dormindo_no_bonus              ; [32] $0DDBE

tabela_de_reacoes_ax:            ; 0DF7A
    dc.l    ax_reacao_00                                ; [00] $0DA80
    dc.l    ax_reacao_01                                ; [01] $0DA9E
    dc.l    ax_reacao_02                                ; [02] $0DAB2
    dc.l    ax_reacao_03                                ; [03] $0DACA
    dc.l    ax_reacao_04                                ; [04] $0DB34
    dc.l    ax_reacao_04                                ; [05] $0DB34
    dc.l    ax_reacao_06                                ; [06] $0DC1E
    dc.l    ax_reacao_06                                ; [07] $0DC1E
    dc.l    ax_reacao_06                                ; [08] $0DC1E
    dc.l    ax_reacao_09                                ; [09] $0DCBC
    dc.l    ax_reacao_06                                ; [10] $0DC1E
    dc.l    ax_reacao_11                                ; [11] $0DBC2
tabela_de_alcance_dos_golpes_ax:            ; 0DFAA
    dc.l    script_0E13A                                ; [00] $0E13A
    dc.l    script_0E25E                                ; [01] $0E25E
    dc.l    script_0E2D8                                ; [02] $0E2D8
    dc.l    script_0E338                                ; [03] $0E338
    dc.l    script_0E38C                                ; [04] $0E38C
    dc.l    script_0E416                                ; [05] $0E416
    dc.l    script_0E482                                ; [06] $0E482
tabela_de_golpes_ax:            ; 0DFC6
    dc.l    ax_golpe_0                                  ; [00] $0D960
    dc.l    ax_golpe_1                                  ; [01] $0D97A
    dc.l    ax_golpe_2                                  ; [02] $0D986
    dc.l    ax_golpe_3                                  ; [03] $0D992
    dc.l    ax_golpe_4                                  ; [04] $0D99E
    dc.l    ax_golpe_5                                  ; [05] $0D9B0
    dc.l    ax_golpe_6                                  ; [06] $0D9BC
    dc.w    $0000,$00FF,$0000,$0000                     ; 0DFE2

script_0DFEA:                    ; 0DFEA  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx    0  dy    0  quadro   14   caixa [-6, 10, -50, 0]
    dc.b    $01,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0DFF8

script_0E002:                    ; 0E002  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx   -7  dy    0  quadro 1083   caixa [1, 17, -50, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro 1082   caixa [-1, 15, -50, 0]
    ; dur 255  flags 1  dx   -7  dy    0  quadro 1083   caixa [1, 17, -50, 0]
    ; dur 255  flags 1  dx   -7  dy    0  quadro 1083   caixa [1, 17, -50, 0]
    dc.b    $FF,$01,$FF,$F9,$00,$00,$01,$11,$CE,$00,$04,$3B
    dc.b    $06,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$04,$3A
    dc.b    $FF,$01,$FF,$F9,$00,$00,$01,$11,$CE,$00,$04,$3B
    dc.b    $FF,$01,$FF,$F9,$00,$00,$01,$11,$CE,$00,$04,$3B
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E034

script_0E03E:                    ; 0E03E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    2  quadro    2   caixa [-6, 10, -52, -2]
    ; dur   6  flags 1  dx   -1  dy    1  quadro    3   caixa [-5, 11, -51, -1]
    ; dur   6  flags 1  dx   -2  dy    3  quadro    4   caixa [-4, 12, -53, -3]
    ; dur   6  flags 1  dx    0  dy    5  quadro    5   caixa [-6, 10, -55, -5]
    ; dur   6  flags 1  dx   -1  dy    6  quadro    6   caixa [-5, 11, -56, -6]
    ; dur   6  flags 1  dx    2  dy    1  quadro    7   caixa [-8, 8, -51, -1]
    dc.b    $06,$01,$00,$00,$00,$02,$FA,$0A,$CC,$FE,$00,$02
    dc.b    $06,$01,$FF,$FF,$00,$01,$FB,$0B,$CD,$FF,$00,$03
    dc.b    $06,$01,$FF,$FE,$00,$03,$FC,$0C,$CB,$FD,$00,$04
    dc.b    $06,$01,$00,$00,$00,$05,$FA,$0A,$C9,$FB,$00,$05
    dc.b    $06,$01,$FF,$FF,$00,$06,$FB,$0B,$C8,$FA,$00,$06
    dc.b    $06,$01,$00,$02,$00,$01,$F8,$08,$CD,$FF,$00,$07
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E088

script_0E092:                    ; 0E092  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy   -2  quadro    8   caixa [-6, 10, -48, 2]
    ; dur   6  flags 1  dx    2  dy   -1  quadro    9   caixa [-8, 8, -49, 1]
    ; dur   6  flags 1  dx    0  dy    0  quadro   10   caixa [-6, 10, -50, 0]
    ; dur   6  flags 1  dx    2  dy   -1  quadro   11   caixa [-8, 8, -49, 1]
    ; dur   6  flags 1  dx    1  dy    2  quadro   12   caixa [-7, 9, -52, -2]
    ; dur   6  flags 1  dx   -1  dy    1  quadro   13   caixa [-5, 11, -51, -1]
    dc.b    $06,$01,$00,$00,$FF,$FE,$FA,$0A,$D0,$02,$00,$08
    dc.b    $06,$01,$00,$02,$FF,$FF,$F8,$08,$CF,$01,$00,$09
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0A
    dc.b    $06,$01,$00,$02,$FF,$FF,$F8,$08,$CF,$01,$00,$0B
    dc.b    $06,$01,$00,$01,$00,$02,$F9,$09,$CC,$FE,$00,$0C
    dc.b    $06,$01,$FF,$FF,$00,$01,$FB,$0B,$CD,$FF,$00,$0D
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E0DC

script_0E0E6:                    ; 0E0E6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro   32   caixa [-6, 10, -50, 0]
    ; dur   6  flags 1  dx   -2  dy    0  quadro   33   caixa [-4, 12, -50, 0]
    ; dur   6  flags 1  dx   -2  dy    0  quadro   34   caixa [-4, 12, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro   35   caixa [-6, 10, -50, 0]
    ; dur   6  flags 1  dx    1  dy    0  quadro   36   caixa [-7, 9, -50, 0]
    ; dur   6  flags 1  dx   -2  dy    0  quadro   37   caixa [-4, 12, -50, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$20
    dc.b    $06,$01,$FF,$FE,$00,$00,$FC,$0C,$CE,$00,$00,$21
    dc.b    $06,$01,$FF,$FE,$00,$00,$FC,$0C,$CE,$00,$00,$22
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$23
    dc.b    $06,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$24
    dc.b    $06,$01,$FF,$FE,$00,$00,$FC,$0C,$CE,$00,$00,$25
    dc.w    $FFFF,$0102,$0003,$001E,$C4E0               ; 0E130

script_0E13A:                    ; 0E13A  script de 12 bytes por passo, 10 passos
    dc.w    10
    ; dur  60  flags 1  dx   -1  dy    0  quadro   15   caixa [-5, 11, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro   15   caixa [-5, 11, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro   16   caixa [-7, 9, -50, 0]
    ; dur   1  flags 1  dx   13  dy    0  quadro   17   caixa [-19, -3, -50, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro   17   caixa [-19, -3, -50, 0]
    ; dur   2  flags 1  dx    5  dy    0  quadro   18   caixa [-11, 5, -50, 0]
    ; dur   2  flags 1  dx    5  dy    0  quadro   18   caixa [-11, 5, -50, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro   17   caixa [-19, -3, -50, 0]
    ; dur   2  flags 1  dx    1  dy    0  quadro   16   caixa [-7, 9, -50, 0]
    ; dur   2  flags 1  dx   -1  dy    0  quadro   15   caixa [-5, 11, -50, 0]
    dc.b    $3C,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F
    dc.b    $06,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F
    dc.b    $04,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$10
    dc.b    $01,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11
    dc.b    $02,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11
    dc.b    $02,$01,$00,$05,$00,$00,$F5,$05,$CE,$00,$00,$12
    dc.b    $02,$01,$00,$05,$00,$00,$F5,$05,$CE,$00,$00,$12
    dc.b    $02,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11
    dc.b    $02,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$10
    dc.b    $02,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8049,$08D6; 0E1B4
    dc.w    $8049,$08D6,$804A,$1CE0,$8000,$0000,$8000,$0000; 0E1C4
    dc.w    $8000,$0000,$8000,$0000,$0102,$0003,$001E,$C4E0; 0E1D4

script_0E1E4:                    ; 0E1E4  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx    1  dy    0  quadro   19   caixa [-7, 9, -50, 0]
    ; dur   6  flags 1  dx   -1  dy    0  quadro   15   caixa [-5, 11, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro   16   caixa [-7, 9, -50, 0]
    ; dur   1  flags 1  dx   13  dy    0  quadro   17   caixa [-19, -3, -50, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro   17   caixa [-19, -3, -50, 0]
    ; dur   4  flags 1  dx    5  dy    0  quadro   18   caixa [-11, 5, -50, 0]
    ; dur   6  flags 1  dx    1  dy    0  quadro   19   caixa [-7, 9, -50, 0]
    dc.b    $3C,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$13
    dc.b    $06,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$0F
    dc.b    $04,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$10
    dc.b    $01,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11
    dc.b    $02,$01,$00,$0D,$00,$00,$ED,$FD,$CE,$00,$00,$11
    dc.b    $04,$01,$00,$05,$00,$00,$F5,$05,$CE,$00,$00,$12
    dc.b    $06,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$13
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8049,$08D6; 0E23A
    dc.w    $8049,$08D6,$804A,$1CE0,$804B,$03E1,$0202,$0003; 0E24A
    dc.w    $0020,$C4E0                                 ; 0E25A

script_0E25E:                    ; 0E25E  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx    0  dy    0  quadro   14   caixa [-6, 10, -50, 0]
    ; dur   6  flags 1  dx    1  dy    0  quadro   20   caixa [-7, 9, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro   21   caixa [-14, 2, -50, 0]
    ; dur   1  flags 1  dx   20  dy    0  quadro   22   caixa [-26, -10, -50, 0]
    ; dur   2  flags 1  dx   20  dy    0  quadro   22   caixa [-26, -10, -50, 0]
    ; dur   4  flags 1  dx    3  dy    0  quadro   23   caixa [-9, 7, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro   14   caixa [-6, 10, -50, 0]
    dc.b    $3C,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E
    dc.b    $06,$01,$00,$01,$00,$00,$F9,$09,$CE,$00,$00,$14
    dc.b    $04,$01,$00,$08,$00,$00,$F2,$02,$CE,$00,$00,$15
    dc.b    $01,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$16
    dc.b    $02,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$16
    dc.b    $04,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$17
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E
    dc.w    $8000,$0000,$8000,$0000,$804C,$0CE1,$804D,$15DD; 0E2B4
    dc.w    $804D,$15DD,$804E,$1DB6,$804F,$FBBE,$0302,$0003; 0E2C4
    dc.w    $001E,$CEE2                                 ; 0E2D4

script_0E2D8:                    ; 0E2D8  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  60  flags 1  dx   -5  dy    0  quadro   68   caixa [-1, 15, -50, 0]
    ; dur   6  flags 1  dx   -5  dy    0  quadro   68   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro   69   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    7  dy    0  quadro   70   caixa [0, 0, 0, 0]
    ; dur   7  flags 1  dx    7  dy    0  quadro   70   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro   69   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro   68   caixa [0, 0, 0, 0]
    dc.b    $3C,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$00,$44
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$00,$44
    dc.b    $04,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45
    dc.b    $01,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46
    dc.b    $07,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46
    dc.b    $06,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$00,$44
    dc.w    $FFFF,$0402,$0002,$001E,$CEE2               ; 0E32E

script_0E338:                    ; 0E338  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx   -5  dy    0  quadro   68   caixa [-1, 15, -50, 0]
    ; dur   4  flags 1  dx    2  dy    0  quadro   69   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    7  dy    0  quadro   70   caixa [0, 0, 0, 0]
    ; dur   7  flags 1  dx    7  dy    0  quadro   70   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro   69   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro   68   caixa [0, 0, 0, 0]
    dc.b    $3C,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$00,$44
    dc.b    $04,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45
    dc.b    $01,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46
    dc.b    $07,$01,$00,$07,$00,$00,$00,$00,$00,$00,$00,$46
    dc.b    $06,$01,$00,$02,$00,$00,$00,$00,$00,$00,$00,$45
    dc.b    $04,$01,$FF,$FB,$00,$00,$00,$00,$00,$00,$00,$44
    dc.w    $FFFF,$0504,$0004,$001C,$C4F0               ; 0E382

script_0E38C:                    ; 0E38C  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx    0  dy    0  quadro   14   caixa [-6, 10, -50, 0]
    ; dur   6  flags 1  dx  -12  dy    0  quadro   24   caixa [-18, -2, -50, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro   25   caixa [-1, 15, -50, 0]
    ; dur   3  flags 1  dx    3  dy    0  quadro   26   caixa [-9, 7, -50, 0]
    ; dur   1  flags 1  dx   18  dy    0  quadro   27   caixa [-24, -8, -50, 0]
    ; dur   6  flags 1  dx   18  dy    0  quadro   27   caixa [-24, -8, -50, 0]
    ; dur   6  flags 1  dx    3  dy    0  quadro   23   caixa [-9, 7, -50, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro   14   caixa [-6, 10, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E
    dc.b    $06,$01,$FF,$F4,$00,$00,$EE,$FE,$CE,$00,$00,$18
    dc.b    $04,$01,$FF,$FB,$00,$00,$FF,$0F,$CE,$00,$00,$19
    dc.b    $03,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$1A
    dc.b    $01,$01,$00,$12,$00,$00,$E8,$F8,$CE,$00,$00,$1B
    dc.b    $06,$01,$00,$12,$00,$00,$E8,$F8,$CE,$00,$00,$1B
    dc.b    $06,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$17
    dc.b    $06,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E
    dc.w    $8000,$0000,$8050,$EAD1,$8051,$E5E4,$8052,$F7E8; 0E3EE
    dc.w    $8053,$0DE1,$8053,$0DE1,$8054,$18B9,$8055,$FABC; 0E3FE
    dc.w    $0604,$0004,$F818,$E0F0                     ; 0E40E

script_0E416:                    ; 0E416  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx    0  dy    0  quadro   14   caixa [-6, 10, -50, 0]
    ; dur   4  flags 1  dx    3  dy    0  quadro   28   caixa [-9, 7, -50, 0]
    ; dur   4  flags 1  dx   17  dy    0  quadro   29   caixa [-23, -7, -50, 0]
    ; dur   4  flags 1  dx   14  dy    0  quadro   30   caixa [-20, -4, -50, 0]
    ; dur   1  flags 1  dx   20  dy    0  quadro   31   caixa [-26, -10, -50, 0]
    ; dur  15  flags 1  dx   20  dy    0  quadro   31   caixa [-26, -10, -50, 0]
    ; dur   8  flags 1  dx   14  dy    0  quadro   30   caixa [-20, -4, -50, 0]
    ; dur   8  flags 1  dx   17  dy    0  quadro   29   caixa [-23, -7, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E
    dc.b    $04,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$1C
    dc.b    $04,$01,$00,$11,$00,$00,$E9,$F9,$CE,$00,$00,$1D
    dc.b    $04,$01,$00,$0E,$00,$00,$EC,$FC,$CE,$00,$00,$1E
    dc.b    $01,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$1F
    dc.b    $0F,$01,$00,$14,$00,$00,$E6,$F6,$CE,$00,$00,$1F
    dc.b    $08,$01,$00,$0E,$00,$00,$EC,$FC,$CE,$00,$00,$1E
    dc.b    $08,$01,$00,$11,$00,$00,$E9,$F9,$CE,$00,$00,$1D
    dc.w    $FFFF,$0104,$0001,$0020,$D800               ; 0E478

script_0E482:                    ; 0E482  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   16  dy    0  quadro   42   caixa [0, 0, 0, 0]
    ; dur  12  flags 1  dx    8  dy    0  quadro   38   caixa [0, 0, 0, 0]
    ; dur  12  flags 1  dx   -1  dy    0  quadro   39   caixa [0, 0, 0, 0]
    ; dur  24  flags 1  dx   -1  dy    0  quadro   40   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro   41   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx   16  dy    0  quadro   42   caixa [0, 0, 0, 0]
    dc.b    $1E,$01,$00,$10,$00,$00,$00,$00,$00,$00,$00,$2A
    dc.b    $0C,$01,$00,$08,$00,$00,$00,$00,$00,$00,$00,$26
    dc.b    $0C,$01,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$27
    dc.b    $18,$01,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$28
    dc.b    $08,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$29
    dc.b    $08,$01,$00,$10,$00,$00,$00,$00,$00,$00,$00,$2A
    dc.w    $FFFF,$0508,$0006,$F01A,$C4DC               ; 0E4CC

script_0E4D6:                    ; 0E4D6  script de 12 bytes por passo, 10 passos
    dc.w    10
    ; dur   4  flags 1  dx    0  dy    0  quadro   14   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx    3  dy    0  quadro   54   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx   10  dy    0  quadro   55   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx   28  dy    0  quadro   56   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx   29  dy    0  quadro   57   caixa [-6, 10, -50, 0]
    ; dur   6  flags 0  dx   29  dy    0  quadro   58   caixa [-6, 10, -50, 0]
    ; dur   1  flags 0  dx   40  dy    0  quadro   59   caixa [-22, -6, -50, 0]
    ; dur   5  flags 0  dx   40  dy    0  quadro   59   caixa [-22, -6, -50, 0]
    ; dur  10  flags 0  dx   40  dy    0  quadro   59   caixa [-22, -6, -50, 0]
    ; dur   8  flags 0  dx   21  dy   -1  quadro   60   caixa [-21, -5, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$0E
    dc.b    $06,$00,$00,$03,$00,$00,$FA,$0A,$CE,$00,$00,$36
    dc.b    $06,$00,$00,$0A,$00,$00,$FA,$0A,$CE,$00,$00,$37
    dc.b    $06,$00,$00,$1C,$00,$00,$FA,$0A,$CE,$00,$00,$38
    dc.b    $06,$00,$00,$1D,$00,$00,$FA,$0A,$CE,$00,$00,$39
    dc.b    $06,$00,$00,$1D,$00,$00,$FA,$0A,$CE,$00,$00,$3A
    dc.b    $01,$00,$00,$28,$00,$00,$EA,$FA,$CE,$00,$00,$3B
    dc.b    $05,$00,$00,$28,$00,$00,$EA,$FA,$CE,$00,$00,$3B
    dc.b    $0A,$00,$00,$28,$00,$00,$EA,$FA,$CE,$00,$00,$3B
    dc.b    $08,$00,$00,$15,$FF,$FF,$EB,$FB,$CE,$00,$00,$3C
    dc.w    $8000,$0000,$0056,$09CB,$0057,$E9C7,$0058,$FAC4; 0E550
    dc.w    $0059,$FFC0,$005A,$EDBF,$005B,$03D6,$005B,$03D6; 0E560
    dc.w    $8000,$0000,$8000,$0000,$0504,$0000,$0010,$D0F0; 0E570

script_0E580:                    ; 0E580  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro   49   caixa [-6, 10, -50, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$31
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E58E

script_0E598:                    ; 0E598  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    1  dy    0  quadro   43   caixa [-6, 10, -50, 0]
    ; dur   4  flags 1  dx    1  dy    0  quadro   44   caixa [-6, 10, -50, 0]
    ; dur  60  flags 1  dx   -4  dy    6  quadro   45   caixa [-6, 10, -50, 0]
    ; dur  60  flags 1  dx    8  dy    0  quadro   46   caixa [-6, 10, -50, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro   43   caixa [-6, 10, -50, 0]
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$00,$2B
    dc.b    $04,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$00,$2C
    dc.b    $3C,$01,$FF,$FC,$00,$06,$FA,$0A,$CE,$00,$00,$2D
    dc.b    $3C,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$00,$2E
    dc.b    $08,$01,$00,$01,$00,$00,$FA,$0A,$CE,$00,$00,$2B
    dc.w    $FFFF,$0506,$0002,$0024,$BA00               ; 0E5D6

script_0E5E0:                    ; 0E5E0  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 1  dx   14  dy   -7  quadro   47   caixa [-6, 10, -50, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro   46   caixa [-6, 10, -50, 0]
    ; dur   4  flags 1  dx   14  dy   -7  quadro   47   caixa [-6, 10, -50, 0]
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$00,$2F
    dc.b    $04,$01,$00,$08,$00,$00,$FA,$0A,$CE,$00,$00,$2E
    dc.b    $04,$01,$00,$0E,$FF,$F9,$FA,$0A,$CE,$00,$00,$2F
    dc.w    $8000,$0000,$805C,$EFCE,$805D,$11FE,$0510,$0000; 0E606
    dc.w    $0810,$E200                                 ; 0E616

script_0E61A:                    ; 0E61A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy    0  quadro   48   caixa [-6, 10, -50, 0]
    dc.b    $FF,$01,$00,$00,$00,$00,$FA,$0A,$CE,$00,$00,$30
    dc.w    $8000,$0000,$0000,$00FF,$0000,$0000         ; 0E628

script_0E634:                    ; 0E634  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    3  dy    0  quadro   51   caixa [-9, 7, -50, 0]
    ; dur   4  flags 1  dx   -1  dy    0  quadro   50   caixa [-5, 11, -50, 0]
    ; dur   8  flags 1  dx   -1  dy    0  quadro   50   caixa [-5, 11, -50, 0]
    dc.b    $3C,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$33
    dc.b    $04,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$32
    dc.b    $08,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$32
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E65A

script_0E664:                    ; 0E664  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx    9  dy    0  quadro   52   caixa [-15, 1, -40, 0]
    ; dur   8  flags 1  dx   -1  dy    0  quadro   50   caixa [-5, 11, -50, 0]
    ; dur   4  flags 1  dx    3  dy    0  quadro   51   caixa [-9, 7, -50, 0]
    dc.b    $3C,$01,$00,$09,$00,$00,$F1,$01,$D8,$00,$00,$34
    dc.b    $08,$01,$FF,$FF,$00,$00,$FB,$0B,$CE,$00,$00,$32
    dc.b    $04,$01,$00,$03,$00,$00,$F7,$07,$CE,$00,$00,$33
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E68A

script_0E694:                    ; 0E694  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    9  dy    0  quadro   52   caixa [-15, 1, -40, 0]
    ; dur   8  flags 1  dx   10  dy    0  quadro   53   caixa [-16, 0, -40, 0]
    dc.b    $3C,$01,$00,$09,$00,$00,$F1,$01,$D8,$00,$00,$34
    dc.b    $08,$01,$00,$0A,$00,$00,$F0,$00,$D8,$00,$00,$35
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E6AE

script_0E6B8:                    ; 0E6B8  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx  -20  dy    4  quadro   65   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro   50   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro   71   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -20  dy    0  quadro   72   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -20  dy    0  quadro   72   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$32
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$47
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$00,$48
    dc.b    $FF,$01,$FF,$EC,$00,$00,$00,$00,$00,$00,$00,$48
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E6F6

script_0E700:                    ; 0E700  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx  -33  dy    0  quadro   52   caixa [0, 0, 0, 0]
    ; dur  12  flags 0  dx   -2  dy  -10  quadro   61   caixa [0, 0, 0, 0]
    ; dur  24  flags 0  dx    4  dy   -2  quadro   62   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx  -12  dy   -2  quadro   63   caixa [0, 0, 0, 0]
    ; dur   1  flags 0  dx  -32  dy  -48  quadro   64   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx   32  dy    0  quadro   64   caixa [0, 0, 0, 0]
    ; dur 255  flags 0  dx   32  dy    0  quadro   64   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$DF,$00,$00,$00,$00,$00,$00,$00,$34
    dc.b    $0C,$00,$FF,$FE,$FF,$F6,$00,$00,$00,$00,$00,$3D
    dc.b    $18,$00,$00,$04,$FF,$FE,$00,$00,$00,$00,$00,$3E
    dc.b    $08,$00,$FF,$F4,$FF,$FE,$00,$00,$00,$00,$00,$3F
    dc.b    $01,$00,$FF,$E0,$FF,$D0,$00,$00,$00,$00,$00,$40
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$00,$40
    dc.b    $FF,$00,$00,$20,$00,$00,$00,$00,$00,$00,$00,$40
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E756

script_0E760:                    ; 0E760  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   6  flags 1  dx  -16  dy    0  quadro   50   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx  -16  dy    0  quadro   50   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx  -16  dy  -40  quadro   51   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx  -24  dy  -64  quadro   62   caixa [0, 0, 0, 0]
    ; dur  10  flags 1  dx    0  dy   40  quadro   62   caixa [0, 0, 0, 0]
    ; dur  10  flags 1  dx   -8  dy   48  quadro   63   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx  -32  dy    0  quadro   64   caixa [0, 0, 0, 0]
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$32
    dc.b    $06,$01,$FF,$F0,$00,$00,$00,$00,$00,$00,$00,$32
    dc.b    $06,$01,$FF,$F0,$FF,$D8,$00,$00,$00,$00,$00,$33
    dc.b    $01,$01,$FF,$E8,$FF,$C0,$00,$00,$00,$00,$00,$3E
    dc.b    $0A,$01,$00,$00,$00,$28,$00,$00,$00,$00,$00,$3E
    dc.b    $0A,$01,$FF,$F8,$00,$30,$00,$00,$00,$00,$00,$3F
    dc.b    $FF,$01,$FF,$E0,$00,$00,$00,$00,$00,$00,$00,$40
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E7B6

script_0E7C0:                    ; 0E7C0  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   7  flags 1  dx    0  dy    0  quadro   53   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    0  dy    0  quadro   53   caixa [0, 0, 0, 0]
    dc.b    $07,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$35
    dc.b    $01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$35
    dc.w    $FFFF                                       ; 0E7DA

script_0E7DC:                    ; 0E7DC  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  12  flags 1  dx  -20  dy    4  quadro   65   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro   71   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro   71   caixa [0, 0, 0, 0]
    dc.b    $0C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$47
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$47
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E802

script_0E80C:                    ; 0E80C  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    4  quadro   67   caixa [0, 0, 0, 0]
    ; dur  60  flags 1  dx  -20  dy    4  quadro   65   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    4  quadro   66   caixa [0, 0, 0, 0]
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$43
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$42
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E832

script_0E83C:                    ; 0E83C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx  -20  dy    4  quadro   65   caixa [0, 0, 0, 0]
    dc.b    $3C,$01,$FF,$EC,$00,$04,$00,$00,$00,$00,$00,$41
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 0E84A

script_0E854:                    ; 0E854  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx    0  dy    4  quadro   67   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  830   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    4  quadro   66   caixa [0, 0, 0, 0]
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$43
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$03,$3E
    dc.b    $08,$01,$00,$00,$00,$04,$00,$00,$00,$00,$00,$42
    dc.w    $FFFF,$4E71,$4E71                           ; 0E87A
