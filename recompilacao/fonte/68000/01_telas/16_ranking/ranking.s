* Golden Axe (Sega System 16B): Ranking: calculo da forca, letras e personagem
* $0480A a $053D7

sub_0480A:
    move.b  #$1,d5                                      ; 0480A
    lea.l   $fc12.w,a0                                  ; 0480E
    moveq   #$0,d6                                      ; 04812
    move.b  $e037.w,d6                                  ; 04814
    add.w   d6,d6                                       ; 04818
    move.w  (a0,d6.w),d6                                ; 0481A
    lea.l   $1101cb.l,a1                                ; 0481E
    lea.l   loc_0522D(pc),a0                            ; 04824
loc_04828:
    move.b  (a0)+,(a1)                                  ; 04828
    beq.b   loc_04830                                   ; 0482A
    addq.l  #$2,a1                                      ; 0482C
    bra.b   loc_04828                                   ; 0482E
loc_04830:
    moveq   #$1,d4                                      ; 04830
    bsr.w   sub_04F2E                                   ; 04832
    addq.l  #$2,a1                                      ; 04836
    lea.l   loc_05231(pc),a0                            ; 04838
    move.w  #$8200,d0                                   ; 0483C
loc_04840:
    move.b  (a0)+,(a1)                                  ; 04840
    beq.b   loc_04848                                   ; 04842
    addq.l  #$2,a1                                      ; 04844
    bra.b   loc_04840                                   ; 04846
loc_04848:
    rts                                                 ; 04848

* Ranking.
tela_ranking:
    move.b  #$ca,d0                                     ; 0484A
    jsr     toca_som.l                                  ; 0484E Poe o comando D0 na fila $EC40.
    bclr.b  #$5,$ec18.w                                 ; 04854 controle_de_video
    moveq   #$0,d0                                      ; 0485A
    jsr     espera_quadro.l                             ; 0485C Espera a interrupcao de quadro.
    jsr     sub_03962.l                                 ; 04862
    jsr     sub_0399E.l                                 ; 04868
    jsr     sub_039B2.l                                 ; 0486E
    clr.l   $ec2a.w                                     ; 04874 contador_de_quadros
    move.b  #$1,$ec95.w                                 ; 04878 banco_de_tiles
    jsr     sub_03C64.l                                 ; 0487E
    bsr.w   sub_0502E                                   ; 04884
    lea.l   loc_050FA(pc),a0                            ; 04888
    lea.l   $140000.l,a1                                ; 0488C
    moveq   #$13,d0                                     ; 04892
loc_04894:
    move.l  (a0)+,(a1)+                                 ; 04894
    dbra    d0,loc_04894                                ; 04896
    jsr     sub_03F48.l                                 ; 0489A
    jsr     sub_039E4.l                                 ; 048A0
    jsr     sub_03A0A.l                                 ; 048A6
    jsr     sub_01C4C.l                                 ; 048AC
    move.w  #$1000,$ed32.w                              ; 048B2 camera_x
    lea.l   loc_0CCFC.l,a0                              ; 048B8
    move.w  (a0),$ed36.w                                ; 048BE
    clr.w   $ed48.w                                     ; 048C2
    jsr     sub_03D3A.l                                 ; 048C6
    move.w  #$0,$ece8.w                                 ; 048CC
    lea.l   loc_6395E.l,a0                              ; 048D2
    moveq   #$7,d0                                      ; 048D8
loc_048DA:
    bsr.w   sub_050B4                                   ; 048DA
    dbra    d0,loc_048DA                                ; 048DE
    lea.l   $102000.l,a0                                ; 048E2
    lea.l   loc_05236(pc),a1                            ; 048E8
    moveq   #$0,d0                                      ; 048EC
loc_048EE:
    move.l  #$110000,d1                                 ; 048EE
    clr.w   d2                                          ; 048F4
    move.b  (a1)+,d2                                    ; 048F6
    move.b  d2,(a0)+                                    ; 048F8
    move.b  (a1)+,d1                                    ; 048FA
    move.b  d1,(a0)+                                    ; 048FC
    add.w   d1,d1                                       ; 048FE
    cmpi.b  #$1c,d2                                     ; 04900
    bcs.b   loc_0490E                                   ; 04904
    subi.b  #$1c,d2                                     ; 04906
    subi.b  #$48,d1                                     ; 0490A
loc_0490E:
    lsl.w   #$7,d2                                      ; 0490E
    add.w   d2,d1                                       ; 04910
    addq.w  #$1,d1                                      ; 04912
    movea.l d1,a3                                       ; 04914
    move.b  (a1)+,(a0)+                                 ; 04916
    move.b  (a1)+,(a0)+                                 ; 04918
loc_0491A:
    move.b  (a1)+,d1                                    ; 0491A
    beq.b   loc_04924                                   ; 0491C
    move.b  d1,(a3)                                     ; 0491E
    addq.w  #$2,a3                                      ; 04920
    bra.b   loc_0491A                                   ; 04922
loc_04924:
    addq.w  #$2,d0                                      ; 04924
    cmpi.w  #$2e,d0                                     ; 04926
    bcs.b   loc_048EE                                   ; 0492A
    lea.l   $c000.w,a6                                  ; 0492C objetos
    move.w  #$8000,$0.w(a6)                             ; 04930 flags
    lea.l   sub_04C32(pc),a0                            ; 04936
    move.l  a0,$2(a6)                                   ; 0493A manipulador
    lea.l   $80(a6),a6                                  ; 0493E objeto_acoplado
    move.b  #$1,d5                                      ; 04942
    bsr.w   sub_04DFC                                   ; 04946
    tst.w   d3                                          ; 0494A
    bmi.b   loc_04972                                   ; 0494C
    move.w  d0,$46(a6)                                  ; 0494E vel_z
    move.l  #$110635,$42(a6)                            ; 04952 acel_x
    bsr.w   sub_04D06                                   ; 0495A
    lea.l   $e000.w,a1                                  ; 0495E jogador1
    move.w  d2,$40(a6)                                  ; 04962 vel_x
    move.w  #$1045,d0                                   ; 04966
    bsr.w   sub_04B30                                   ; 0496A
    lea.l   $100(a6),a6                                 ; 0496E acoplado.objeto_acoplado
loc_04972:
    move.b  #$2,d5                                      ; 04972
    bsr.w   sub_04E0C                                   ; 04976
    tst.w   d3                                          ; 0497A
    bmi.b   loc_049A4                                   ; 0497C
    move.w  d0,$46(a6)                                  ; 0497E vel_z
    move.l  #$110669,$42(a6)                            ; 04982 acel_x
    bsr.w   sub_04D06                                   ; 0498A
    lea.l   $e080.w,a1                                  ; 0498E jogador2
    move.w  d2,$40(a6)                                  ; 04992 vel_x
    move.w  #$10f8,d0                                   ; 04996
    move.b  #$80,$c(a6)                                 ; 0499A direcao(b7)/costas(b4)
    bsr.w   sub_04B30                                   ; 049A0
loc_049A4:
    lea.l   $fc00.w,a5                                  ; 049A4
    lea.l   loc_051B0(pc),a2                            ; 049A8
    lea.l   $110197.l,a0                                ; 049AC
    move.w  (a5)+,d1                                    ; 049B2
    moveq   #$64,d2                                     ; 049B4
    moveq   #$6,d7                                      ; 049B6
loc_049B8:
    lea.l   $100(a0),a1                                 ; 049B8
    move.w  (a5)+,d0                                    ; 049BC
    bsr.w   sub_04AA8                                   ; 049BE
    lea.l   (a1),a0                                     ; 049C2
    dbra    d7,loc_049B8                                ; 049C4
    move.w  d2,d0                                       ; 049C8
    bsr.w   sub_04AC2                                   ; 049CA
    bset.b  #$5,$ec18.w                                 ; 049CE controle_de_video
    moveq   #$0,d0                                      ; 049D4
    jsr     espera_quadro.l                             ; 049D6 Espera a interrupcao de quadro.
    lea.l   $10f531.l,a0                                ; 049DC
    lea.l   $110531.l,a1                                ; 049E2
    moveq   #$0,d3                                      ; 049E8
loc_049EA:
    moveq   #$13,d2                                     ; 049EA
loc_049EC:
    move.b  (a0),(a1)                                   ; 049EC
    move.b  $28(a0),$28(a1)                             ; 049EE
    cmpi.w  #$3,d3                                      ; 049F4
    bne.b   loc_04A06                                   ; 049F8
    move.b  $80(a0),$80(a1)                             ; 049FA
    move.b  $a8(a0),$a8(a1)                             ; 04A00
loc_04A06:
    addq.l  #$2,a0                                      ; 04A06
    addq.l  #$2,a1                                      ; 04A08
    moveq   #$0,d1                                      ; 04A0A
    bsr.b   sub_04A7A                                   ; 04A0C
    dbra    d2,loc_049EC                                ; 04A0E
    moveq   #$27,d1                                     ; 04A12
    bsr.b   sub_04A7A                                   ; 04A14
    lea.l   $d8(a0),a0                                  ; 04A16
    lea.l   $d8(a1),a1                                  ; 04A1A
    addq.w  #$1,d3                                      ; 04A1E
    cmpi.w  #$2,d3                                      ; 04A20
    bne.b   loc_04A2E                                   ; 04A24
    lea.l   $100(a0),a0                                 ; 04A26
    lea.l   $100(a1),a1                                 ; 04A2A
loc_04A2E:
    cmpi.w  #$4,d3                                      ; 04A2E
    bcs.b   loc_049EA                                   ; 04A32
loc_04A34:
    bsr.b   sub_04A90                                   ; 04A34
    bne.b   loc_04A78                                   ; 04A36
    move.w  #$0,d0                                      ; 04A38
    jsr     espera_quadro.l                             ; 04A3C Espera a interrupcao de quadro.
    addq.w  #$1,$ec2a.w                                 ; 04A42 contador_de_quadros
    cmpi.w  #$b4,$ec2a.w                                ; 04A46 contador_de_quadros
    bcs.b   loc_04A34                                   ; 04A4C
    clr.l   $ec2a.w                                     ; 04A4E contador_de_quadros
loc_04A52:
    jsr     laco_dos_objetos.l                          ; 04A52 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    move.w  #$0,d0                                      ; 04A58
    jsr     espera_quadro.l                             ; 04A5C Espera a interrupcao de quadro.
    bsr.b   sub_04A90                                   ; 04A62
    bne.b   loc_04A78                                   ; 04A64
    tst.b   $ec2c.w                                     ; 04A66
    beq.b   loc_04A52                                   ; 04A6A
    addq.w  #$1,$ec2a.w                                 ; 04A6C contador_de_quadros
    cmpi.w  #$258,$ec2a.w                               ; 04A70 contador_de_quadros
    bcs.b   loc_04A52                                   ; 04A76
loc_04A78:
    rts                                                 ; 04A78

sub_04A7A:
    move.w  #$0,d0                                      ; 04A7A
    jsr     espera_quadro.l                             ; 04A7E Espera a interrupcao de quadro.
    bsr.w   sub_04A90                                   ; 04A84
    bne.b   loc_04A78                                   ; 04A88
    dbra    d1,sub_04A7A                                ; 04A8A
    rts                                                 ; 04A8E

sub_04A90:
    tst.b   $ec1a.w                                     ; 04A90
    beq.b   loc_04A9C                                   ; 04A94
    tst.b   $ec00.w                                     ; 04A96
    beq.b   loc_04AA6                                   ; 04A9A
loc_04A9C:
    move.b  $ec96.w,d0                                  ; 04A9C
    not.b   d0                                          ; 04AA0
    andi.b  #$30,d0                                     ; 04AA2
loc_04AA6:
    rts                                                 ; 04AA6

sub_04AA8:
    moveq   #$0,d4                                      ; 04AA8
    mulu.w  #$64,d0                                     ; 04AAA
    divu.w  d1,d0                                       ; 04AAE
    swap    d0                                          ; 04AB0
    add.w   d0,d0                                       ; 04AB2
    cmp.w   d1,d0                                       ; 04AB4
    bcs.b   loc_04ABE                                   ; 04AB6
    addi.l  #$10000,d0                                  ; 04AB8
loc_04ABE:
    swap    d0                                          ; 04ABE
    sub.w   d0,d2                                       ; 04AC0

sub_04AC2:
    ext.l   d0                                          ; 04AC2
    divu.w  #$64,d0                                     ; 04AC4
    bne.b   loc_04AD0                                   ; 04AC8
    btst.b  #$0,d4                                      ; 04ACA
    beq.b   loc_04ADE                                   ; 04ACE
loc_04AD0:
    move.b  (a2,d0.w),(a0)                              ; 04AD0
    move.b  $a(a2,d0.w),$80(a0)                         ; 04AD4
    bset.b  #$0,d4                                      ; 04ADA
loc_04ADE:
    addq.l  #$2,a0                                      ; 04ADE
    swap    d0                                          ; 04AE0
    ext.l   d0                                          ; 04AE2
    divu.w  #$a,d0                                      ; 04AE4
    bne.b   loc_04AF0                                   ; 04AE8
    btst.b  #$0,d4                                      ; 04AEA
    beq.b   loc_04AFA                                   ; 04AEE
loc_04AF0:
    move.b  (a2,d0.w),(a0)                              ; 04AF0
    move.b  $a(a2,d0.w),$80(a0)                         ; 04AF4
loc_04AFA:
    addq.l  #$2,a0                                      ; 04AFA
    swap    d0                                          ; 04AFC
    move.b  (a2,d0.w),(a0)                              ; 04AFE
    move.b  $a(a2,d0.w),$80(a0)                         ; 04B02
loc_04B08:
    rts                                                 ; 04B08

sub_04B0A:
    cmpi.w  #$3e8,d0                                    ; 04B0A
    bcs.b   loc_04B08                                   ; 04B0E
    lea.l   loc_0520C(pc),a0                            ; 04B10
    cmpi.w  #$5dc,d0                                    ; 04B14
    bcs.w   sub_04DCE                                   ; 04B18
    lea.l   loc_05217(pc),a0                            ; 04B1C
    cmpi.w  #$7d0,d0                                    ; 04B20
    bcs.w   sub_04DCE                                   ; 04B24
    lea.l   loc_05222(pc),a0                            ; 04B28
    bra.w   sub_04DCE                                   ; 04B2C

sub_04B30:
    move.w  #$8000,$0.w(a6)                             ; 04B30 flags
    lea.l   personagem_do_ranking(pc),a0                ; 04B36 personagem_do_ranking
    move.l  a0,$2(a6)                                   ; 04B3A manipulador
    move.b  #$2,$9(a6)                                  ; 04B3E ordem_de_desenho
    move.b  #$81,$d(a6)                                 ; 04B44
    move.b  #$1,$24(a6)                                 ; 04B4A duracao_do_passo
    lea.l   loc_05176(pc),a0                            ; 04B50
    moveq   #$0,d1                                      ; 04B54
    move.b  $37(a1),d1                                  ; 04B56
    add.w   d1,d1                                       ; 04B5A
    adda.w  d1,a0                                       ; 04B5C
    add.w   d1,d1                                       ; 04B5E
    adda.w  d1,a0                                       ; 04B60
    move.l  (a0)+,$28(a6)                               ; 04B62 script
    move.b  (a0),$b(a6)                                 ; 04B66 paleta
    move.w  d0,$2c(a6)                                  ; 04B6A x_base
    move.w  #$14a8,$30(a6)                              ; 04B6E z_base
    move.w  #$10c0,$34(a6)                              ; 04B74 y_base
    jmp     aloca_paleta.l                              ; 04B7A

* Manipulador de objeto.
personagem_do_ranking:
    tst.b   $ec2c.w                                     ; 04B80
    beq.b   loc_04B9A                                   ; 04B84
    tas.b   $48(a6)                                     ; 04B86 acel_z
    bne.b   loc_04B9A                                   ; 04B8A
    movea.l $42(a6),a1                                  ; 04B8C acel_x
    move.w  $46(a6),d0                                  ; 04B90 vel_z
    bsr.w   sub_04B0A                                   ; 04B94
    bsr.b   sub_04BAC                                   ; 04B98
loc_04B9A:
    jsr     restaura_posicao.l                          ; 04B9A Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando.l                   ; 04BA0 Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro.l                       ; 04BA6

sub_04BAC:
    lea.l   $80(a6),a5                                  ; 04BAC objeto_acoplado
    exg     a5,a6                                       ; 04BB0
    move.w  #$8000,$0.w(a6)                             ; 04BB2 flags
    lea.l   espada_do_ranking(pc),a0                    ; 04BB8 espada_do_ranking
    move.l  a0,$2(a6)                                   ; 04BBC manipulador
    move.b  $c(a5),$c(a6)                               ; 04BC0 direcao(b7)/costas(b4)
    move.b  #$12,$b(a6)                                 ; 04BC6 paleta
    lea.l   script_051A6(pc),a0                         ; 04BCC script_051A6
    move.l  a0,$28(a6)                                  ; 04BD0 script
    move.b  #$1,$24(a6)                                 ; 04BD4 duracao_do_passo
    move.w  $2c(a5),$2c(a6)                             ; 04BDA x_base
    move.w  $30(a5),$30(a6)                             ; 04BE0 z_base
    move.w  $34(a5),d0                                  ; 04BE6
    add.w   $40(a5),d0                                  ; 04BEA
    subi.w  #$7e,d0                                     ; 04BEE
    move.w  d0,$34(a6)                                  ; 04BF2 y_base
    jsr     aloca_paleta.l                              ; 04BF6 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    exg     a5,a6                                       ; 04BFC
    rts                                                 ; 04BFE

* Manipulador de objeto.
espada_do_ranking:
    jsr     restaura_posicao.l                          ; 04C00 Volta a posicao base antes do deslocamento do script.
    move.b  #$82,d0                                     ; 04C06
    cmpi.b  #$3,$24(a6)                                 ; 04C0A duracao_do_passo
    bcc.b   loc_04C16                                   ; 04C10
    move.b  #$12,d0                                     ; 04C12
loc_04C16:
    move.b  d0,$b(a6)                                   ; 04C16 paleta
    jsr     aloca_paleta.l                              ; 04C1A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     libera_paleta.l                             ; 04C20 Libera a linha de paleta do objeto.
    jsr     script_simples_salvando.l                   ; 04C26 Salva a posicao base e cai em $BE34.
    jmp     desenha_centro.l                            ; 04C2C

sub_04C32:
    tst.b   $ec2d.w                                     ; 04C32
    beq.b   loc_04C50                                   ; 04C36
    cmpi.w  #$c0,$ece8.w                                ; 04C38
    beq.b   loc_04C50                                   ; 04C3E
    move.w  #$4,d0                                      ; 04C40
    add.w   d0,$ece8.w                                  ; 04C44
    sub.w   d0,$c0b4.w                                  ; 04C48
    sub.w   d0,$c1b4.w                                  ; 04C4C
loc_04C50:
    tst.b   $ec2c.w                                     ; 04C50
    beq.b   loc_04C58                                   ; 04C54
    rts                                                 ; 04C56
loc_04C58:
    bchg.b  #$0,$22(a6)                                 ; 04C58 estado
    beq.b   loc_04C62                                   ; 04C5E
    rts                                                 ; 04C60
loc_04C62:
    lea.l   $102000.l,a0                                ; 04C62
    moveq   #$0,d0                                      ; 04C68
    move.w  d0,d4                                       ; 04C6A
loc_04C6C:
    move.l  #$110000,d1                                 ; 04C6C
    clr.w   d2                                          ; 04C72
    move.b  (a0),d2                                     ; 04C74
    move.b  d2,d3                                       ; 04C76
    subq.b  #$1,(a0)+                                   ; 04C78
    move.b  (a0)+,d1                                    ; 04C7A
    tst.b   (a0)                                        ; 04C7C
    bpl.b   loc_04C92                                   ; 04C7E
    addq.l  #$2,a0                                      ; 04C80
    addq.w  #$1,d4                                      ; 04C82
    cmpi.w  #$17,d4                                     ; 04C84
    bcs.b   loc_04CCA                                   ; 04C88
    move.b  #$ff,$ec2c.w                                ; 04C8A
    rts                                                 ; 04C90
loc_04C92:
    subq.b  #$1,(a0)+                                   ; 04C92
    add.w   d1,d1                                       ; 04C94
    cmpi.b  #$1c,d2                                     ; 04C96
    bcs.b   loc_04CA4                                   ; 04C9A
    subi.b  #$1c,d2                                     ; 04C9C
    subi.b  #$48,d1                                     ; 04CA0
loc_04CA4:
    lsl.w   #$7,d2                                      ; 04CA4
    add.w   d2,d1                                       ; 04CA6
    movea.l d1,a1                                       ; 04CA8
    clr.w   d1                                          ; 04CAA
    move.b  (a0)+,d1                                    ; 04CAC
loc_04CAE:
    tst.b   d3                                          ; 04CAE
    beq.b   loc_04CC2                                   ; 04CB0
    cmpi.b  #$1c,d3                                     ; 04CB2
    bne.b   loc_04CBE                                   ; 04CB6
    move.w  (a1),$dc8(a1)                               ; 04CB8
    bra.b   loc_04CC2                                   ; 04CBC
loc_04CBE:
    move.w  (a1),-$80(a1)                               ; 04CBE
loc_04CC2:
    andi.w  #$fe00,(a1)+                                ; 04CC2
    dbra    d1,loc_04CAE                                ; 04CC6
loc_04CCA:
    addq.w  #$1,d4                                      ; 04CCA
    cmpi.w  #$c,d4                                      ; 04CCC
    bne.b   loc_04CD8                                   ; 04CD0
    move.b  #$ff,$ec2d.w                                ; 04CD2
loc_04CD8:
    addq.w  #$1,d0                                      ; 04CD8
    cmpi.w  #$17,d0                                     ; 04CDA
    bcs.b   loc_04C6C                                   ; 04CDE
    rts                                                 ; 04CE0

sub_04CE2:
    move.b  #$0,d5                                      ; 04CE2
    bsr.w   sub_04DFC                                   ; 04CE6
    tst.w   d3                                          ; 04CEA
    bmi.b   loc_04CF4                                   ; 04CEC
    move.b  #$1,d5                                      ; 04CEE
    bra.b   sub_04D06                                   ; 04CF2
loc_04CF4:
    rts                                                 ; 04CF4

sub_04CF6:
    move.b  #$0,d5                                      ; 04CF6
    bsr.w   sub_04E0C                                   ; 04CFA
    tst.w   d3                                          ; 04CFE
    bmi.b   loc_04CF4                                   ; 04D00
    move.b  #$2,d5                                      ; 04D02

sub_04D06:
    move.w  d0,-(a7)                                    ; 04D06
    bsr.b   sub_04D76                                   ; 04D08
    move.w  (a7)+,d0                                    ; 04D0A
    bsr.w   sub_04DDA                                   ; 04D0C
    lea.l   $fc00.w,a5                                  ; 04D10
    cmpi.w  #$ffff,(a5)                                 ; 04D14
    bne.b   loc_04D1E                                   ; 04D18
    bsr.w   sub_04DBC                                   ; 04D1A
loc_04D1E:
    addq.w  #$1,(a5)+                                   ; 04D1E
    lea.l   loc_0514A(pc),a0                            ; 04D20
    moveq   #$0,d2                                      ; 04D24
loc_04D26:
    cmp.w   (a0)+,d0                                    ; 04D26
    bcc.b   loc_04D32                                   ; 04D28
    addq.l  #$2,a5                                      ; 04D2A
    addi.w  #$10,d2                                     ; 04D2C
    bra.b   loc_04D26                                   ; 04D30
loc_04D32:
    addq.w  #$1,(a5)                                    ; 04D32
    lea.l   $fc00.w,a4                                  ; 04D34
    bsr.w   sub_04D50                                   ; 04D38
    move.w  d0,$1a(a4)                                  ; 04D3C
    lea.l   $fc1c.w,a5                                  ; 04D40
loc_04D44:
    move.w  #$6,d1                                      ; 04D44
loc_04D48:
    move.l  (a4)+,(a5)+                                 ; 04D48
    dbra    d1,loc_04D48                                ; 04D4A
    rts                                                 ; 04D4E

sub_04D50:
    lea.l   $0.w(a4),a0                                 ; 04D50
    bsr.b   sub_04D5C                                   ; 04D54
    cmp.w   $1a(a4),d0                                  ; 04D56
    rts                                                 ; 04D5A

sub_04D5C:
    moveq   #$0,d0                                      ; 04D5C
    move.w  #$c,d1                                      ; 04D5E
loc_04D62:
    move.w  (a0)+,d3                                    ; 04D62
    eor.w   d3,d0                                       ; 04D64
    lsr.w   #$1,d0                                      ; 04D66
    bcc.w   loc_04D70                                   ; 04D68
    eori.w  #$8810,d0                                   ; 04D6C
loc_04D70:
    dbra    d1,loc_04D62                                ; 04D70
    rts                                                 ; 04D74

sub_04D76:
    lea.l   $fc00.w,a5                                  ; 04D76
    lea.l   $fc1c.w,a4                                  ; 04D7A
    bsr.b   sub_04D50                                   ; 04D7E
    bsr.b   sub_04D96                                   ; 04D80
    bcs.b   loc_04D44                                   ; 04D82
    lea.l   $fc00.w,a4                                  ; 04D84
    lea.l   $fc1c.w,a5                                  ; 04D88
    bsr.b   sub_04D50                                   ; 04D8C
    bsr.b   sub_04D96                                   ; 04D8E
    bcs.b   loc_04D44                                   ; 04D90
    bra.w   sub_04DBC                                   ; 04D92

sub_04D96:
    bne.b   loc_04DB6                                   ; 04D96
    tst.w   d0                                          ; 04D98
    bne.b   loc_04DB0                                   ; 04D9A
    lea.l   $0.w(a4),a0                                 ; 04D9C
    moveq   #$0,d2                                      ; 04DA0
    move.w  #$5,d1                                      ; 04DA2
loc_04DA6:
    or.l    (a0)+,d2                                    ; 04DA6
    dbra    d1,loc_04DA6                                ; 04DA8
    tst.l   d2                                          ; 04DAC
    beq.b   loc_04DB6                                   ; 04DAE
loc_04DB0:
    move.w  #$1,ccr                                     ; 04DB0
    rts                                                 ; 04DB4
loc_04DB6:
    move.w  #$0,ccr                                     ; 04DB6
    rts                                                 ; 04DBA

sub_04DBC:
    lea.l   loc_0515A(pc),a0                            ; 04DBC
    lea.l   $fc00.w,a1                                  ; 04DC0
    moveq   #$d,d1                                      ; 04DC4
loc_04DC6:
    move.w  (a0)+,(a1)+                                 ; 04DC6
    dbra    d1,loc_04DC6                                ; 04DC8
    rts                                                 ; 04DCC

sub_04DCE:
    move.b  (a0)+,d2                                    ; 04DCE
    beq.b   loc_04DD8                                   ; 04DD0
    move.b  d2,(a1)                                     ; 04DD2
    addq.w  #$2,a1                                      ; 04DD4
    bra.b   sub_04DCE                                   ; 04DD6
loc_04DD8:
    rts                                                 ; 04DD8

sub_04DDA:
    move.b  $e037.w,d1                                  ; 04DDA
    cmpi.b  #$1,d5                                      ; 04DDE
    beq.b   loc_04DE8                                   ; 04DE2
    move.b  $e0b7.w,d1                                  ; 04DE4
loc_04DE8:
    andi.w  #$ff,d1                                     ; 04DE8
    lea.l   $fc12.w,a0                                  ; 04DEC
    add.w   d1,d1                                       ; 04DF0
    adda.w  d1,a0                                       ; 04DF2
    cmp.w   (a0),d0                                     ; 04DF4
    bcs.b   loc_04DFA                                   ; 04DF6
    move.w  d0,(a0)                                     ; 04DF8
loc_04DFA:
    rts                                                 ; 04DFA

sub_04DFC:
    lea.l   $e03a.w,a5                                  ; 04DFC
    lea.l   $1100b5.l,a1                                ; 04E00
    move.b  $ecce.w,d1                                  ; 04E06
    bra.b   loc_04E1A                                   ; 04E0A

sub_04E0C:
    lea.l   $e0ba.w,a5                                  ; 04E0C
    lea.l   $1100db.l,a1                                ; 04E10
    move.b  $eccf.w,d1                                  ; 04E16
loc_04E1A:
    ext.w   d1                                          ; 04E1A
    lea.l   loc_051B0(pc),a3                            ; 04E1C
    lea.l   $a(a5),a0                                   ; 04E20
    moveq   #$4,d3                                      ; 04E24
loc_04E26:
    tst.w   -(a0)                                       ; 04E26
    bne.b   loc_04E30                                   ; 04E28
    dbra    d3,loc_04E26                                ; 04E2A
    rts                                                 ; 04E2E
loc_04E30:
    addq.w  #$1,d3                                      ; 04E30
    tst.b   d5                                          ; 04E32
    beq.b   loc_04E42                                   ; 04E34
    lea.l   loc_051C4(pc),a0                            ; 04E36
    bsr.w   sub_04DCE                                   ; 04E3A
    lea.l   $5e(a1),a1                                  ; 04E3E
loc_04E42:
    moveq   #$0,d0                                      ; 04E42
    moveq   #$1,d7                                      ; 04E44
loc_04E46:
    lea.l   $80(a1),a2                                  ; 04E46
    cmp.w   d3,d7                                       ; 04E4A
    bhi.w   loc_04E86                                   ; 04E4C
    moveq   #$0,d6                                      ; 04E50
    move.b  d7,d6                                       ; 04E52
    moveq   #$0,d4                                      ; 04E54
    bsr.w   sub_04FEE                                   ; 04E56
    lea.l   $6(a1),a1                                   ; 04E5A
    moveq   #$0,d6                                      ; 04E5E
    move.b  (a5),d6                                     ; 04E60
    addq.w  #$1,d7                                      ; 04E62
    mulu.w  d7,d6                                       ; 04E64
    subq.w  #$1,d7                                      ; 04E66
    mulu.w  #$5,d6                                      ; 04E68
    add.w   d6,d0                                       ; 04E6C
    moveq   #$1,d4                                      ; 04E6E
    bsr.w   sub_04F2E                                   ; 04E70
    lea.l   $2(a1),a1                                   ; 04E74
    moveq   #$0,d6                                      ; 04E78
    move.b  $1(a5),d6                                   ; 04E7A
    add.w   d6,d1                                       ; 04E7E
    moveq   #$0,d4                                      ; 04E80
    bsr.w   sub_04F2E                                   ; 04E82
loc_04E86:
    lea.l   (a2),a1                                     ; 04E86
    addq.l  #$2,a5                                      ; 04E88
    addq.w  #$1,d7                                      ; 04E8A
    cmpi.w  #$6,d7                                      ; 04E8C
    bcs.b   loc_04E46                                   ; 04E90
    tst.b   d5                                          ; 04E92
    beq.w   loc_04F0A                                   ; 04E94
    move.l  a2,d2                                       ; 04E98
    andi.l  #$100fff,d2                                 ; 04E9A
    addi.w  #$f000,d2                                   ; 04EA0
    movea.l d2,a2                                       ; 04EA4
    lea.l   $180(a2),a1                                 ; 04EA6
    lea.l   loc_051D6(pc),a0                            ; 04EAA
    bsr.w   sub_04DCE                                   ; 04EAE
    move.w  d0,d6                                       ; 04EB2
    moveq   #$1,d4                                      ; 04EB4
    bsr.w   sub_04F2E                                   ; 04EB6
    lea.l   $280(a2),a1                                 ; 04EBA
    lea.l   loc_051E3(pc),a0                            ; 04EBE
    bsr.w   sub_04DCE                                   ; 04EC2
    move.w  d1,d6                                       ; 04EC6
    moveq   #$0,d4                                      ; 04EC8
    bsr.w   sub_04F2E                                   ; 04ECA
    lea.l   loc_051F2(pc),a0                            ; 04ECE
    lea.l   loc_0D33A.l,a1                              ; 04ED2
    move.w  (a1),d6                                     ; 04ED8
    lea.l   loc_0D343.l,a1                              ; 04EDA
    btst.l  d6,(a1)                                     ; 04EE0
    beq.b   loc_04EE8                                   ; 04EE2
    lea.l   loc_05200(pc),a0                            ; 04EE4
loc_04EE8:
    lea.l   $480(a2),a1                                 ; 04EE8
    cmpi.b  #$1,d5                                      ; 04EEC
    beq.b   loc_04EF6                                   ; 04EF0
    lea.l   $488(a2),a1                                 ; 04EF2
loc_04EF6:
    bsr.w   sub_04DCE                                   ; 04EF6
    moveq   #$2,d4                                      ; 04EFA
    lea.l   $590(a2),a1                                 ; 04EFC
    cmpi.b  #$2,d5                                      ; 04F00
    beq.b   loc_04F0A                                   ; 04F04
    lea.l   $588(a2),a1                                 ; 04F06
loc_04F0A:
    ext.l   d0                                          ; 04F0A
    divu.w  d1,d0                                       ; 04F0C
    swap    d0                                          ; 04F0E
    add.w   d0,d0                                       ; 04F10
    cmp.w   d1,d0                                       ; 04F12
    bcs.b   loc_04F1C                                   ; 04F14
    addi.l  #$10000,d0                                  ; 04F16
loc_04F1C:
    swap    d0                                          ; 04F1C
    cmpi.w  #$2,d4                                      ; 04F1E
    bne.b   loc_04F28                                   ; 04F22
    addi.w  #$12c,d0                                    ; 04F24
loc_04F28:
    add.w   d0,d2                                       ; 04F28
    move.w  d0,d6                                       ; 04F2A
    ext.l   d6                                          ; 04F2C

sub_04F2E:
    tst.b   d5                                          ; 04F2E
    bne.b   loc_04F34                                   ; 04F30
    rts                                                 ; 04F32
loc_04F34:
    ext.l   d6                                          ; 04F34
    tst.w   d4                                          ; 04F36
    beq.b   loc_04F64                                   ; 04F38
    divu.w  #$3e8,d6                                    ; 04F3A
    beq.w   loc_04F5E                                   ; 04F3E
    cmpi.w  #$2,d4                                      ; 04F42
    bne.b   loc_04F54                                   ; 04F46
    move.b  (a3,d6.w),(a1)                              ; 04F48
    move.b  $a(a3,d6.w),$80(a1)                         ; 04F4C
    bra.b   loc_04F5A                                   ; 04F52
loc_04F54:
    addi.b  #$30,d6                                     ; 04F54
    move.b  d6,(a1)                                     ; 04F58
loc_04F5A:
    bset.b  #$1f,d4                                     ; 04F5A
loc_04F5E:
    addq.l  #$2,a1                                      ; 04F5E
    swap    d6                                          ; 04F60
    ext.l   d6                                          ; 04F62
loc_04F64:
    divu.w  #$64,d6                                     ; 04F64
    bne.b   loc_04F70                                   ; 04F68
    btst.b  #$1f,d4                                     ; 04F6A
    beq.b   loc_04F8C                                   ; 04F6E
loc_04F70:
    cmpi.w  #$2,d4                                      ; 04F70
    bne.b   loc_04F82                                   ; 04F74
    move.b  (a3,d6.w),(a1)                              ; 04F76
    move.b  $a(a3,d6.w),$80(a1)                         ; 04F7A
    bra.b   loc_04F88                                   ; 04F80
loc_04F82:
    addi.b  #$30,d6                                     ; 04F82
    move.b  d6,(a1)                                     ; 04F86
loc_04F88:
    bset.b  #$1f,d4                                     ; 04F88
loc_04F8C:
    addq.l  #$2,a1                                      ; 04F8C
    swap    d6                                          ; 04F8E
    ext.l   d6                                          ; 04F90
    divu.w  #$a,d6                                      ; 04F92
    cmpi.w  #$1,d4                                      ; 04F96
    bhi.b   loc_04FB0                                   ; 04F9A
    beq.b   loc_04FA8                                   ; 04F9C
    tst.w   d6                                          ; 04F9E
    bne.b   loc_04FA8                                   ; 04FA0
    btst.b  #$1f,d4                                     ; 04FA2
    beq.b   loc_04FBA                                   ; 04FA6
loc_04FA8:
    addi.b  #$30,d6                                     ; 04FA8
    move.b  d6,(a1)                                     ; 04FAC
    bra.b   loc_04FBA                                   ; 04FAE
loc_04FB0:
    move.b  (a3,d6.w),(a1)                              ; 04FB0
    move.b  $a(a3,d6.w),$80(a1)                         ; 04FB4
loc_04FBA:
    addq.l  #$2,a1                                      ; 04FBA
    swap    d6                                          ; 04FBC
    cmpi.w  #$1,d4                                      ; 04FBE
    bcs.b   loc_04FE0                                   ; 04FC2
    beq.b   loc_04FDA                                   ; 04FC4
    move.b  #$2e,$80(a1)                                ; 04FC6
    addq.l  #$2,a1                                      ; 04FCC
    move.b  (a3,d6.w),(a1)                              ; 04FCE
    move.b  $a(a3,d6.w),$80(a1)                         ; 04FD2
    bra.b   loc_04FE6                                   ; 04FD8
loc_04FDA:
    move.b  #$2e,(a1)                                   ; 04FDA
    addq.l  #$2,a1                                      ; 04FDE
loc_04FE0:
    addi.b  #$30,d6                                     ; 04FE0
    move.b  d6,(a1)                                     ; 04FE4
loc_04FE6:
    addq.l  #$2,a1                                      ; 04FE6
    bclr.b  #$1f,d4                                     ; 04FE8
loc_04FEC:
    rts                                                 ; 04FEC

sub_04FEE:
    tst.b   d5                                          ; 04FEE
    beq.b   loc_04FEC                                   ; 04FF0
    move.w  d6,-(a7)                                    ; 04FF2
    lea.l   loc_0D33A.l,a0                              ; 04FF4
    move.w  (a0),d6                                     ; 04FFA
    lea.l   loc_0D343.l,a0                              ; 04FFC
    btst.l  d6,(a0)                                     ; 05002
    beq.b   loc_0500C                                   ; 05004
    move.w  (a7)+,d6                                    ; 05006
    addq.l  #$4,a1                                      ; 05008
    bra.b   loc_04FE0                                   ; 0500A
loc_0500C:
    move.w  (a7)+,d6                                    ; 0500C
    addq.l  #$2,a1                                      ; 0500E
    add.b   d6,d6                                       ; 05010
    subq.b  #$1,d6                                      ; 05012
    addi.b  #$30,d6                                     ; 05014
    move.b  d6,(a1)                                     ; 05018
    addq.l  #$4,a1                                      ; 0501A
    cmpi.b  #$39,d6                                     ; 0501C
    beq.b   loc_0502C                                   ; 05020
    move.b  #$2d,-$2(a1)                                ; 05022
    addq.b  #$1,d6                                      ; 05028
    move.b  d6,(a1)                                     ; 0502A
loc_0502C:
    rts                                                 ; 0502C

sub_0502E:
    move.b  $e037.w,d7                                  ; 0502E
    move.b  $e0b7.w,d6                                  ; 05032
    lea.l   $110030.l,a0                                ; 05036
    move.l  #$1b0013,d0                                 ; 0503C
    move.b  d7,d1                                       ; 05042
    bsr.b   sub_05094                                   ; 05044
    lea.l   $110058.l,a0                                ; 05046
    move.l  #$1b0013,d0                                 ; 0504C
    move.b  d6,d1                                       ; 05052
    bsr.b   sub_05094                                   ; 05054
    lea.l   $110000.l,a0                                ; 05056
    move.l  #$13000f,d0                                 ; 0505C
    moveq   #$4,d1                                      ; 05062
    bsr.b   sub_05094                                   ; 05064
    lea.l   $110196.l,a0                                ; 05066
    move.l  #$f0002,d0                                  ; 0506C
    moveq   #$3,d1                                      ; 05072
    bsr.b   sub_05094                                   ; 05074
    lea.l   $110182.l,a0                                ; 05076
    move.l  #$10002,d0                                  ; 0507C
    moveq   #$3,d1                                      ; 05082
    bsr.b   sub_05094                                   ; 05084
    lea.l   $110286.l,a0                                ; 05086
    move.l  #$d0002,d0                                  ; 0508C
    moveq   #$3,d1                                      ; 05092

sub_05094:
    add.b   d1,d1                                       ; 05094
    lsl.w   #$8,d1                                      ; 05096
    swap    d0                                          ; 05098
loc_0509A:
    swap    d0                                          ; 0509A
    move.w  d0,d2                                       ; 0509C
    movea.l a0,a1                                       ; 0509E
loc_050A0:
    move.w  d1,(a0)+                                    ; 050A0
    dbra    d0,loc_050A0                                ; 050A2
    move.w  d2,d0                                       ; 050A6
    lea.l   $80(a1),a0                                  ; 050A8
    swap    d0                                          ; 050AC
    dbra    d0,loc_0509A                                ; 050AE
    rts                                                 ; 050B2

sub_050B4:
    lea.l   $100c00.l,a1                                ; 050B4
    adda.w  (a0)+,a1                                    ; 050BA
    move.l  (a0)+,d7                                    ; 050BC
    movea.l (a0)+,a2                                    ; 050BE
    move.w  d7,d6                                       ; 050C0
    swap    d7                                          ; 050C2
loc_050C4:
    swap    d7                                          ; 050C4
    lea.l   (a1),a3                                     ; 050C6
loc_050C8:
    move.w  (a2)+,(a1)+                                 ; 050C8
    dbra    d7,loc_050C8                                ; 050CA
    lea.l   $80(a3),a1                                  ; 050CE
    move.w  d6,d7                                       ; 050D2
    swap    d7                                          ; 050D4
    dbra    d7,loc_050C4                                ; 050D6
    rts                                                 ; 050DA
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 050DC
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71   ; 050EC
loc_050FA:
    dc.w    $0035,$0FFF,$0F00,$0F00,$0F00,$0F00,$0F00,$0000; 050FA
    dc.w    $0000,$0FFF,$000F,$000F,$000F,$000F,$000F,$0000; 0510A
    dc.w    $0000,$0FFF,$00F0,$00F0,$00F0,$00F0,$00F0,$0000; 0511A
    dc.w    $0000,$0FFF,$0EEE,$0000,$0000,$0000,$0000,$0000; 0512A
    dc.w    $0000,$5AEF,$17BC,$659B,$648A,$1378,$6157,$1045; 0513A
loc_0514A:
    dc.w    $03E8,$0258,$0226,$01F4,$01C2,$0190,$015E,$012C; 0514A
loc_0515A:
    dc.w    $0256,$0002,$0021,$0018,$001A,$0037,$0052,$00B0; 0515A
    dc.w    $00C8,$01F4,$01F4,$01F4,$0000,$0000         ; 0516A
loc_05176:
    dc.w    $0000,$5188,$1300,$0000,$5192,$1400,$0000,$519C; 05176
    dc.w    $1500                                       ; 05186
script_05188:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$FA,$00,$00,$01,$C2                     ; dur 1 dx -6 dy 0 quadro 450
script_05192:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$FB,$00,$00,$01,$C3                     ; dur 1 dx -5 dy 0 quadro 451
script_0519C:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$FB,$00,$00,$01,$C4                     ; dur 1 dx -5 dy 0 quadro 452
script_051A6:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $10,$00,$00,$03,$00,$00,$04,$20                     ; dur 16 dx 3 dy 0 quadro 1056
loc_051B0:
    dc.w    $6061,$6263,$6465,$6667,$6860,$696A,$6B6C,$6D6E; 051B0
    dc.w    $6F70,$7172                                 ; 051C0
loc_051C4:
    dc.b    'STAGE SCORE DEATH'                         ; 051C4
    dc.b    $00                                         ; 051D5
loc_051D6:
    dc.b    'TOTAL SCORE '                              ; 051D6
    dc.b    $00                                         ; 051E2
loc_051E3:
    dc.b    'USED PLAYER   '                            ; 051E3
    dc.b    $00                                         ; 051F1
loc_051F2:
    dc.b    'YOUR STRENGTH'                             ; 051F2
    dc.b    $00                                         ; 051FF
loc_05200:
    dc.b    '   HENSACHI'                               ; 05200
    dc.b    $00                                         ; 0520B
loc_0520C:
    dc.b    '  GREAT!  '                                ; 0520C
    dc.b    $00                                         ; 05216
loc_05217:
    dc.b    'WONDERFUL!'                                ; 05217
    dc.b    $00                                         ; 05221
loc_05222:
    dc.b    ' PERFECT! '                                ; 05222
    dc.b    $00                                         ; 0522C
loc_0522D:
    dc.b    $54                                         ; 0522D
    dc.w    $4F50                                       ; 0522E
    dc.b    $00                                         ; 05230
loc_05231:
    dc.b    $50                                         ; 05231
    dc.w    $5453,$2E00                                 ; 05232
loc_05236:
    dc.w    $101A,$0823,$0012,$1E09,$1B00,$131E,$091B,$001C; 05236
    dc.w    $2914,$0476,$7778,$797A,$001D,$2914,$047B,$7C7D; 05246
    dc.w    $7E7F,$001E,$2414,$0F80,$8182,$8384,$8586,$8788; 05256
    dc.w    $898A,$8A8A,$8B8C,$8D00,$1F24,$140F,$8E61,$6060; 05266
    dc.w    $8F75,$7590,$9192,$9394,$7575,$9596,$0020,$2414; 05276
    dc.w    $0F97,$6A69,$6998,$7575,$999A,$7575,$7575,$759B; 05286
    dc.w    $9C00,$2124,$140F,$9D75,$8F61,$6060,$7590,$9E9F; 05296
    dc.w    $9F75,$7575,$95A0,$0022,$2414,$0FA1,$7598,$6A69; 052A6
    dc.w    $6975,$999A,$7575,$7575,$759B,$A200,$2324,$140F; 052B6
    dc.w    $A375,$8F75,$6660,$7590,$9E9F,$7575,$7575,$95A2; 052C6
    dc.w    $0024,$2414,$0FA4,$7598,$756F,$6975,$999A,$7575; 052D6
    dc.w    $7575,$759B,$A500,$2524,$140F,$A675,$8F75,$6565; 052E6
    dc.w    $7590,$9E75,$7575,$7575,$95A7,$0026,$2414,$0FA8; 052F6
    dc.w    $7598,$756E,$6E75,$999A,$7575,$7575,$759B,$A900; 05306
    dc.w    $2724,$140F,$AA75,$8F75,$6560,$75AB,$AC75,$7575; 05316
    dc.w    $7575,$95AD,$0028,$2414,$0FAE,$7598,$756E,$6975; 05326
    dc.w    $AFB0,$7575,$7575,$759B,$B100,$2924,$140F,$B275; 05336
    dc.w    $8F75,$6465,$75B3,$B475,$7575,$7575,$95A2,$002A; 05346
    dc.w    $2414,$0FB5,$7598,$756D,$6E75,$B6B7,$7575,$7575; 05356
    dc.w    $759B,$B800,$2B24,$140F,$A475,$8F75,$6460,$75B9; 05366
    dc.w    $BA75,$7575,$7575,$95B8,$002C,$2414,$0FBB,$7598; 05376
    dc.w    $756D,$6975,$BCBD,$7575,$7575,$759B,$BE00,$2D24; 05386
    dc.w    $140F,$BF75,$8F75,$6365,$75C0,$C175,$7575,$7575; 05396
    dc.w    $95C2,$002E,$2414,$0FC3,$7598,$756C,$6E75,$C4C5; 053A6
    dc.w    $7575,$7575,$759B,$C600,$2F24,$140F,$C7C8,$8283; 053B6
    dc.w    $8485,$8687,$8889,$8A8A,$8AC9,$CACB,$0000,$4E71; 053C6
    dc.w    $4E71                                       ; 053D6
