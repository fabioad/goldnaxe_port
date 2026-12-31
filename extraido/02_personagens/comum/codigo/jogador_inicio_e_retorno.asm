; ====================================================================================================
; Golden Axe (Sega System 16B) - Jogadores: criacao, volta apos a morte, vitoria e magia recebida
; ROM do 68000: $0A668 a $0A8CF
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_0A668:
    lea.l   $d33a.l, a0                             ; 0A668  41f90000d33a
    move.w  (a0), d0                                ; 0A66E  3010
    lea.l   $d33f.l, a0                             ; 0A670  41f90000d33f
    btst.l  d0, (a0)                                ; 0A676  0110
    bne.b   loc_0A67C                               ; 0A678  6602
    rts                                             ; 0A67A  4e75
loc_0A67C:
    lea.l   $110132.l, a0                           ; 0A67C  41f900110132
    lea.l   $d2d2(pc), a1                           ; 0A682  43fa2c4e
    move.w  #$200, d0                               ; 0A686  303c0200
    moveq   #$0, d1                                 ; 0A68A  7200
    move.b  $ed4a.w, d1                             ; 0A68C  1238ed4a  fase
    tst.b   $ecc0.w                                 ; 0A690  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_0A698                               ; 0A694  6702
    addq.b  #$5, d1                                 ; 0A696  5a01
loc_0A698:
    lsl.w   #$3, d1                                 ; 0A698  e749
    adda.w  d1, a1                                  ; 0A69A  d2c1
    moveq   #$7, d2                                 ; 0A69C  7407

; --------------------------------------------------------------------------------
sub_0A69E:
    moveq   #$0, d1                                 ; 0A69E  7200
    move.b  (a1)+, d1                               ; 0A6A0  1219
    add.w   d0, d1                                  ; 0A6A2  d240
    move.w  d1, (a0)+                               ; 0A6A4  30c1
    dbra    d2, sub_0A69E                           ; 0A6A6  51cafff6
loc_0A6AA:
    rts                                             ; 0A6AA  4e75

; --------------------------------------------------------------------------------
sub_0A6AC:
    tst.b   $ecc0.w                                 ; 0A6AC  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_0A6AA                               ; 0A6B0  67f8
    lea.l   $d33a.l, a0                             ; 0A6B2  41f90000d33a
    move.w  (a0), d0                                ; 0A6B8  3010
    lea.l   $d33d.l, a0                             ; 0A6BA  41f90000d33d
    btst.l  d0, (a0)                                ; 0A6C0  0110
    bne.b   loc_0A6C6                               ; 0A6C2  6602
    rts                                             ; 0A6C4  4e75
loc_0A6C6:
    cmpi.w  #$1, $ec2a.w                            ; 0A6C6  0c780001ec2a  contador_de_quadros
    beq.b   loc_0A6DC                               ; 0A6CC  670e
    cmpi.w  #$78, $ec2a.w                           ; 0A6CE  0c780078ec2a  contador_de_quadros
    bne.b   loc_0A6AA                               ; 0A6D4  66d4
    jmp     sub_03976                               ; 0A6D6  4ef900003976
loc_0A6DC:
    lea.l   $1102cc.l, a0                           ; 0A6DC  41f9001102cc
    lea.l   $d31a(pc), a1                           ; 0A6E2  43fa2c36
    move.w  #$200, d0                               ; 0A6E6  303c0200
    moveq   #$a, d2                                 ; 0A6EA  740a
    bsr.w   sub_0A69E                               ; 0A6EC  6100ffb0
    lea.l   $1103c4.l, a0                           ; 0A6F0  41f9001103c4
    move.w  #$0, d0                                 ; 0A6F6  303c0000
    moveq   #$13, d2                                ; 0A6FA  7413
    bra.w   sub_0A69E                               ; 0A6FC  6000ffa0

; --------------------------------------------------------------------------------
cria_jogador_1:
    lea.l   $ec28.w, a0                             ; 0A700  41f8ec28
    lea.l   $c000.w, a6                             ; 0A704  4df8c000  objetos
    move.b  #$0, $ed09.w                            ; 0A708  11fc0000ed09
    lea.l   $e000.w, a5                             ; 0A70E  4bf8e000  jogador1
    move.w  #$ffd0, d3                              ; 0A712  363cffd0
    moveq   #$18, d7                                ; 0A716  7e18
    btst.b  #$6, $ec26.w                            ; 0A718  08380006ec26
    bne.b   cria_jogador                            ; 0A71E  664e
    tst.b   $ecc9.w                                 ; 0A720  4a38ecc9  magia_pedida
    bne.b   cria_jogador                            ; 0A724  6648
    move.w  #$80, d3                                ; 0A726  363c0080
    moveq   #$0, d7                                 ; 0A72A  7e00
    tst.b   $ecc0.w                                 ; 0A72C  4a38ecc0  bonus_dos_gnomos
    beq.b   cria_jogador                            ; 0A730  673c
    move.w  #$70, d3                                ; 0A732  363c0070
    bra.b   cria_jogador                            ; 0A736  6036

; --------------------------------------------------------------------------------
cria_jogador_2:
    lea.l   $ec29.w, a0                             ; 0A738  41f8ec29
    lea.l   $c200.w, a6                             ; 0A73C  4df8c200  objeto_jogador2
    move.b  #$4, $ed09.w                            ; 0A740  11fc0004ed09
    lea.l   $e080.w, a5                             ; 0A746  4bf8e080  jogador2
    move.w  #$ffe0, d3                              ; 0A74A  363cffe0
    moveq   #$20, d7                                ; 0A74E  7e20
    btst.b  #$6, $ec26.w                            ; 0A750  08380006ec26
    bne.b   cria_jogador                            ; 0A756  6616
    tst.b   $ecc9.w                                 ; 0A758  4a38ecc9  magia_pedida
    bne.b   cria_jogador                            ; 0A75C  6610
    move.w  #$a0, d3                                ; 0A75E  363c00a0
    moveq   #$0, d7                                 ; 0A762  7e00
    tst.b   $ecc0.w                                 ; 0A764  4a38ecc0  bonus_dos_gnomos
    beq.b   cria_jogador                            ; 0A768  6704
    move.w  #$d0, d3                                ; 0A76A  363c00d0

; --------------------------------------------------------------------------------
; Parte comum.
cria_jogador:
    move.w  a0, $1c(a5)                             ; 0A76E  3b48001c
    movea.l a6, a0                                  ; 0A772  204e
    moveq   #$0, d0                                 ; 0A774  7000
    move.w  #$1f, d1                                ; 0A776  323c001f
    move.b  $8(a6), d2                              ; 0A77A  142e0008  numero_do_slot
loc_0A77E:
    move.l  d0, (a0)+                               ; 0A77E  20c0
    dbra    d1, loc_0A77E                           ; 0A780  51c9fffc
    move.w  #$8000, $0(a6)                          ; 0A784  3d7c80000000  flags
    move.b  d2, $8(a6)                              ; 0A78A  1d420008  numero_do_slot
    move.b  #$2, $9(a6)                             ; 0A78E  1d7c00020009  ordem_de_desenho
    move.b  #$1, $24(a6)                            ; 0A794  1d7c00010024  duracao_do_passo
    move.b  #$1, $d(a6)                             ; 0A79A  1d7c0001000d
    move.b  $38(a5), d0                             ; 0A7A0  102d0038
    bne.b   loc_0A7AA                               ; 0A7A4  6604
    move.b  $ec9e.w, d0                             ; 0A7A6  1038ec9e
loc_0A7AA:
    move.b  d0, $70(a6)                             ; 0A7AA  1d400070  energia
    move.w  #$f808, $52(a6)                         ; 0A7AE  3d7cf8080052
    move.w  a5, $38(a6)                             ; 0A7B4  3d4d0038  registro_de_ia
    move.w  $ed32.w, d0                             ; 0A7B8  3038ed32  camera_x
    add.w   d3, d0                                  ; 0A7BC  d043
    move.w  d0, $10(a6)                             ; 0A7BE  3d400010  x
    move.w  d0, $2c(a6)                             ; 0A7C2  3d40002c  x_base
    move.w  d0, $1c(a6)                             ; 0A7C6  3d40001c
    bsr.w   sub_0C0EE                               ; 0A7CA  61001922
    move.w  $30(a6), d0                             ; 0A7CE  302e0030  z_base
    add.w   d7, d0                                  ; 0A7D2  d047
    move.w  d0, $14(a6)                             ; 0A7D4  3d400014  z
    move.w  d0, $30(a6)                             ; 0A7D8  3d400030  z_base
    move.w  d0, $1e(a6)                             ; 0A7DC  3d40001e
    lea.l   $ccd6(pc), a0                           ; 0A7E0  41fa24f4  tabela_0CCD6
    moveq   #$0, d0                                 ; 0A7E4  7000
    move.b  $37(a5), d0                             ; 0A7E6  102d0037
    add.w   d0, d0                                  ; 0A7EA  d040
    add.w   d0, d0                                  ; 0A7EC  d040
    movea.l (a0, d0.w), a0                          ; 0A7EE  20700000
    jmp     (a0)                                    ; 0A7F2  4ed0

; --------------------------------------------------------------------------------
sub_0A7F4:
    lea.l   $110376.l, a0                           ; 0A7F4  41f900110376
    lea.l   $d2a8(pc), a1                           ; 0A7FA  43fa2aac
    move.w  (a1), (a0)                              ; 0A7FE  3091
    rts                                             ; 0A800  4e75

; --------------------------------------------------------------------------------
sub_0A802:
    move.w  a6, -(a7)                               ; 0A802  3f0e
    cmpi.b  #$1, $ec28.w                            ; 0A804  0c380001ec28
    bne.b   loc_0A812                               ; 0A80A  6606
    move.b  #$1, $ecce.w                            ; 0A80C  11fc0001ecce
loc_0A812:
    cmpi.b  #$1, $ec29.w                            ; 0A812  0c380001ec29
    bne.b   loc_0A820                               ; 0A818  6606
    move.b  #$1, $eccf.w                            ; 0A81A  11fc0001eccf
loc_0A820:
    movea.w (a7)+, a6                               ; 0A820  3c5f
    rts                                             ; 0A822  4e75

; --------------------------------------------------------------------------------
sub_0A824:
    movea.w $38(a6), a1                             ; 0A824  326e0038  registro_de_ia
    adda.w  #$3b, a1                                ; 0A828  d2fc003b
    moveq   #$0, d0                                 ; 0A82C  7000
    move.b  $ed4a.w, d0                             ; 0A82E  1038ed4a  fase
    add.w   d0, d0                                  ; 0A832  d040
    adda.w  d0, a1                                  ; 0A834  d2c0
    addq.b  #$1, (a1)                               ; 0A836  5211
    rts                                             ; 0A838  4e75

; --------------------------------------------------------------------------------
sub_0A83A:
    lea.l   $a868(pc), a0                           ; 0A83A  41fa002c
    move.l  a0, $2(a6)                              ; 0A83E  2d480002  manipulador
    lea.l   $d2aa(pc), a0                           ; 0A842  41fa2a66  script_0D2AA
    move.l  a0, $28(a6)                             ; 0A846  2d480028  script
    move.b  #$60, $b(a6)                            ; 0A84A  1d7c0060000b  paleta
    clr.b   $c(a6)                                  ; 0A850  422e000c  direcao(b7)/costas(b4)
    clr.b   $e(a6)                                  ; 0A854  422e000e
    clr.b   $23(a6)                                 ; 0A858  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0A85C  1d7c00010024  duracao_do_passo
    jsr     libera_paleta                           ; 0A862  4eb90000400e  Libera a linha de paleta do objeto.

; --------------------------------------------------------------------------------
sub_0A868:
    cmpi.b  #$2, $eccc.w                            ; 0A868  0c380002eccc
    bne.b   loc_0A89A                               ; 0A86E  662a
    jsr     restaura_posicao                        ; 0A870  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 0A876  4a2e0023  passo_do_script
    bne.b   loc_0A894                               ; 0A87A  6618
    cmpi.b  #$2, $24(a6)                            ; 0A87C  0c2e00020024  duracao_do_passo
    bne.b   loc_0A894                               ; 0A882  6610
    clr.w   $0(a6)                                  ; 0A884  426e0000  flags
    jsr     libera_paleta                           ; 0A888  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 0A88E  4ef900004400
loc_0A894:
    jsr     script_com_caixa_salvando               ; 0A894  4eb90000bd54  Salva a posicao base e cai em $BD66.
loc_0A89A:
    jmp     desenha_base_centro                     ; 0A89A  4ef9000041fa

; --------------------------------------------------------------------------------
sub_0A8A0:
    btst.b  #$3, $0(a6)                             ; 0A8A0  082e00030000  flags
    beq.w   loc_0A936                               ; 0A8A6  6700008e
    move.b  #$5, $79(a6)                            ; 0A8AA  1d7c00050079  golpe_recebido
    move.b  $eca0.w, $7a(a6)                        ; 0A8B0  1d78eca0007a
    clr.b   $5b(a6)                                 ; 0A8B6  422e005b
    cmpi.b  #$4, $eca1.w                            ; 0A8BA  0c380004eca1
    bcs.b   loc_0A8C8                               ; 0A8C0  6506
    move.b  #$1, $5b(a6)                            ; 0A8C2  1d7c0001005b
loc_0A8C8:
    move.b  $a(a6), d0                              ; 0A8C8  102e000a
    move.w  $6(a6), d1                              ; 0A8CC  322e0006  quadro
