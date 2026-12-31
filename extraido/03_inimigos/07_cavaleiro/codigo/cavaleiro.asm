; ====================================================================================================
; Golden Axe (Sega System 16B) - Cavaleiro de armadura e escudo
; ROM do 68000: $2A338 a $2B0AD
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_objeto_2A338:
    move.b  #$88, $b(a6)                            ; 2A338  1d7c0088000b  paleta
    bra.b   loc_2A346                               ; 2A33E  6006
    dc.w    $1D7C,$0086,$000B                           ; 2A340
loc_2A346:
    lea.l   $2a42a(pc), a0                          ; 2A346  41fa00e2  cavaleiro
    move.l  a0, $2(a6)                              ; 2A34A  2d480002  manipulador
    lea.l   $2ac72(pc), a0                          ; 2A34E  41fa0922  script_2AC72
    move.l  a0, $28(a6)                             ; 2A352  2d480028  script
    bra.b   loc_2A37A                               ; 2A356  6022

; --------------------------------------------------------------------------------
cria_objeto_2A358:
    tst.w   $74(a6)                                 ; 2A358  4a6e0074  parametro_de_aparicao
    bne.b   loc_2A364                               ; 2A35C  6606
    move.w  #$1, $74(a6)                            ; 2A35E  3d7c00010074  parametro_de_aparicao
loc_2A364:
    lea.l   $2a3b2(pc), a0                          ; 2A364  41fa004c  cavaleiro_entrada
    move.l  a0, $2(a6)                              ; 2A368  2d480002  manipulador
    lea.l   $2b08e(pc), a0                          ; 2A36C  41fa0d20  script_2B08E
    move.l  a0, $28(a6)                             ; 2A370  2d480028  script
    move.b  #$86, $b(a6)                            ; 2A374  1d7c0086000b  paleta
loc_2A37A:
    move.w  #$f808, $52(a6)                         ; 2A37A  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 2A380  1d7c00010024  duracao_do_passo
    move.b  #$30, $70(a6)                           ; 2A386  1d7c00300070  energia
    move.b  #$3, $71(a6)                            ; 2A38C  1d7c00030071
    move.b  #$70, $73(a6)                           ; 2A392  1d7c00700073  golpes_que_da
    move.b  #$3f, $72(a6)                           ; 2A398  1d7c003f0072  golpes_que_recebe
    jsr     aloca_paleta                            ; 2A39E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 2A3A4  4eb90000c174
    moveq   #$89, d0                                ; 2A3AA  7089
    jmp     cria_arma                               ; 2A3AC  4ef90000aeb0

; --------------------------------------------------------------------------------
; Manipulador de objeto.
cavaleiro_entrada:
    jsr     restaura_posicao                        ; 2A3B2  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.b  #$ff, $79(a6)                           ; 2A3B8  1d7c00ff0079  golpe_recebido
    tst.w   $74(a6)                                 ; 2A3BE  4a6e0074  parametro_de_aparicao
    beq.b   loc_2A3EE                               ; 2A3C2  672a
    cmpi.w  #$1000, $74(a6)                         ; 2A3C4  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2A3DC                               ; 2A3CA  6510
    move.w  $74(a6), d0                             ; 2A3CC  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2A3D0  0240000f
    cmp.w   $ed5a.w, d0                             ; 2A3D4  b078ed5a  inimigos_vivos
    bcc.b   loc_2A3E4                               ; 2A3D8  640a
    rts                                             ; 2A3DA  4e75
loc_2A3DC:
    subq.w  #$1, $74(a6)                            ; 2A3DC  536e0074  parametro_de_aparicao
    beq.b   loc_2A3E4                               ; 2A3E0  6702
    rts                                             ; 2A3E2  4e75
loc_2A3E4:
    clr.w   $74(a6)                                 ; 2A3E4  426e0074  parametro_de_aparicao
    jsr     sub_2821C                               ; 2A3E8  4eb90002821c
loc_2A3EE:
    tst.b   $23(a6)                                 ; 2A3EE  4a2e0023  passo_do_script
    bne.w   loc_2AB06                               ; 2A3F2  66000712
    cmpi.b  #$2, $24(a6)                            ; 2A3F6  0c2e00020024  duracao_do_passo
    bne.w   loc_2AB06                               ; 2A3FC  66000708
    clr.b   $79(a6)                                 ; 2A400  422e0079  golpe_recebido
    lea.l   $2a42a(pc), a0                          ; 2A404  41fa0024  cavaleiro
    move.l  a0, $2(a6)                              ; 2A408  2d480002  manipulador
    move.b  #$0, $22(a6)                            ; 2A40C  1d7c00000022  estado
    lea.l   $2ac72(pc), a0                          ; 2A412  41fa085e  script_2AC72
    move.l  a0, $28(a6)                             ; 2A416  2d480028  script
    clr.b   $23(a6)                                 ; 2A41A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2A41E  1d7c00010024  duracao_do_passo
    move.b  #$80, $c(a6)                            ; 2A424  1d7c0080000c  direcao(b7)/costas(b4)

; --------------------------------------------------------------------------------
; Manipulador de objeto.
cavaleiro:
    tst.b   $ec9f.w                                 ; 2A42A  4a38ec9f  magia_em_curso
    beq.b   loc_2A44C                               ; 2A42E  671c
    cmpi.b  #$e, $22(a6)                            ; 2A430  0c2e000e0022  estado
    beq.b   loc_2A446                               ; 2A436  670e
    cmpi.b  #$f, $22(a6)                            ; 2A438  0c2e000f0022  estado
    beq.b   loc_2A446                               ; 2A43E  6706
    jmp     sub_0A8A0                               ; 2A440  4ef90000a8a0
loc_2A446:
    jmp     desenha_base_centro                     ; 2A446  4ef9000041fa
loc_2A44C:
    jsr     restaura_posicao                        ; 2A44C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 2A452  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 2A458  08ae0007000d
    tst.b   $79(a6)                                 ; 2A45E  4a2e0079  golpe_recebido
    beq.b   loc_2A47E                               ; 2A462  671a
    clr.w   $74(a6)                                 ; 2A464  426e0074  parametro_de_aparicao
    lea.l   $2ac06(pc), a0                          ; 2A468  41fa079c  tabela_de_reacoes_cavaleiro
    moveq   #$0, d0                                 ; 2A46C  7000
    move.b  $79(a6), d0                             ; 2A46E  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 2A472  5340
    add.w   d0, d0                                  ; 2A474  d040
    add.w   d0, d0                                  ; 2A476  d040
    movea.l (a0, d0.w), a0                          ; 2A478  20700000
    jsr     (a0)                                    ; 2A47C  4e90
loc_2A47E:
    btst.b  #$3, $0(a6)                             ; 2A47E  082e00030000  flags
    bne.b   loc_2A4B2                               ; 2A484  662c
    cmpi.b  #$e, $22(a6)                            ; 2A486  0c2e000e0022  estado
    beq.b   loc_2A4B2                               ; 2A48C  6724
    cmpi.b  #$f, $22(a6)                            ; 2A48E  0c2e000f0022  estado
    beq.b   loc_2A4B2                               ; 2A494  671c
    cmpi.w  #$1500, $54(a6)                         ; 2A496  0c6e15000054  altura_do_chao
    bcs.b   loc_2A4B2                               ; 2A49C  6514
    cmpi.w  #$1400, $18(a6)                         ; 2A49E  0c6e14000018  y
    bcs.b   loc_2A4B2                               ; 2A4A4  650c
    moveq   #$4, d1                                 ; 2A4A6  7204
    jsr     ia_perde_registro                       ; 2A4A8  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_2AA22                               ; 2A4AE  61000572
loc_2A4B2:
    moveq   #$0, d6                                 ; 2A4B2  7c00
    moveq   #$0, d7                                 ; 2A4B4  7e00
    movea.w $38(a6), a4                             ; 2A4B6  386e0038  registro_de_ia
    lea.l   $2ab9a(pc), a0                          ; 2A4BA  41fa06de  tabela_de_estados_cavaleiro
    moveq   #$0, d0                                 ; 2A4BE  7000
    move.b  $22(a6), d0                             ; 2A4C0  102e0022  estado
    add.w   d0, d0                                  ; 2A4C4  d040
    add.w   d0, d0                                  ; 2A4C6  d040
    movea.l (a0, d0.w), a0                          ; 2A4C8  20700000
    jmp     (a0)                                    ; 2A4CC  4ed0
loc_2A4CE:
    move.b  #$0, $22(a6)                            ; 2A4CE  1d7c00000022  estado
    lea.l   $2ac72(pc), a0                          ; 2A4D4  41fa079c  script_2AC72
    move.l  a0, $28(a6)                             ; 2A4D8  2d480028  script
    clr.b   $23(a6)                                 ; 2A4DC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2A4E0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2A4E6  7000
    move.w  d0, $40(a6)                             ; 2A4E8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2A4EC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2A4F0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2A4F4  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
cavaleiro_estado_00:
    tst.w   $74(a6)                                 ; 2A4F8  4a6e0074  parametro_de_aparicao
    beq.b   loc_2A524                               ; 2A4FC  6726
    cmpi.w  #$1000, $74(a6)                         ; 2A4FE  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_2A518                               ; 2A504  6512
    move.w  $74(a6), d0                             ; 2A506  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 2A50A  0240000f
    cmp.w   $ed5a.w, d0                             ; 2A50E  b078ed5a  inimigos_vivos
    bcc.b   loc_2A520                               ; 2A512  640c
    bra.w   loc_2AB06                               ; 2A514  600005f0
loc_2A518:
    subq.w  #$1, $74(a6)                            ; 2A518  536e0074  parametro_de_aparicao
    bra.w   loc_2AB06                               ; 2A51C  600005e8
loc_2A520:
    clr.w   $74(a6)                                 ; 2A520  426e0074  parametro_de_aparicao
loc_2A524:
    bsr.w   cavaleiro_estado_02                     ; 2A524  61000284
    tst.w   d3                                      ; 2A528  4a43
    bpl.w   loc_2A7CC                               ; 2A52A  6a0002a0
    tst.b   $1(a4)                                  ; 2A52E  4a2c0001
    beq.w   loc_2AB06                               ; 2A532  670005d2
    move.b  #$1, $22(a6)                            ; 2A536  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 2A53C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2A540  1d7c00010024  duracao_do_passo
    move.w  #$20, d0                                ; 2A546  303c0020
    move.w  d0, $42(a6)                             ; 2A54A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 2A54E  3d400048  acel_z

; --------------------------------------------------------------------------------
cavaleiro_estado_01:
    bsr.w   cavaleiro_estado_02                     ; 2A552  61000256
    tst.w   d3                                      ; 2A556  4a43
    bpl.w   loc_2A7CC                               ; 2A558  6a000272
    cmpi.b  #$1, $24(a6)                            ; 2A55C  0c2e00010024  duracao_do_passo
    bne.w   loc_2AB06                               ; 2A562  660005a2
    tst.b   $1(a4)                                  ; 2A566  4a2c0001
    beq.w   loc_2A4CE                               ; 2A56A  6700ff62
    move.b  $8(a6), d0                              ; 2A56E  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 2A572  4bf8c000  objetos
    move.w  #$ffcc, d7                              ; 2A576  3e3cffcc
    cmp.b   $ed5c.w, d0                             ; 2A57A  b038ed5c  vaga_p1_esquerda
    beq.w   loc_2A632                               ; 2A57E  670000b2
    move.w  #$34, d7                                ; 2A582  3e3c0034
    cmp.b   $ed5d.w, d0                             ; 2A586  b038ed5d  vaga_p1_direita
    beq.w   loc_2A632                               ; 2A58A  670000a6
    lea.l   $c200.w, a5                             ; 2A58E  4bf8c200  objeto_jogador2
    move.w  #$ffcc, d7                              ; 2A592  3e3cffcc
    cmp.b   $ed5e.w, d0                             ; 2A596  b038ed5e  vaga_p2_esquerda
    beq.w   loc_2A632                               ; 2A59A  67000096
    move.w  #$34, d7                                ; 2A59E  3e3c0034
    cmp.b   $ed5f.w, d0                             ; 2A5A2  b038ed5f  vaga_p2_direita
    beq.w   loc_2A632                               ; 2A5A6  6700008a
    moveq   #$0, d7                                 ; 2A5AA  7e00
    move.w  #$2, d0                                 ; 2A5AC  303c0002
    move.w  #$6, d3                                 ; 2A5B0  363c0006
    lea.l   $ed5c.w, a0                             ; 2A5B4  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 2A5B8  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 2A5BC  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 2A5C0  0c2c00020001
    beq.b   loc_2A5DC                               ; 2A5C6  6714
    move.w  #$6, d0                                 ; 2A5C8  303c0006
    move.w  #$2, d3                                 ; 2A5CC  363c0002
    lea.l   $ed5e.w, a0                             ; 2A5D0  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 2A5D4  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 2A5D8  4bf8c200  objeto_jogador2
loc_2A5DC:
    tst.w   (a4, d0.w)                              ; 2A5DC  4a740000
    bmi.b   loc_2A5EA                               ; 2A5E0  6b08
    tst.b   (a0)+                                   ; 2A5E2  4a18
    beq.b   loc_2A632                               ; 2A5E4  674c
    tst.b   (a0)+                                   ; 2A5E6  4a18
    beq.b   loc_2A632                               ; 2A5E8  6748
loc_2A5EA:
    movea.l a3, a5                                  ; 2A5EA  2a4b
    move.w  $2c(a5), d1                             ; 2A5EC  322d002c
    sub.w   $2c(a6), d1                             ; 2A5F0  926e002c  x_base
    move.w  $30(a5), d2                             ; 2A5F4  342d0030
    sub.w   $30(a6), d2                             ; 2A5F8  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 2A5FC  20343000
    lea.l   $2ab8a(pc), a1                          ; 2A600  43fa0588
    moveq   #$0, d3                                 ; 2A604  7600
    move.b  $3d(a6), d3                             ; 2A606  162e003d  temperamento
    add.w   d3, d3                                  ; 2A60A  d643
    add.b   $8(a6), d3                              ; 2A60C  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 2A610  0243000e
    move.w  (a1, d3.w), d3                          ; 2A614  36313000
    sub.l   d0, d3                                  ; 2A618  9680
    bcs.b   loc_2A678                               ; 2A61A  655c
    neg.w   d1                                      ; 2A61C  4441
    neg.w   d2                                      ; 2A61E  4442
    cmpi.w  #$200, d3                               ; 2A620  0c430200
    bcc.b   loc_2A678                               ; 2A624  6452
    clr.w   $44(a6)                                 ; 2A626  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 2A62A  426e004a  alvo_vel_z
    bra.w   loc_2A708                               ; 2A62E  600000d8
loc_2A632:
    move.w  $2c(a5), d1                             ; 2A632  322d002c
    add.w   d7, d1                                  ; 2A636  d247
    sub.w   $2c(a6), d1                             ; 2A638  926e002c  x_base
    move.w  $30(a5), d2                             ; 2A63C  342d0030
    sub.w   $30(a6), d2                             ; 2A640  946e0030  z_base
    move.w  d2, d3                                  ; 2A644  3602
    bpl.b   loc_2A64A                               ; 2A646  6a02
    neg.w   d3                                      ; 2A648  4443
loc_2A64A:
    cmpi.w  #$3, d3                                 ; 2A64A  0c430003
    bcc.b   loc_2A678                               ; 2A64E  6428
    tst.w   d7                                      ; 2A650  4a47
    beq.b   loc_2A678                               ; 2A652  6724
    bpl.b   loc_2A65C                               ; 2A654  6a06
    move.w  d1, d3                                  ; 2A656  3601
    bmi.b   loc_2A678                               ; 2A658  6b1e
    bra.b   loc_2A662                               ; 2A65A  6006
loc_2A65C:
    move.w  d1, d3                                  ; 2A65C  3601
    bpl.b   loc_2A678                               ; 2A65E  6a18
    neg.w   d3                                      ; 2A660  4443
loc_2A662:
    cmpi.w  #$50, d3                                ; 2A662  0c430050
    bcs.b   loc_2A678                               ; 2A666  6510
    move.w  $ed32.w, d4                             ; 2A668  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 2A66C  064400a0
    sub.w   $2c(a6), d4                             ; 2A670  986e002c  x_base
    bpl.b   loc_2A678                               ; 2A674  6a02
    neg.w   d4                                      ; 2A676  4444
loc_2A678:
    moveq   #$0, d6                                 ; 2A678  7c00
    tst.w   d7                                      ; 2A67A  4a47
    bmi.b   loc_2A684                               ; 2A67C  6b06
    bne.b   loc_2A68A                               ; 2A67E  660a
    tst.w   d1                                      ; 2A680  4a41
    bpl.b   loc_2A68A                               ; 2A682  6a06
loc_2A684:
    bsr.b   sub_2A696                               ; 2A684  6110
    bra.w   loc_2A708                               ; 2A686  60000080
loc_2A68A:
    neg.w   d1                                      ; 2A68A  4441
    bsr.b   sub_2A696                               ; 2A68C  6108
    neg.w   $44(a6)                                 ; 2A68E  446e0044  alvo_vel_x
    bra.w   loc_2A708                               ; 2A692  60000074

; --------------------------------------------------------------------------------
sub_2A696:
    tst.w   d1                                      ; 2A696  4a41
    bpl.b   loc_2A6CC                               ; 2A698  6a32
    neg.w   d1                                      ; 2A69A  4441
    cmpi.w  #$10, d1                                ; 2A69C  0c410010
    bcc.b   loc_2A6AC                               ; 2A6A0  640a
    tst.w   d2                                      ; 2A6A2  4a42
    beq.b   loc_2A6CC                               ; 2A6A4  6726
    bset.b  #$1, d6                                 ; 2A6A6  08c60001
    bra.b   loc_2A6D0                               ; 2A6AA  6024
loc_2A6AC:
    bset.b  #$1, d6                                 ; 2A6AC  08c60001
    move.w  d2, d3                                  ; 2A6B0  3602
    bpl.b   loc_2A6B6                               ; 2A6B2  6a02
    neg.w   d3                                      ; 2A6B4  4443
loc_2A6B6:
    cmpi.w  #$10, d3                                ; 2A6B6  0c430010
    bcs.b   loc_2A6C8                               ; 2A6BA  650c
    tst.b   d7                                      ; 2A6BC  4a07
    beq.b   loc_2A6E0                               ; 2A6BE  6720
    cmpi.w  #$80, d1                                ; 2A6C0  0c410080
    bcc.b   loc_2A704                               ; 2A6C4  643e
    bra.b   loc_2A6E0                               ; 2A6C6  6018
loc_2A6C8:
    neg.w   d2                                      ; 2A6C8  4442
    bra.b   loc_2A6D4                               ; 2A6CA  6008
loc_2A6CC:
    bset.b  #$0, d6                                 ; 2A6CC  08c60000
loc_2A6D0:
    tst.w   d2                                      ; 2A6D0  4a42
    beq.b   loc_2A6E0                               ; 2A6D2  670c
loc_2A6D4:
    bpl.b   loc_2A6DC                               ; 2A6D4  6a06
    bset.b  #$2, d6                                 ; 2A6D6  08c60002
    bra.b   loc_2A6E0                               ; 2A6DA  6004
loc_2A6DC:
    bset.b  #$3, d6                                 ; 2A6DC  08c60003
loc_2A6E0:
    lea.l   $198a4.l, a0                            ; 2A6E0  41f9000198a4
    andi.w  #$f, d6                                 ; 2A6E6  0246000f
    add.w   d6, d6                                  ; 2A6EA  dc46
    add.w   d6, d6                                  ; 2A6EC  dc46
    adda.w  d6, a0                                  ; 2A6EE  d0c6
    move.w  (a0)+, d0                               ; 2A6F0  3018
    add.w   d0, d0                                  ; 2A6F2  d040
    move.w  d0, $44(a6)                             ; 2A6F4  3d400044  alvo_vel_x
    move.w  (a0)+, d6                               ; 2A6F8  3c18
    add.w   d6, d6                                  ; 2A6FA  dc46
    move.w  d6, $4a(a6)                             ; 2A6FC  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 2A700  7000
    rts                                             ; 2A702  4e75
loc_2A704:
    moveq   #$ff, d0                                ; 2A704  70ff
    rts                                             ; 2A706  4e75
loc_2A708:
    moveq   #$0, d1                                 ; 2A708  7200
    move.w  $2c(a5), d0                             ; 2A70A  302d002c
    sub.w   $2c(a6), d0                             ; 2A70E  906e002c  x_base
    beq.b   loc_2A736                               ; 2A712  6722
    tst.w   d0                                      ; 2A714  4a40
    bpl.b   loc_2A728                               ; 2A716  6a10
    bset.b  #$7, $c(a6)                             ; 2A718  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2A71E  4a6e0044  alvo_vel_x
    bmi.b   loc_2A736                               ; 2A722  6b12
    moveq   #$1, d1                                 ; 2A724  7201
    bra.b   loc_2A736                               ; 2A726  600e
loc_2A728:
    bclr.b  #$7, $c(a6)                             ; 2A728  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 2A72E  4a6e0044  alvo_vel_x
    bpl.b   loc_2A736                               ; 2A732  6a02
    moveq   #$1, d1                                 ; 2A734  7201
loc_2A736:
    bset.b  #$4, $c(a6)                             ; 2A736  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 2A73C  302d0030
    addq.w  #$4, d0                                 ; 2A740  5840
    sub.w   $30(a6), d0                             ; 2A742  906e0030  z_base
    bpl.b   loc_2A74E                               ; 2A746  6a06
    bclr.b  #$4, $c(a6)                             ; 2A748  08ae0004000c  direcao(b7)/costas(b4)
loc_2A74E:
    btst.b  #$4, $c(a6)                             ; 2A74E  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_2A76A                               ; 2A754  6714
    lea.l   $2ac96(pc), a0                          ; 2A756  41fa053e  script_2AC96
    tst.w   $4a(a6)                                 ; 2A75A  4a6e004a  alvo_vel_z
    bmi.b   loc_2A764                               ; 2A75E  6b04
    tst.w   d1                                      ; 2A760  4a41
    beq.b   loc_2A77C                               ; 2A762  6718
loc_2A764:
    lea.l   $2acea(pc), a0                          ; 2A764  41fa0584  script_2ACEA
    bra.b   loc_2A77C                               ; 2A768  6012
loc_2A76A:
    lea.l   $2ad3e(pc), a0                          ; 2A76A  41fa05d2  script_2AD3E
    tst.w   $4a(a6)                                 ; 2A76E  4a6e004a  alvo_vel_z
    bpl.b   loc_2A778                               ; 2A772  6a04
    tst.w   d1                                      ; 2A774  4a41
    beq.b   loc_2A77C                               ; 2A776  6704
loc_2A778:
    lea.l   $2ad92(pc), a0                          ; 2A778  41fa0618  script_2AD92
loc_2A77C:
    cmp.b   $25(a6), d1                             ; 2A77C  b22e0025
    beq.b   loc_2A78A                               ; 2A780  6708
    neg.b   $23(a6)                                 ; 2A782  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 2A786  5a2e0023  passo_do_script
loc_2A78A:
    move.b  d1, $25(a6)                             ; 2A78A  1d410025
    move.l  a0, $28(a6)                             ; 2A78E  2d480028  script
    tst.w   $44(a6)                                 ; 2A792  4a6e0044  alvo_vel_x
    bne.w   loc_2AB06                               ; 2A796  6600036e
    tst.w   $4a(a6)                                 ; 2A79A  4a6e004a  alvo_vel_z
    bne.w   loc_2AB06                               ; 2A79E  66000366
    addq.b  #$1, $24(a6)                            ; 2A7A2  522e0024  duracao_do_passo
    bra.w   loc_2AB06                               ; 2A7A6  6000035e

; --------------------------------------------------------------------------------
cavaleiro_estado_02:
    move.w  $ec2a.w, d0                             ; 2A7AA  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 2A7AE  02400003
    move.b  $f(a6), d1                              ; 2A7B2  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 2A7B6  02410003
    cmp.w   d0, d1                                  ; 2A7BA  b240
    beq.b   loc_2A7C2                               ; 2A7BC  6704
    moveq   #$ff, d3                                ; 2A7BE  76ff
    rts                                             ; 2A7C0  4e75
loc_2A7C2:
    lea.l   $2ac32(pc), a1                          ; 2A7C2  43fa046e  tabela_de_alcance_dos_golpes_cavaleiro
    jmp     ia_escolhe_ataque                       ; 2A7C6  4ef90000a95a
loc_2A7CC:
    cmpi.w  #$5, d3                                 ; 2A7CC  0c430005
    bcc.b   loc_2A7E4                               ; 2A7D0  6412
    move.w  $2c(a5), d0                             ; 2A7D2  302d002c
    sub.w   $2c(a6), d0                             ; 2A7D6  906e002c  x_base
    bpl.b   loc_2A7DE                               ; 2A7DA  6a02
    neg.w   d0                                      ; 2A7DC  4440
loc_2A7DE:
    cmpi.w  #$34, d0                                ; 2A7DE  0c400034
    bcs.b   cavaleiro_golpe_5                       ; 2A7E2  6520
loc_2A7E4:
    lea.l   $2ac4e(pc), a0                          ; 2A7E4  41fa0468  tabela_de_golpes_cavaleiro
    add.w   d3, d3                                  ; 2A7E8  d643
    add.w   d3, d3                                  ; 2A7EA  d643
    movea.l (a0, d3.w), a0                          ; 2A7EC  20703000
    jmp     (a0)                                    ; 2A7F0  4ed0

; --------------------------------------------------------------------------------
cavaleiro_golpe_0:
    move.b  #$98, $3e(a6)                           ; 2A7F2  1d7c0098003e  som_do_golpe
    move.b  #$15, $22(a6)                           ; 2A7F8  1d7c00150022  estado
    lea.l   $2ae60(pc), a0                          ; 2A7FE  41fa0660  script_2AE60
    bra.b   loc_2A826                               ; 2A802  6022

; --------------------------------------------------------------------------------
cavaleiro_golpe_5:
    move.b  #$98, $3e(a6)                           ; 2A804  1d7c0098003e  som_do_golpe
    move.b  #$16, $22(a6)                           ; 2A80A  1d7c00160022  estado
    lea.l   $2ade6(pc), a0                          ; 2A810  41fa05d4  script_2ADE6
    bra.b   loc_2A826                               ; 2A814  6010

; --------------------------------------------------------------------------------
cavaleiro_golpe_6:
    move.b  #$17, $22(a6)                           ; 2A816  1d7c00170022  estado
    bset.b  #$7, $d(a6)                             ; 2A81C  08ee0007000d
    lea.l   $2af1a(pc), a0                          ; 2A822  41fa06f6  script_2AF1A
loc_2A826:
    move.l  a0, $28(a6)                             ; 2A826  2d480028  script
    move.b  #$1, $24(a6)                            ; 2A82A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2A830  7000
    move.b  d0, $23(a6)                             ; 2A832  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 2A836  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 2A83A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 2A83E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2A842  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 2A846  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 2A84A  3d40004a  alvo_vel_z
    bra.b   cavaleiro_estado_16                     ; 2A84E  6006

; --------------------------------------------------------------------------------
cavaleiro_estado_23:
    bset.b  #$7, $d(a6)                             ; 2A850  08ee0007000d

; --------------------------------------------------------------------------------
cavaleiro_estado_16:
    tst.b   $23(a6)                                 ; 2A856  4a2e0023  passo_do_script
    bne.w   loc_2AB06                               ; 2A85A  660002aa
    cmpi.b  #$2, $24(a6)                            ; 2A85E  0c2e00020024  duracao_do_passo
    bcs.w   loc_2AB06                               ; 2A864  650002a0
    beq.w   loc_2A4CE                               ; 2A868  6700fc64
    bsr.w   cavaleiro_estado_02                     ; 2A86C  6100ff3c
    tst.w   d3                                      ; 2A870  4a43
    bpl.w   loc_2A7CC                               ; 2A872  6a00ff58
    bra.w   loc_2AB06                               ; 2A876  6000028e

; --------------------------------------------------------------------------------
cavaleiro_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 2A87A  0c2e0002007b  vulnerabilidade
    bcc.w   cavaleiro_reacao_04                     ; 2A880  640000a0
    tst.b   $70(a6)                                 ; 2A884  4a2e0070  energia
    beq.w   cavaleiro_reacao_04                     ; 2A888  67000098
    moveq   #$93, d0                                ; 2A88C  7093
    tst.b   $7b(a6)                                 ; 2A88E  4a2e007b  vulnerabilidade
    bne.b   cavaleiro_reacao_01                     ; 2A892  660c
    move.b  #$6, $22(a6)                            ; 2A894  1d7c00060022  estado
    lea.l   $2af62(pc), a0                          ; 2A89A  41fa06c6  script_2AF62
    bra.b   loc_2A8CE                               ; 2A89E  602e

; --------------------------------------------------------------------------------
cavaleiro_reacao_01:
    moveq   #$93, d0                                ; 2A8A0  7093
    move.b  #$2, $79(a6)                            ; 2A8A2  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 2A8A8  1d7c00070022  estado
    lea.l   $2af86(pc), a0                          ; 2A8AE  41fa06d6  script_2AF86
    bra.b   loc_2A8CE                               ; 2A8B2  601a

; --------------------------------------------------------------------------------
cavaleiro_reacao_02:
    moveq   #$94, d0                                ; 2A8B4  7094
    move.b  #$8, $22(a6)                            ; 2A8B6  1d7c00080022  estado
    lea.l   $2afb6(pc), a0                          ; 2A8BC  41fa06f8  script_2AFB6
    bra.b   loc_2A8CE                               ; 2A8C0  600c

; --------------------------------------------------------------------------------
cavaleiro_reacao_03:
    moveq   #$94, d0                                ; 2A8C2  7094
    move.b  #$9, $22(a6)                            ; 2A8C4  1d7c00090022  estado
    lea.l   $2afb6(pc), a0                          ; 2A8CA  41fa06ea  script_2AFB6
loc_2A8CE:
    move.b  $79(a6), $7b(a6)                        ; 2A8CE  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 2A8D4  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2A8D8  2d480028  script
    jsr     toca_som                                ; 2A8DC  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 2A8E2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2A8E6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2A8EC  7000
    move.w  d0, $40(a6)                             ; 2A8EE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2A8F2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2A8F6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2A8FA  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 2A8FE  102e007a
    jmp     desconta_energia                        ; 2A902  4ef90000c726

; --------------------------------------------------------------------------------
cavaleiro_estado_06:
    tst.b   $23(a6)                                 ; 2A908  4a2e0023  passo_do_script
    bne.w   loc_2AB06                               ; 2A90C  660001f8
    cmpi.b  #$2, $24(a6)                            ; 2A910  0c2e00020024  duracao_do_passo
    bne.w   loc_2AB06                               ; 2A916  660001ee
    clr.b   $7b(a6)                                 ; 2A91A  422e007b  vulnerabilidade
    bra.w   loc_2A4CE                               ; 2A91E  6000fbae

; --------------------------------------------------------------------------------
cavaleiro_reacao_04:
    move.b  #$ff, $79(a6)                           ; 2A922  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 2A928  1d7c000a0022  estado
    lea.l   $2afda(pc), a0                          ; 2A92E  41fa06aa  script_2AFDA
    bra.b   loc_2A944                               ; 2A932  6010

; --------------------------------------------------------------------------------
cavaleiro_reacao_06:
    move.b  #$ff, $79(a6)                           ; 2A934  1d7c00ff0079  golpe_recebido
    move.b  #$b, $22(a6)                            ; 2A93A  1d7c000b0022  estado
    lea.l   $2afda(pc), a0                          ; 2A940  41fa0698  script_2AFDA
loc_2A944:
    move.b  $79(a6), $7b(a6)                        ; 2A944  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 2A94A  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 2A94E  2d480028  script
    clr.b   $23(a6)                                 ; 2A952  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2A956  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2A95C  7000
    move.w  d0, $46(a6)                             ; 2A95E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2A962  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 2A966  323cfd00
    btst.b  #$7, $c(a6)                             ; 2A96A  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_2A974                               ; 2A970  6702
    neg.w   d1                                      ; 2A972  4441
loc_2A974:
    move.w  #$fd00, $4c(a6)                         ; 2A974  3d7cfd00004c  vel_y
    move.w  d1, $40(a6)                             ; 2A97A  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 2A97E  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 2A982  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 2A988  102e007a
    jsr     desconta_energia                        ; 2A98C  4eb90000c726  Desconta D0 da energia +$70.
    moveq   #$95, d0                                ; 2A992  7095
    jsr     toca_som                                ; 2A994  4eb900003616  Poe o comando D0 na fila $EC40.
    tst.b   $70(a6)                                 ; 2A99A  4a2e0070  energia
    bne.b   loc_2A9AA                               ; 2A99E  660a
    moveq   #$2, d1                                 ; 2A9A0  7202
    jsr     sub_195E2                               ; 2A9A2  4eb9000195e2
    moveq   #$4b, d0                                ; 2A9A8  704b
loc_2A9AA:
    jmp     toca_som                                ; 2A9AA  4ef900003616

; --------------------------------------------------------------------------------
cavaleiro_estado_10:
    btst.b  #$4, $58(a6)                            ; 2A9B0  082e00040058  colisao
    bne.w   loc_2A9BE                               ; 2A9B6  66000006
    bra.w   loc_2AB06                               ; 2A9BA  6000014a
loc_2A9BE:
    move.b  #$1, $eca5.w                            ; 2A9BE  11fc0001eca5
    tst.b   $70(a6)                                 ; 2A9C4  4a2e0070  energia
    beq.w   sub_2AA22                               ; 2A9C8  67000058
    move.b  #$ff, $7b(a6)                           ; 2A9CC  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2A9D2  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 2A9D6  1d7c000d0022  estado
    lea.l   $2b022(pc), a0                          ; 2A9DC  41fa0644  script_2B022
    move.l  a0, $28(a6)                             ; 2A9E0  2d480028  script
    clr.b   $23(a6)                                 ; 2A9E4  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2A9E8  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2A9EE  7000
    move.w  d0, $40(a6)                             ; 2A9F0  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2A9F4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2A9F8  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2A9FC  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 2AA00  70a0
    jmp     toca_som                                ; 2AA02  4ef900003616

; --------------------------------------------------------------------------------
cavaleiro_estado_13:
    tst.b   $23(a6)                                 ; 2AA08  4a2e0023  passo_do_script
    bne.w   loc_2AB06                               ; 2AA0C  660000f8
    cmpi.b  #$2, $24(a6)                            ; 2AA10  0c2e00020024  duracao_do_passo
    bne.w   loc_2AB06                               ; 2AA16  660000ee
    clr.b   $7b(a6)                                 ; 2AA1A  422e007b  vulnerabilidade
    bra.w   loc_2A4CE                               ; 2AA1E  6000faae

; --------------------------------------------------------------------------------
sub_2AA22:
    move.b  #$ff, $7b(a6)                           ; 2AA22  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2AA28  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 2AA2C  1d7c000e0022  estado
    lea.l   $2b052(pc), a0                          ; 2AA32  41fa061e  script_2B052
    move.l  a0, $28(a6)                             ; 2AA36  2d480028  script
    clr.b   $23(a6)                                 ; 2AA3A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2AA3E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2AA44  7000
    move.w  d0, $40(a6)                             ; 2AA46  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2AA4A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2AA4E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2AA52  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 2AA56  70a0
    jmp     toca_som                                ; 2AA58  4ef900003616

; --------------------------------------------------------------------------------
cavaleiro_estado_14:
    tst.b   $23(a6)                                 ; 2AA5E  4a2e0023  passo_do_script
    beq.w   loc_2AB06                               ; 2AA62  670000a2
    bsr.b   sub_2AA6A                               ; 2AA66  6102
    bra.b   cavaleiro_estado_15                     ; 2AA68  6046

; --------------------------------------------------------------------------------
sub_2AA6A:
    move.b  #$ff, $7b(a6)                           ; 2AA6A  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 2AA70  422e0079  golpe_recebido
    move.b  #$f, $22(a6)                            ; 2AA74  1d7c000f0022  estado
    lea.l   $2b076(pc), a0                          ; 2AA7A  41fa05fa  script_2B076
    move.l  a0, $28(a6)                             ; 2AA7E  2d480028  script
    clr.b   $23(a6)                                 ; 2AA82  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 2AA86  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 2AA8C  7000
    move.w  d0, $40(a6)                             ; 2AA8E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 2AA92  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 2AA96  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 2AA9A  3d40004a  alvo_vel_z
    subq.w  #$1, $ed5a.w                            ; 2AA9E  5378ed5a  inimigos_vivos
    move.b  $b(a6), $3f(a6)                         ; 2AAA2  1d6e000b003f  paleta; variante
    move.b  #$1e, $26(a6)                           ; 2AAA8  1d7c001e0026  temporizador
    rts                                             ; 2AAAE  4e75

; --------------------------------------------------------------------------------
cavaleiro_estado_15:
    btst.b  #$3, $0(a6)                             ; 2AAB0  082e00030000  flags
    beq.b   loc_2AAF2                               ; 2AAB6  673a
    tst.b   $26(a6)                                 ; 2AAB8  4a2e0026  temporizador
    beq.w   loc_2AB06                               ; 2AABC  67000048
    subq.b  #$1, $26(a6)                            ; 2AAC0  532e0026  temporizador
    bne.b   loc_2AACE                               ; 2AAC4  6608
    move.b  #$87, $b(a6)                            ; 2AAC6  1d7c0087000b  paleta
    bra.b   loc_2AAE2                               ; 2AACC  6014
loc_2AACE:
    move.b  $3f(a6), $b(a6)                         ; 2AACE  1d6e003f000b  variante; paleta
    btst.b  #$0, $26(a6)                            ; 2AAD4  082e00000026  temporizador
    bne.b   loc_2AAE2                               ; 2AADA  6606
    move.b  #$0, $b(a6)                             ; 2AADC  1d7c0000000b  paleta
loc_2AAE2:
    jsr     libera_paleta                           ; 2AAE2  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 2AAE8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   loc_2AB06                               ; 2AAEE  60000016
loc_2AAF2:
    clr.b   $7b(a6)                                 ; 2AAF2  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 2AAF6  426e0000  flags
    jsr     libera_paleta                           ; 2AAFA  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 2AB00  4ef900004400
loc_2AB06:
    jsr     acelera_x                               ; 2AB06  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 2AB0C  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 2AB12  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 2AB18  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 2AB1E  4eb90000c42c  Compara com o mapa de alturas.
    jsr     ia_distancias                           ; 2AB24  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 2AB2A  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 2AB30  4eb90000a938  Toca +$3E no segundo passo do script.
    cmpi.b  #$17, $22(a6)                           ; 2AB36  0c2e00170022  estado
    beq.b   loc_2AB6C                               ; 2AB3C  672e
    jsr     sub_0ADB2                               ; 2AB3E  4eb90000adb2
    tst.b   d0                                      ; 2AB44  4a00
    beq.b   loc_2AB56                               ; 2AB46  670e
    cmpi.b  #$3, $22(a6)                            ; 2AB48  0c2e00030022  estado
    bne.b   loc_2AB56                               ; 2AB4E  6606
    move.b  #$1, $25(a6)                            ; 2AB50  1d7c00010025
loc_2AB56:
    cmpi.b  #$e, $22(a6)                            ; 2AB56  0c2e000e0022  estado
    bne.b   loc_2AB6C                               ; 2AB5C  660e
    btst.b  #$2, $24(a6)                            ; 2AB5E  082e00020024  duracao_do_passo
    beq.b   loc_2AB6C                               ; 2AB64  6706
    jmp     oculta_sprite                           ; 2AB66  4ef900004400
loc_2AB6C:
    jmp     desenha_base_centro                     ; 2AB6C  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 2AB72
    dc.w    $4E71,$4E71,$4E71,$4E71,$5C00,$3C00,$4C00,$2C00; 2AB82
    dc.w    $2400,$4400,$3400,$5400                     ; 2AB92

tabela_de_estados_cavaleiro:            ; 2AB9A
    dc.l    cavaleiro_estado_00                         ; [00] $2A4F8
    dc.l    cavaleiro_estado_01                         ; [01] $2A552
    dc.l    cavaleiro_estado_02                         ; [02] $2A7AA
    dc.l    cavaleiro_estado_02                         ; [03] $2A7AA
    dc.l    cavaleiro_estado_02                         ; [04] $2A7AA
    dc.l    cavaleiro_estado_02                         ; [05] $2A7AA
    dc.l    cavaleiro_estado_06                         ; [06] $2A908
    dc.l    cavaleiro_estado_06                         ; [07] $2A908
    dc.l    cavaleiro_estado_06                         ; [08] $2A908
    dc.l    cavaleiro_estado_06                         ; [09] $2A908
    dc.l    cavaleiro_estado_10                         ; [10] $2A9B0
    dc.l    cavaleiro_estado_10                         ; [11] $2A9B0
    dc.l    cavaleiro_estado_10                         ; [12] $2A9B0
    dc.l    cavaleiro_estado_13                         ; [13] $2AA08
    dc.l    cavaleiro_estado_14                         ; [14] $2AA5E
    dc.l    cavaleiro_estado_15                         ; [15] $2AAB0
    dc.l    cavaleiro_estado_16                         ; [16] $2A856
    dc.l    cavaleiro_estado_16                         ; [17] $2A856
    dc.l    cavaleiro_estado_16                         ; [18] $2A856
    dc.l    cavaleiro_estado_16                         ; [19] $2A856
    dc.l    cavaleiro_estado_16                         ; [20] $2A856
    dc.l    cavaleiro_estado_16                         ; [21] $2A856
    dc.l    cavaleiro_estado_16                         ; [22] $2A856
    dc.l    cavaleiro_estado_23                         ; [23] $2A850
    dc.l    cavaleiro_estado_02                         ; [24] $2A7AA
    dc.l    cavaleiro_estado_02                         ; [25] $2A7AA
    dc.l    cavaleiro_estado_02                         ; [26] $2A7AA

tabela_de_reacoes_cavaleiro:            ; 2AC06
    dc.l    cavaleiro_reacao_00                         ; [00] $2A87A
    dc.l    cavaleiro_reacao_01                         ; [01] $2A8A0
    dc.l    cavaleiro_reacao_02                         ; [02] $2A8B4
    dc.l    cavaleiro_reacao_03                         ; [03] $2A8C2
    dc.l    cavaleiro_reacao_04                         ; [04] $2A922
    dc.l    cavaleiro_reacao_04                         ; [05] $2A922
    dc.l    cavaleiro_reacao_06                         ; [06] $2A934
    dc.l    cavaleiro_reacao_06                         ; [07] $2A934
    dc.l    cavaleiro_reacao_06                         ; [08] $2A934
    dc.l    cavaleiro_reacao_06                         ; [09] $2A934
    dc.l    cavaleiro_reacao_06                         ; [10] $2A934
tabela_de_alcance_dos_golpes_cavaleiro:            ; 2AC32
    dc.l    script_2AE60                                ; [00] $2AE60
    dc.l    script_2AE60                                ; [01] $2AE60
    dc.l    script_2AE60                                ; [02] $2AE60
    dc.l    script_2AE60                                ; [03] $2AE60
    dc.l    script_2AE60                                ; [04] $2AE60
    dc.l    script_2ADE6                                ; [05] $2ADE6
    dc.l    script_2AF1A                                ; [06] $2AF1A
tabela_de_golpes_cavaleiro:            ; 2AC4E
    dc.l    cavaleiro_golpe_0                           ; [00] $2A7F2
    dc.l    cavaleiro_golpe_0                           ; [01] $2A7F2
    dc.l    cavaleiro_golpe_0                           ; [02] $2A7F2
    dc.l    cavaleiro_golpe_0                           ; [03] $2A7F2
    dc.l    cavaleiro_golpe_0                           ; [04] $2A7F2
    dc.l    cavaleiro_golpe_5                           ; [05] $2A804
    dc.l    cavaleiro_golpe_6                           ; [06] $2A816
    dc.w    $0000,$00FF,$0000,$0000                     ; 2AC6A

script_2AC72:                    ; 2AC72  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx    0  dy    5  quadro 1088   caixa [-12, 12, -78, -10]
    ; dur  32  flags 1  dx   -1  dy    6  quadro 1089   caixa [-10, 14, -80, -12]
    dc.b    $10,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$40
    dc.b    $20,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$41
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AC8C

script_2AC96:                    ; 2AC96  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    0  dy    6  quadro 1086   caixa [-12, 12, -80, -12]
    ; dur   8  flags 1  dx   -1  dy    5  quadro 1087   caixa [-10, 14, -78, -10]
    ; dur   8  flags 1  dx    0  dy    5  quadro 1088   caixa [-12, 12, -78, -10]
    ; dur   8  flags 1  dx   -1  dy    6  quadro 1089   caixa [-10, 14, -80, -12]
    ; dur   8  flags 1  dx    0  dy    3  quadro 1090   caixa [-12, 12, -74, -6]
    ; dur   8  flags 1  dx   -1  dy    2  quadro 1091   caixa [-10, 14, -72, -4]
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$3E
    dc.b    $08,$01,$FF,$FF,$00,$05,$F6,$0E,$B2,$F6,$04,$3F
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$40
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$41
    dc.b    $08,$01,$00,$00,$00,$03,$F4,$0C,$B6,$FA,$04,$42
    dc.b    $08,$01,$FF,$FF,$00,$02,$F6,$0E,$B8,$FC,$04,$43
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2ACE0

script_2ACEA:                    ; 2ACEA  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx   -1  dy    2  quadro 1091   caixa [-10, 14, -72, -4]
    ; dur   8  flags 1  dx    0  dy    3  quadro 1090   caixa [-12, 12, -74, -6]
    ; dur   8  flags 1  dx   -1  dy    6  quadro 1089   caixa [-10, 14, -80, -12]
    ; dur   8  flags 1  dx    0  dy    5  quadro 1088   caixa [-12, 12, -78, -10]
    ; dur   8  flags 1  dx   -1  dy    5  quadro 1087   caixa [-10, 14, -78, -10]
    ; dur   8  flags 1  dx    0  dy    6  quadro 1086   caixa [-12, 12, -80, -12]
    dc.b    $08,$01,$FF,$FF,$00,$02,$F6,$0E,$B8,$FC,$04,$43
    dc.b    $08,$01,$00,$00,$00,$03,$F4,$0C,$B6,$FA,$04,$42
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$41
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$40
    dc.b    $08,$01,$FF,$FF,$00,$05,$F6,$0E,$B2,$F6,$04,$3F
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$3E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AD34

script_2AD3E:                    ; 2AD3E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    2  dy    2  quadro 1092   caixa [-16, 8, -72, -4]
    ; dur   8  flags 1  dx    1  dy    2  quadro 1093   caixa [-14, 10, -72, -4]
    ; dur   8  flags 1  dx    0  dy    5  quadro 1094   caixa [-12, 12, -78, -10]
    ; dur   8  flags 1  dx   -1  dy    6  quadro 1095   caixa [-10, 14, -80, -12]
    ; dur   8  flags 1  dx    0  dy    6  quadro 1096   caixa [-12, 12, -80, -12]
    ; dur   8  flags 1  dx    1  dy    4  quadro 1097   caixa [-14, 10, -76, -8]
    dc.b    $08,$01,$00,$02,$00,$02,$F0,$08,$B8,$FC,$04,$44
    dc.b    $08,$01,$00,$01,$00,$02,$F2,$0A,$B8,$FC,$04,$45
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$46
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$47
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$48
    dc.b    $08,$01,$00,$01,$00,$04,$F2,$0A,$B4,$F8,$04,$49
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AD88

script_2AD92:                    ; 2AD92  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    1  dy    4  quadro 1097   caixa [-14, 10, -76, -8]
    ; dur   8  flags 1  dx    0  dy    6  quadro 1096   caixa [-12, 12, -80, -12]
    ; dur   8  flags 1  dx   -1  dy    6  quadro 1095   caixa [-10, 14, -80, -12]
    ; dur   8  flags 1  dx    0  dy    5  quadro 1094   caixa [-12, 12, -78, -10]
    ; dur   8  flags 1  dx    1  dy    2  quadro 1093   caixa [-14, 10, -72, -4]
    ; dur   8  flags 1  dx    2  dy    2  quadro 1092   caixa [-16, 8, -72, -4]
    dc.b    $08,$01,$00,$01,$00,$04,$F2,$0A,$B4,$F8,$04,$49
    dc.b    $08,$01,$00,$00,$00,$06,$F4,$0C,$B0,$F4,$04,$48
    dc.b    $08,$01,$FF,$FF,$00,$06,$F6,$0E,$B0,$F4,$04,$47
    dc.b    $08,$01,$00,$00,$00,$05,$F4,$0C,$B2,$F6,$04,$46
    dc.b    $08,$01,$00,$01,$00,$02,$F2,$0A,$B8,$FC,$04,$45
    dc.b    $08,$01,$00,$02,$00,$02,$F0,$08,$B8,$FC,$04,$44
    dc.w    $FFFF,$0510,$0003,$0022,$BAF8               ; 2ADDC

script_2ADE6:                    ; 2ADE6  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  12  flags 1  dx   -4  dy    1  quadro 1118   caixa [-4, 20, -70, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro 1114   caixa [-12, 12, -68, 0]
    ; dur   4  flags 1  dx    4  dy    0  quadro 1115   caixa [-20, 4, -68, 0]
    ; dur   1  flags 1  dx   11  dy    0  quadro 1116   caixa [-34, -10, -68, 0]
    ; dur   3  flags 1  dx   11  dy    0  quadro 1116   caixa [-34, -10, -68, 0]
    ; dur   6  flags 1  dx   -2  dy    1  quadro 1117   caixa [-8, 16, -70, -2]
    ; dur  10  flags 1  dx   -4  dy    1  quadro 1118   caixa [-4, 20, -70, -2]
    dc.b    $0C,$01,$FF,$FC,$00,$01,$FC,$14,$BA,$FE,$04,$5E
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$BC,$00,$04,$5A
    dc.b    $04,$01,$00,$04,$00,$00,$EC,$04,$BC,$00,$04,$5B
    dc.b    $01,$01,$00,$0B,$00,$00,$DE,$F6,$BC,$00,$04,$5C
    dc.b    $03,$01,$00,$0B,$00,$00,$DE,$F6,$BC,$00,$04,$5C
    dc.b    $06,$01,$FF,$FE,$00,$01,$F8,$10,$BA,$FE,$04,$5D
    dc.b    $0A,$01,$FF,$FC,$00,$01,$FC,$14,$BA,$FE,$04,$5E
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 2AE3C
    dc.w    $8000,$0000,$8463,$01F4,$8000,$0000,$0C10,$0003; 2AE4C
    dc.w    $0036,$95EC                                 ; 2AE5C

script_2AE60:                    ; 2AE60  script de 12 bytes por passo, 11 passos
    dc.w    11
    ; dur  10  flags 1  dx   -4  dy    0  quadro 1098   caixa [-4, 20, -68, 0]
    ; dur   7  flags 1  dx   -4  dy    0  quadro 1098   caixa [-4, 20, -68, 0]
    ; dur   6  flags 1  dx   -4  dy    0  quadro 1099   caixa [-4, 20, -68, 0]
    ; dur   1  flags 1  dx   30  dy    0  quadro 1100   caixa [-72, -48, -68, 0]
    ; dur   3  flags 1  dx   30  dy    0  quadro 1100   caixa [-72, -48, -68, 0]
    ; dur   4  flags 1  dx    3  dy    0  quadro 1101   caixa [-18, 6, -68, 0]
    ; dur   6  flags 1  dx    4  dy    0  quadro 1102   caixa [-20, 4, -68, 0]
    ; dur   7  flags 1  dx    3  dy    0  quadro 1101   caixa [-18, 6, -68, 0]
    ; dur   8  flags 1  dx   30  dy    0  quadro 1100   caixa [-72, -48, -68, 0]
    ; dur   8  flags 1  dx   -4  dy    0  quadro 1099   caixa [-4, 20, -68, 0]
    ; dur   9  flags 1  dx   -4  dy    0  quadro 1098   caixa [-4, 20, -68, 0]
    dc.b    $0A,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4A
    dc.b    $07,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4A
    dc.b    $06,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4B
    dc.b    $01,$01,$00,$1E,$00,$00,$B8,$D0,$BC,$00,$04,$4C
    dc.b    $03,$01,$00,$1E,$00,$00,$B8,$D0,$BC,$00,$04,$4C
    dc.b    $04,$01,$00,$03,$00,$00,$EE,$06,$BC,$00,$04,$4D
    dc.b    $06,$01,$00,$04,$00,$00,$EC,$04,$BC,$00,$04,$4E
    dc.b    $07,$01,$00,$03,$00,$00,$EE,$06,$BC,$00,$04,$4D
    dc.b    $08,$01,$00,$1E,$00,$00,$B8,$D0,$BC,$00,$04,$4C
    dc.b    $08,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4B
    dc.b    $09,$01,$FF,$FC,$00,$00,$FC,$14,$BC,$00,$04,$4A
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8461,$F9DD; 2AEE6
    dc.w    $8461,$F9DD,$8462,$33EF,$8000,$0000,$8000,$0000; 2AEF6
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$0110,$0001; 2AF06
    dc.w    $001A,$D800                                 ; 2AF16

script_2AF1A:                    ; 2AF1A  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  30  flags 1  dx    1  dy    0  quadro 1110   caixa [-1, -1, 0, 0]
    ; dur   6  flags 1  dx    4  dy    0  quadro 1107   caixa [-4, -4, 0, 0]
    ; dur   6  flags 1  dx    2  dy    0  quadro 1108   caixa [-2, -2, 0, 0]
    ; dur   8  flags 1  dx    1  dy    0  quadro 1109   caixa [-1, -1, 0, 0]
    ; dur  14  flags 1  dx    1  dy    0  quadro 1110   caixa [-1, -1, 0, 0]
    dc.b    $1E,$01,$00,$01,$00,$00,$FF,$FF,$00,$00,$04,$56
    dc.b    $06,$01,$00,$04,$00,$00,$FC,$FC,$00,$00,$04,$53
    dc.b    $06,$01,$00,$02,$00,$00,$FE,$FE,$00,$00,$04,$54
    dc.b    $08,$01,$00,$01,$00,$00,$FF,$FF,$00,$00,$04,$55
    dc.b    $0E,$01,$00,$01,$00,$00,$FF,$FF,$00,$00,$04,$56
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AF58

script_2AF62:                    ; 2AF62  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx   -4  dy    0  quadro 1103   caixa [-8, 16, -68, 0]
    ; dur   6  flags 1  dx   -8  dy    0  quadro 1104   caixa [-4, 20, -68, 0]
    dc.b    $3C,$01,$FF,$FC,$00,$00,$F8,$10,$BC,$00,$04,$4F
    dc.b    $06,$01,$FF,$F8,$00,$00,$FC,$14,$BC,$00,$04,$50
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AF7C

script_2AF86:                    ; 2AF86  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx   -4  dy    1  quadro 1120   caixa [-6, 14, -41, -1]
    ; dur  16  flags 1  dx   -8  dy    0  quadro 1104   caixa [-4, 20, -68, 0]
    ; dur   6  flags 1  dx   -4  dy    0  quadro 1103   caixa [-8, 16, -68, 0]
    dc.b    $3C,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$04,$60
    dc.b    $10,$01,$FF,$F8,$00,$00,$FC,$14,$BC,$00,$04,$50
    dc.b    $06,$01,$FF,$FC,$00,$00,$F8,$10,$BC,$00,$04,$4F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AFAC

script_2AFB6:                    ; 2AFB6  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx   -4  dy    1  quadro 1120   caixa [-6, 14, -41, -1]
    ; dur  16  flags 1  dx   -5  dy    1  quadro 1119   caixa [-5, 15, -41, -1]
    dc.b    $3C,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$04,$60
    dc.b    $10,$01,$FF,$FB,$00,$01,$FB,$0F,$D7,$FF,$04,$5F
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2AFD0

script_2AFDA:                    ; 2AFDA  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur  12  flags 1  dx    0  dy    4  quadro 1113   caixa [0, 0, -4, -4]
    ; dur   6  flags 1  dx   -8  dy    0  quadro 1104   caixa [8, 8, 0, 0]
    ; dur   8  flags 1  dx    2  dy  -10  quadro 1105   caixa [-2, -2, 10, 10]
    ; dur 255  flags 1  dx    0  dy    3  quadro 1106   caixa [0, 0, -3, -3]
    ; dur 255  flags 1  dx    0  dy    3  quadro 1106   caixa [0, 0, -3, -3]
    dc.b    $0C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59
    dc.b    $06,$01,$FF,$F8,$00,$00,$08,$08,$00,$00,$04,$50
    dc.b    $08,$01,$00,$02,$FF,$F6,$FE,$FE,$0A,$0A,$04,$51
    dc.b    $FF,$01,$00,$00,$00,$03,$00,$00,$FD,$FD,$04,$52
    dc.b    $FF,$01,$00,$00,$00,$03,$00,$00,$FD,$FD,$04,$52
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B018

script_2B022:                    ; 2B022  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx   -3  dy    0  quadro 1112   caixa [3, 3, 0, 0]
    ; dur  60  flags 1  dx    0  dy    4  quadro 1113   caixa [0, 0, -4, -4]
    ; dur   8  flags 1  dx    0  dy    0  quadro 1111   caixa [0, 0, 0, 0]
    dc.b    $08,$01,$FF,$FD,$00,$00,$03,$03,$00,$00,$04,$58
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$04,$57
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B048

script_2B052:                    ; 2B052  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   1  flags 1  dx    0  dy    4  quadro 1113   caixa [0, 0, -4, -4]
    ; dur   1  flags 1  dx    0  dy    4  quadro 1113   caixa [0, 0, -4, -4]
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59
    dc.b    $01,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B06C

script_2B076:                    ; 2B076  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy    4  quadro 1113   caixa [0, 0, -4, -4]
    dc.b    $3C,$01,$00,$00,$00,$04,$00,$00,$FC,$FC,$04,$59
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 2B084

script_2B08E:                    ; 2B08E  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur   2  flags 0  dx    0  dy    0  quadro    0   caixa [0, 0, 0, 0]
    ; dur   8  flags 0  dx    0  dy    0  quadro    0   caixa [0, 0, 0, 0]
    dc.b    $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    dc.b    $08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    dc.w    $FFFF,$4E71,$4E71                           ; 2B0A8
