; ====================================================================================================
; Golden Axe (Sega System 16B) - Death Adder: IA propria, machado e magia
; ROM do 68000: $34C90 a $36305
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_34C90:
    moveq   #$0, d0                                 ; 34C90  7000
    moveq   #$0, d1                                 ; 34C92  7200
    cmpi.w  #$f0, $5c(a6)                           ; 34C94  0c6e00f0005c
    bcs.b   loc_34CF2                               ; 34C9A  6556
    cmpi.b  #$1, $ec28.w                            ; 34C9C  0c380001ec28
    bne.w   loc_34CB2                               ; 34CA2  6600000e
    lea.l   $c000.w, a5                             ; 34CA6  4bf8c000  objetos
    tst.b   $7b(a5)                                 ; 34CAA  4a2d007b
    bmi.b   loc_34CB2                               ; 34CAE  6b02
    bsr.b   sub_34CF4                               ; 34CB0  6142
loc_34CB2:
    movem.w d0-d1, -(a7)                            ; 34CB2  48a7c000
    moveq   #$0, d0                                 ; 34CB6  7000
    moveq   #$0, d1                                 ; 34CB8  7200
    cmpi.b  #$1, $ec29.w                            ; 34CBA  0c380001ec29
    bne.w   loc_34CD0                               ; 34CC0  6600000e
    lea.l   $c200.w, a5                             ; 34CC4  4bf8c200  objeto_jogador2
    tst.b   $7b(a5)                                 ; 34CC8  4a2d007b
    bmi.b   loc_34CD0                               ; 34CCC  6b02
    bsr.b   sub_34CF4                               ; 34CCE  6124
loc_34CD0:
    movem.w (a7)+, d2-d3                            ; 34CD0  4c9f000c
    lea.l   $c200.w, a5                             ; 34CD4  4bf8c200  objeto_jogador2
    tst.b   d0                                      ; 34CD8  4a00
    beq.b   loc_34CE4                               ; 34CDA  6708
    tst.b   d2                                      ; 34CDC  4a02
    beq.b   loc_34CEA                               ; 34CDE  670a
    cmp.w   d3, d1                                  ; 34CE0  b243
    bcc.b   loc_34CEA                               ; 34CE2  6406
loc_34CE4:
    lea.l   $c000.w, a5                             ; 34CE4  4bf8c000  objetos
    move.w  d2, d0                                  ; 34CE8  3002
loc_34CEA:
    tst.b   d0                                      ; 34CEA  4a00
    beq.b   loc_34CF2                               ; 34CEC  6704
    move.b  d0, $c(a6)                              ; 34CEE  1d40000c  direcao(b7)/costas(b4)
loc_34CF2:
    rts                                             ; 34CF2  4e75

; --------------------------------------------------------------------------------
sub_34CF4:
    move.w  $2c(a5), d0                             ; 34CF4  302d002c
    move.w  $30(a5), d1                             ; 34CF8  322d0030
    move.w  $2c(a6), d2                             ; 34CFC  342e002c  x_base
    move.w  $30(a6), d3                             ; 34D00  362e0030  z_base
    jsr     sub_0375C                               ; 34D04  4eb90000375c
    moveq   #$40, d0                                ; 34D0A  7040
    addi.w  #$10, d1                                ; 34D0C  06410010
    andi.w  #$1ff, d1                               ; 34D10  024101ff
    cmpi.w  #$21, d1                                ; 34D14  0c410021
    bcs.b   loc_34D2A                               ; 34D18  6510
    moveq   #$80, d0                                ; 34D1A  7080
    subi.w  #$100, d1                               ; 34D1C  04410100
    cmpi.w  #$21, d1                                ; 34D20  0c410021
    bcs.b   loc_34D2A                               ; 34D24  6504
    moveq   #$0, d0                                 ; 34D26  7000
    rts                                             ; 34D28  4e75
loc_34D2A:
    move.w  $2c(a5), d1                             ; 34D2A  322d002c
    sub.w   $2c(a6), d1                             ; 34D2E  926e002c  x_base
    bpl.b   loc_34D36                               ; 34D32  6a02
    neg.w   d1                                      ; 34D34  4441
loc_34D36:
    cmpi.w  #$50, d1                                ; 34D36  0c410050
    bcc.b   loc_34D3E                               ; 34D3A  6402
    moveq   #$0, d0                                 ; 34D3C  7000
loc_34D3E:
    rts                                             ; 34D3E  4e75

; --------------------------------------------------------------------------------
; Cria Death Adder no fim da fase 5.
cria_death_adder:
    move.w  a6, -(a7)                               ; 34D40  3f0e
    bsr.b   sub_34D48                               ; 34D42  6104
    movea.w (a7)+, a6                               ; 34D44  3c5f
    rts                                             ; 34D46  4e75

; --------------------------------------------------------------------------------
sub_34D48:
    lea.l   $c400.w, a6                             ; 34D48  4df8c400
    move.w  #$f, d0                                 ; 34D4C  303c000f
loc_34D50:
    tst.b   $0(a6)                                  ; 34D50  4a2e0000  flags
    bne.b   loc_34D5C                               ; 34D54  6606
    tst.b   $80(a6)                                 ; 34D56  4a2e0080  objeto_acoplado
    beq.b   loc_34D7C                               ; 34D5A  6720
loc_34D5C:
    lea.l   $100(a6), a6                            ; 34D5C  4dee0100  acoplado.objeto_acoplado
    dbra    d0, loc_34D50                           ; 34D60  51c8ffee
    lea.l   $c400.w, a6                             ; 34D64  4df8c400
    move.w  #$f, d0                                 ; 34D68  303c000f
loc_34D6C:
    tst.b   $70(a6)                                 ; 34D6C  4a2e0070  energia
    beq.b   loc_34D7C                               ; 34D70  670a
    lea.l   $100(a6), a6                            ; 34D72  4dee0100  acoplado.objeto_acoplado
    dbra    d0, loc_34D6C                           ; 34D76  51c8fff4
    rts                                             ; 34D7A  4e75
loc_34D7C:
    bsr.b   sub_34D94                               ; 34D7C  6116
    move.w  #$8000, $0(a6)                          ; 34D7E  3d7c80000000  flags
    move.w  #$1561, $10(a6)                         ; 34D84  3d7c15610010  x
    move.w  #$1008, $14(a6)                         ; 34D8A  3d7c10080014  z
    bsr.b   sub_34DD2                               ; 34D90  6140
    bra.b   loc_34E02                               ; 34D92  606e

; --------------------------------------------------------------------------------
sub_34D94:
    movea.l a6, a0                                  ; 34D94  204e
    move.w  #$3f, d0                                ; 34D96  303c003f
    moveq   #$0, d1                                 ; 34D9A  7200
    move.b  $8(a6), d2                              ; 34D9C  142e0008  numero_do_slot
    move.b  $88(a6), d3                             ; 34DA0  162e0088  acoplado.numero_do_slot
loc_34DA4:
    move.l  d1, (a0)+                               ; 34DA4  20c1
    dbra    d0, loc_34DA4                           ; 34DA6  51c8fffc
    move.b  d2, $8(a6)                              ; 34DAA  1d420008  numero_do_slot
    move.b  #$2, $9(a6)                             ; 34DAE  1d7c00020009  ordem_de_desenho
    move.b  #$1, $d(a6)                             ; 34DB4  1d7c0001000d
    move.b  #$80, $c(a6)                            ; 34DBA  1d7c0080000c  direcao(b7)/costas(b4)
    move.b  d3, $88(a6)                             ; 34DC0  1d430088  acoplado.numero_do_slot
    move.b  #$2, $89(a6)                            ; 34DC4  1d7c00020089  acoplado.ordem_de_desenho
    move.b  #$1, $8d(a6)                            ; 34DCA  1d7c0001008d
    rts                                             ; 34DD0  4e75

; --------------------------------------------------------------------------------
sub_34DD2:
    lea.l   $ed60.w, a4                             ; 34DD2  49f8ed60  registros_de_ia
    moveq   #$0, d0                                 ; 34DD6  7000
    move.b  $8(a6), d0                              ; 34DD8  102e0008  numero_do_slot
    move.b  d0, d1                                  ; 34DDC  1200
    subq.w  #$8, d0                                 ; 34DDE  5140
    andi.w  #$1e, d0                                ; 34DE0  0240001e
    move.w  d0, d2                                  ; 34DE4  3400
    add.w   d0, d0                                  ; 34DE6  d040
    add.w   d0, d0                                  ; 34DE8  d040
    add.w   d2, d0                                  ; 34DEA  d042
    adda.w  d0, a4                                  ; 34DEC  d8c0
    clr.l   (a4)                                    ; 34DEE  4294
    move.b  d1, (a4)                                ; 34DF0  1881
    move.w  a4, $38(a6)                             ; 34DF2  3d4c0038  registro_de_ia
    lsr.w   #$1, d2                                 ; 34DF6  e24a
    andi.w  #$7, d2                                 ; 34DF8  02420007
    move.b  d2, $f(a6)                              ; 34DFC  1d42000f  fase_de_decisao
    rts                                             ; 34E00  4e75
loc_34E02:
    move.b  #$50, $b(a6)                            ; 34E02  1d7c0050000b  paleta
    lea.l   $34e56(pc), a0                          ; 34E08  41fa004c  death_adder
    move.l  a0, $2(a6)                              ; 34E0C  2d480002  manipulador
    lea.l   $35c58(pc), a0                          ; 34E10  41fa0e46  script_35C58
    move.l  a0, $28(a6)                             ; 34E14  2d480028  script
    move.w  #$f808, $52(a6)                         ; 34E18  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 34E1E  1d7c00010024  duracao_do_passo
    move.b  #$80, $70(a6)                           ; 34E24  1d7c00800070  energia
    move.b  #$ff, $71(a6)                           ; 34E2A  1d7c00ff0071
    move.b  #$10, $73(a6)                           ; 34E30  1d7c00100073  golpes_que_da
    move.b  #$3f, $72(a6)                           ; 34E36  1d7c003f0072  golpes_que_recebe
    move.w  #$3c, $74(a6)                           ; 34E3C  3d7c003c0074  parametro_de_aparicao
    jsr     aloca_paleta                            ; 34E42  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 34E48  4eb90000c174
    moveq   #$50, d0                                ; 34E4E  7050
    jmp     cria_arma                               ; 34E50  4ef90000aeb0

; --------------------------------------------------------------------------------
; Manipulador de Death Adder.
death_adder:
    addq.w  #$1, $5c(a6)                            ; 34E56  526e005c
    tst.b   $ec9f.w                                 ; 34E5A  4a38ec9f  magia_em_curso
    beq.b   loc_34E7C                               ; 34E5E  671c
    cmpi.b  #$e, $22(a6)                            ; 34E60  0c2e000e0022  estado
    beq.b   loc_34E76                               ; 34E66  670e
    cmpi.b  #$f, $22(a6)                            ; 34E68  0c2e000f0022  estado
    beq.b   loc_34E76                               ; 34E6E  6706
    jmp     sub_0A8A0                               ; 34E70  4ef90000a8a0
loc_34E76:
    jmp     desenha_base_centro                     ; 34E76  4ef9000041fa
loc_34E7C:
    jsr     restaura_posicao                        ; 34E7C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     ia_sorteia_temperamento                 ; 34E82  4eb900018c76  A cada 128 quadros troca +$3D.
    bclr.b  #$7, $d(a6)                             ; 34E88  08ae0007000d
    tst.b   $79(a6)                                 ; 34E8E  4a2e0079  golpe_recebido
    beq.b   loc_34EAE                               ; 34E92  671a
    clr.w   $74(a6)                                 ; 34E94  426e0074  parametro_de_aparicao
    lea.l   $35bec(pc), a0                          ; 34E98  41fa0d52  tabela_de_reacoes_death_adder
    moveq   #$0, d0                                 ; 34E9C  7000
    move.b  $79(a6), d0                             ; 34E9E  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 34EA2  5340
    add.w   d0, d0                                  ; 34EA4  d040
    add.w   d0, d0                                  ; 34EA6  d040
    movea.l (a0, d0.w), a0                          ; 34EA8  20700000
    jsr     (a0)                                    ; 34EAC  4e90
loc_34EAE:
    btst.b  #$3, $0(a6)                             ; 34EAE  082e00030000  flags
    bne.b   loc_34EE2                               ; 34EB4  662c
    cmpi.b  #$e, $22(a6)                            ; 34EB6  0c2e000e0022  estado
    beq.b   loc_34EE2                               ; 34EBC  6724
    cmpi.b  #$f, $22(a6)                            ; 34EBE  0c2e000f0022  estado
    beq.b   loc_34EE2                               ; 34EC4  671c
    cmpi.w  #$1500, $54(a6)                         ; 34EC6  0c6e15000054  altura_do_chao
    bcs.b   loc_34EE2                               ; 34ECC  6514
    cmpi.w  #$1400, $18(a6)                         ; 34ECE  0c6e14000018  y
    bcs.b   loc_34EE2                               ; 34ED4  650c
    moveq   #$8, d1                                 ; 34ED6  7208
    jsr     ia_perde_registro                       ; 34ED8  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   sub_35878                               ; 34EDE  61000998
loc_34EE2:
    moveq   #$0, d6                                 ; 34EE2  7c00
    moveq   #$0, d7                                 ; 34EE4  7e00
    movea.w $38(a6), a4                             ; 34EE6  386e0038  registro_de_ia
    lea.l   $35b80(pc), a0                          ; 34EEA  41fa0c94  tabela_de_estados_death_adder
    moveq   #$0, d0                                 ; 34EEE  7000
    move.b  $22(a6), d0                             ; 34EF0  102e0022  estado
    add.w   d0, d0                                  ; 34EF4  d040
    add.w   d0, d0                                  ; 34EF6  d040
    movea.l (a0, d0.w), a0                          ; 34EF8  20700000
    jmp     (a0)                                    ; 34EFC  4ed0
loc_34EFE:
    move.b  #$0, $22(a6)                            ; 34EFE  1d7c00000022  estado
    lea.l   $35c58(pc), a0                          ; 34F04  41fa0d52  script_35C58
    move.l  a0, $28(a6)                             ; 34F08  2d480028  script
    clr.b   $23(a6)                                 ; 34F0C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 34F10  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 34F16  7000
    move.w  d0, $40(a6)                             ; 34F18  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 34F1C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 34F20  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 34F24  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
death_adder_estado_00:
    tst.w   $74(a6)                                 ; 34F28  4a6e0074  parametro_de_aparicao
    beq.b   loc_34F54                               ; 34F2C  6726
    cmpi.w  #$1000, $74(a6)                         ; 34F2E  0c6e10000074  parametro_de_aparicao
    bcs.b   loc_34F48                               ; 34F34  6512
    move.w  $74(a6), d0                             ; 34F36  302e0074  parametro_de_aparicao
    andi.w  #$f, d0                                 ; 34F3A  0240000f
    cmp.w   $ed5a.w, d0                             ; 34F3E  b078ed5a  inimigos_vivos
    bcc.b   loc_34F50                               ; 34F42  640c
    bra.w   loc_35AF4                               ; 34F44  60000bae
loc_34F48:
    subq.w  #$1, $74(a6)                            ; 34F48  536e0074  parametro_de_aparicao
    bra.w   loc_35AF4                               ; 34F4C  60000ba6
loc_34F50:
    clr.w   $74(a6)                                 ; 34F50  426e0074  parametro_de_aparicao
loc_34F54:
    bsr.w   death_adder_estado_04                   ; 34F54  610003a6
    tst.w   d3                                      ; 34F58  4a43
    bpl.w   loc_3531E                               ; 34F5A  6a0003c2
    bsr.w   sub_34C90                               ; 34F5E  6100fd30
    tst.b   d0                                      ; 34F62  4a00
    bne.w   loc_3532C                               ; 34F64  660003c6
    tst.b   $1(a4)                                  ; 34F68  4a2c0001
    beq.w   loc_35AF4                               ; 34F6C  67000b86
loc_34F70:
    move.b  #$1, $22(a6)                            ; 34F70  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 34F76  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 34F7A  1d7c00010024  duracao_do_passo
    moveq   #$40, d0                                ; 34F80  7040
    move.w  d0, $42(a6)                             ; 34F82  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 34F86  3d400048  acel_z

; --------------------------------------------------------------------------------
death_adder_estado_01:
    bsr.w   death_adder_estado_04                   ; 34F8A  61000370
    tst.w   d3                                      ; 34F8E  4a43
    bpl.w   loc_3531E                               ; 34F90  6a00038c
    bsr.w   sub_34C90                               ; 34F94  6100fcfa
    tst.b   d0                                      ; 34F98  4a00
    bne.w   loc_3532C                               ; 34F9A  66000390
    cmpi.b  #$1, $24(a6)                            ; 34F9E  0c2e00010024  duracao_do_passo
    bne.w   loc_35AF4                               ; 34FA4  66000b4e
    tst.b   $1(a4)                                  ; 34FA8  4a2c0001
    beq.w   loc_34EFE                               ; 34FAC  6700ff50
    move.b  $8(a6), d0                              ; 34FB0  102e0008  numero_do_slot
    lea.l   $c000.w, a5                             ; 34FB4  4bf8c000  objetos
    move.w  #$ffd0, d7                              ; 34FB8  3e3cffd0
    cmp.b   $ed5c.w, d0                             ; 34FBC  b038ed5c  vaga_p1_esquerda
    beq.w   loc_35074                               ; 34FC0  670000b2
    move.w  #$30, d7                                ; 34FC4  3e3c0030
    cmp.b   $ed5d.w, d0                             ; 34FC8  b038ed5d  vaga_p1_direita
    beq.w   loc_35074                               ; 34FCC  670000a6
    lea.l   $c200.w, a5                             ; 34FD0  4bf8c200  objeto_jogador2
    move.w  #$ffd0, d7                              ; 34FD4  3e3cffd0
    cmp.b   $ed5e.w, d0                             ; 34FD8  b038ed5e  vaga_p2_esquerda
    beq.w   loc_35074                               ; 34FDC  67000096
    move.w  #$30, d7                                ; 34FE0  3e3c0030
    cmp.b   $ed5f.w, d0                             ; 34FE4  b038ed5f  vaga_p2_direita
    beq.w   loc_35074                               ; 34FE8  6700008a
    moveq   #$0, d7                                 ; 34FEC  7e00
    move.w  #$2, d0                                 ; 34FEE  303c0002
    move.w  #$6, d3                                 ; 34FF2  363c0006
    lea.l   $ed5c.w, a0                             ; 34FF6  41f8ed5c  vaga_p1_esquerda
    lea.l   $c200.w, a3                             ; 34FFA  47f8c200  objeto_jogador2
    lea.l   $c000.w, a5                             ; 34FFE  4bf8c000  objetos
    cmpi.b  #$2, $1(a4)                             ; 35002  0c2c00020001
    beq.b   loc_3501E                               ; 35008  6714
    move.w  #$6, d0                                 ; 3500A  303c0006
    move.w  #$2, d3                                 ; 3500E  363c0002
    lea.l   $ed5e.w, a0                             ; 35012  41f8ed5e  vaga_p2_esquerda
    lea.l   $c000.w, a3                             ; 35016  47f8c000  objetos
    lea.l   $c200.w, a5                             ; 3501A  4bf8c200  objeto_jogador2
loc_3501E:
    tst.w   (a4, d0.w)                              ; 3501E  4a740000
    bmi.b   loc_3502C                               ; 35022  6b08
    tst.b   (a0)+                                   ; 35024  4a18
    beq.b   loc_35074                               ; 35026  674c
    tst.b   (a0)+                                   ; 35028  4a18
    beq.b   loc_35074                               ; 3502A  6748
loc_3502C:
    movea.l a3, a5                                  ; 3502C  2a4b
    move.w  $2c(a5), d1                             ; 3502E  322d002c
    sub.w   $2c(a6), d1                             ; 35032  926e002c  x_base
    move.w  $30(a5), d2                             ; 35036  342d0030
    sub.w   $30(a6), d2                             ; 3503A  946e0030  z_base
    move.l  (a4, d3.w), d0                          ; 3503E  20343000
    lea.l   $35b70(pc), a1                          ; 35042  43fa0b2c
    moveq   #$0, d3                                 ; 35046  7600
    move.b  $3d(a6), d3                             ; 35048  162e003d  temperamento
    add.w   d3, d3                                  ; 3504C  d643
    add.b   $8(a6), d3                              ; 3504E  d62e0008  numero_do_slot
    andi.w  #$e, d3                                 ; 35052  0243000e
    move.w  (a1, d3.w), d3                          ; 35056  36313000
    sub.l   d0, d3                                  ; 3505A  9680
    bcs.b   loc_350C2                               ; 3505C  6564
    neg.w   d1                                      ; 3505E  4441
    neg.w   d2                                      ; 35060  4442
    cmpi.w  #$200, d3                               ; 35062  0c430200
    bcc.b   loc_350C2                               ; 35066  645a
    clr.w   $44(a6)                                 ; 35068  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 3506C  426e004a  alvo_vel_z
    bra.w   loc_3515E                               ; 35070  600000ec
loc_35074:
    move.w  $2c(a5), d1                             ; 35074  322d002c
    add.w   d7, d1                                  ; 35078  d247
    sub.w   $2c(a6), d1                             ; 3507A  926e002c  x_base
    move.w  $30(a5), d2                             ; 3507E  342d0030
    sub.w   $30(a6), d2                             ; 35082  946e0030  z_base
    move.w  d2, d3                                  ; 35086  3602
    bpl.b   loc_3508C                               ; 35088  6a02
    neg.w   d3                                      ; 3508A  4443
loc_3508C:
    cmpi.w  #$3, d3                                 ; 3508C  0c430003
    bcc.b   loc_350C2                               ; 35090  6430
    tst.w   d7                                      ; 35092  4a47
    beq.b   loc_350C2                               ; 35094  672c
    bpl.b   loc_3509E                               ; 35096  6a06
    move.w  d1, d3                                  ; 35098  3601
    bmi.b   loc_350C2                               ; 3509A  6b26
    bra.b   loc_350A4                               ; 3509C  6006
loc_3509E:
    move.w  d1, d3                                  ; 3509E  3601
    bpl.b   loc_350C2                               ; 350A0  6a20
    neg.w   d3                                      ; 350A2  4443
loc_350A4:
    cmpi.w  #$50, d3                                ; 350A4  0c430050
    bcs.b   loc_350C2                               ; 350A8  6518
    move.w  $ed32.w, d4                             ; 350AA  3838ed32  camera_x
    addi.w  #$a0, d4                                ; 350AE  064400a0
    sub.w   $2c(a6), d4                             ; 350B2  986e002c  x_base
    bpl.b   loc_350BA                               ; 350B6  6a02
    neg.w   d4                                      ; 350B8  4444
loc_350BA:
    cmpi.w  #$a0, d4                                ; 350BA  0c4400a0
    bcs.w   loc_3532C                               ; 350BE  6500026c
loc_350C2:
    moveq   #$0, d6                                 ; 350C2  7c00
    tst.w   d7                                      ; 350C4  4a47
    bmi.b   loc_350CE                               ; 350C6  6b06
    bne.b   loc_350DA                               ; 350C8  6610
    tst.w   d1                                      ; 350CA  4a41
    bpl.b   loc_350DA                               ; 350CC  6a0c
loc_350CE:
    bsr.b   sub_350EC                               ; 350CE  611c
    tst.w   d0                                      ; 350D0  4a40
    bmi.w   loc_35200                               ; 350D2  6b00012c
    bra.w   loc_3515E                               ; 350D6  60000086
loc_350DA:
    neg.w   d1                                      ; 350DA  4441
    bsr.b   sub_350EC                               ; 350DC  610e
    tst.w   d0                                      ; 350DE  4a40
    bmi.w   loc_35200                               ; 350E0  6b00011e
    neg.w   $44(a6)                                 ; 350E4  446e0044  alvo_vel_x
    bra.w   loc_3515E                               ; 350E8  60000074

; --------------------------------------------------------------------------------
sub_350EC:
    tst.w   d1                                      ; 350EC  4a41
    bpl.b   loc_35122                               ; 350EE  6a32
    neg.w   d1                                      ; 350F0  4441
    cmpi.w  #$10, d1                                ; 350F2  0c410010
    bcc.b   loc_35102                               ; 350F6  640a
    tst.w   d2                                      ; 350F8  4a42
    beq.b   loc_35122                               ; 350FA  6726
    bset.b  #$1, d6                                 ; 350FC  08c60001
    bra.b   loc_35126                               ; 35100  6024
loc_35102:
    bset.b  #$1, d6                                 ; 35102  08c60001
    move.w  d2, d3                                  ; 35106  3602
    bpl.b   loc_3510C                               ; 35108  6a02
    neg.w   d3                                      ; 3510A  4443
loc_3510C:
    cmpi.w  #$10, d3                                ; 3510C  0c430010
    bcs.b   loc_3511E                               ; 35110  650c
    tst.b   d7                                      ; 35112  4a07
    beq.b   loc_35136                               ; 35114  6720
    cmpi.w  #$80, d1                                ; 35116  0c410080
    bcc.b   loc_3515A                               ; 3511A  643e
    bra.b   loc_35136                               ; 3511C  6018
loc_3511E:
    neg.w   d2                                      ; 3511E  4442
    bra.b   loc_3512A                               ; 35120  6008
loc_35122:
    bset.b  #$0, d6                                 ; 35122  08c60000
loc_35126:
    tst.w   d2                                      ; 35126  4a42
    beq.b   loc_35136                               ; 35128  670c
loc_3512A:
    bpl.b   loc_35132                               ; 3512A  6a06
    bset.b  #$2, d6                                 ; 3512C  08c60002
    bra.b   loc_35136                               ; 35130  6004
loc_35132:
    bset.b  #$3, d6                                 ; 35132  08c60003
loc_35136:
    lea.l   $198a4.l, a0                            ; 35136  41f9000198a4
    andi.w  #$f, d6                                 ; 3513C  0246000f
    add.w   d6, d6                                  ; 35140  dc46
    add.w   d6, d6                                  ; 35142  dc46
    adda.w  d6, a0                                  ; 35144  d0c6
    move.w  (a0)+, d0                               ; 35146  3018
    move.w  (a0)+, d6                               ; 35148  3c18
    add.w   d0, d0                                  ; 3514A  d040
    add.w   d6, d6                                  ; 3514C  dc46
    move.w  d0, $44(a6)                             ; 3514E  3d400044  alvo_vel_x
    move.w  d6, $4a(a6)                             ; 35152  3d46004a  alvo_vel_z
    moveq   #$0, d0                                 ; 35156  7000
    rts                                             ; 35158  4e75
loc_3515A:
    moveq   #$ff, d0                                ; 3515A  70ff
    rts                                             ; 3515C  4e75
loc_3515E:
    moveq   #$0, d1                                 ; 3515E  7200
    move.w  $2c(a5), d0                             ; 35160  302d002c
    sub.w   $2c(a6), d0                             ; 35164  906e002c  x_base
    beq.b   loc_3518C                               ; 35168  6722
    tst.w   d0                                      ; 3516A  4a40
    bpl.b   loc_3517E                               ; 3516C  6a10
    bset.b  #$7, $c(a6)                             ; 3516E  08ee0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 35174  4a6e0044  alvo_vel_x
    bmi.b   loc_3518C                               ; 35178  6b12
    moveq   #$1, d1                                 ; 3517A  7201
    bra.b   loc_3518C                               ; 3517C  600e
loc_3517E:
    bclr.b  #$7, $c(a6)                             ; 3517E  08ae0007000c  direcao(b7)/costas(b4)
    tst.w   $44(a6)                                 ; 35184  4a6e0044  alvo_vel_x
    bpl.b   loc_3518C                               ; 35188  6a02
    moveq   #$1, d1                                 ; 3518A  7201
loc_3518C:
    bset.b  #$4, $c(a6)                             ; 3518C  08ee0004000c  direcao(b7)/costas(b4)
    move.w  $30(a5), d0                             ; 35192  302d0030
    addq.w  #$4, d0                                 ; 35196  5840
    sub.w   $30(a6), d0                             ; 35198  906e0030  z_base
    bpl.b   loc_351A4                               ; 3519C  6a06
    bclr.b  #$4, $c(a6)                             ; 3519E  08ae0004000c  direcao(b7)/costas(b4)
loc_351A4:
    btst.b  #$4, $c(a6)                             ; 351A4  082e0004000c  direcao(b7)/costas(b4)
    beq.b   loc_351C0                               ; 351AA  6714
    lea.l   $35c70(pc), a0                          ; 351AC  41fa0ac2  script_35C70
    tst.w   $4a(a6)                                 ; 351B0  4a6e004a  alvo_vel_z
    bmi.b   loc_351BA                               ; 351B4  6b04
    tst.w   d1                                      ; 351B6  4a41
    beq.b   loc_351D2                               ; 351B8  6718
loc_351BA:
    lea.l   $35cc4(pc), a0                          ; 351BA  41fa0b08  script_35CC4
    bra.b   loc_351D2                               ; 351BE  6012
loc_351C0:
    lea.l   $35d18(pc), a0                          ; 351C0  41fa0b56  script_35D18
    tst.w   $4a(a6)                                 ; 351C4  4a6e004a  alvo_vel_z
    bpl.b   loc_351CE                               ; 351C8  6a04
    tst.w   d1                                      ; 351CA  4a41
    beq.b   loc_351D2                               ; 351CC  6704
loc_351CE:
    lea.l   $35d6c(pc), a0                          ; 351CE  41fa0b9c  script_35D6C
loc_351D2:
    cmp.b   $25(a6), d1                             ; 351D2  b22e0025
    beq.b   loc_351E0                               ; 351D6  6708
    neg.b   $23(a6)                                 ; 351D8  442e0023  passo_do_script
    addq.b  #$5, $23(a6)                            ; 351DC  5a2e0023  passo_do_script
loc_351E0:
    move.b  d1, $25(a6)                             ; 351E0  1d410025
    move.l  a0, $28(a6)                             ; 351E4  2d480028  script
    tst.w   $44(a6)                                 ; 351E8  4a6e0044  alvo_vel_x
    bne.w   loc_35AF4                               ; 351EC  66000906
    tst.w   $4a(a6)                                 ; 351F0  4a6e004a  alvo_vel_z
    bne.w   loc_35AF4                               ; 351F4  660008fe
    addq.b  #$1, $24(a6)                            ; 351F8  522e0024  duracao_do_passo
    bra.w   loc_35AF4                               ; 351FC  600008f6
loc_35200:
    clr.b   $3c(a6)                                 ; 35200  422e003c
    move.w  #$20, d0                                ; 35204  303c0020
    neg.w   d7                                      ; 35208  4447
    move.w  #$300, $44(a6)                          ; 3520A  3d7c03000044  alvo_vel_x
    lea.l   $35dc0(pc), a0                          ; 35210  41fa0bae  script_35DC0
    move.l  a0, $28(a6)                             ; 35214  2d480028  script
    bclr.b  #$7, $c(a6)                             ; 35218  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$80, $42(a6)                           ; 3521E  3d7c00800042  acel_x
    tst.w   d7                                      ; 35224  4a47
    bmi.b   loc_35234                               ; 35226  6b0c
    bset.b  #$7, $c(a6)                             ; 35228  08ee0007000c  direcao(b7)/costas(b4)
    neg.w   $44(a6)                                 ; 3522E  446e0044  alvo_vel_x
    neg.w   d0                                      ; 35232  4440
loc_35234:
    add.w   $2c(a5), d0                             ; 35234  d06d002c
    move.w  d0, $3a(a6)                             ; 35238  3d40003a
    move.b  #$2, $22(a6)                            ; 3523C  1d7c00020022  estado
    moveq   #$0, d0                                 ; 35242  7000
    move.w  d0, $46(a6)                             ; 35244  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 35248  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 3524C  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 35250  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
death_adder_estado_02:
    move.w  $3a(a6), d0                             ; 35256  302e003a
    sub.w   $2c(a6), d0                             ; 3525A  906e002c  x_base
    tst.w   $44(a6)                                 ; 3525E  4a6e0044  alvo_vel_x
    bmi.b   loc_3526A                               ; 35262  6b06
    tst.w   d0                                      ; 35264  4a40
    bpl.b   loc_3526E                               ; 35266  6a06
    bra.b   loc_35284                               ; 35268  601a
loc_3526A:
    tst.w   d0                                      ; 3526A  4a40
    bpl.b   loc_35284                               ; 3526C  6a16
loc_3526E:
    move.b  $58(a6), d0                             ; 3526E  102e0058  colisao
    andi.w  #$c0, d0                                ; 35272  024000c0
    beq.w   loc_35AF4                               ; 35276  6700087c
    move.b  #$1, $22(a6)                            ; 3527A  1d7c00010022  estado
    bra.w   loc_35AF4                               ; 35280  60000872
loc_35284:
    tst.b   $3c(a6)                                 ; 35284  4a2e003c
    bne.b   loc_3528E                               ; 35288  6604
    bra.w   loc_34F70                               ; 3528A  6000fce4
loc_3528E:
    move.b  #$3, $22(a6)                            ; 3528E  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 35294  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 3529A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3529E  1d7c00010024  duracao_do_passo
    lea.l   $35f08(pc), a0                          ; 352A4  41fa0c62  script_35F08
    move.l  a0, $28(a6)                             ; 352A8  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 352AC  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 352B2  422e0025

; --------------------------------------------------------------------------------
death_adder_estado_03:
    btst.b  #$4, $58(a6)                            ; 352B6  082e00040058  colisao
    bne.b   loc_352E6                               ; 352BC  6628
    tst.b   $25(a6)                                 ; 352BE  4a2e0025
    bne.b   loc_352DE                               ; 352C2  661a
    move.b  $58(a6), d0                             ; 352C4  102e0058  colisao
    andi.w  #$c0, d0                                ; 352C8  024000c0
    bne.b   loc_352DE                               ; 352CC  6610
    moveq   #$1, d5                                 ; 352CE  7a01
    move.l  a5, -(a7)                               ; 352D0  2f0d
    moveq   #$0, d0                                 ; 352D2  7000
    movea.l (a7)+, a5                               ; 352D4  2a5f
    tst.b   d0                                      ; 352D6  4a00
    beq.w   loc_35AF4                               ; 352D8  6700081a
    bra.b   loc_352E6                               ; 352DC  6008
loc_352DE:
    clr.w   $40(a6)                                 ; 352DE  426e0040  vel_x
    clr.w   $44(a6)                                 ; 352E2  426e0044  alvo_vel_x
loc_352E6:
    move.b  #$80, d6                                ; 352E6  1c3c0080
    moveq   #$0, d7                                 ; 352EA  7e00
    tst.w   $44(a6)                                 ; 352EC  4a6e0044  alvo_vel_x
    bmi.w   loc_34F70                               ; 352F0  6b00fc7e
    move.b  #$40, d6                                ; 352F4  1c3c0040
    bra.w   loc_34F70                               ; 352F8  6000fc76

; --------------------------------------------------------------------------------
death_adder_estado_04:
    move.w  $ec2a.w, d0                             ; 352FC  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 35300  02400003
    move.b  $f(a6), d1                              ; 35304  122e000f  fase_de_decisao
    andi.w  #$3, d1                                 ; 35308  02410003
    cmp.b   d0, d1                                  ; 3530C  b200
    beq.b   loc_35314                               ; 3530E  6704
    moveq   #$ff, d3                                ; 35310  76ff
    rts                                             ; 35312  4e75
loc_35314:
    lea.l   $35c18(pc), a1                          ; 35314  43fa0902  tabela_de_alcance_dos_golpes_death_adder
    jmp     ia_escolhe_ataque                       ; 35318  4ef90000a95a
loc_3531E:
    lea.l   $35c34(pc), a0                          ; 3531E  41fa0914  tabela_de_golpes_death_adder
    add.w   d3, d3                                  ; 35322  d643
    add.w   d3, d3                                  ; 35324  d643
    movea.l (a0, d3.w), a0                          ; 35326  20703000
    jmp     (a0)                                    ; 3532A  4ed0
loc_3532C:
    move.w  a5, $26(a6)                             ; 3532C  3d4d0026  temporizador
    move.b  #$16, $22(a6)                           ; 35330  1d7c00160022  estado
    lea.l   $35e9e(pc), a0                          ; 35336  41fa0b66  script_35E9E
    bra.b   loc_3534C                               ; 3533A  6010

; --------------------------------------------------------------------------------
death_adder_golpe_0:
    move.b  #$15, $22(a6)                           ; 3533C  1d7c00150022  estado
    move.b  #$98, $3e(a6)                           ; 35342  1d7c0098003e  som_do_golpe
    lea.l   $35e14(pc), a0                          ; 35348  41fa0aca  script_35E14
loc_3534C:
    move.l  a0, $28(a6)                             ; 3534C  2d480028  script
    move.b  #$1, $24(a6)                            ; 35350  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 35356  7000
    move.b  d0, $23(a6)                             ; 35358  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 3535C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 35360  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 35364  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 35368  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 3536C  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 35370  3d40004a  alvo_vel_z
    bra.b   death_adder_estado_16                   ; 35374  6018

; --------------------------------------------------------------------------------
death_adder_estado_22:
    bset.b  #$7, $d(a6)                             ; 35376  08ee0007000d
    cmpi.b  #$2, $23(a6)                            ; 3537C  0c2e00020023  passo_do_script
    bne.b   death_adder_estado_16                   ; 35382  660a
    cmpi.b  #$1, $24(a6)                            ; 35384  0c2e00010024  duracao_do_passo
    bne.b   death_adder_estado_16                   ; 3538A  6602
    bsr.b   sub_353B2                               ; 3538C  6124

; --------------------------------------------------------------------------------
death_adder_estado_16:
    tst.b   $23(a6)                                 ; 3538E  4a2e0023  passo_do_script
    bne.w   loc_35AF4                               ; 35392  66000760
    cmpi.b  #$2, $24(a6)                            ; 35396  0c2e00020024  duracao_do_passo
    bcs.w   loc_35AF4                               ; 3539C  65000756
    beq.w   loc_34EFE                               ; 353A0  6700fb5c
    bsr.w   death_adder_estado_04                   ; 353A4  6100ff56
    tst.w   d3                                      ; 353A8  4a43
    bpl.w   loc_3531E                               ; 353AA  6a00ff72
    bra.w   loc_35AF4                               ; 353AE  60000744

; --------------------------------------------------------------------------------
sub_353B2:
    move.w  a6, -(a7)                               ; 353B2  3f0e
    movea.l a6, a5                                  ; 353B4  2a4e
    lea.l   $d400.w, a6                             ; 353B6  4df8d400
    moveq   #$f, d0                                 ; 353BA  700f
loc_353BC:
    tst.w   $0(a6)                                  ; 353BC  4a6e0000  flags
    beq.b   loc_353CE                               ; 353C0  670c
    lea.l   $80(a6), a6                             ; 353C2  4dee0080  objeto_acoplado
    dbra    d0, loc_353BC                           ; 353C6  51c8fff4
    movea.w (a7)+, a6                               ; 353CA  3c5f
    rts                                             ; 353CC  4e75
loc_353CE:
    move.w  #$8000, $0(a6)                          ; 353CE  3d7c80000000  flags
    lea.l   $3542e(pc), a0                          ; 353D4  41fa0058  death_adder_magia_a
    move.l  a0, $2(a6)                              ; 353D8  2d480002  manipulador
    lea.l   $36108(pc), a0                          ; 353DC  41fa0d2a  script_36108
    move.l  a0, $28(a6)                             ; 353E0  2d480028  script
    move.b  #$61, $b(a6)                            ; 353E4  1d7c0061000b  paleta
    move.w  $26(a5), $38(a6)                        ; 353EA  3d6d00260038  registro_de_ia
    move.w  $2c(a5), $2c(a6)                        ; 353F0  3d6d002c002c  x_base
    move.w  $30(a5), d0                             ; 353F6  302d0030
    addq.w  #$1, d0                                 ; 353FA  5240
    move.w  d0, $30(a6)                             ; 353FC  3d400030  z_base
    move.w  $34(a5), $34(a6)                        ; 35400  3d6d00340034  y_base
    move.w  $c(a5), $c(a6)                          ; 35406  3d6d000c000c  direcao(b7)/costas(b4)
    move.b  #$1, $d(a6)                             ; 3540C  1d7c0001000d
    clr.b   $e(a6)                                  ; 35412  422e000e
    clr.b   $23(a6)                                 ; 35416  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3541A  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 35420  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 35426  3c5f
    clr.w   $5c(a6)                                 ; 35428  426e005c
    rts                                             ; 3542C  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
death_adder_magia_a:
    jsr     restaura_posicao                        ; 3542E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 35434  4a2e0023  passo_do_script
    bne.b   loc_3545E                               ; 35438  6624
    cmpi.b  #$4, $24(a6)                            ; 3543A  0c2e00040024  duracao_do_passo
    bne.b   loc_35446                               ; 35440  6604
    bsr.b   sub_3546A                               ; 35442  6126
    bra.b   loc_3545E                               ; 35444  6018
loc_35446:
    cmpi.b  #$2, $24(a6)                            ; 35446  0c2e00020024  duracao_do_passo
    bne.b   loc_3545E                               ; 3544C  6610
loc_3544E:
    clr.w   $0(a6)                                  ; 3544E  426e0000  flags
    jsr     libera_paleta                           ; 35452  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 35458  4ef900004400
loc_3545E:
    jsr     script_com_caixa_salvando               ; 3545E  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 35464  4ef9000041fa

; --------------------------------------------------------------------------------
sub_3546A:
    move.w  a6, -(a7)                               ; 3546A  3f0e
    movea.l a6, a5                                  ; 3546C  2a4e
    lea.l   $d400.w, a6                             ; 3546E  4df8d400
    moveq   #$f, d0                                 ; 35472  700f
loc_35474:
    tst.w   $0(a6)                                  ; 35474  4a6e0000  flags
    beq.b   loc_35486                               ; 35478  670c
    lea.l   $80(a6), a6                             ; 3547A  4dee0080  objeto_acoplado
    dbra    d0, loc_35474                           ; 3547E  51c8fff4
    movea.w (a7)+, a6                               ; 35482  3c5f
    rts                                             ; 35484  4e75
loc_35486:
    move.w  #$8000, $0(a6)                          ; 35486  3d7c80000000  flags
    lea.l   $35512(pc), a0                          ; 3548C  41fa0084  death_adder_magia_b
    move.l  a0, $2(a6)                              ; 35490  2d480002  manipulador
    lea.l   $3618e(pc), a0                          ; 35494  41fa0cf8  script_3618E
    move.l  a0, $28(a6)                             ; 35498  2d480028  script
    move.b  #$61, $b(a6)                            ; 3549C  1d7c0061000b  paleta
    move.w  $c(a5), $c(a6)                          ; 354A2  3d6d000c000c  direcao(b7)/costas(b4)
    move.w  #$38, d0                                ; 354A8  303c0038
    btst.b  #$7, $c(a6)                             ; 354AC  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_354B6                               ; 354B2  6702
    neg.w   d0                                      ; 354B4  4440
loc_354B6:
    add.w   $2c(a5), d0                             ; 354B6  d06d002c
    move.w  d0, $2c(a6)                             ; 354BA  3d40002c  x_base
    move.w  $38(a5), $38(a6)                        ; 354BE  3d6d00380038  registro_de_ia
    move.w  $30(a5), $30(a6)                        ; 354C4  3d6d00300030  z_base
    move.w  $34(a5), $34(a6)                        ; 354CA  3d6d00340034  y_base
    move.b  #$1, $d(a6)                             ; 354D0  1d7c0001000d
    clr.b   $5b(a6)                                 ; 354D6  422e005b
    clr.b   $58(a6)                                 ; 354DA  422e0058  colisao
    clr.b   $e(a6)                                  ; 354DE  422e000e
    clr.b   $23(a6)                                 ; 354E2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 354E6  1d7c00010024  duracao_do_passo
    clr.b   $25(a6)                                 ; 354EC  422e0025
    move.w  #$f808, $52(a6)                         ; 354F0  3d7cf8080052
    move.w  #$1000, $42(a6)                         ; 354F6  3d7c10000042  acel_x
    clr.w   $48(a6)                                 ; 354FC  426e0048  acel_z
    clr.w   $40(a6)                                 ; 35500  426e0040  vel_x
    clr.w   $46(a6)                                 ; 35504  426e0046  vel_z
    jsr     aloca_paleta                            ; 35508  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 3550E  3c5f
    rts                                             ; 35510  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
death_adder_magia_b:
    move.w  $ed32.w, d0                             ; 35512  3038ed32  camera_x
    addq.w  #$8, d0                                 ; 35516  5040
    cmp.w   $2c(a6), d0                             ; 35518  b06e002c  x_base
    bcc.w   loc_355E8                               ; 3551C  640000ca
    move.b  $58(a6), d0                             ; 35520  102e0058  colisao
    andi.w  #$c0, d0                                ; 35524  024000c0
    bne.w   loc_355E8                               ; 35528  660000be
    jsr     restaura_posicao                        ; 3552C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    clr.w   $44(a6)                                 ; 35532  426e0044  alvo_vel_x
    clr.w   $4a(a6)                                 ; 35536  426e004a  alvo_vel_z
    addq.b  #$1, $25(a6)                            ; 3553A  522e0025
    cmpi.b  #$4, $25(a6)                            ; 3553E  0c2e00040025
    bcs.b   loc_35596                               ; 35544  6550
    clr.b   $25(a6)                                 ; 35546  422e0025
    move.w  $42(a6), $44(a6)                        ; 3554A  3d6e00420044  acel_x; alvo_vel_x
    btst.b  #$7, $c(a6)                             ; 35550  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_3555C                               ; 35556  6704
    neg.w   $44(a6)                                 ; 35558  446e0044  alvo_vel_x
loc_3555C:
    movea.w $38(a6), a5                             ; 3555C  3a6e0038  registro_de_ia
    move.w  #$2000, d0                              ; 35560  303c2000
    move.w  $30(a5), d1                             ; 35564  322d0030
    cmp.w   $30(a6), d1                             ; 35568  b26e0030  z_base
    beq.b   loc_3558A                               ; 3556C  671c
    bpl.b   loc_35572                               ; 3556E  6a02
    neg.w   d0                                      ; 35570  4440
loc_35572:
    move.w  d0, $4a(a6)                             ; 35572  3d40004a  alvo_vel_z
    addi.w  #$100, $48(a6)                          ; 35576  066e01000048  acel_z
    cmpi.w  #$2001, $48(a6)                         ; 3557C  0c6e20010048  acel_z
    bcs.b   loc_3558A                               ; 35582  6506
    move.w  #$2000, $48(a6)                         ; 35584  3d7c20000048  acel_z
loc_3558A:
    bsr.w   sub_35628                               ; 3558A  6100009c
    moveq   #$b9, d0                                ; 3558E  70b9
    jsr     toca_som                                ; 35590  4eb900003616  Poe o comando D0 na fila $EC40.
loc_35596:
    jsr     acelera_x                               ; 35596  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 3559C  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 355A2  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 355A8  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 355AE  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 355B4  4eb90000bd54  Salva a posicao base e cai em $BD66.
    lea.l   $36176(pc), a0                          ; 355BA  41fa0bba
    move.b  $23(a6), d0                             ; 355BE  102e0023  passo_do_script
    andi.w  #$3, d0                                 ; 355C2  02400003
    add.w   d0, d0                                  ; 355C6  d040
    add.w   d0, d0                                  ; 355C8  d040
    movea.l (a0, d0.w), a0                          ; 355CA  20700000
    move.l  a0, $28(a6)                             ; 355CE  2d480028  script
    jsr     sub_0ADB2                               ; 355D2  4eb90000adb2
    tst.b   d0                                      ; 355D8  4a00
    beq.b   loc_355E2                               ; 355DA  6706
    move.b  #$c0, $58(a6)                           ; 355DC  1d7c00c00058  colisao
loc_355E2:
    jmp     desenha_base_centro                     ; 355E2  4ef9000041fa
loc_355E8:
    moveq   #$ba, d0                                ; 355E8  70ba
    jsr     toca_som                                ; 355EA  4eb900003616  Poe o comando D0 na fila $EC40.
    lea.l   $3569a(pc), a0                          ; 355F0  41fa00a8  death_adder_magia_c
    move.l  a0, $2(a6)                              ; 355F4  2d480002  manipulador
    lea.l   $3626e(pc), a0                          ; 355F8  41fa0c74  script_3626E
    move.l  a0, $28(a6)                             ; 355FC  2d480028  script
    move.b  #$3b, $b(a6)                            ; 35600  1d7c003b000b  paleta
    clr.w   $40(a6)                                 ; 35606  426e0040  vel_x
    clr.w   $46(a6)                                 ; 3560A  426e0046  vel_z
    clr.b   $23(a6)                                 ; 3560E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 35612  1d7c00010024  duracao_do_passo
    jsr     libera_paleta                           ; 35618  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 3561E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bra.w   death_adder_magia_c                     ; 35624  60000074

; --------------------------------------------------------------------------------
sub_35628:
    move.w  a6, -(a7)                               ; 35628  3f0e
    movea.l a6, a5                                  ; 3562A  2a4e
    lea.l   $d400.w, a6                             ; 3562C  4df8d400
    moveq   #$f, d0                                 ; 35630  700f
loc_35632:
    tst.w   $0(a6)                                  ; 35632  4a6e0000  flags
    beq.b   loc_35644                               ; 35636  670c
    lea.l   $80(a6), a6                             ; 35638  4dee0080  objeto_acoplado
    dbra    d0, loc_35632                           ; 3563C  51c8fff4
    movea.w (a7)+, a6                               ; 35640  3c5f
    rts                                             ; 35642  4e75
loc_35644:
    move.w  #$8000, $0(a6)                          ; 35644  3d7c80000000  flags
    lea.l   $3569a(pc), a0                          ; 3564A  41fa004e  death_adder_magia_c
    move.l  a0, $2(a6)                              ; 3564E  2d480002  manipulador
    lea.l   $362ac(pc), a0                          ; 35652  41fa0c58  script_362AC
    move.l  a0, $28(a6)                             ; 35656  2d480028  script
    move.b  #$60, $b(a6)                            ; 3565A  1d7c0060000b  paleta
    move.w  $c(a5), $c(a6)                          ; 35660  3d6d000c000c  direcao(b7)/costas(b4)
    move.w  $2c(a5), $2c(a6)                        ; 35666  3d6d002c002c  x_base
    move.w  $30(a5), $30(a6)                        ; 3566C  3d6d00300030  z_base
    move.w  $34(a5), $34(a6)                        ; 35672  3d6d00340034  y_base
    move.b  #$1, $d(a6)                             ; 35678  1d7c0001000d
    clr.b   $58(a6)                                 ; 3567E  422e0058  colisao
    clr.b   $e(a6)                                  ; 35682  422e000e
    clr.b   $23(a6)                                 ; 35686  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3568A  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 35690  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.w (a7)+, a6                               ; 35696  3c5f
    rts                                             ; 35698  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
death_adder_magia_c:
    jsr     restaura_posicao                        ; 3569A  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 356A0  4a2e0023  passo_do_script
    bne.b   loc_356B0                               ; 356A4  660a
    cmpi.b  #$2, $24(a6)                            ; 356A6  0c2e00020024  duracao_do_passo
    beq.w   loc_3544E                               ; 356AC  6700fda0
loc_356B0:
    jsr     script_com_caixa_salvando               ; 356B0  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 356B6  4ef9000041fa

; --------------------------------------------------------------------------------
death_adder_reacao_00:
    cmpi.b  #$2, $7b(a6)                            ; 356BC  0c2e0002007b  vulnerabilidade
    bcc.w   death_adder_reacao_04                   ; 356C2  640000a0
    tst.b   $70(a6)                                 ; 356C6  4a2e0070  energia
    beq.w   death_adder_reacao_04                   ; 356CA  67000098
    moveq   #$93, d0                                ; 356CE  7093
    tst.b   $7b(a6)                                 ; 356D0  4a2e007b  vulnerabilidade
    bne.b   death_adder_reacao_01                   ; 356D4  660c
    move.b  #$6, $22(a6)                            ; 356D6  1d7c00060022  estado
    lea.l   $35f20(pc), a0                          ; 356DC  41fa0842  script_35F20
    bra.b   loc_35710                               ; 356E0  602e

; --------------------------------------------------------------------------------
death_adder_reacao_01:
    moveq   #$93, d0                                ; 356E2  7093
    move.b  #$2, $79(a6)                            ; 356E4  1d7c00020079  golpe_recebido
    move.b  #$7, $22(a6)                            ; 356EA  1d7c00070022  estado
    lea.l   $35f44(pc), a0                          ; 356F0  41fa0852  script_35F44
    bra.b   loc_35710                               ; 356F4  601a

; --------------------------------------------------------------------------------
death_adder_reacao_02:
    moveq   #$94, d0                                ; 356F6  7094
    move.b  #$8, $22(a6)                            ; 356F8  1d7c00080022  estado
    lea.l   $35f74(pc), a0                          ; 356FE  41fa0874  script_35F74
    bra.b   loc_35710                               ; 35702  600c

; --------------------------------------------------------------------------------
death_adder_reacao_03:
    moveq   #$94, d0                                ; 35704  7094
    move.b  #$9, $22(a6)                            ; 35706  1d7c00090022  estado
    lea.l   $35f74(pc), a0                          ; 3570C  41fa0866  script_35F74
loc_35710:
    move.b  $79(a6), $7b(a6)                        ; 35710  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 35716  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 3571A  2d480028  script
    jsr     toca_som                                ; 3571E  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                 ; 35724  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 35728  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 3572E  7000
    move.w  d0, $40(a6)                             ; 35730  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 35734  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 35738  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 3573C  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 35740  102e007a
    jmp     desconta_energia                        ; 35744  4ef90000c726

; --------------------------------------------------------------------------------
death_adder_estado_06:
    tst.b   $23(a6)                                 ; 3574A  4a2e0023  passo_do_script
    bne.w   loc_35AF4                               ; 3574E  660003a4
    cmpi.b  #$2, $24(a6)                            ; 35752  0c2e00020024  duracao_do_passo
    bne.w   loc_35AF4                               ; 35758  6600039a
    clr.b   $7b(a6)                                 ; 3575C  422e007b  vulnerabilidade
    bra.w   loc_34EFE                               ; 35760  6000f79c

; --------------------------------------------------------------------------------
death_adder_reacao_04:
    move.b  #$ff, $79(a6)                           ; 35764  1d7c00ff0079  golpe_recebido
    move.b  #$a, $22(a6)                            ; 3576A  1d7c000a0022  estado
    move.b  $79(a6), $7b(a6)                        ; 35770  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 35776  422e0079  golpe_recebido
    clr.b   $23(a6)                                 ; 3577A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3577E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 35784  7000
    move.w  d0, $46(a6)                             ; 35786  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 3578A  3d40004a  alvo_vel_z
    move.w  #$fd00, d1                              ; 3578E  323cfd00
    btst.b  #$7, $c(a6)                             ; 35792  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_3579C                               ; 35798  6702
    neg.w   d1                                      ; 3579A  4441
loc_3579C:
    move.w  #$fc00, $4c(a6)                         ; 3579C  3d7cfc00004c  vel_y
    move.w  d1, $40(a6)                             ; 357A2  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 357A6  3d410044  alvo_vel_x
    bclr.b  #$4, $58(a6)                            ; 357AA  08ae00040058  colisao
    move.b  $7a(a6), d0                             ; 357B0  102e007a
    jsr     desconta_energia                        ; 357B4  4eb90000c726  Desconta D0 da energia +$70.
    lea.l   $35f98(pc), a0                          ; 357BA  41fa07dc  script_35F98
    moveq   #$95, d0                                ; 357BE  7095
    tst.b   $70(a6)                                 ; 357C0  4a2e0070  energia
    bne.b   loc_357FC                               ; 357C4  6636
    moveq   #$8, d1                                 ; 357C6  7208
    jsr     ia_perde_registro                       ; 357C8  4eb9000195b2  Libera o registro e conta a derrota.
    bsr.w   death_adder_estado_15                   ; 357CE  610000e8
    move.b  #$1, $eccc.w                            ; 357D2  11fc0001eccc
    move.w  $40(a6), d1                             ; 357D8  322e0040  vel_x
    asr.w   #$1, d1                                 ; 357DC  e241
    move.w  d1, $40(a6)                             ; 357DE  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 357E2  3d410044  alvo_vel_x
    move.w  $4c(a6), d1                             ; 357E6  322e004c  vel_y
    asr.w   #$1, d1                                 ; 357EA  e241
    move.w  d1, $4c(a6)                             ; 357EC  3d41004c  vel_y
    move.b  #$b, $22(a6)                            ; 357F0  1d7c000b0022  estado
    lea.l   $35fe0(pc), a0                          ; 357F6  41fa07e8  script_35FE0
    moveq   #$95, d0                                ; 357FA  7095
loc_357FC:
    move.l  a0, $28(a6)                             ; 357FC  2d480028  script
    jmp     toca_som                                ; 35800  4ef900003616

; --------------------------------------------------------------------------------
death_adder_estado_10:
    btst.b  #$4, $58(a6)                            ; 35806  082e00040058  colisao
    bne.w   death_adder_estado_12                   ; 3580C  66000006
    bra.w   loc_35AF4                               ; 35810  600002e2

; --------------------------------------------------------------------------------
death_adder_estado_12:
    move.b  #$1, $eca5.w                            ; 35814  11fc0001eca5
    tst.b   $70(a6)                                 ; 3581A  4a2e0070  energia
    beq.w   sub_35878                               ; 3581E  67000058
    move.b  #$ff, $7b(a6)                           ; 35822  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 35828  422e0079  golpe_recebido
    move.b  #$d, $22(a6)                            ; 3582C  1d7c000d0022  estado
    lea.l   $36028(pc), a0                          ; 35832  41fa07f4  script_36028
    move.l  a0, $28(a6)                             ; 35836  2d480028  script
    clr.b   $23(a6)                                 ; 3583A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3583E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 35844  7000
    move.w  d0, $40(a6)                             ; 35846  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 3584A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 3584E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 35852  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 35856  70a0
    jmp     toca_som                                ; 35858  4ef900003616

; --------------------------------------------------------------------------------
death_adder_estado_13:
    tst.b   $23(a6)                                 ; 3585E  4a2e0023  passo_do_script
    bne.w   loc_35AF4                               ; 35862  66000290
    cmpi.b  #$2, $24(a6)                            ; 35866  0c2e00020024  duracao_do_passo
    bne.w   loc_35AF4                               ; 3586C  66000286
    clr.b   $7b(a6)                                 ; 35870  422e007b  vulnerabilidade
    bra.w   loc_34EFE                               ; 35874  6000f688

; --------------------------------------------------------------------------------
sub_35878:
    move.b  #$ff, $7b(a6)                           ; 35878  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 3587E  422e0079  golpe_recebido
    move.b  #$e, $22(a6)                            ; 35882  1d7c000e0022  estado
    lea.l   $36058(pc), a0                          ; 35888  41fa07ce  script_36058
    move.l  a0, $28(a6)                             ; 3588C  2d480028  script
    clr.b   $23(a6)                                 ; 35890  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 35894  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 3589A  7000
    move.w  d0, $40(a6)                             ; 3589C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 358A0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 358A4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 358A8  3d40004a  alvo_vel_z
    moveq   #$a0, d0                                ; 358AC  70a0
    jmp     toca_som                                ; 358AE  4ef900003616

; --------------------------------------------------------------------------------
death_adder_estado_14:
    bra.w   loc_35AF4                               ; 358B4  6000023e

; --------------------------------------------------------------------------------
death_adder_estado_15:
    move.l  a6, -(a7)                               ; 358B8  2f0e
    lea.l   $80(a6), a6                             ; 358BA  4dee0080  objeto_acoplado
    move.w  #$8000, $0(a6)                          ; 358BE  3d7c80000000  flags
    lea.l   $35924(pc), a0                          ; 358C4  41fa005e  machado_lancado
    move.l  a0, $2(a6)                              ; 358C8  2d480002  manipulador
    move.b  #$50, $b(a6)                            ; 358CC  1d7c0050000b  paleta
    move.b  #$2, $9(a6)                             ; 358D2  1d7c00020009  ordem_de_desenho
    move.b  #$81, $d(a6)                            ; 358D8  1d7c0081000d
    move.b  -$74(a6), $c(a6)                        ; 358DE  1d6eff8c000c  direcao(b7)/costas(b4)
    move.w  -$54(a6), $2c(a6)                       ; 358E4  3d6effac002c  x_base
    move.w  -$50(a6), $30(a6)                       ; 358EA  3d6effb00030  z_base
    move.w  -$4c(a6), d0                            ; 358F0  302effb4
    subi.w  #$40, d0                                ; 358F4  04400040
    move.w  d0, $34(a6)                             ; 358F8  3d400034  y_base
    move.w  #$fc00, $4c(a6)                         ; 358FC  3d7cfc00004c  vel_y
    lea.l   $36080(pc), a0                          ; 35902  41fa077c  script_36080
    move.l  a0, $28(a6)                             ; 35906  2d480028  script
    clr.b   $23(a6)                                 ; 3590A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 3590E  1d7c00010024  duracao_do_passo
    jsr     libera_paleta                           ; 35914  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 3591A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 35920  2c5f
    rts                                             ; 35922  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
machado_lancado:
    jsr     restaura_posicao                        ; 35924  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 3592A  4a2e0023  passo_do_script
    bne.b   loc_35940                               ; 3592E  6610
    cmpi.b  #$1, $24(a6)                            ; 35930  0c2e00010024  duracao_do_passo
    bne.b   loc_35940                               ; 35936  6608
    moveq   #$bf, d0                                ; 35938  70bf
    jsr     toca_som                                ; 3593A  4eb900003616  Poe o comando D0 na fila $EC40.
loc_35940:
    move.w  -$54(a6), $10(a6)                       ; 35940  3d6effac0010  x
    move.w  -$4c(a6), d0                            ; 35946  302effb4
    cmp.w   $18(a6), d0                             ; 3594A  b06e0018  y
    bcs.b   loc_35968                               ; 3594E  6518
    jsr     gravidade_leve                          ; 35950  4eb900004640  Soma $10 a velocidade Y, com teto em $200.
    jsr     integra_y                               ; 35956  4eb9000045b0
    jsr     script_com_caixa_salvando               ; 3595C  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 35962  4ef9000041fa
loc_35968:
    lea.l   $36070(pc), a0                          ; 35968  41fa0706  script_36070
    move.l  a0, -$58(a6)                            ; 3596C  2d48ffa8
    moveq   #$4b, d0                                ; 35970  704b
    jsr     toca_som                                ; 35972  4eb900003616  Poe o comando D0 na fila $EC40.
    lea.l   $35990(pc), a0                          ; 35978  41fa0016
    move.l  a0, $2(a6)                              ; 3597C  2d480002  manipulador
    move.w  #$20, $24(a6)                           ; 35980  3d7c00200024  duracao_do_passo
    bsr.w   sub_359BA                               ; 35986  61000032
    jmp     oculta_sprite                           ; 3598A  4ef900004400

; --------------------------------------------------------------------------------
sub_35990:
    move.w  $ec2a.w, d0                             ; 35990  3038ec2a  contador_de_quadros
    andi.w  #$7, d0                                 ; 35994  02400007
    bne.b   loc_359B8                               ; 35998  661e
    subq.w  #$1, $24(a6)                            ; 3599A  536e0024  duracao_do_passo
    bcs.b   loc_359AE                               ; 3599E  650e
    move.w  $24(a6), d0                             ; 359A0  302e0024  duracao_do_passo
    addi.w  #$20, d0                                ; 359A4  06400020
    jmp     toca_som                                ; 359A8  4ef900003616
loc_359AE:
    clr.w   $0(a6)                                  ; 359AE  426e0000  flags
    clr.w   $ed5a.w                                 ; 359B2  4278ed5a  inimigos_vivos
    rts                                             ; 359B6  4e75
loc_359B8:
    rts                                             ; 359B8  4e75

; --------------------------------------------------------------------------------
sub_359BA:
    jsr     sub_0A802                               ; 359BA  4eb90000a802
    move.b  #$2, $eccc.w                            ; 359C0  11fc0002eccc
    move.w  a6, -(a7)                               ; 359C6  3f0e
    movea.l a6, a5                                  ; 359C8  2a4e
    lea.l   $c400.w, a6                             ; 359CA  4df8c400
    moveq   #$f, d0                                 ; 359CE  700f
loc_359D0:
    tst.w   $0(a6)                                  ; 359D0  4a6e0000  flags
    beq.b   loc_359E2                               ; 359D4  670c
    lea.l   $100(a6), a6                            ; 359D6  4dee0100  acoplado.objeto_acoplado
    dbra    d0, loc_359D0                           ; 359DA  51c8fff4
    movea.w (a7)+, a6                               ; 359DE  3c5f
    rts                                             ; 359E0  4e75
loc_359E2:
    move.w  #$8000, $0(a6)                          ; 359E2  3d7c80000000  flags
    lea.l   $35ac0(pc), a0                          ; 359E8  41fa00d6  magia_no_chao
    move.l  a0, $2(a6)                              ; 359EC  2d480002  manipulador
    move.b  #$5f, $b(a6)                            ; 359F0  1d7c005f000b  paleta
    move.b  #$2, $9(a6)                             ; 359F6  1d7c00020009  ordem_de_desenho
    move.b  #$81, $d(a6)                            ; 359FC  1d7c0081000d
    move.b  $c(a5), $c(a6)                          ; 35A02  1d6d000c000c  direcao(b7)/costas(b4)
    move.w  #$10, d0                                ; 35A08  303c0010
    btst.b  #$7, $c(a6)                             ; 35A0C  082e0007000c  direcao(b7)/costas(b4)
    bne.b   loc_35A16                               ; 35A12  6602
    neg.w   d0                                      ; 35A14  4440
loc_35A16:
    add.w   $2c(a5), d0                             ; 35A16  d06d002c
    move.w  d0, $2c(a6)                             ; 35A1A  3d40002c  x_base
    move.w  $30(a5), $30(a6)                        ; 35A1E  3d6d00300030  z_base
    move.w  $34(a5), d0                             ; 35A24  302d0034
    subq.w  #$6, d0                                 ; 35A28  5d40
    move.w  d0, $34(a6)                             ; 35A2A  3d400034  y_base
    lea.l   $360e2(pc), a0                          ; 35A2E  41fa06b2  script_360E2
    move.l  a0, $28(a6)                             ; 35A32  2d480028  script
    clr.b   $23(a6)                                 ; 35A36  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 35A3A  1d7c00010024  duracao_do_passo
    move.w  #$78, $26(a6)                           ; 35A40  3d7c00780026  temporizador
    clr.b   $e(a6)                                  ; 35A46  422e000e
    clr.b   $3c(a6)                                 ; 35A4A  422e003c
    jsr     libera_paleta                           ; 35A4E  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 35A54  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l a6, a5                                  ; 35A5A  2a4e
    lea.l   $80(a6), a6                             ; 35A5C  4dee0080  objeto_acoplado
    move.w  #$8000, $0(a6)                          ; 35A60  3d7c80000000  flags
    lea.l   $35ac0(pc), a0                          ; 35A66  41fa0058  magia_no_chao
    move.l  a0, $2(a6)                              ; 35A6A  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 35A6E  1d7c00020009  ordem_de_desenho
    move.b  #$81, $d(a6)                            ; 35A74  1d7c0081000d
    move.b  $c(a5), $c(a6)                          ; 35A7A  1d6d000c000c  direcao(b7)/costas(b4)
    bchg.b  #$7, $c(a6)                             ; 35A80  086e0007000c  direcao(b7)/costas(b4)
    move.w  $2c(a5), $2c(a6)                        ; 35A86  3d6d002c002c  x_base
    move.w  $30(a5), $30(a6)                        ; 35A8C  3d6d00300030  z_base
    move.w  $34(a5), $34(a6)                        ; 35A92  3d6d00340034  y_base
    lea.l   $360e2(pc), a0                          ; 35A98  41fa0648  script_360E2
    move.l  a0, $28(a6)                             ; 35A9C  2d480028  script
    clr.b   $23(a6)                                 ; 35AA0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 35AA4  1d7c00010024  duracao_do_passo
    move.w  #$78, $26(a6)                           ; 35AAA  3d7c00780026  temporizador
    move.b  #$ff, $3c(a6)                           ; 35AB0  1d7c00ff003c
    move.b  $a(a5), $a(a6)                          ; 35AB6  1d6d000a000a
    movea.w (a7)+, a6                               ; 35ABC  3c5f
    rts                                             ; 35ABE  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
magia_no_chao:
    jsr     restaura_posicao                        ; 35AC0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    subq.w  #$1, $26(a6)                            ; 35AC6  536e0026  temporizador
    bcs.b   loc_35AD8                               ; 35ACA  650c
    jsr     script_com_caixa_salvando               ; 35ACC  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 35AD2  4ef9000041fa
loc_35AD8:
    tst.b   $3c(a6)                                 ; 35AD8  4a2e003c
    beq.b   loc_35AE4                               ; 35ADC  6706
    move.b  #$ff, $eccb.w                           ; 35ADE  11fc00ffeccb
loc_35AE4:
    clr.w   $0(a6)                                  ; 35AE4  426e0000  flags
    jsr     libera_paleta                           ; 35AE8  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 35AEE  4ef900004400
loc_35AF4:
    jsr     acelera_x                               ; 35AF4  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 35AFA  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    cmpi.b  #$b, $22(a6)                            ; 35B00  0c2e000b0022  estado
    bne.b   loc_35B10                               ; 35B06  6608
    jsr     gravidade_leve                          ; 35B08  4eb900004640  Soma $10 a velocidade Y, com teto em $200.
    bra.b   loc_35B16                               ; 35B0E  6006
loc_35B10:
    jsr     gravidade                               ; 35B10  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
loc_35B16:
    jsr     integra_posicao                         ; 35B16  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 35B1C  4eb90000c42c  Compara com o mapa de alturas.
    move.w  $ed32.w, d0                             ; 35B22  3038ed32  camera_x
    addi.w  #$30, d0                                ; 35B26  06400030
    cmp.w   $10(a6), d0                             ; 35B2A  b06e0010  x
    bcs.b   loc_35B3A                               ; 35B2E  650a
    move.w  d0, $10(a6)                             ; 35B30  3d400010  x
    bset.b  #$7, $58(a6)                            ; 35B34  08ee00070058  colisao
loc_35B3A:
    jsr     ia_distancias                           ; 35B3A  4eb90000ca6e  Distancia ao quadrado ate cada jogador e escolha do alvo.
    jsr     script_com_caixa_salvando               ; 35B40  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe                       ; 35B46  4eb90000a938  Toca +$3E no segundo passo do script.
    jsr     sub_0ADB2                               ; 35B4C  4eb90000adb2
    jmp     desenha_base_centro                     ; 35B52  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 35B58
    dc.w    $4E71,$4E71,$4E71,$4E71,$5C00,$3C00,$4C00,$2C00; 35B68
    dc.w    $2400,$4400,$3400,$5400                     ; 35B78

tabela_de_estados_death_adder:            ; 35B80
    dc.l    death_adder_estado_00                       ; [00] $34F28
    dc.l    death_adder_estado_01                       ; [01] $34F8A
    dc.l    death_adder_estado_02                       ; [02] $35256
    dc.l    death_adder_estado_03                       ; [03] $352B6
    dc.l    death_adder_estado_04                       ; [04] $352FC
    dc.l    death_adder_estado_04                       ; [05] $352FC
    dc.l    death_adder_estado_06                       ; [06] $3574A
    dc.l    death_adder_estado_06                       ; [07] $3574A
    dc.l    death_adder_estado_06                       ; [08] $3574A
    dc.l    death_adder_estado_06                       ; [09] $3574A
    dc.l    death_adder_estado_10                       ; [10] $35806
    dc.l    death_adder_estado_10                       ; [11] $35806
    dc.l    death_adder_estado_12                       ; [12] $35814
    dc.l    death_adder_estado_13                       ; [13] $3585E
    dc.l    death_adder_estado_14                       ; [14] $358B4
    dc.l    death_adder_estado_15                       ; [15] $358B8
    dc.l    death_adder_estado_16                       ; [16] $3538E
    dc.l    death_adder_estado_16                       ; [17] $3538E
    dc.l    death_adder_estado_16                       ; [18] $3538E
    dc.l    death_adder_estado_16                       ; [19] $3538E
    dc.l    death_adder_estado_16                       ; [20] $3538E
    dc.l    death_adder_estado_16                       ; [21] $3538E
    dc.l    death_adder_estado_22                       ; [22] $35376
    dc.l    death_adder_estado_22                       ; [23] $35376
    dc.l    death_adder_estado_04                       ; [24] $352FC
    dc.l    death_adder_estado_04                       ; [25] $352FC
    dc.l    death_adder_estado_04                       ; [26] $352FC

tabela_de_reacoes_death_adder:            ; 35BEC
    dc.l    death_adder_reacao_00                       ; [00] $356BC
    dc.l    death_adder_reacao_01                       ; [01] $356E2
    dc.l    death_adder_reacao_02                       ; [02] $356F6
    dc.l    death_adder_reacao_03                       ; [03] $35704
    dc.l    death_adder_reacao_04                       ; [04] $35764
    dc.l    death_adder_reacao_04                       ; [05] $35764
    dc.l    death_adder_estado_12                       ; [06] $35814
    dc.l    death_adder_estado_12                       ; [07] $35814
    dc.l    death_adder_estado_12                       ; [08] $35814
    dc.l    death_adder_estado_12                       ; [09] $35814
    dc.l    death_adder_estado_12                       ; [10] $35814
tabela_de_alcance_dos_golpes_death_adder:            ; 35C18
    dc.l    script_35E14                                ; [00] $35E14
    dc.l    script_35E14                                ; [01] $35E14
    dc.l    script_35E14                                ; [02] $35E14
    dc.l    script_35E14                                ; [03] $35E14
    dc.l    script_35E14                                ; [04] $35E14
    dc.l    script_35E14                                ; [05] $35E14
    dc.l    script_35E14                                ; [06] $35E14
tabela_de_golpes_death_adder:            ; 35C34
    dc.l    death_adder_golpe_0                         ; [00] $3533C
    dc.l    death_adder_golpe_0                         ; [01] $3533C
    dc.l    death_adder_golpe_0                         ; [02] $3533C
    dc.l    death_adder_golpe_0                         ; [03] $3533C
    dc.l    death_adder_golpe_0                         ; [04] $3533C
    dc.l    death_adder_golpe_0                         ; [05] $3533C
    dc.l    death_adder_golpe_0                         ; [06] $3533C
    dc.w    $0000,$00FF,$0000,$0000                     ; 35C50

script_35C58:                    ; 35C58  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  10  flags 1  dx   -4  dy    4  quadro  404   caixa [-11, 19, -84, -4]
    dc.b    $0A,$01,$FF,$FC,$00,$04,$F5,$13,$AC,$FC,$01,$94
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35C66

script_35C70:                    ; 35C70  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   -3  dy    1  quadro  403   caixa [-12, 18, -81, -1]
    ; dur   6  flags 1  dx   -4  dy    4  quadro  404   caixa [-11, 19, -84, -4]
    ; dur   6  flags 1  dx   -5  dy    4  quadro  405   caixa [-10, 20, -84, -4]
    ; dur   6  flags 1  dx   -5  dy    9  quadro  406   caixa [-10, 20, -89, -9]
    ; dur   6  flags 1  dx   -4  dy    6  quadro  407   caixa [-11, 19, -86, -6]
    ; dur   6  flags 1  dx    0  dy    2  quadro  408   caixa [-15, 15, -82, -2]
    dc.b    $06,$01,$FF,$FD,$00,$01,$F4,$12,$AF,$FF,$01,$93
    dc.b    $06,$01,$FF,$FC,$00,$04,$F5,$13,$AC,$FC,$01,$94
    dc.b    $06,$01,$FF,$FB,$00,$04,$F6,$14,$AC,$FC,$01,$95
    dc.b    $06,$01,$FF,$FB,$00,$09,$F6,$14,$A7,$F7,$01,$96
    dc.b    $06,$01,$FF,$FC,$00,$06,$F5,$13,$AA,$FA,$01,$97
    dc.b    $06,$01,$00,$00,$00,$02,$F1,$0F,$AE,$FE,$01,$98
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35CBA

script_35CC4:                    ; 35CC4  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    2  quadro  408   caixa [-15, 15, -82, -2]
    ; dur   6  flags 1  dx   -4  dy    6  quadro  407   caixa [-11, 19, -86, -6]
    ; dur   6  flags 1  dx   -5  dy    9  quadro  406   caixa [-10, 20, -89, -9]
    ; dur   6  flags 1  dx   -5  dy    4  quadro  405   caixa [-10, 20, -84, -4]
    ; dur   6  flags 1  dx   -4  dy    4  quadro  404   caixa [-11, 19, -84, -4]
    ; dur   6  flags 1  dx   -3  dy    1  quadro  403   caixa [-12, 18, -81, -1]
    dc.b    $06,$01,$00,$00,$00,$02,$F1,$0F,$AE,$FE,$01,$98
    dc.b    $06,$01,$FF,$FC,$00,$06,$F5,$13,$AA,$FA,$01,$97
    dc.b    $06,$01,$FF,$FB,$00,$09,$F6,$14,$A7,$F7,$01,$96
    dc.b    $06,$01,$FF,$FB,$00,$04,$F6,$14,$AC,$FC,$01,$95
    dc.b    $06,$01,$FF,$FC,$00,$04,$F5,$13,$AC,$FC,$01,$94
    dc.b    $06,$01,$FF,$FD,$00,$01,$F4,$12,$AF,$FF,$01,$93
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35D0E

script_35D18:                    ; 35D18  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   -2  dy    1  quadro  409   caixa [-13, 17, -81, -1]
    ; dur   6  flags 1  dx   -1  dy    4  quadro  410   caixa [-14, 16, -84, -4]
    ; dur   6  flags 1  dx   -1  dy    6  quadro  411   caixa [-14, 16, -86, -6]
    ; dur   6  flags 1  dx   -1  dy    6  quadro  412   caixa [-14, 16, -86, -6]
    ; dur   6  flags 1  dx   -1  dy    1  quadro  413   caixa [-14, 16, -81, -1]
    ; dur   6  flags 1  dx   -2  dy    2  quadro  414   caixa [-13, 17, -82, -2]
    dc.b    $06,$01,$FF,$FE,$00,$01,$F3,$11,$AF,$FF,$01,$99
    dc.b    $06,$01,$FF,$FF,$00,$04,$F2,$10,$AC,$FC,$01,$9A
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9B
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9C
    dc.b    $06,$01,$FF,$FF,$00,$01,$F2,$10,$AF,$FF,$01,$9D
    dc.b    $06,$01,$FF,$FE,$00,$02,$F3,$11,$AE,$FE,$01,$9E
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35D62

script_35D6C:                    ; 35D6C  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx   -2  dy    2  quadro  414   caixa [-13, 17, -82, -2]
    ; dur   6  flags 1  dx   -1  dy    1  quadro  413   caixa [-14, 16, -81, -1]
    ; dur   6  flags 1  dx   -1  dy    6  quadro  412   caixa [-14, 16, -86, -6]
    ; dur   6  flags 1  dx   -1  dy    6  quadro  411   caixa [-14, 16, -86, -6]
    ; dur   6  flags 1  dx   -1  dy    4  quadro  410   caixa [-14, 16, -84, -4]
    ; dur   6  flags 1  dx   -2  dy    1  quadro  409   caixa [-13, 17, -81, -1]
    dc.b    $06,$01,$FF,$FE,$00,$02,$F3,$11,$AE,$FE,$01,$9E
    dc.b    $06,$01,$FF,$FF,$00,$01,$F2,$10,$AF,$FF,$01,$9D
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9C
    dc.b    $06,$01,$FF,$FF,$00,$06,$F2,$10,$AA,$FA,$01,$9B
    dc.b    $06,$01,$FF,$FF,$00,$04,$F2,$10,$AC,$FC,$01,$9A
    dc.b    $06,$01,$FF,$FE,$00,$01,$F3,$11,$AF,$FF,$01,$99
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35DB6

script_35DC0:                    ; 35DC0  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    4  dy    0  quadro  420   caixa [-19, 11, -80, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  421   caixa [-15, 15, -80, 0]
    ; dur   6  flags 1  dx    0  dy    0  quadro  422   caixa [-15, 15, -80, 0]
    ; dur   6  flags 1  dx    5  dy    0  quadro  423   caixa [-20, 10, -80, 0]
    ; dur   6  flags 1  dx    3  dy    0  quadro  424   caixa [-18, 12, -80, 0]
    ; dur   6  flags 1  dx    3  dy    0  quadro  425   caixa [-18, 12, -80, 0]
    dc.b    $06,$01,$00,$04,$00,$00,$ED,$0B,$B0,$00,$01,$A4
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B0,$00,$01,$A5
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$B0,$00,$01,$A6
    dc.b    $06,$01,$00,$05,$00,$00,$EC,$0A,$B0,$00,$01,$A7
    dc.b    $06,$01,$00,$03,$00,$00,$EE,$0C,$B0,$00,$01,$A8
    dc.b    $06,$01,$00,$03,$00,$00,$EE,$0C,$B0,$00,$01,$A9
    dc.w    $FFFF,$0510,$0004,$C850,$D8EC               ; 35E0A

script_35E14:                    ; 35E14  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   8  flags 1  dx  -10  dy    2  quadro  419   caixa [-5, 25, -82, -2]
    ; dur   4  flags 1  dx  -14  dy    2  quadro  415   caixa [-1, 29, -82, -2]
    ; dur   4  flags 1  dx    0  dy    2  quadro  416   caixa [-15, 15, -82, -2]
    ; dur   4  flags 1  dx    7  dy    2  quadro  417   caixa [-22, 8, -82, -2]
    ; dur   1  flags 1  dx   10  dy    2  quadro  418   caixa [-25, 5, -82, -2]
    ; dur   3  flags 1  dx   10  dy    2  quadro  418   caixa [-25, 5, -82, -2]
    ; dur   6  flags 1  dx  -10  dy    2  quadro  419   caixa [-5, 25, -82, -2]
    ; dur  12  flags 1  dx  -10  dy    2  quadro  419   caixa [-5, 25, -82, -2]
    dc.b    $08,$01,$FF,$F6,$00,$02,$FB,$19,$AE,$FE,$01,$A3
    dc.b    $04,$01,$FF,$F2,$00,$02,$FF,$1D,$AE,$FE,$01,$9F
    dc.b    $04,$01,$00,$00,$00,$02,$F1,$0F,$AE,$FE,$01,$A0
    dc.b    $04,$01,$00,$07,$00,$02,$EA,$08,$AE,$FE,$01,$A1
    dc.b    $01,$01,$00,$0A,$00,$02,$E7,$05,$AE,$FE,$01,$A2
    dc.b    $03,$01,$00,$0A,$00,$02,$E7,$05,$AE,$FE,$01,$A2
    dc.b    $06,$01,$FF,$F6,$00,$02,$FB,$19,$AE,$FE,$01,$A3
    dc.b    $0C,$01,$FF,$F6,$00,$02,$FB,$19,$AE,$FE,$01,$A3
    dc.w    $8000,$0000,$8000,$0000,$81BB,$E3CF,$8000,$0000; 35E76
    dc.w    $81BC,$28EC,$81BC,$28EC,$81BD,$03EB,$8000,$0000; 35E86
    dc.w    $0010,$000A,$C858,$D8EC                     ; 35E96

script_35E9E:                    ; 35E9E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  60  flags 1  dx   31  dy    2  quadro  699   caixa [-34, -4, -58, -2]
    ; dur   8  flags 1  dx    0  dy    0  quadro  695   caixa [-15, 15, -80, 0]
    ; dur   8  flags 1  dx   16  dy    0  quadro  696   caixa [-31, -1, -80, 0]
    ; dur  20  flags 1  dx   24  dy    2  quadro  697   caixa [-31, -1, -74, -2]
    ; dur   4  flags 1  dx   25  dy    2  quadro  698   caixa [-32, -2, -66, -2]
    ; dur   8  flags 1  dx   31  dy    2  quadro  699   caixa [-34, -4, -58, -2]
    dc.b    $3C,$01,$00,$1F,$00,$02,$DE,$FC,$C6,$FE,$02,$BB
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B0,$00,$02,$B7
    dc.b    $08,$01,$00,$10,$00,$00,$E1,$FF,$B0,$00,$02,$B8
    dc.b    $14,$01,$00,$18,$00,$02,$E1,$FF,$B6,$FE,$02,$B9
    dc.b    $04,$01,$00,$19,$00,$02,$E0,$FE,$BE,$FE,$02,$BA
    dc.b    $08,$01,$00,$1F,$00,$02,$DE,$FC,$C6,$FE,$02,$BB
    dc.w    $8000,$0000,$8000,$0000,$8000,$0000,$8000,$0000; 35EE8
    dc.w    $82B9,$FF00,$82BA,$FA00,$0510,$0000,$0010,$BAE2; 35EF8

script_35F08:                    ; 35F08  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    0  dy    0  quadro  257   caixa [-15, 15, -72, 0]
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$B8,$00,$01,$01
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F16

script_35F20:                    ; 35F20  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx    2  dy    2  quadro  429   caixa [-17, 13, -82, -2]
    ; dur   6  flags 1  dx   12  dy    2  quadro  430   caixa [-27, 3, -82, -2]
    dc.b    $3C,$01,$00,$02,$00,$02,$EF,$0D,$AE,$FE,$01,$AD
    dc.b    $06,$01,$00,$0C,$00,$02,$E5,$03,$AE,$FE,$01,$AE
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F3A

script_35F44:                    ; 35F44  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  60  flags 1  dx   11  dy    2  quadro  431   caixa [-26, 4, -52, -2]
    ; dur  16  flags 1  dx   12  dy    2  quadro  430   caixa [-27, 3, -82, -2]
    ; dur   6  flags 1  dx    2  dy    2  quadro  429   caixa [-17, 13, -82, -2]
    dc.b    $3C,$01,$00,$0B,$00,$02,$E6,$04,$CC,$FE,$01,$AF
    dc.b    $10,$01,$00,$0C,$00,$02,$E5,$03,$AE,$FE,$01,$AE
    dc.b    $06,$01,$00,$02,$00,$02,$EF,$0D,$AE,$FE,$01,$AD
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F6A

script_35F74:                    ; 35F74  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  60  flags 1  dx   11  dy    2  quadro  431   caixa [-26, 4, -52, -2]
    ; dur   6  flags 1  dx   19  dy    2  quadro  432   caixa [-34, -4, -52, -2]
    dc.b    $3C,$01,$00,$0B,$00,$02,$E6,$04,$CC,$FE,$01,$AF
    dc.b    $06,$01,$00,$13,$00,$02,$DE,$FC,$CC,$FE,$01,$B0
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35F8E

script_35F98:                    ; 35F98  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy   22  quadro  426   caixa [-15, 15, -22, -22]
    ; dur   8  flags 1  dx   12  dy    2  quadro  430   caixa [-27, 3, -2, -2]
    ; dur  16  flags 1  dx    0  dy    0  quadro  433   caixa [-15, 15, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  434   caixa [-15, 15, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  434   caixa [-15, 15, 0, 0]
    dc.b    $08,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$AA
    dc.b    $08,$01,$00,$0C,$00,$02,$E5,$03,$FE,$FE,$01,$AE
    dc.b    $10,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B1
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B2
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B2
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 35FD6

script_35FE0:                    ; 35FE0  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy   22  quadro  437   caixa [-15, 15, -22, -22]
    ; dur   8  flags 1  dx   12  dy    2  quadro  430   caixa [-27, 3, -2, -2]
    ; dur  16  flags 1  dx    0  dy    0  quadro  435   caixa [-15, 15, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  436   caixa [-15, 15, 0, 0]
    ; dur 255  flags 1  dx    0  dy    0  quadro  436   caixa [-15, 15, 0, 0]
    dc.b    $08,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$B5
    dc.b    $08,$01,$00,$0C,$00,$02,$E5,$03,$FE,$FE,$01,$AE
    dc.b    $10,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B3
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B4
    dc.b    $FF,$01,$00,$00,$00,$00,$F1,$0F,$00,$00,$01,$B4
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3601E

script_36028:                    ; 36028  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   8  flags 1  dx   12  dy   19  quadro  428   caixa [-27, 3, -19, -19]
    ; dur  60  flags 1  dx    0  dy   22  quadro  426   caixa [-15, 15, -22, -22]
    ; dur   8  flags 1  dx    4  dy   19  quadro  427   caixa [-19, 11, -19, -19]
    dc.b    $08,$01,$00,$0C,$00,$13,$E5,$03,$ED,$ED,$01,$AC
    dc.b    $3C,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$AA
    dc.b    $08,$01,$00,$04,$00,$13,$ED,$0B,$ED,$ED,$01,$AB
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 3604E

script_36058:                    ; 36058  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy   22  quadro  437   caixa [-15, 15, -22, -22]
    dc.b    $3C,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$B5
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 36066

script_36070:                    ; 36070  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  60  flags 1  dx    0  dy   22  quadro  438   caixa [-15, 15, -22, -22]
    dc.b    $3C,$01,$00,$00,$00,$16,$F1,$0F,$EA,$EA,$01,$B6
    dc.w    $FFFF                                       ; 3607E

script_36080:                    ; 36080  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   3  flags 2  dx   -4  dy  -14  quadro  440   caixa [4, 4, 14, 14]
    ; dur   3  flags 2  dx   -6  dy   -2  quadro  441   caixa [6, 6, 2, 2]
    ; dur   3  flags 2  dx  -10  dy  -14  quadro  442   caixa [10, 10, 14, 14]
    ; dur   3  flags 1  dx   -6  dy  -23  quadro  439   caixa [6, 6, 23, 23]
    ; dur   3  flags 1  dx   -4  dy   -2  quadro  440   caixa [4, 4, 2, 2]
    ; dur   3  flags 1  dx   -2  dy   -2  quadro  441   caixa [2, 2, 2, 2]
    ; dur   3  flags 1  dx    2  dy  -15  quadro  442   caixa [-2, -2, 15, 15]
    ; dur   3  flags 2  dx   -2  dy  -28  quadro  439   caixa [2, 2, 28, 28]
    dc.b    $03,$02,$FF,$FC,$FF,$F2,$04,$04,$0E,$0E,$01,$B8
    dc.b    $03,$02,$FF,$FA,$FF,$FE,$06,$06,$02,$02,$01,$B9
    dc.b    $03,$02,$FF,$F6,$FF,$F2,$0A,$0A,$0E,$0E,$01,$BA
    dc.b    $03,$01,$FF,$FA,$FF,$E9,$06,$06,$17,$17,$01,$B7
    dc.b    $03,$01,$FF,$FC,$FF,$FE,$04,$04,$02,$02,$01,$B8
    dc.b    $03,$01,$FF,$FE,$FF,$FE,$02,$02,$02,$02,$01,$B9
    dc.b    $03,$01,$00,$02,$FF,$F1,$FE,$FE,$0F,$0F,$01,$BA
    dc.b    $03,$02,$FF,$FE,$FF,$E4,$02,$02,$1C,$1C,$01,$B7

script_360E2:                    ; 360E2  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 1  dx  -10  dy    0  quadro  547   caixa [10, 10, 0, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  545   caixa [4, 4, 0, 0]
    ; dur   4  flags 1  dx  -10  dy    0  quadro  546   caixa [10, 10, 0, 0]
    dc.b    $04,$01,$FF,$F6,$00,$00,$0A,$0A,$00,$00,$02,$23
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$00,$00,$02,$21
    dc.b    $04,$01,$FF,$F6,$00,$00,$0A,$0A,$00,$00,$02,$22

script_36108:                    ; 36108  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur   4  flags 1  dx   56  dy    4  quadro  555   caixa [-56, -56, -4, -4]
    ; dur   4  flags 1  dx   34  dy  -65  quadro  548   caixa [-34, -34, 65, 65]
    ; dur   4  flags 1  dx   34  dy  -64  quadro  549   caixa [-34, -34, 64, 64]
    ; dur   4  flags 1  dx   34  dy  -63  quadro  550   caixa [-34, -34, 63, 63]
    ; dur   4  flags 1  dx   34  dy  -62  quadro  551   caixa [-34, -34, 62, 62]
    ; dur   4  flags 1  dx   34  dy  -58  quadro  552   caixa [-34, -34, 58, 58]
    ; dur   4  flags 1  dx   52  dy  -28  quadro  553   caixa [-52, -52, 28, 28]
    ; dur   4  flags 1  dx   54  dy    4  quadro  554   caixa [-54, -54, -4, -4]
    ; dur   2  flags 1  dx   56  dy    4  quadro  555   caixa [-56, -56, -4, -4]
    dc.b    $04,$01,$00,$38,$00,$04,$C8,$C8,$FC,$FC,$02,$2B
    dc.b    $04,$01,$00,$22,$FF,$BF,$DE,$DE,$41,$41,$02,$24
    dc.b    $04,$01,$00,$22,$FF,$C0,$DE,$DE,$40,$40,$02,$25
    dc.b    $04,$01,$00,$22,$FF,$C1,$DE,$DE,$3F,$3F,$02,$26
    dc.b    $04,$01,$00,$22,$FF,$C2,$DE,$DE,$3E,$3E,$02,$27
    dc.b    $04,$01,$00,$22,$FF,$C6,$DE,$DE,$3A,$3A,$02,$28
    dc.b    $04,$01,$00,$34,$FF,$E4,$CC,$CC,$1C,$1C,$02,$29
    dc.b    $04,$01,$00,$36,$00,$04,$CA,$CA,$FC,$FC,$02,$2A
    dc.b    $02,$01,$00,$38,$00,$04,$C8,$C8,$FC,$FC,$02,$2B
    dc.w    $0003,$618E,$0003,$61C8,$0003,$6202,$0003,$623C; 36176
    dc.w    $0510,$0000,$F10F,$F6FE                     ; 36186

script_3618E:                    ; 3618E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    0  dy    0  quadro  556   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  557   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  558   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  559   caixa [-15, 15, -8, -2]
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F
    dc.w    $0510,$0001,$F10F,$F6FE                     ; 361C0

script_361C8:                    ; 361C8  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    0  dy    0  quadro  556   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  557   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  558   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  559   caixa [-15, 15, -8, -2]
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F
    dc.w    $0510,$0002,$F10F,$F6FE                     ; 361FA

script_36202:                    ; 36202  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    0  dy    0  quadro  556   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  557   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  558   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  559   caixa [-15, 15, -8, -2]
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F
    dc.w    $0510,$0003,$F10F,$F6FE                     ; 36234

script_3623C:                    ; 3623C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    0  dy    0  quadro  556   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  557   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  558   caixa [-15, 15, -8, -2]
    ; dur   4  flags 1  dx    0  dy    0  quadro  559   caixa [-15, 15, -8, -2]
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2C
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2D
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2E
    dc.b    $04,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$02,$2F

script_3626E:                    ; 3626E  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   8  flags 1  dx    0  dy    0  quadro  387   caixa [-15, 15, -8, -2]
    ; dur   6  flags 1  dx    0  dy    0  quadro  383   caixa [-15, 15, -8, -2]
    ; dur   6  flags 1  dx    0  dy    0  quadro  384   caixa [-15, 15, -8, -2]
    ; dur   6  flags 1  dx    0  dy    0  quadro  385   caixa [-15, 15, -8, -2]
    ; dur   6  flags 1  dx    0  dy    0  quadro  386   caixa [-15, 15, -8, -2]
    dc.b    $08,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$83
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$7F
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$80
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$81
    dc.b    $06,$01,$00,$00,$00,$00,$F1,$0F,$F8,$FE,$01,$82

script_362AC:                    ; 362AC  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   6  flags 1  dx    0  dy    0  quadro  581   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  575   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  576   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  577   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  578   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  579   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  580   caixa [0, 0, 0, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$45
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$3F
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$40
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$41
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$42
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$43
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$44
    dc.w    $4E71,$4E71                                 ; 36302
