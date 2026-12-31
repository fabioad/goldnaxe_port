* Golden Axe (Sega System 16B): Inicializacao de variaveis de jogo, partida e demonstracao
* $00942 a $00CE9

sub_00942:
    moveq   #$0,d0                                      ; 00942
    move.w  d0,$ed4e.w                                  ; 00944
    move.l  d0,$ed56.w                                  ; 00948
    move.w  d0,$ed5a.w                                  ; 0094C inimigos_vivos
    move.b  d0,$ed5c.w                                  ; 00950 vaga_p1_esquerda
    move.b  d0,$ed5d.w                                  ; 00954 vaga_p1_direita
    move.b  d0,$ed5e.w                                  ; 00958 vaga_p2_esquerda
    move.b  d0,$ed5f.w                                  ; 0095C vaga_p2_direita
    move.l  d0,$e500.w                                  ; 00960 montarias_livres
    move.l  d0,$e504.w                                  ; 00964
    move.l  d0,$e508.w                                  ; 00968
    move.l  d0,$e50c.w                                  ; 0096C
    lea.l   $ed60.w,a0                                  ; 00970 registros_de_ia
    move.w  #$27,d1                                     ; 00974
loc_00978:
    move.l  d0,(a0)+                                    ; 00978
    dbra    d1,loc_00978                                ; 0097A
    rts                                                 ; 0097E

sub_00980:
    clr.b   $ec3c.w                                     ; 00980
    move.w  #$ec40,$ec3e.w                              ; 00984
    lea.l   loc_02A50(pc),a0                            ; 0098A
    moveq   #$0,d0                                      ; 0098E
    move.b  $ed4a.w,d0                                  ; 00990 fase
    move.b  (a0,d0.w),d0                                ; 00994
    move.b  d0,$ec95.w                                  ; 00998 banco_de_tiles
    jsr     sub_03962.l                                 ; 0099C
    jsr     sub_0399E.l                                 ; 009A2
    jsr     sub_039B2.l                                 ; 009A8
    jsr     sub_03C64.l                                 ; 009AE
    jsr     sub_03F48.l                                 ; 009B4
    jsr     sub_039E4.l                                 ; 009BA
    jsr     sub_03A0A.l                                 ; 009C0
    bsr.w   sub_01C4C                                   ; 009C6
    clr.b   $ec26.w                                     ; 009CA
    clr.w   $ed52.w                                     ; 009CE
    move.b  #$ff,$ecca.w                                ; 009D2
    clr.b   $eccb.w                                     ; 009D8
    clr.b   $eccc.w                                     ; 009DC
    clr.b   $ecc9.w                                     ; 009E0 magia_pedida
    clr.w   $ec9a.w                                     ; 009E4
    clr.b   $ed44.w                                     ; 009E8
    clr.b   $ec99.w                                     ; 009EC
    move.w  #$c51,$ec24.w                               ; 009F0
    moveq   #$0,d0                                      ; 009F6
    move.b  $ed4a.w,d0                                  ; 009F8 fase
    move.w  d0,d1                                       ; 009FC
    add.w   d0,d0                                       ; 009FE
    add.w   d1,d0                                       ; 00A00
    lsl.w   #$8,d0                                      ; 00A02
    move.w  d0,$ee00.w                                  ; 00A04
    moveq   #$0,d0                                      ; 00A08
    move.b  d0,$ec9f.w                                  ; 00A0A magia_em_curso
    move.b  d0,$ecc0.w                                  ; 00A0E bonus_dos_gnomos
    move.w  d0,$ec2a.w                                  ; 00A12 contador_de_quadros
    move.w  d0,$ec2c.w                                  ; 00A16
    move.w  d0,$ed30.w                                  ; 00A1A
    move.w  d0,$ed38.w                                  ; 00A1E
    move.w  d0,$ed3a.w                                  ; 00A22
    move.w  d0,$ed48.w                                  ; 00A26
    move.w  d0,$ed50.w                                  ; 00A2A
    move.w  d0,$ed52.w                                  ; 00A2E
    move.w  d0,$ed54.w                                  ; 00A32
    move.w  d0,$ecc2.w                                  ; 00A36
    move.w  d0,$ed4c.w                                  ; 00A3A
    move.b  d0,$ecce.w                                  ; 00A3E
    move.b  d0,$eccf.w                                  ; 00A42
    move.w  d0,$e032.w                                  ; 00A46
    move.w  d0,$e0b2.w                                  ; 00A4A
    move.w  #$1000,$ed32.w                              ; 00A4E camera_x
    move.w  #$1000,$ed3c.w                              ; 00A54
    bsr.w   sub_01C90                                   ; 00A5A
    lea.l   loc_0CCFC.l,a0                              ; 00A5E
    move.w  (a0),$ed36.w                                ; 00A64
    bsr.w   sub_00942                                   ; 00A68
    jsr     sub_0C1D0.l                                 ; 00A6C
    jmp     sub_03D3A.l                                 ; 00A72

sub_00A78:
    clr.b   $ec3c.w                                     ; 00A78
    move.w  #$ec40,$ec3e.w                              ; 00A7C
    clr.w   $ed52.w                                     ; 00A82
    clr.b   $ed44.w                                     ; 00A86
    lea.l   loc_02A50(pc),a0                            ; 00A8A
    moveq   #$0,d0                                      ; 00A8E
    move.b  $ed4a.w,d0                                  ; 00A90 fase
    move.b  (a0,d0.w),d0                                ; 00A94
    move.b  d0,$ec95.w                                  ; 00A98 banco_de_tiles
    moveq   #$0,d0                                      ; 00A9C
    move.b  $ed4a.w,d0                                  ; 00A9E fase
    move.w  d0,d1                                       ; 00AA2
    add.w   d0,d0                                       ; 00AA4
    add.w   d1,d0                                       ; 00AA6
    lsl.w   #$8,d0                                      ; 00AA8
    move.w  d0,$ee00.w                                  ; 00AAA
    moveq   #$0,d0                                      ; 00AAE
    move.b  d0,$ec9f.w                                  ; 00AB0 magia_em_curso
    move.b  d0,$ecc0.w                                  ; 00AB4 bonus_dos_gnomos
    move.w  d0,$ec2a.w                                  ; 00AB8 contador_de_quadros
    move.w  d0,$ec2c.w                                  ; 00ABC
    move.w  d0,$ed30.w                                  ; 00AC0
    move.w  d0,$ed38.w                                  ; 00AC4
    move.w  d0,$ed3a.w                                  ; 00AC8
    move.w  d0,$ed48.w                                  ; 00ACC
    move.w  d0,$ed50.w                                  ; 00AD0
    move.w  d0,$ed52.w                                  ; 00AD4
    move.b  #$ff,$ecca.w                                ; 00AD8
    clr.b   $eccb.w                                     ; 00ADE
    clr.b   $eccc.w                                     ; 00AE2
    clr.b   $ecc9.w                                     ; 00AE6 magia_pedida
    clr.w   $ec9a.w                                     ; 00AEA
    move.w  d0,$e032.w                                  ; 00AEE
    move.w  d0,$e0b2.w                                  ; 00AF2
    move.w  d0,$ed54.w                                  ; 00AF6
    move.w  d0,$ecc2.w                                  ; 00AFA
    move.w  d0,$ed4c.w                                  ; 00AFE
    bsr.w   sub_01C90                                   ; 00B02
    move.w  #$1000,$ed32.w                              ; 00B06 camera_x
    move.w  #$1000,$ed3c.w                              ; 00B0C
    bsr.w   sub_00942                                   ; 00B12
    jsr     sub_0C1D0.l                                 ; 00B16
    jmp     sub_03D3A.l                                 ; 00B1C
loc_00B22:
    lea.l   $ff00.w,a7                                  ; 00B22
    move.w  #$2300,sr                                   ; 00B26
    bsr.w   sub_01C1A                                   ; 00B2A
    clr.w   $ed4a.w                                     ; 00B2E fase
    bclr.b  #$5,$ec18.w                                 ; 00B32 controle_de_video
    moveq   #$0,d0                                      ; 00B38
    jsr     espera_quadro.l                             ; 00B3A Espera a interrupcao de quadro.
    clr.b   $ec3c.w                                     ; 00B40
    move.w  #$ec40,$ec3e.w                              ; 00B44
    lea.l   loc_02A50(pc),a0                            ; 00B4A
    moveq   #$0,d0                                      ; 00B4E
    move.b  $ed4a.w,d0                                  ; 00B50 fase
    move.b  (a0,d0.w),d0                                ; 00B54
    move.b  d0,$ec95.w                                  ; 00B58 banco_de_tiles
    jsr     sub_03962.l                                 ; 00B5C
    jsr     sub_0399E.l                                 ; 00B62
    jsr     sub_039B2.l                                 ; 00B68
    jsr     sub_03C64.l                                 ; 00B6E
    jsr     sub_03F48.l                                 ; 00B74
    jsr     sub_039E4.l                                 ; 00B7A
    jsr     sub_03A0A.l                                 ; 00B80
    bsr.w   sub_01C4C                                   ; 00B86
    clr.w   $ed52.w                                     ; 00B8A
    clr.b   $ed44.w                                     ; 00B8E
    clr.b   $ec99.w                                     ; 00B92
    move.w  #$c51,$ec24.w                               ; 00B96
    moveq   #$0,d0                                      ; 00B9C
    move.b  d0,$ec9f.w                                  ; 00B9E magia_em_curso
    move.w  d0,$ec2a.w                                  ; 00BA2 contador_de_quadros
    move.w  d0,$ec2c.w                                  ; 00BA6
    move.w  d0,$ed30.w                                  ; 00BAA
    move.w  d0,$ed38.w                                  ; 00BAE
    move.w  d0,$ed3a.w                                  ; 00BB2
    move.w  d0,$ee00.w                                  ; 00BB6
    move.w  d0,$ed48.w                                  ; 00BBA
    move.w  #$1000,$ed32.w                              ; 00BBE camera_x
    move.w  #$1000,$ed3c.w                              ; 00BC4
    lea.l   loc_0CCFC.l,a0                              ; 00BCA
    move.w  (a0),$ed36.w                                ; 00BD0
    bsr.w   sub_00942                                   ; 00BD4
    jsr     sub_0C1D0.l                                 ; 00BD8
    jsr     sub_03D3A.l                                 ; 00BDE
    lea.l   tabela_02902(pc),a0                         ; 00BE4 tabela_02902
    moveq   #$0,d0                                      ; 00BE8
    move.b  $eccd.w,d0                                  ; 00BEA numero_da_demo
    add.w   d0,d0                                       ; 00BEE
    add.w   d0,d0                                       ; 00BF0
    movea.l (a0,d0.w),a0                                ; 00BF2
    jmp     (a0)                                        ; 00BF6

sub_00BF8:
    move.b  #$0,$ed4a.w                                 ; 00BF8 fase
    move.b  #$1,$ec28.w                                 ; 00BFE
    move.b  #$1,$e018.w                                 ; 00C04 frascos_p1
    move.b  #$1,$e030.w                                 ; 00C0A nivel_da_magia
    move.b  #$0,$e037.w                                 ; 00C10
    clr.b   $ec29.w                                     ; 00C16
    bra.w   tela_fase                                   ; 00C1A

sub_00C1E:
    move.b  #$0,$ed4a.w                                 ; 00C1E fase
    move.b  #$1,$ec28.w                                 ; 00C24
    move.b  #$1,$e018.w                                 ; 00C2A frascos_p1
    move.b  #$1,$e030.w                                 ; 00C30 nivel_da_magia
    move.b  #$1,$e037.w                                 ; 00C36
    clr.b   $ec29.w                                     ; 00C3C
    bra.w   tela_fase                                   ; 00C40

sub_00C44:
    move.b  #$0,$ed4a.w                                 ; 00C44 fase
    move.b  #$1,$ec28.w                                 ; 00C4A
    move.b  #$1,$e018.w                                 ; 00C50 frascos_p1
    move.b  #$1,$e030.w                                 ; 00C56 nivel_da_magia
    move.b  #$2,$e037.w                                 ; 00C5C
    clr.b   $ec29.w                                     ; 00C62
    bra.w   tela_fase                                   ; 00C66

sub_00C6A:
    move.b  #$2,$ed4a.w                                 ; 00C6A fase
    move.w  #$1310,$ed36.w                              ; 00C70
    move.b  #$1,$ec28.w                                 ; 00C76
    move.b  #$1,$e018.w                                 ; 00C7C frascos_p1
    move.b  #$6,$e030.w                                 ; 00C82 nivel_da_magia
    move.b  #$1,$e037.w                                 ; 00C88
    move.b  #$1,$ec29.w                                 ; 00C8E
    move.b  #$1,$e098.w                                 ; 00C94 frascos_p2
    move.b  #$1,$e0b0.w                                 ; 00C9A
    move.b  #$2,$e0b7.w                                 ; 00CA0
    bra.w   tela_fase                                   ; 00CA6

sub_00CAA:
    move.b  #$4,$ed4a.w                                 ; 00CAA fase
    move.w  #$1230,$ed36.w                              ; 00CB0
    move.b  #$1,$ec28.w                                 ; 00CB6
    move.b  #$1,$e018.w                                 ; 00CBC frascos_p1
    move.b  #$5,$e030.w                                 ; 00CC2 nivel_da_magia
    move.b  #$1,$e037.w                                 ; 00CC8
    move.b  #$1,$ec29.w                                 ; 00CCE
    move.b  #$1,$e098.w                                 ; 00CD4 frascos_p2
    move.b  #$3,$e0b0.w                                 ; 00CDA
    move.b  #$0,$e0b7.w                                 ; 00CE0
    bra.w   tela_fase                                   ; 00CE6
