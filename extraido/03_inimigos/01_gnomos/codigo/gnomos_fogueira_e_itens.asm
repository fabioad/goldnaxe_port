; ====================================================================================================
; Golden Axe (Sega System 16B) - Gnomos ladroes, fogueira do acampamento, frascos e comida
; ROM do 68000: $17B88 a $18B27
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_objeto_17B88:
    subq.w  #$1, $ed5a.w                            ; 17B88  5378ed5a  inimigos_vivos
    move.b  #$6c, $b(a6)                            ; 17B8C  1d7c006c000b  paleta
    move.w  #$8000, $0(a6)                          ; 17B92  3d7c80000000  flags
    lea.l   $17be6(pc), a0                          ; 17B98  41fa004c  fogueira
    move.l  a0, $2(a6)                              ; 17B9C  2d480002  manipulador
    lea.l   $18aa6(pc), a0                          ; 17BA0  41fa0f04  script_18AA6
    move.l  a0, $28(a6)                             ; 17BA4  2d480028  script
    move.w  #$f808, $52(a6)                         ; 17BA8  3d7cf8080052
    subq.w  #$4, $14(a6)                            ; 17BAE  596e0014  z
    move.b  #$1, $24(a6)                            ; 17BB2  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 17BB8  1d7c00ff0071
    move.b  #$ff, $7b(a6)                           ; 17BBE  1d7c00ff007b  vulnerabilidade
    move.b  #$0, $73(a6)                            ; 17BC4  1d7c00000073  golpes_que_da
    move.b  #$20, $72(a6)                           ; 17BCA  1d7c00200072  golpes_que_recebe
    jsr     sub_0C0DA                               ; 17BD0  4eb90000c0da
    move.w  d6, $14(a6)                             ; 17BD6  3d460014  z
    jsr     sub_0C174                               ; 17BDA  4eb90000c174
    jmp     aloca_paleta                            ; 17BE0  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
fogueira:
    jsr     restaura_posicao                        ; 17BE6  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     script_com_caixa_salvando               ; 17BEC  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 17BF2  4ef9000041fa

; --------------------------------------------------------------------------------
sub_17BF8:
    bsr.w   sub_17E78                               ; 17BF8  6100027e
    move.b  d6, $22(a5)                             ; 17BFC  1b460022
    move.w  #$8000, $0(a5)                          ; 17C00  3b7c80000000
    lea.l   $17c50(pc), a0                          ; 17C06  41fa0048  frasco_no_bonus
    move.l  a0, $2(a5)                              ; 17C0A  2b480002
    lea.l   $1870a(pc), a0                          ; 17C0E  41fa0afa  script_1870A
    move.b  #$4a, $b(a5)                            ; 17C12  1b7c004a000b
    move.l  a0, $28(a5)                             ; 17C18  2b480028
    move.w  $2c(a4), $2c(a5)                        ; 17C1C  3b6c002c002c
    add.w   d7, $2c(a5)                             ; 17C22  df6d002c
    move.w  $30(a4), d0                             ; 17C26  302c0030
    addq.w  #$4, d0                                 ; 17C2A  5840
    move.w  d0, $30(a5)                             ; 17C2C  3b400030
    move.w  $34(a4), $34(a5)                        ; 17C30  3b6c00340034
    clr.w   $26(a5)                                 ; 17C36  426d0026
    move.w  a6, $38(a5)                             ; 17C3A  3b4e0038
    move.l  a6, -(a7)                               ; 17C3E  2f0e
    movea.l a5, a6                                  ; 17C40  2c4d
    jsr     aloca_paleta                            ; 17C42  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 17C48  2c5f
    lea.l   $80(a5), a5                             ; 17C4A  4bed0080
    rts                                             ; 17C4E  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
frasco_no_bonus:
    jsr     restaura_posicao                        ; 17C50  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    movea.w $38(a6), a5                             ; 17C56  3a6e0038  registro_de_ia
    move.b  #$f0, d0                                ; 17C5A  103c00f0
    tst.b   $22(a6)                                 ; 17C5E  4a2e0022  estado
    beq.b   loc_17C68                               ; 17C62  6704
    move.b  #$ff, d0                                ; 17C64  103c00ff
loc_17C68:
    cmp.b   $3f(a5), d0                             ; 17C68  b02d003f
    beq.w   loc_17EC6                               ; 17C6C  67000258
    jsr     script_com_caixa_salvando               ; 17C70  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 17C76  4ef9000041fa

; --------------------------------------------------------------------------------
cria_objeto_17C7C:
    move.b  #$0, $65(a6)                            ; 17C7C  1d7c00000065
    move.b  #$3d, $b(a6)                            ; 17C82  1d7c003d000b  paleta
    bsr.w   sub_17D30                               ; 17C88  610000a6
    move.b  #$0, $3f(a6)                            ; 17C8C  1d7c0000003f  variante
    lea.l   $dc00.w, a5                             ; 17C92  4bf8dc00
    cmpi.b  #$1, $ec28.w                            ; 17C96  0c380001ec28
    bne.b   loc_17CCA                               ; 17C9C  662c
    tst.b   $e030.w                                 ; 17C9E  4a38e030  nivel_da_magia
    beq.b   loc_17CCA                               ; 17CA2  6726
    lea.l   $c000.w, a4                             ; 17CA4  49f8c000  objetos
    moveq   #$0, d6                                 ; 17CA8  7c00
    moveq   #$e4, d7                                ; 17CAA  7ee4
    cmpi.b  #$2, $e030.w                            ; 17CAC  0c380002e030  nivel_da_magia
    bcc.b   loc_17CB6                               ; 17CB2  6402
    moveq   #$ea, d7                                ; 17CB4  7eea
loc_17CB6:
    bsr.w   sub_17BF8                               ; 17CB6  6100ff40
    cmpi.b  #$2, $e030.w                            ; 17CBA  0c380002e030  nivel_da_magia
    bcs.b   loc_17CCA                               ; 17CC0  6508
    moveq   #$0, d6                                 ; 17CC2  7c00
    moveq   #$f0, d7                                ; 17CC4  7ef0
    bsr.w   sub_17BF8                               ; 17CC6  6100ff30
loc_17CCA:
    cmpi.b  #$1, $ec29.w                            ; 17CCA  0c380001ec29
    bne.b   loc_17CFE                               ; 17CD0  662c
    tst.b   $e0b0.w                                 ; 17CD2  4a38e0b0
    beq.b   loc_17CFE                               ; 17CD6  6726
    lea.l   $c200.w, a4                             ; 17CD8  49f8c200  objeto_jogador2
    moveq   #$1, d6                                 ; 17CDC  7c01
    moveq   #$e6, d7                                ; 17CDE  7ee6
    cmpi.b  #$2, $e0b0.w                            ; 17CE0  0c380002e0b0
    bcc.b   loc_17CEA                               ; 17CE6  6402
    moveq   #$ec, d7                                ; 17CE8  7eec
loc_17CEA:
    bsr.w   sub_17BF8                               ; 17CEA  6100ff0c
    cmpi.b  #$2, $e0b0.w                            ; 17CEE  0c380002e0b0
    bcs.b   loc_17CFE                               ; 17CF4  6508
    moveq   #$1, d6                                 ; 17CF6  7c01
    moveq   #$f2, d7                                ; 17CF8  7ef2
    bsr.w   sub_17BF8                               ; 17CFA  6100fefc
loc_17CFE:
    rts                                             ; 17CFE  4e75

; --------------------------------------------------------------------------------
cria_objeto_17D00:
    move.b  #$1, $65(a6)                            ; 17D00  1d7c00010065
    move.b  #$3c, $b(a6)                            ; 17D06  1d7c003c000b  paleta
    bra.b   sub_17D30                               ; 17D0C  6022

; --------------------------------------------------------------------------------
cria_objeto_17D0E:
    move.b  #$0, $65(a6)                            ; 17D0E  1d7c00000065
    move.b  #$3d, $b(a6)                            ; 17D14  1d7c003d000b  paleta
    bsr.b   sub_17D30                               ; 17D1A  6114
    move.b  #$1, $3c(a6)                            ; 17D1C  1d7c0001003c
    rts                                             ; 17D22  4e75

; --------------------------------------------------------------------------------
cria_objeto_17D24:
    move.b  #$0, $65(a6)                            ; 17D24  1d7c00000065
    move.b  #$3d, $b(a6)                            ; 17D2A  1d7c003d000b  paleta

; --------------------------------------------------------------------------------
sub_17D30:
    clr.b   $3c(a6)                                 ; 17D30  422e003c
    move.w  #$8019, $0(a6)                          ; 17D34  3d7c80190000  flags
    move.w  $74(a6), d0                             ; 17D3A  302e0074  parametro_de_aparicao
    move.w  d0, d1                                  ; 17D3E  3200
    andi.w  #$f000, d0                              ; 17D40  0240f000
    rol.w   #$4, d0                                 ; 17D44  e958
    move.b  d0, $70(a6)                             ; 17D46  1d400070  energia
    andi.w  #$fff, d1                               ; 17D4A  02410fff
    move.w  d1, $26(a6)                             ; 17D4E  3d410026  temporizador
    move.b  #$ff, $3f(a6)                           ; 17D52  1d7c00ff003f  variante
    lea.l   $18014(pc), a0                          ; 17D58  41fa02ba  gnomo
    move.l  a0, $2(a6)                              ; 17D5C  2d480002  manipulador
    lea.l   $1873a(pc), a0                          ; 17D60  41fa09d8  script_1873A
    move.l  a0, $28(a6)                             ; 17D64  2d480028  script
    move.w  #$f808, $52(a6)                         ; 17D68  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 17D6E  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 17D74  1d7c00ff0071
    move.b  #$2, $7b(a6)                            ; 17D7A  1d7c0002007b  vulnerabilidade
    move.b  #$0, $73(a6)                            ; 17D80  1d7c00000073  golpes_que_da
    move.b  #$20, $72(a6)                           ; 17D86  1d7c00200072  golpes_que_recebe
    jsr     sub_0C174                               ; 17D8C  4eb90000c174
    jsr     aloca_paleta                            ; 17D92  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$43, d0                                ; 17D98  7043
    jmp     toca_som                                ; 17D9A  4ef900003616

; --------------------------------------------------------------------------------
sub_17DA0:
    lea.l   $dc00.w, a5                             ; 17DA0  4bf8dc00
    move.w  #$7, d0                                 ; 17DA4  303c0007
loc_17DA8:
    tst.b   $0(a5)                                  ; 17DA8  4a2d0000
    beq.b   loc_17DBC                               ; 17DAC  670e
    lea.l   $80(a5), a5                             ; 17DAE  4bed0080
    dbra    d0, loc_17DA8                           ; 17DB2  51c8fff4
    move.w  #$0, ccr                                ; 17DB6  44fc0000
    rts                                             ; 17DBA  4e75
loc_17DBC:
    bsr.w   sub_17E78                               ; 17DBC  610000ba
    move.w  #$8000, $0(a5)                          ; 17DC0  3b7c80000000
    lea.l   $17e9c(pc), a0                          ; 17DC6  41fa00d4  frasco_ou_comida
    move.l  a0, $2(a5)                              ; 17DCA  2b480002
    lea.l   $1870a(pc), a0                          ; 17DCE  41fa093a  script_1870A
    move.b  #$4a, $b(a5)                            ; 17DD2  1b7c004a000b
    clr.b   $65(a5)                                 ; 17DD8  422d0065
    tst.b   $65(a6)                                 ; 17DDC  4a2e0065
    beq.b   loc_17DF2                               ; 17DE0  6710
    lea.l   $18722(pc), a0                          ; 17DE2  41fa093e  script_18722
    move.b  #$7f, $b(a5)                            ; 17DE6  1b7c007f000b
    move.b  #$1, $65(a5)                            ; 17DEC  1b7c00010065
loc_17DF2:
    move.l  a0, $28(a5)                             ; 17DF2  2b480028
    move.w  $10(a6), $2c(a5)                        ; 17DF6  3b6e0010002c  x
    move.w  $14(a6), $30(a5)                        ; 17DFC  3b6e00140030  z
    move.w  $18(a6), d0                             ; 17E02  302e0018  y
    subi.w  #$30, d0                                ; 17E06  04400030
    move.w  d0, $34(a5)                             ; 17E0A  3b400034
    clr.w   $26(a5)                                 ; 17E0E  426d0026
    move.w  #$fc04, $52(a5)                         ; 17E12  3b7cfc040052
    move.w  #$ff80, d0                              ; 17E18  303cff80
    btst.b  #$7, $c(a6)                             ; 17E1C  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_17E26                               ; 17E22  6602
    neg.w   d0                                      ; 17E24  4440
loc_17E26:
    move.w  d0, $40(a5)                             ; 17E26  3b400040
    move.w  d0, $44(a5)                             ; 17E2A  3b400044
    move.w  #$40, $46(a5)                           ; 17E2E  3b7c00400046
    move.w  #$20, $4a(a5)                           ; 17E34  3b7c0020004a
    move.w  #$80, $42(a5)                           ; 17E3A  3b7c00800042
    move.w  #$80, $48(a5)                           ; 17E40  3b7c00800048
    move.w  #$fa00, $4c(a5)                         ; 17E46  3b7cfa00004c
    move.w  #$f800, $74(a5)                         ; 17E4C  3b7cf8000074
    bset.b  #$3, $0(a5)                             ; 17E52  08ed00030000
    move.b  #$5, $25(a5)                            ; 17E58  1b7c00050025
    move.l  a6, -(a7)                               ; 17E5E  2f0e
    movea.l a5, a6                                  ; 17E60  2c4d
    jsr     aloca_paleta                            ; 17E62  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$a3, d0                                ; 17E68  70a3
    jsr     toca_som                                ; 17E6A  4eb900003616  Poe o comando D0 na fila $EC40.
    movea.l (a7)+, a6                               ; 17E70  2c5f
    move.w  #$1, ccr                                ; 17E72  44fc0001
    rts                                             ; 17E76  4e75

; --------------------------------------------------------------------------------
sub_17E78:
    movea.l a5, a0                                  ; 17E78  204d
    move.w  #$1f, d0                                ; 17E7A  303c001f
    moveq   #$0, d1                                 ; 17E7E  7200
    move.b  $8(a5), d2                              ; 17E80  142d0008
loc_17E84:
    move.l  d1, (a0)+                               ; 17E84  20c1
    dbra    d0, loc_17E84                           ; 17E86  51c8fffc
    move.b  d2, $8(a5)                              ; 17E8A  1b420008
    move.b  #$2, $9(a5)                             ; 17E8E  1b7c00020009
    move.b  #$1, $d(a5)                             ; 17E94  1b7c0001000d
    rts                                             ; 17E9A  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
frasco_ou_comida:
    jsr     restaura_posicao                        ; 17E9C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.w   $4c(a6)                                 ; 17EA2  4a6e004c  vel_y
    bmi.b   loc_17EAE                               ; 17EA6  6b06
    move.w  #$1, $26(a6)                            ; 17EA8  3d7c00010026  temporizador
loc_17EAE:
    bclr.b  #$7, $d(a6)                             ; 17EAE  08ae0007000d
    btst.b  #$3, $0(a6)                             ; 17EB4  082e00030000  flags
    bne.b   loc_17EDA                               ; 17EBA  661e
    move.w  $ed32.w, d0                             ; 17EBC  3038ed32  camera_x
    cmp.w   $10(a6), d0                             ; 17EC0  b06e0010  x
    bcs.b   loc_17EDA                               ; 17EC4  6514
loc_17EC6:
    clr.b   $7b(a6)                                 ; 17EC6  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 17ECA  426e0000  flags
    jsr     libera_paleta                           ; 17ECE  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 17ED4  4ef900004400
loc_17EDA:
    btst.b  #$4, $58(a6)                            ; 17EDA  082e00040058  colisao
    beq.b   loc_17F18                               ; 17EE0  6736
    tst.b   $25(a6)                                 ; 17EE2  4a2e0025
    beq.b   loc_17F18                               ; 17EE6  6730
    move.w  $74(a6), d0                             ; 17EE8  302e0074  parametro_de_aparicao
    asr.w   #$1, d0                                 ; 17EEC  e240
    move.w  d0, $4c(a6)                             ; 17EEE  3d40004c  vel_y
    move.w  d0, $74(a6)                             ; 17EF2  3d400074  parametro_de_aparicao
    bclr.b  #$4, $58(a6)                            ; 17EF6  08ae00040058  colisao
    subq.b  #$1, $25(a6)                            ; 17EFC  532e0025
    bne.b   loc_17F18                               ; 17F00  6616
    moveq   #$0, d0                                 ; 17F02  7000
    move.w  d0, $40(a6)                             ; 17F04  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 17F08  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 17F0C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 17F10  3d40004a  alvo_vel_z
    move.w  d0, $4c(a6)                             ; 17F14  3d40004c  vel_y
loc_17F18:
    tst.w   $26(a6)                                 ; 17F18  4a6e0026  temporizador
    beq.b   loc_17F62                               ; 17F1C  6744
    btst.b  #$0, $ec28.w                            ; 17F1E  08380000ec28
    beq.b   loc_17F40                               ; 17F24  671a
    lea.l   $c000.w, a0                             ; 17F26  41f8c000  objetos
    tst.b   $7b(a0)                                 ; 17F2A  4a28007b
    bmi.b   loc_17F40                               ; 17F2E  6b10
    bsr.b   sub_17F8C                               ; 17F30  615a
    bcc.b   loc_17F40                               ; 17F32  640c
    moveq   #$a4, d0                                ; 17F34  70a4
    jsr     toca_som                                ; 17F36  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_17EC6                               ; 17F3C  6000ff88
loc_17F40:
    btst.b  #$0, $ec29.w                            ; 17F40  08380000ec29
    beq.b   loc_17F62                               ; 17F46  671a
    lea.l   $c200.w, a0                             ; 17F48  41f8c200  objeto_jogador2
    tst.b   $7b(a0)                                 ; 17F4C  4a28007b
    bmi.b   loc_17F62                               ; 17F50  6b10
    bsr.b   sub_17F8C                               ; 17F52  6138
    bcc.b   loc_17F62                               ; 17F54  640c
    moveq   #$a4, d0                                ; 17F56  70a4
    jsr     toca_som                                ; 17F58  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_17EC6                               ; 17F5E  6000ff66
loc_17F62:
    jsr     acelera_x                               ; 17F62  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 17F68  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 17F6E  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 17F74  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 17F7A  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 17F80  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 17F86  4ef9000041fa

; --------------------------------------------------------------------------------
sub_17F8C:
    movea.w $38(a0), a1                             ; 17F8C  32680038
    move.w  $2c(a0), d0                             ; 17F90  3028002c
    subi.w  #$10, d0                                ; 17F94  04400010
    cmp.w   $2c(a6), d0                             ; 17F98  b06e002c  x_base
    bcc.b   loc_1800E                               ; 17F9C  6470
    addi.w  #$20, d0                                ; 17F9E  06400020
    cmp.w   $2c(a6), d0                             ; 17FA2  b06e002c  x_base
    bcs.b   loc_1800E                               ; 17FA6  6566
    move.w  $30(a0), d0                             ; 17FA8  30280030
    subq.w  #$6, d0                                 ; 17FAC  5d40
    cmp.w   $30(a6), d0                             ; 17FAE  b06e0030  z_base
    bcc.b   loc_1800E                               ; 17FB2  645a
    addi.w  #$c, d0                                 ; 17FB4  0640000c
    cmp.w   $30(a6), d0                             ; 17FB8  b06e0030  z_base
    bcs.b   loc_1800E                               ; 17FBC  6550
    move.w  $34(a0), d0                             ; 17FBE  30280034
    cmp.w   $34(a6), d0                             ; 17FC2  b06e0034  y_base
    bcs.b   loc_1800E                               ; 17FC6  6546
    subi.w  #$40, d0                                ; 17FC8  04400040
    cmp.w   $34(a6), d0                             ; 17FCC  b06e0034  y_base
    bcc.b   loc_1800E                               ; 17FD0  643c
    tst.b   $65(a6)                                 ; 17FD2  4a2e0065
    beq.b   loc_17FF4                               ; 17FD6  671c
    move.b  #$e, $33(a1)                            ; 17FD8  137c000e0033
    addi.b  #$10, $70(a0)                           ; 17FDE  062800100070
    move.b  $ec9e.w, d0                             ; 17FE4  1038ec9e
    cmp.b   $70(a0), d0                             ; 17FE8  b0280070
    bcc.b   loc_18008                               ; 17FEC  641a
    move.b  d0, $70(a0)                             ; 17FEE  11400070
    bra.b   loc_18008                               ; 17FF2  6014
loc_17FF4:
    move.b  $30(a1), d0                             ; 17FF4  10290030
    cmp.b   $31(a1), d0                             ; 17FF8  b0290031
    bcc.b   loc_18008                               ; 17FFC  640a
    addq.b  #$1, $30(a1)                            ; 17FFE  52290030
    move.b  #$e, $32(a1)                            ; 18002  137c000e0032
loc_18008:
    move.w  #$1, ccr                                ; 18008  44fc0001
    rts                                             ; 1800C  4e75
loc_1800E:
    move.w  #$0, ccr                                ; 1800E  44fc0000
    rts                                             ; 18012  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
gnomo:
    tst.b   $eccc.w                                 ; 18014  4a38eccc
    beq.b   loc_18020                               ; 18018  6706
    jmp     sub_0A83A                               ; 1801A  4ef90000a83a
loc_18020:
    tst.b   $ec9f.w                                 ; 18020  4a38ec9f  magia_em_curso
    beq.b   loc_1802C                               ; 18024  6706
    jmp     sub_0A8A0                               ; 18026  4ef90000a8a0
loc_1802C:
    jsr     restaura_posicao                        ; 1802C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 18032  08ae0007000d
    tst.b   $79(a6)                                 ; 18038  4a2e0079  golpe_recebido
    beq.b   loc_18048                               ; 1803C  670a
    tst.b   $70(a6)                                 ; 1803E  4a2e0070  energia
    beq.b   loc_18048                               ; 18042  6704
    bsr.w   gnomo_estado_06                         ; 18044  610003ee
loc_18048:
    btst.b  #$3, $0(a6)                             ; 18048  082e00030000  flags
    bne.b   loc_18080                               ; 1804E  6630
    cmpi.b  #$d, $22(a6)                            ; 18050  0c2e000d0022  estado
    beq.b   loc_18068                               ; 18056  6710
    cmpi.w  #$1500, $54(a6)                         ; 18058  0c6e15000054  altura_do_chao
    bcs.b   loc_18080                               ; 1805E  6520
    cmpi.w  #$1400, $18(a6)                         ; 18060  0c6e14000018  y
    bcs.b   loc_18080                               ; 18066  6518
loc_18068:
    subq.w  #$1, $ed5a.w                            ; 18068  5378ed5a  inimigos_vivos
    clr.b   $7b(a6)                                 ; 1806C  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 18070  426e0000  flags
    jsr     libera_paleta                           ; 18074  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 1807A  4ef900004400
loc_18080:
    subq.w  #$1, $26(a6)                            ; 18080  536e0026  temporizador
    bcc.b   loc_1808A                               ; 18084  6404
    addq.w  #$1, $26(a6)                            ; 18086  526e0026  temporizador
loc_1808A:
    moveq   #$0, d6                                 ; 1808A  7c00
    moveq   #$0, d7                                 ; 1808C  7e00
    movea.w $38(a6), a4                             ; 1808E  386e0038  registro_de_ia
    lea.l   $18696(pc), a0                          ; 18092  41fa0602  tabela_de_estados_gnomo
    moveq   #$0, d0                                 ; 18096  7000
    move.b  $22(a6), d0                             ; 18098  102e0022  estado
    add.w   d0, d0                                  ; 1809C  d040
    add.w   d0, d0                                  ; 1809E  d040
    movea.l (a0, d0.w), a0                          ; 180A0  20700000
    jmp     (a0)                                    ; 180A4  4ed0
loc_180A6:
    tst.w   $26(a6)                                 ; 180A6  4a6e0026  temporizador
    beq.w   loc_18520                               ; 180AA  67000474
    tst.b   $70(a6)                                 ; 180AE  4a2e0070  energia
    beq.w   loc_18520                               ; 180B2  6700046c
    move.b  #$2, $7b(a6)                            ; 180B6  1d7c0002007b  vulnerabilidade
    move.b  #$0, $22(a6)                            ; 180BC  1d7c00000022  estado
    lea.l   $1873a(pc), a0                          ; 180C2  41fa0676  script_1873A
    move.l  a0, $28(a6)                             ; 180C6  2d480028  script
    clr.b   $23(a6)                                 ; 180CA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 180CE  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 180D4  7000
    move.w  d0, $40(a6)                             ; 180D6  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 180DA  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 180DE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 180E2  3d40004a  alvo_vel_z
    cmpi.b  #$ff, $3f(a6)                           ; 180E6  0c2effff003f  variante
    bne.b   loc_1810E                               ; 180EC  6620
    bsr.w   sub_18322                               ; 180EE  61000232
    andi.w  #$7f, d1                                ; 180F2  0241007f
    addi.w  #$10, d1                                ; 180F6  06410010
    move.b  d1, $25(a6)                             ; 180FA  1d410025
    cmpi.b  #$7f, d1                                ; 180FE  0c01007f
    bcs.b   gnomo_estado_00                         ; 18102  6556
    moveq   #$42, d0                                ; 18104  7042
    jsr     toca_som                                ; 18106  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.b   gnomo_estado_00                         ; 1810C  604c
loc_1810E:
    move.b  #$3c, $25(a6)                           ; 1810E  1d7c003c0025
    lea.l   $c000.w, a3                             ; 18114  47f8c000  objetos
    move.b  #$f0, d0                                ; 18118  103c00f0
    cmpi.b  #$80, $3f(a6)                           ; 1811C  0c2e0080003f  variante
    beq.b   loc_18132                               ; 18122  670e
    lea.l   $c200.w, a3                             ; 18124  47f8c200  objeto_jogador2
    move.b  #$ff, d0                                ; 18128  103c00ff
    move.b  #$2, $ecc0.w                            ; 1812C  11fc0002ecc0  bonus_dos_gnomos
loc_18132:
    move.b  d0, $3f(a6)                             ; 18132  1d40003f  variante
    movea.w $38(a3), a4                             ; 18136  386b0038
    tst.b   $30(a4)                                 ; 1813A  4a2c0030
    beq.b   gnomo_estado_00                         ; 1813E  671a
    addq.b  #$1, $70(a6)                            ; 18140  522e0070  energia
    subq.b  #$1, $30(a4)                            ; 18144  532c0030
    beq.b   loc_18152                               ; 18148  6708
    addq.b  #$1, $70(a6)                            ; 1814A  522e0070  energia
    subq.b  #$1, $30(a4)                            ; 1814E  532c0030
loc_18152:
    moveq   #$a3, d0                                ; 18152  70a3
    jsr     toca_som                                ; 18154  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
gnomo_estado_00:
    subq.b  #$1, $25(a6)                            ; 1815A  532e0025
    bcc.w   gnomo_estado_14                         ; 1815E  640004ae
    move.b  #$1, $22(a6)                            ; 18162  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 18168  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1816C  1d7c00010024  duracao_do_passo
    move.w  #$80, d0                                ; 18172  303c0080
    move.w  d0, $42(a6)                             ; 18176  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1817A  3d400048  acel_z
    jsr     sub_181EC                               ; 1817E  4eb9000181ec

; --------------------------------------------------------------------------------
gnomo_estado_01:
    subq.b  #$1, $25(a6)                            ; 18184  532e0025
    bcs.w   loc_180A6                               ; 18188  6500ff1c
    move.b  $58(a6), d0                             ; 1818C  102e0058  colisao
    andi.w  #$c0, d0                                ; 18190  024000c0
    beq.b   loc_181A0                               ; 18194  670a
    cmpi.w  #$41, $66(a6)                           ; 18196  0c6e00410066  altura_do_degrau
    bcs.w   loc_18346                               ; 1819C  650001a8
loc_181A0:
    tst.b   $3c(a6)                                 ; 181A0  4a2e003c
    beq.w   gnomo_estado_14                         ; 181A4  67000468
    cmpi.b  #$1, $ec28.w                            ; 181A8  0c380001ec28
    bne.b   loc_181CA                               ; 181AE  661a
    move.w  $c030.w, d0                             ; 181B0  3038c030
    sub.w   $30(a6), d0                             ; 181B4  906e0030  z_base
    bcc.b   loc_181BC                               ; 181B8  6402
    neg.w   d0                                      ; 181BA  4440
loc_181BC:
    cmpi.w  #$3, d0                                 ; 181BC  0c400003
    bcc.b   loc_181CA                               ; 181C0  6408
    clr.w   $4a(a6)                                 ; 181C2  426e004a  alvo_vel_z
    bra.w   gnomo_estado_14                         ; 181C6  60000446
loc_181CA:
    cmpi.b  #$1, $ec29.w                            ; 181CA  0c380001ec29
    bne.b   loc_181E8                               ; 181D0  6616
    move.w  $c230.w, d0                             ; 181D2  3038c230
    sub.w   $30(a6), d0                             ; 181D6  906e0030  z_base
    bcc.b   loc_181DE                               ; 181DA  6402
    neg.w   d0                                      ; 181DC  4440
loc_181DE:
    cmpi.w  #$3, d0                                 ; 181DE  0c400003
    bcc.b   loc_181E8                               ; 181E2  6404
    clr.w   $4a(a6)                                 ; 181E4  426e004a  alvo_vel_z
loc_181E8:
    bra.w   gnomo_estado_14                         ; 181E8  60000424

; --------------------------------------------------------------------------------
sub_181EC:
    cmpi.b  #$ff, $3f(a6)                           ; 181EC  0c2effff003f  variante
    beq.w   loc_1829A                               ; 181F2  670000a6
    move.b  #$3c, $25(a6)                           ; 181F6  1d7c003c0025
    tst.b   $3f(a6)                                 ; 181FC  4a2e003f  variante
    beq.b   loc_1822A                               ; 18200  6728
    move.b  #$ff, $3f(a6)                           ; 18202  1d7c00ff003f  variante
    move.b  #$2, $ecc0.w                            ; 18208  11fc0002ecc0  bonus_dos_gnomos
    cmpi.b  #$1, $ec29.w                            ; 1820E  0c380001ec29
    bne.w   loc_1829A                               ; 18214  66000084
    lea.l   $c200.w, a3                             ; 18218  47f8c200  objeto_jogador2
    move.b  #$f8, $3f(a6)                           ; 1821C  1d7c00f8003f  variante
    move.b  #$1, $ecc0.w                            ; 18222  11fc0001ecc0  bonus_dos_gnomos
    bra.b   loc_1823C                               ; 18228  6012
loc_1822A:
    cmpi.b  #$1, $ec28.w                            ; 1822A  0c380001ec28
    bne.b   loc_1825C                               ; 18230  662a
    lea.l   $c000.w, a3                             ; 18232  47f8c000  objetos
    move.b  #$80, $3f(a6)                           ; 18236  1d7c0080003f  variante
loc_1823C:
    move.b  #$20, $25(a6)                           ; 1823C  1d7c00200025
    move.w  $2c(a3), d0                             ; 18242  302b002c
    sub.w   $2c(a6), d0                             ; 18246  906e002c  x_base
    lsl.w   #$3, d0                                 ; 1824A  e748
    move.w  $30(a3), d1                             ; 1824C  322b0030
    addq.w  #$2, d1                                 ; 18250  5441
    sub.w   $30(a6), d1                             ; 18252  926e0030  z_base
    lsl.w   #$3, d1                                 ; 18256  e749
    bra.w   loc_182E8                               ; 18258  6000008e
loc_1825C:
    cmpi.b  #$1, $ec29.w                            ; 1825C  0c380001ec29
    bne.b   loc_1828E                               ; 18262  662a
    move.b  #$f8, $3f(a6)                           ; 18264  1d7c00f8003f  variante
    lea.l   $c200.w, a3                             ; 1826A  47f8c200  objeto_jogador2
    move.b  #$40, $25(a6)                           ; 1826E  1d7c00400025
    move.w  $2c(a3), d0                             ; 18274  302b002c
    sub.w   $2c(a6), d0                             ; 18278  906e002c  x_base
    lsl.w   #$2, d0                                 ; 1827C  e548
    move.w  $30(a3), d1                             ; 1827E  322b0030
    addq.w  #$2, d1                                 ; 18282  5441
    sub.w   $30(a6), d1                             ; 18284  926e0030  z_base
    lsl.w   #$2, d1                                 ; 18288  e549
    bra.w   loc_182E8                               ; 1828A  6000005c
loc_1828E:
    move.b  #$ff, $3f(a6)                           ; 1828E  1d7c00ff003f  variante
    move.b  #$2, $ecc0.w                            ; 18294  11fc0002ecc0  bonus_dos_gnomos
loc_1829A:
    jsr     sub_0C0DA                               ; 1829A  4eb90000c0da
    move.w  $ed32.w, d1                             ; 182A0  3238ed32  camera_x
    addi.w  #$a0, d1                                ; 182A4  064100a0
    move.w  $10(a6), d2                             ; 182A8  342e0010  x
    move.w  $14(a6), d3                             ; 182AC  362e0014  z
    move.w  #$30, d0                                ; 182B0  303c0030
    cmp.w   d2, d1                                  ; 182B4  b242
    bcc.b   loc_182BA                               ; 182B6  6402
    neg.w   d0                                      ; 182B8  4440
loc_182BA:
    add.w   d2, d0                                  ; 182BA  d042
    bsr.w   sub_18322                               ; 182BC  61000064
    move.w  (a0)+, d4                               ; 182C0  3818
    andi.w  #$f, d1                                 ; 182C2  0241000f
    andi.w  #$f, d4                                 ; 182C6  0244000f
    addi.w  #$10, d4                                ; 182CA  06440010
    move.b  d4, $25(a6)                             ; 182CE  1d440025
    cmp.w   d3, d6                                  ; 182D2  bc43
    bcc.b   loc_182D8                               ; 182D4  6402
    neg.w   d1                                      ; 182D6  4441
loc_182D8:
    add.w   d3, d1                                  ; 182D8  d243
    jsr     sub_03680                               ; 182DA  4eb900003680
    add.w   d0, d0                                  ; 182E0  d040
    add.w   d0, d0                                  ; 182E2  d040
    add.w   d1, d1                                  ; 182E4  d241
    add.w   d1, d1                                  ; 182E6  d241
loc_182E8:
    bset.b  #$7, $c(a6)                             ; 182E8  08ee0007000c  direcao(b7)/costas(b4)
    move.w  d0, $44(a6)                             ; 182EE  3d400044  alvo_vel_x
    bmi.b   loc_182FA                               ; 182F2  6b06
    bclr.b  #$7, $c(a6)                             ; 182F4  08ae0007000c  direcao(b7)/costas(b4)
loc_182FA:
    lea.l   $18842(pc), a0                          ; 182FA  41fa0546  script_18842
    tst.b   $70(a6)                                 ; 182FE  4a2e0070  energia
    bne.b   loc_18308                               ; 18302  6604
    lea.l   $188ae(pc), a0                          ; 18304  41fa05a8  script_188AE
loc_18308:
    move.w  d1, $4a(a6)                             ; 18308  3d41004a  alvo_vel_z
    bmi.b   loc_1831C                               ; 1830C  6b0e
    lea.l   $1876a(pc), a0                          ; 1830E  41fa045a  script_1876A
    tst.b   $70(a6)                                 ; 18312  4a2e0070  energia
    bne.b   loc_1831C                               ; 18316  6604
    lea.l   $187d6(pc), a0                          ; 18318  41fa04bc  script_187D6
loc_1831C:
    move.l  a0, $28(a6)                             ; 1831C  2d480028  script
    rts                                             ; 18320  4e75

; --------------------------------------------------------------------------------
sub_18322:
    lea.l   $4000.l, a0                             ; 18322  41f900004000
    moveq   #$0, d1                                 ; 18328  7200
    move.b  $ed09.w, d1                             ; 1832A  1238ed09
    add.w   $ec2a.w, d1                             ; 1832E  d278ec2a  contador_de_quadros
    add.w   d1, d1                                  ; 18332  d241
    andi.w  #$7ffe, d1                              ; 18334  02417ffe
    adda.w  d1, a0                                  ; 18338  d0c1
    move.w  (a0)+, d1                               ; 1833A  3218
    rts                                             ; 1833C  4e75

; --------------------------------------------------------------------------------
gnomo_estado_02:
    move.b  #$5, $22(a6)                            ; 1833E  1d7c00050022  estado
    bra.b   loc_1834C                               ; 18344  6006
loc_18346:
    move.b  #$4, $22(a6)                            ; 18346  1d7c00040022  estado
loc_1834C:
    lea.l   $1891a(pc), a0                          ; 1834C  41fa05cc  script_1891A
    tst.b   $70(a6)                                 ; 18350  4a2e0070  energia
    bne.b   loc_1835A                               ; 18354  6604
    lea.l   $18962(pc), a0                          ; 18356  41fa060a  script_18962
loc_1835A:
    move.l  a0, $28(a6)                             ; 1835A  2d480028  script
    move.b  #$7, $24(a6)                            ; 1835E  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 18364  7000
    move.b  d0, $23(a6)                             ; 18366  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1836A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1836E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 18372  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 18376  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1837A  3d40004a  alvo_vel_z
    move.w  #$10, $42(a6)                           ; 1837E  3d7c00100042  acel_x
    bclr.b  #$4, $58(a6)                            ; 18384  08ae00040058  colisao

; --------------------------------------------------------------------------------
gnomo_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 1838A  0c2e00010023  passo_do_script
    bcs.w   gnomo_estado_14                         ; 18390  6500027c
    bne.b   loc_183AC                               ; 18394  6616
    cmpi.b  #$1, $24(a6)                            ; 18396  0c2e00010024  duracao_do_passo
    bne.w   gnomo_estado_14                         ; 1839C  66000270
    move.w  #$fa00, $4c(a6)                         ; 183A0  3d7cfa00004c  vel_y
    bclr.b  #$4, $58(a6)                            ; 183A6  08ae00040058  colisao
loc_183AC:
    btst.b  #$4, $58(a6)                            ; 183AC  082e00040058  colisao
    bne.b   loc_183E2                               ; 183B2  662e
    move.b  #$ff, $24(a6)                           ; 183B4  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 183BA  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 183C0  4a2e004c  vel_y
    bmi.b   loc_183CC                               ; 183C4  6b06
    move.b  #$3, $23(a6)                            ; 183C6  1d7c00030023  passo_do_script
loc_183CC:
    move.w  #$ff00, d1                              ; 183CC  323cff00
    btst.b  #$7, $c(a6)                             ; 183D0  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_183DA                               ; 183D6  6602
    neg.w   d1                                      ; 183D8  4441
loc_183DA:
    move.w  d1, $44(a6)                             ; 183DA  3d410044  alvo_vel_x
    bra.w   gnomo_estado_14                         ; 183DE  6000022e
loc_183E2:
    cmpi.b  #$4, $23(a6)                            ; 183E2  0c2e00040023  passo_do_script
    beq.b   loc_1841C                               ; 183E8  6732
    move.b  #$4, $22(a6)                            ; 183EA  1d7c00040022  estado
    lea.l   $1891a(pc), a0                          ; 183F0  41fa0528  script_1891A
    tst.b   $70(a6)                                 ; 183F4  4a2e0070  energia
    bne.b   loc_183FE                               ; 183F8  6604
    lea.l   $18962(pc), a0                          ; 183FA  41fa0566  script_18962
loc_183FE:
    move.l  a0, $28(a6)                             ; 183FE  2d480028  script
    move.b  #$4, $23(a6)                            ; 18402  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 18408  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 1840E  7000
    move.w  d0, $40(a6)                             ; 18410  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 18414  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 18418  3d400044  alvo_vel_x
loc_1841C:
    cmpi.b  #$1, $24(a6)                            ; 1841C  0c2e00010024  duracao_do_passo
    bne.w   gnomo_estado_14                         ; 18422  660001ea
    cmpi.b  #$4, $22(a6)                            ; 18426  0c2e00040022  estado
    beq.w   loc_180A6                               ; 1842C  6700fc78
    bra.w   loc_18520                               ; 18430  600000ee

; --------------------------------------------------------------------------------
gnomo_estado_06:
    move.b  #$1, $eca5.w                            ; 18434  11fc0001eca5
    move.b  #$ff, $79(a6)                           ; 1843A  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 18440  1d7c000a0022  estado
    lea.l   $189aa(pc), a0                          ; 18446  41fa0562  script_189AA
    tst.b   $70(a6)                                 ; 1844A  4a2e0070  energia
    bne.b   loc_18454                               ; 1844E  6604
    lea.l   $189f2(pc), a0                          ; 18450  41fa05a0  script_189F2
loc_18454:
    move.b  $79(a6), $7b(a6)                        ; 18454  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1845A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1845E  2d480028  script
    moveq   #$44, d0                                ; 18462  7044
    jsr     toca_som                                ; 18464  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 1846A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1846E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 18474  7000
    move.w  d0, $46(a6)                             ; 18476  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1847A  3d40004a  alvo_vel_z
    move.w  #$ff00, d1                              ; 1847E  323cff00
    btst.b  #$7, $c(a6)                             ; 18482  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_1848C                               ; 18488  6702
    neg.w   d1                                      ; 1848A  4441
loc_1848C:
    move.w  #$fc00, $4c(a6)                         ; 1848C  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 18492  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 18496  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 1849A  08ae00040058  colisao
    tst.b   $70(a6)                                 ; 184A0  4a2e0070  energia
    beq.b   loc_184B4                               ; 184A4  670e
    bsr.w   sub_17DA0                               ; 184A6  6100f8f8
    bcc.b   loc_184B4                               ; 184AA  6408
    moveq   #$1, d0                                 ; 184AC  7001
    jmp     desconta_energia                        ; 184AE  4ef90000c726
loc_184B4:
    rts                                             ; 184B4  4e75

; --------------------------------------------------------------------------------
gnomo_estado_10:
    btst.b  #$4, $58(a6)                            ; 184B6  082e00040058  colisao
    beq.w   gnomo_estado_14                         ; 184BC  67000150
    move.b  #$ff, $7b(a6)                           ; 184C0  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 184C6  422e0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 184CA  1d7c000b0022  estado
    lea.l   $18a3a(pc), a0                          ; 184D0  41fa0568  script_18A3A
    tst.b   $70(a6)                                 ; 184D4  4a2e0070  energia
    bne.b   loc_184DE                               ; 184D8  6604
    lea.l   $18a8e(pc), a0                          ; 184DA  41fa05b2  script_18A8E
loc_184DE:
    move.l  a0, $28(a6)                             ; 184DE  2d480028  script
    clr.b   $23(a6)                                 ; 184E2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 184E6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 184EC  7000
    move.w  d0, $40(a6)                             ; 184EE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 184F2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 184F6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 184FA  3d40004a  alvo_vel_z
    moveq   #$97, d0                                ; 184FE  7097
    jmp     toca_som                                ; 18500  4ef900003616

; --------------------------------------------------------------------------------
gnomo_estado_11:
    tst.b   $23(a6)                                 ; 18506  4a2e0023  passo_do_script
    bne.w   gnomo_estado_14                         ; 1850A  66000102
    cmpi.b  #$2, $24(a6)                            ; 1850E  0c2e00020024  duracao_do_passo
    bne.w   gnomo_estado_14                         ; 18514  660000f8
    clr.b   $7b(a6)                                 ; 18518  422e007b  vulnerabilidade
    bra.w   loc_180A6                               ; 1851C  6000fb88
loc_18520:
    move.b  #$ff, $7b(a6)                           ; 18520  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 18526  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 1852A  1d7c000d0022  estado
    clr.b   $23(a6)                                 ; 18530  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 18534  1d7c00010024  duracao_do_passo
    clr.b   $3c(a6)                                 ; 1853A  422e003c
    move.w  #$80, d0                                ; 1853E  303c0080
    move.w  #$80, $42(a6)                           ; 18542  3d7c00800042  acel_x
    move.w  #$400, $48(a6)                          ; 18548  3d7c04000048  acel_z

; --------------------------------------------------------------------------------
gnomo_estado_13:
    jsr     sub_0C0DA                               ; 1854E  4eb90000c0da
    moveq   #$8, d0                                 ; 18554  7008
    sub.w   $14(a6), d6                             ; 18556  9c6e0014  z
    bcc.b   loc_18560                               ; 1855A  6404
    neg.w   d6                                      ; 1855C  4446
    moveq   #$4, d0                                 ; 1855E  7004
loc_18560:
    cmpi.w  #$8, d6                                 ; 18560  0c460008
    bcc.b   loc_18568                               ; 18564  6402
    moveq   #$0, d0                                 ; 18566  7000
loc_18568:
    bset.b  #$1, d0                                 ; 18568  08c00001
    move.w  $ed32.w, d6                             ; 1856C  3c38ed32  camera_x
    cmpi.w  #$1200, d6                              ; 18570  0c461200
    bcs.b   loc_18586                               ; 18574  6510
    cmpi.w  #$12c0, d6                              ; 18576  0c4612c0
    bcc.b   loc_1858E                               ; 1857A  6412
    addi.w  #$a0, d6                                ; 1857C  064600a0
    sub.w   $10(a6), d6                             ; 18580  9c6e0010  x
    bcc.b   loc_1858E                               ; 18584  6408
loc_18586:
    bset.b  #$0, d0                                 ; 18586  08c00000
    bclr.b  #$1, d0                                 ; 1858A  08800001
loc_1858E:
    move.w  d0, d6                                  ; 1858E  3c00
    lea.l   $18656(pc), a0                          ; 18590  41fa00c4
    andi.w  #$f, d6                                 ; 18594  0246000f
    add.w   d6, d6                                  ; 18598  dc46
    add.w   d6, d6                                  ; 1859A  dc46
    adda.w  d6, a0                                  ; 1859C  d0c6
    move.w  (a0)+, d1                               ; 1859E  3218
    add.w   d1, d1                                  ; 185A0  d241
    move.w  d1, $44(a6)                             ; 185A2  3d410044  alvo_vel_x
    move.w  (a0)+, d1                               ; 185A6  3218
    add.w   d1, d1                                  ; 185A8  d241
    move.w  d1, $4a(a6)                             ; 185AA  3d41004a  alvo_vel_z
    lea.l   $18842(pc), a0                          ; 185AE  41fa0292  script_18842
    tst.b   $70(a6)                                 ; 185B2  4a2e0070  energia
    bne.b   loc_185BC                               ; 185B6  6604
    lea.l   $188ae(pc), a0                          ; 185B8  41fa02f4  script_188AE
loc_185BC:
    btst.b  #$2, d0                                 ; 185BC  08000002
    bne.b   loc_185E4                               ; 185C0  6622
    lea.l   $1876a(pc), a0                          ; 185C2  41fa01a6  script_1876A
    tst.b   $70(a6)                                 ; 185C6  4a2e0070  energia
    bne.b   loc_185D0                               ; 185CA  6604
    lea.l   $187d6(pc), a0                          ; 185CC  41fa0208  script_187D6
loc_185D0:
    btst.b  #$3, d0                                 ; 185D0  08000003
    bne.b   loc_185E4                               ; 185D4  660e
    lea.l   $1876a(pc), a0                          ; 185D6  41fa0192  script_1876A
    tst.b   $70(a6)                                 ; 185DA  4a2e0070  energia
    bne.b   loc_185E4                               ; 185DE  6604
    lea.l   $187d6(pc), a0                          ; 185E0  41fa01f4  script_187D6
loc_185E4:
    move.l  a0, $28(a6)                             ; 185E4  2d480028  script
    bset.b  #$7, $c(a6)                             ; 185E8  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$1, d0                                 ; 185EE  08000001
    bne.b   loc_185FA                               ; 185F2  6606
    bclr.b  #$7, $c(a6)                             ; 185F4  08ae0007000c  direcao(b7)/costas(b4)
loc_185FA:
    move.b  $58(a6), d0                             ; 185FA  102e0058  colisao
    andi.w  #$c0, d0                                ; 185FE  024000c0
    beq.b   gnomo_estado_14                         ; 18602  670a
    cmpi.w  #$41, $66(a6)                           ; 18604  0c6e00410066  altura_do_degrau
    bcs.w   gnomo_estado_02                         ; 1860A  6500fd32

; --------------------------------------------------------------------------------
gnomo_estado_14:
    jsr     acelera_x                               ; 1860E  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 18614  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1861A  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 18620  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 18626  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 1862C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 18632  4eb90000a938  Toca +$3E no segundo passo do script.
    jmp     desenha_base_centro                     ; 18638  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1863E
    dc.w    $4E71,$4E71,$4E71,$4E71,$0000,$0000,$0400,$0000; 1864E
    dc.w    $FC00,$0000,$0000,$0000,$0000,$FC00,$02D4,$FD2C; 1865E
    dc.w    $FD2C,$FD2C,$0000,$0000,$0000,$0400,$02D4,$02D4; 1866E
    dc.w    $FD2C,$02D4,$0000,$0000,$0000,$0000,$0000,$0000; 1867E
    dc.w    $0000,$0000,$0000,$0000                     ; 1868E

tabela_de_estados_gnomo:            ; 18696
    dc.l    gnomo_estado_00                             ; [00] $1815A
    dc.l    gnomo_estado_01                             ; [01] $18184
    dc.l    gnomo_estado_02                             ; [02] $1833E
    dc.l    gnomo_estado_02                             ; [03] $1833E
    dc.l    gnomo_estado_04                             ; [04] $1838A
    dc.l    gnomo_estado_04                             ; [05] $1838A
    dc.l    gnomo_estado_06                             ; [06] $18434
    dc.l    gnomo_estado_06                             ; [07] $18434
    dc.l    gnomo_estado_06                             ; [08] $18434
    dc.l    gnomo_estado_06                             ; [09] $18434
    dc.l    gnomo_estado_10                             ; [10] $184B6
    dc.l    gnomo_estado_11                             ; [11] $18506
    dc.l    gnomo_estado_06                             ; [12] $18434
    dc.l    gnomo_estado_13                             ; [13] $1854E
    dc.l    gnomo_estado_14                             ; [14] $1860E
    dc.l    gnomo_estado_14                             ; [15] $1860E
    dc.l    gnomo_estado_06                             ; [16] $18434
    dc.l    gnomo_estado_06                             ; [17] $18434
    dc.l    gnomo_estado_06                             ; [18] $18434
    dc.l    gnomo_estado_06                             ; [19] $18434
    dc.l    gnomo_estado_06                             ; [20] $18434
    dc.l    gnomo_estado_06                             ; [21] $18434
    dc.l    gnomo_estado_06                             ; [22] $18434
    dc.l    gnomo_estado_06                             ; [23] $18434
    dc.l    gnomo_estado_06                             ; [24] $18434
    dc.l    gnomo_estado_02                             ; [25] $1833E
    dc.l    gnomo_estado_02                             ; [26] $1833E
    dc.w    $0000,$00FF,$0000,$0000                     ; 18702

script_1870A:                    ; 1870A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx    0  dy    0  quadro  517   caixa [-8, 8, -16, 0]
    dc.b    $01,$01,$00,$00,$00,$00,$F8,$08,$F0,$00,$02,$05
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18718

script_18722:                    ; 18722  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx    0  dy    0  quadro 1043   caixa [-8, 8, -16, 0]
    dc.b    $01,$01,$00,$00,$00,$00,$F8,$08,$F0,$00,$04,$13
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18730

script_1873A:                    ; 1873A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  15  flags 1  dx   -4  dy    1  quadro  509   caixa [-6, 14, -41, -1]
    ; dur  15  flags 1  dx    0  dy    1  quadro  510   caixa [-10, 10, -41, -1]
    ; dur  60  flags 1  dx   -4  dy    1  quadro  509   caixa [-6, 14, -41, -1]
    dc.b    $0F,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD
    dc.b    $0F,$01,$00,$00,$00,$01,$F6,$0A,$D7,$FF,$01,$FE
    dc.b    $3C,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18760

script_1876A:                    ; 1876A  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  490   caixa [-6, 10, -39, 1]
    ; dur   2  flags 1  dx   -2  dy    0  quadro  491   caixa [-6, 10, -40, 0]
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  492   caixa [-6, 10, -39, 1]
    ; dur   4  flags 1  dx   -1  dy   -3  quadro  493   caixa [-7, 9, -37, 3]
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  492   caixa [-6, 10, -39, 1]
    ; dur   2  flags 1  dx   -2  dy    0  quadro  491   caixa [-6, 10, -40, 0]
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  490   caixa [-6, 10, -39, 1]
    ; dur   4  flags 1  dx   -2  dy   -3  quadro  489   caixa [-6, 10, -37, 3]
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EA
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EC
    dc.b    $04,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$ED
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EC
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EA
    dc.b    $04,$01,$FF,$FE,$FF,$FD,$FA,$0A,$DB,$03,$01,$E9
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 187CC

script_187D6:                    ; 187D6  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  495   caixa [-6, 10, -39, 1]
    ; dur   2  flags 1  dx   -2  dy    0  quadro  496   caixa [-6, 10, -40, 0]
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  497   caixa [-6, 10, -39, 1]
    ; dur   4  flags 1  dx   -1  dy   -3  quadro  498   caixa [-7, 9, -37, 3]
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  497   caixa [-6, 10, -39, 1]
    ; dur   2  flags 1  dx   -2  dy    0  quadro  496   caixa [-6, 10, -40, 0]
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  495   caixa [-6, 10, -39, 1]
    ; dur   4  flags 1  dx   -2  dy   -3  quadro  494   caixa [-6, 10, -37, 3]
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EF
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$F1
    dc.b    $04,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$F2
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$F1
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EF
    dc.b    $04,$01,$FF,$FE,$FF,$FD,$FA,$0A,$DB,$03,$01,$EE
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18838

script_18842:                    ; 18842  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   2  flags 1  dx   -5  dy   -1  quadro  500   caixa [-3, 13, -39, 1]
    ; dur   2  flags 1  dx   -5  dy    1  quadro  501   caixa [-3, 13, -41, -1]
    ; dur   2  flags 1  dx   -4  dy   -2  quadro  502   caixa [-4, 12, -38, 2]
    ; dur   4  flags 1  dx   -3  dy   -2  quadro  503   caixa [-5, 11, -38, 2]
    ; dur   2  flags 1  dx   -4  dy   -2  quadro  502   caixa [-4, 12, -38, 2]
    ; dur   2  flags 1  dx   -5  dy    1  quadro  501   caixa [-3, 13, -41, -1]
    ; dur   2  flags 1  dx   -5  dy   -1  quadro  500   caixa [-3, 13, -39, 1]
    ; dur   4  flags 1  dx   -3  dy   -2  quadro  499   caixa [-5, 11, -38, 2]
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F4
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$F5
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$F6
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$F7
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$F6
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$F5
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F4
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$F3
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 188A4

script_188AE:                    ; 188AE  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   2  flags 1  dx   -5  dy   -1  quadro  505   caixa [-3, 13, -39, 1]
    ; dur   2  flags 1  dx   -5  dy    1  quadro  506   caixa [-3, 13, -41, -1]
    ; dur   2  flags 1  dx   -4  dy   -2  quadro  507   caixa [-4, 12, -38, 2]
    ; dur   4  flags 1  dx   -3  dy   -2  quadro  508   caixa [-5, 11, -38, 2]
    ; dur   2  flags 1  dx   -4  dy   -2  quadro  507   caixa [-4, 12, -38, 2]
    ; dur   2  flags 1  dx   -5  dy    1  quadro  506   caixa [-3, 13, -41, -1]
    ; dur   2  flags 1  dx   -5  dy   -1  quadro  505   caixa [-3, 13, -39, 1]
    ; dur   4  flags 1  dx   -3  dy   -2  quadro  504   caixa [-5, 11, -38, 2]
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F9
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$FA
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$FB
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$FC
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$FB
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$FA
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F9
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$F8
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18910

script_1891A:                    ; 1891A  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx   -2  dy    0  quadro  491   caixa [-6, 10, -40, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  491   caixa [-6, 10, -40, 0]
    ; dur  60  flags 1  dx   -1  dy   -3  quadro  493   caixa [-7, 9, -37, 3]
    ; dur  60  flags 1  dx   -1  dy   -3  quadro  493   caixa [-7, 9, -37, 3]
    ; dur   8  flags 1  dx   -2  dy    0  quadro  491   caixa [-6, 10, -40, 0]
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB
    dc.b    $04,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$ED
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$ED
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18958

script_18962:                    ; 18962  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx   -2  dy    0  quadro  496   caixa [-6, 10, -40, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  496   caixa [-6, 10, -40, 0]
    ; dur  60  flags 1  dx   -1  dy   -3  quadro  498   caixa [-7, 9, -37, 3]
    ; dur  60  flags 1  dx   -1  dy   -3  quadro  498   caixa [-7, 9, -37, 3]
    ; dur   8  flags 1  dx   -2  dy    0  quadro  496   caixa [-6, 10, -40, 0]
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0
    dc.b    $04,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$F2
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$F2
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 189A0

script_189AA:                    ; 189AA  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  513   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  511   caixa [0, 0, 0, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  512   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  513   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  513   caixa [0, 0, 0, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$FF
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 189E8

script_189F2:                    ; 189F2  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  516   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  514   caixa [0, 0, 0, 0]
    ; dur  16  flags 1  dx    0  dy    0  quadro  515   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  516   caixa [0, 0, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  516   caixa [0, 0, 0, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$03
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18A30

script_18A3A:                    ; 18A3A  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx   -4  dy    1  quadro  509   caixa [-6, 14, -41, -1]
    ; dur   4  flags 1  dx    0  dy    0  quadro  513   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx   -4  dy    1  quadro  509   caixa [-6, 14, -41, -1]
    ; dur   4  flags 1  dx    0  dy    1  quadro  510   caixa [-10, 10, -41, -1]
    ; dur   4  flags 1  dx   -4  dy    1  quadro  509   caixa [-6, 14, -41, -1]
    ; dur   4  flags 1  dx    0  dy    1  quadro  510   caixa [-10, 10, -41, -1]
    dc.b    $08,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD
    dc.b    $04,$01,$00,$00,$00,$01,$F6,$0A,$D7,$FF,$01,$FE
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD
    dc.b    $04,$01,$00,$00,$00,$01,$F6,$0A,$D7,$FF,$01,$FE
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18A84

script_18A8E:                    ; 18A8E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   4  flags 1  dx    0  dy    0  quadro  516   caixa [0, 0, 0, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18A9C

script_18AA6:                    ; 18AA6  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 0  dx    0  dy    3  quadro  585   caixa [0, 0, -3, -3]
    ; dur   8  flags 0  dx    0  dy    3  quadro  586   caixa [0, 0, -3, -3]
    ; dur   8  flags 0  dx    0  dy    3  quadro  587   caixa [0, 0, -3, -3]
    dc.b    $08,$00,$00,$00,$00,$03,$00,$00,$FD,$FD,$02,$49
    dc.b    $08,$00,$00,$00,$00,$03,$00,$00,$FD,$FD,$02,$4A
    dc.b    $08,$00,$00,$00,$00,$03,$00,$00,$FD,$FD,$02,$4B
    dc.w    $FFFF,$4E71,$4E71                           ; 18ACC

; --------------------------------------------------------------------------------
sub_18AD2:
    move.b  #$1b, $b(a6)                            ; 18AD2  1d7c001b000b  paleta
    move.b  #$0, $3f(a6)                            ; 18AD8  1d7c0000003f  variante
    bsr.w   sub_18B72                               ; 18ADE  61000092
    move.b  #$5, $79(a6)                            ; 18AE2  1d7c00050079  golpe_recebido
    moveq   #$20, d0                                ; 18AE8  7020
    jmp     cria_arma                               ; 18AEA  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_18AF0:
    move.b  #$18, $b(a6)                            ; 18AF0  1d7c0018000b  paleta
    move.b  #$1, $3f(a6)                            ; 18AF6  1d7c0001003f  variante
    bsr.b   sub_18B72                               ; 18AFC  6174
    move.b  #$5, $79(a6)                            ; 18AFE  1d7c00050079  golpe_recebido
    moveq   #$20, d0                                ; 18B04  7020
    jmp     cria_arma                               ; 18B06  4ef90000aeb0

; --------------------------------------------------------------------------------
sub_18B0C:
    move.b  #$1d, $b(a6)                            ; 18B0C  1d7c001d000b  paleta
    move.b  #$2, $3f(a6)                            ; 18B12  1d7c0002003f  variante
    bsr.b   sub_18B72                               ; 18B18  6158
    move.b  #$5, $79(a6)                            ; 18B1A  1d7c00050079  golpe_recebido
    moveq   #$20, d0                                ; 18B20  7020
    jmp     cria_arma                               ; 18B22  4ef90000aeb0
