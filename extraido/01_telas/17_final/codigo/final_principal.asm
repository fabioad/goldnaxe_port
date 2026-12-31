; ====================================================================================================
; Golden Axe (Sega System 16B) - Final: fliperama, desfile de personagens e creditos
; ROM do 68000: $3652E a $37021
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Final do jogo.
tela_final:
    bclr.b  #$5, $ec18.w                            ; 3652E  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 36534  7000
    jsr     espera_quadro                           ; 36536  4eb900003c90  Espera a interrupcao de quadro.
    move.b  #$cc, d0                                ; 3653C  103c00cc
    jsr     toca_som                                ; 36540  4eb900003616  Poe o comando D0 na fila $EC40.
    move.b  #$1, $ec95.w                            ; 36546  11fc0001ec95  banco_de_tiles
    jsr     sub_03962                               ; 3654C  4eb900003962
    jsr     sub_0399E                               ; 36552  4eb90000399e
    jsr     sub_039B2                               ; 36558  4eb9000039b2
    jsr     sub_03C64                               ; 3655E  4eb900003c64
    jsr     sub_03F48                               ; 36564  4eb900003f48
    jsr     sub_039E4                               ; 3656A  4eb9000039e4
    jsr     sub_03A0A                               ; 36570  4eb900003a0a
    jsr     sub_01C4C                               ; 36576  4eb900001c4c
    moveq   #$0, d0                                 ; 3657C  7000
    move.l  d0, $ec14.w                             ; 3657E  21c0ec14
    move.w  d0, $ec2a.w                             ; 36582  31c0ec2a  contador_de_quadros
    move.w  d0, $ec2c.w                             ; 36586  31c0ec2c
    move.w  d0, $ed48.w                             ; 3658A  31c0ed48
    move.w  #$1000, $ed32.w                         ; 3658E  31fc1000ed32  camera_x
    move.w  #$1000, $ed36.w                         ; 36594  31fc1000ed36
    jsr     sub_03D3A                               ; 3659A  4eb900003d3a
    move.w  #$500, $140000.l                        ; 365A0  33fc050000140000
    lea.l   $36b16(pc), a0                          ; 365A8  41fa056c
    lea.l   $140010.l, a1                           ; 365AC  43f900140010
    move.l  (a0)+, (a1)+                            ; 365B2  22d8
    move.l  (a0)+, (a1)+                            ; 365B4  22d8
    move.l  (a0)+, (a1)+                            ; 365B6  22d8
    move.l  (a0), (a1)                              ; 365B8  2290
    lea.l   $6f130.l, a0                            ; 365BA  41f90006f130
    moveq   #$8, d5                                 ; 365C0  7a08
loc_365C2:
    bsr.w   sub_36AD8                               ; 365C2  61000514
    dbra    d5, loc_365C2                           ; 365C6  51cdfffa
    bsr.w   sub_3678A                               ; 365CA  610001be
    bsr.w   sub_3671C                               ; 365CE  6100014c
    lea.l   $36cac(pc), a0                          ; 365D2  41fa06d8
    move.l  a0, $ed56.w                             ; 365D6  21c8ed56
    jsr     laco_dos_objetos                        ; 365DA  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    jsr     transicao_preenche                      ; 365E0  4eb9000019ac  Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5, $ec18.w                            ; 365E6  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 365EC  7000
    jsr     espera_quadro                           ; 365EE  4eb900003c90  Espera a interrupcao de quadro.
    jsr     transicao_abre                          ; 365F4  4eb900001a08  Abre a janela retangular.
loc_365FA:
    bsr.w   sub_3685C                               ; 365FA  61000260
    jsr     laco_dos_objetos                        ; 365FE  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    cmpi.w  #$b4, $ec2a.w                           ; 36604  0c7800b4ec2a  contador_de_quadros
    bcc.b   loc_3661A                               ; 3660A  640e
    addq.w  #$1, $ec2a.w                            ; 3660C  5278ec2a  contador_de_quadros
    moveq   #$0, d0                                 ; 36610  7000
    jsr     espera_quadro                           ; 36612  4eb900003c90  Espera a interrupcao de quadro.
    bra.b   loc_36624                               ; 36618  600a
loc_3661A:
    moveq   #$0, d1                                 ; 3661A  7200
    bsr.w   sub_366F4                               ; 3661C  610000d6
    bne.w   loc_366CA                               ; 36620  660000a8
loc_36624:
    cmpi.w  #$654, $ec2a.w                          ; 36624  0c780654ec2a  contador_de_quadros
    bcs.b   loc_365FA                               ; 3662A  65ce
    bne.b   loc_3663C                               ; 3662C  660e
    move.w  #$1300, $ed36.w                         ; 3662E  31fc1300ed36
    jsr     sub_03D3A                               ; 36634  4eb900003d3a
    bra.b   loc_365FA                               ; 3663A  60be
loc_3663C:
    cmpi.w  #$c99, $ec2a.w                          ; 3663C  0c780c99ec2a  contador_de_quadros
    bcs.b   loc_365FA                               ; 36642  65b6
    lea.l   $36b26(pc), a0                          ; 36644  41fa04e0
    lea.l   $11013f.l, a1                           ; 36648  43f90011013f
    moveq   #$13, d2                                ; 3664E  7413
loc_36650:
    move.b  (a0)+, (a1)                             ; 36650  1298
    addq.w  #$2, a1                                 ; 36652  5449
    moveq   #$7, d1                                 ; 36654  7207
    bsr.w   sub_366F4                               ; 36656  6100009c
    bne.w   loc_366CA                               ; 3665A  6600006e
    dbra    d2, loc_36650                           ; 3665E  51cafff0
    moveq   #$13, d1                                ; 36662  7213
    bsr.w   sub_366F4                               ; 36664  6100008e
    bne.w   loc_366CA                               ; 36668  66000060
    lea.l   $36b4c(pc), a0                          ; 3666C  41fa04de
    lea.l   $11024e.l, a1                           ; 36670  43f90011024e
    moveq   #$3, d7                                 ; 36676  7e03
loc_36678:
    moveq   #$9, d6                                 ; 36678  7c09
loc_3667A:
    move.w  (a0)+, d0                               ; 3667A  3018
    addi.w  #$2cc, d0                               ; 3667C  064002cc
    move.w  d0, (a1)+                               ; 36680  32c0
    dbra    d6, loc_3667A                           ; 36682  51cefff6
    lea.l   $6c(a1), a1                             ; 36686  43e9006c
    dbra    d7, loc_36678                           ; 3668A  51cfffec
    moveq   #$13, d1                                ; 3668E  7213
    bsr.w   sub_366F4                               ; 36690  61000062
    bne.w   loc_366CA                               ; 36694  66000034
    lea.l   $36b3a(pc), a0                          ; 36698  41fa04a0
    lea.l   $11044d.l, a1                           ; 3669C  43f90011044d
    moveq   #$11, d2                                ; 366A2  7411
loc_366A4:
    move.b  (a0)+, (a1)                             ; 366A4  1298
    addq.w  #$2, a1                                 ; 366A6  5449
    moveq   #$7, d1                                 ; 366A8  7207
    bsr.w   sub_366F4                               ; 366AA  61000048
    bne.w   loc_366CA                               ; 366AE  6600001a
    dbra    d2, loc_366A4                           ; 366B2  51cafff0
loc_366B6:
    moveq   #$0, d1                                 ; 366B6  7200
    bsr.b   sub_366F4                               ; 366B8  613a
    bne.b   loc_366CA                               ; 366BA  660e
    cmpi.w  #$e10, $ec2a.w                          ; 366BC  0c780e10ec2a  contador_de_quadros
    bcs.b   loc_366B6                               ; 366C2  65f2
    move.w  #$40, $ec9c.w                           ; 366C4  31fc0040ec9c
loc_366CA:
    subq.w  #$1, $ec9c.w                            ; 366CA  5378ec9c
    move.w  $ec9c.w, d0                             ; 366CE  3038ec9c
    jsr     toca_som                                ; 366D2  4eb900003616  Poe o comando D0 na fila $EC40.
    moveq   #$3, d0                                 ; 366D8  7003
    jsr     espera_quadro                           ; 366DA  4eb900003c90  Espera a interrupcao de quadro.
    cmpi.w  #$20, $ec9c.w                           ; 366E0  0c780020ec9c
    bgt.b   loc_366CA                               ; 366E6  6ee2
    move.b  #$0, d0                                 ; 366E8  103c0000
    jsr     toca_som                                ; 366EC  4eb900003616  Poe o comando D0 na fila $EC40.
    rts                                             ; 366F2  4e75

; --------------------------------------------------------------------------------
sub_366F4:
    addq.w  #$1, $ec2a.w                            ; 366F4  5278ec2a  contador_de_quadros
    moveq   #$0, d0                                 ; 366F8  7000
    jsr     espera_quadro                           ; 366FA  4eb900003c90  Espera a interrupcao de quadro.
    dbra    d1, sub_366F4                           ; 36700  51c9fff2
    tst.b   $ec1a.w                                 ; 36704  4a38ec1a
    beq.b   loc_36710                               ; 36708  6706
    tst.b   $ec00.w                                 ; 3670A  4a38ec00
    beq.b   loc_3671A                               ; 3670E  670a
loc_36710:
    move.b  $ec96.w, d0                             ; 36710  1038ec96
    not.b   d0                                      ; 36714  4600
    andi.b  #$30, d0                                ; 36716  02000030
loc_3671A:
    rts                                             ; 3671A  4e75

; --------------------------------------------------------------------------------
sub_3671C:
    lea.l   $c180.w, a6                             ; 3671C  4df8c180
    move.w  #$8000, $0(a6)                          ; 36720  3d7c80000000  flags
    lea.l   $3676a(pc), a0                          ; 36726  41fa0042  fumaca_do_final
    move.l  a0, $2(a6)                              ; 3672A  2d480002  manipulador
    move.b  #$1, $d(a6)                             ; 3672E  1d7c0001000d
    move.b  #$2, $9(a6)                             ; 36734  1d7c00020009  ordem_de_desenho
    move.w  #$109c, $2c(a6)                         ; 3673A  3d7c109c002c  x_base
    move.w  #$c84, $30(a6)                          ; 36740  3d7c0c840030  z_base
    move.w  #$12f8, $34(a6)                         ; 36746  3d7c12f80034  y_base
    lea.l   $36b9c(pc), a0                          ; 3674C  41fa044e  script_36B9C
    move.l  a0, $28(a6)                             ; 36750  2d480028  script
    clr.b   $23(a6)                                 ; 36754  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 36758  1d7c00010024  duracao_do_passo
    move.b  #$60, $b(a6)                            ; 3675E  1d7c0060000b  paleta
    jmp     aloca_paleta                            ; 36764  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
fumaca_do_final:
    cmpi.w  #$73, $ec2a.w                           ; 3676A  0c780073ec2a  contador_de_quadros
    bcc.b   loc_36778                               ; 36770  6406
    jmp     oculta_sprite                           ; 36772  4ef900004400
loc_36778:
    jsr     restaura_posicao                        ; 36778  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando                 ; 3677E  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 36784  4ef9000041fa

; --------------------------------------------------------------------------------
sub_3678A:
    lea.l   $c000.w, a6                             ; 3678A  4df8c000  objetos
    lea.l   $36bbc(pc), a2                          ; 3678E  45fa042c
    moveq   #$2, d7                                 ; 36792  7e02
loc_36794:
    move.w  #$8000, $0(a6)                          ; 36794  3d7c80000000  flags
    lea.l   $367ec(pc), a0                          ; 3679A  41fa0050  criancas_do_final
    move.l  a0, $2(a6)                              ; 3679E  2d480002  manipulador
    move.b  #$1, $d(a6)                             ; 367A2  1d7c0001000d
    move.b  #$2, $9(a6)                             ; 367A8  1d7c00020009  ordem_de_desenho
    move.w  (a2)+, $2c(a6)                          ; 367AE  3d5a002c  x_base
    move.w  (a2)+, $30(a6)                          ; 367B2  3d5a0030  z_base
    move.w  (a2)+, $34(a6)                          ; 367B6  3d5a0034  y_base
    move.l  (a2)+, $28(a6)                          ; 367BA  2d5a0028  script
    move.l  (a2)+, $38(a6)                          ; 367BE  2d5a0038  registro_de_ia
    move.w  (a2)+, $42(a6)                          ; 367C2  3d5a0042  acel_x
    move.w  (a2)+, $44(a6)                          ; 367C6  3d5a0044  alvo_vel_x
    move.b  (a2)+, $b(a6)                           ; 367CA  1d5a000b  paleta
    move.b  (a2)+, $22(a6)                          ; 367CE  1d5a0022  estado
    clr.b   $23(a6)                                 ; 367D2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 367D6  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 367DC  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6), a6                             ; 367E2  4dee0080  objeto_acoplado
    dbra    d7, loc_36794                           ; 367E6  51cfffac
    rts                                             ; 367EA  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
criancas_do_final:
    jsr     restaura_posicao                        ; 367EC  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 367F2  4a2e0023  passo_do_script
    bne.b   loc_3681C                               ; 367F6  6624
    cmpi.b  #$2, $24(a6)                            ; 367F8  0c2e00020024  duracao_do_passo
    bne.b   loc_3681C                               ; 367FE  661c
    bset.b  #$7, $22(a6)                            ; 36800  08ee00070022  estado
    bne.b   loc_3681C                               ; 36806  6614
    move.l  $38(a6), $28(a6)                        ; 36808  2d6e00380028  registro_de_ia; script
    move.b  #$1, $24(a6)                            ; 3680E  1d7c00010024  duracao_do_passo
    move.w  $42(a6), $40(a6)                        ; 36814  3d6e00420040  acel_x; vel_x
    bra.b   loc_3684A                               ; 3681A  602e
loc_3681C:
    cmpi.w  #$17e0, $10(a6)                         ; 3681C  0c6e17e00010  x
    bcs.b   loc_3684A                               ; 36822  6526
    bset.b  #$6, $22(a6)                            ; 36824  08ee00060022  estado
    bne.b   loc_3684A                               ; 3682A  661e
    move.w  $44(a6), $40(a6)                        ; 3682C  3d6e00440040  alvo_vel_x; vel_x
    move.w  #$1000, $10(a6)                         ; 36832  3d7c10000010  x
    move.w  #$1112, $14(a6)                         ; 36838  3d7c11120014  z
    move.w  #$1300, $18(a6)                         ; 3683E  3d7c13000018  y
    move.b  #$1f, $e(a6)                            ; 36844  1d7c001f000e
loc_3684A:
    jsr     integra_x                               ; 3684A  4eb900004594
    jsr     script_simples_salvando                 ; 36850  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 36856  4ef9000041fa

; --------------------------------------------------------------------------------
sub_3685C:
    lea.l   $c200.w, a6                             ; 3685C  4df8c200  objeto_jogador2
    movea.l $ed56.w, a2                             ; 36860  2478ed56
    cmpi.w  #$ffff, (a2)                            ; 36864  0c52ffff
    beq.b   loc_3688A                               ; 36868  6720
    move.w  $ec2a.w, d0                             ; 3686A  3038ec2a  contador_de_quadros
    cmpi.w  #$8c, d0                                ; 3686E  0c40008c
    bcs.b   loc_3688A                               ; 36872  6516
    andi.w  #$3f, d0                                ; 36874  0240003f
    bne.b   loc_3688A                               ; 36878  6610
    moveq   #$e, d2                                 ; 3687A  740e
loc_3687C:
    tst.w   $0(a6)                                  ; 3687C  4a6e0000  flags
    bpl.b   loc_3688C                               ; 36880  6a0a
    lea.l   $80(a6), a6                             ; 36882  4dee0080  objeto_acoplado
    dbra    d2, loc_3687C                           ; 36886  51cafff4
loc_3688A:
    rts                                             ; 3688A  4e75
loc_3688C:
    move.w  #$8000, $0(a6)                          ; 3688C  3d7c80000000  flags
    lea.l   $3693a(pc), a0                          ; 36892  41fa00a6  desfile_final_a
    move.l  a0, $2(a6)                              ; 36896  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 3689A  1d7c00020009  ordem_de_desenho
    move.b  #$1, $d(a6)                             ; 368A0  1d7c0001000d
    move.b  (a2)+, $b(a6)                           ; 368A6  1d5a000b  paleta
    moveq   #$0, d0                                 ; 368AA  7000
    move.b  (a2)+, d0                               ; 368AC  101a
    cmpi.b  #$a0, d0                                ; 368AE  0c0000a0
    bcs.b   loc_368BA                               ; 368B2  6506
    move.b  #$80, $22(a6)                           ; 368B4  1d7c00800022  estado
loc_368BA:
    add.w   #$b4, d0                                ; 368BA  d07c00b4
    move.w  d0, $44(a6)                             ; 368BE  3d400044  alvo_vel_x
    move.l  (a2)+, $28(a6)                          ; 368C2  2d5a0028  script
    move.l  (a2)+, $38(a6)                          ; 368C6  2d5a0038  registro_de_ia
    clr.b   $23(a6)                                 ; 368CA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 368CE  1d7c00010024  duracao_do_passo
    move.b  #$1f, $e(a6)                            ; 368D4  1d7c001f000e
    move.w  #$10a0, $2c(a6)                         ; 368DA  3d7c10a0002c  x_base
    move.w  #$c90, $30(a6)                          ; 368E0  3d7c0c900030  z_base
    move.w  #$12e8, $34(a6)                         ; 368E6  3d7c12e80034  y_base
    move.l  a2, $ed56.w                             ; 368EC  21caed56
    jsr     aleatorio                               ; 368F0  4eb90000465a  Gerador pseudoaleatorio.
    ror.w   #$4, d1                                 ; 368F6  e859
    andi.w  #$3ff, d1                               ; 368F8  024103ff
    subi.w  #$200, d1                               ; 368FC  04410200
    move.w  d1, $40(a6)                             ; 36900  3d410040  vel_x
    move.w  #$40, $46(a6)                           ; 36904  3d7c00400046  vel_z
    tst.w   d1                                      ; 3690A  4a41
    bpl.b   loc_36910                               ; 3690C  6a02
    neg.w   d1                                      ; 3690E  4441
loc_36910:
    lsr.w   #$2, d1                                 ; 36910  e449
    sub.w   d1, $46(a6)                             ; 36912  936e0046  vel_z
    move.w  #$fe00, $4c(a6)                         ; 36916  3d7cfe00004c  vel_y
    move.w  #$20, $4e(a6)                           ; 3691C  3d7c0020004e
    move.w  #$600, $50(a6)                          ; 36922  3d7c06000050
    tst.w   $40(a6)                                 ; 36928  4a6e0040  vel_x
    bpl.b   loc_36934                               ; 3692C  6a06
    move.b  #$80, $c(a6)                            ; 3692E  1d7c0080000c  direcao(b7)/costas(b4)
loc_36934:
    jmp     aloca_paleta                            ; 36934  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
desfile_final_a:
    tst.b   $22(a6)                                 ; 3693A  4a2e0022  estado
    bpl.b   loc_3694C                               ; 3693E  6a0c
    tst.w   $44(a6)                                 ; 36940  4a6e0044  alvo_vel_x
    beq.b   loc_3694C                               ; 36944  6706
    subq.w  #$1, $44(a6)                            ; 36946  536e0044  alvo_vel_x
    rts                                             ; 3694A  4e75
loc_3694C:
    jsr     restaura_posicao                        ; 3694C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    subq.b  #$1, $e(a6)                             ; 36952  532e000e
    bpl.b   loc_3695C                               ; 36956  6a04
    clr.b   $e(a6)                                  ; 36958  422e000e
loc_3695C:
    jsr     sub_045EC                               ; 3695C  4eb9000045ec
    jsr     integra_posicao                         ; 36962  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    cmpi.w  #$1318, $18(a6)                         ; 36968  0c6e13180018  y
    bcs.b   loc_36998                               ; 3696E  6528
    clr.w   $40(a6)                                 ; 36970  426e0040  vel_x
    clr.w   $46(a6)                                 ; 36974  426e0046  vel_z
    move.w  #$1318, $18(a6)                         ; 36978  3d7c13180018  y
    tst.b   $22(a6)                                 ; 3697E  4a2e0022  estado
    bpl.b   loc_36992                               ; 36982  6a0e
    addq.b  #$1, $4a(a6)                            ; 36984  522e004a  alvo_vel_z
    cmpi.b  #$1e, $4a(a6)                           ; 36988  0c2e001e004a  alvo_vel_z
    beq.b   loc_369B8                               ; 3698E  6728
    bra.b   loc_36998                               ; 36990  6006
loc_36992:
    subq.w  #$1, $44(a6)                            ; 36992  536e0044  alvo_vel_x
    beq.b   loc_369B8                               ; 36996  6720
loc_36998:
    bsr.w   script_simples_do_final                 ; 36998  61000096  Copia do interpretador curto com deslocamento reduzido na segunda cena.
    cmpi.w  #$1318, $34(a6)                         ; 3699C  0c6e13180034  y_base
    bcc.b   loc_369AC                               ; 369A2  6408
    btst.b  #$0, $ec2b.w                            ; 369A4  08380000ec2b  contador_de_quadros_baixo
    beq.b   loc_369B2                               ; 369AA  6706
loc_369AC:
    jmp     desenha_base_centro                     ; 369AC  4ef9000041fa
loc_369B2:
    jmp     oculta_sprite                           ; 369B2  4ef900004400
loc_369B8:
    lea.l   $369dc(pc), a0                          ; 369B8  41fa0022  desfile_final_b
    move.l  a0, $2(a6)                              ; 369BC  2d480002  manipulador
    move.l  $38(a6), $28(a6)                        ; 369C0  2d6e00380028  registro_de_ia; script
    clr.b   $23(a6)                                 ; 369C6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 369CA  1d7c00010024  duracao_do_passo
    move.w  #$180, $40(a6)                          ; 369D0  3d7c01800040  vel_x
    clr.b   $c(a6)                                  ; 369D6  422e000c  direcao(b7)/costas(b4)
    bra.b   loc_36A20                               ; 369DA  6044

; --------------------------------------------------------------------------------
; Manipulador de objeto.
desfile_final_b:
    jsr     restaura_posicao                        ; 369DC  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $22(a6)                                 ; 369E2  4a2e0022  estado
    bpl.b   loc_369F2                               ; 369E6  6a0a
    cmpi.w  #$1800, $10(a6)                         ; 369E8  0c6e18000010  x
    bcs.b   loc_36A20                               ; 369EE  6530
    bra.b   loc_369FA                               ; 369F0  6008
loc_369F2:
    cmpi.w  #$1800, $10(a6)                         ; 369F2  0c6e18000010  x
    bcs.b   loc_36A20                               ; 369F8  6526
loc_369FA:
    bset.b  #$6, $22(a6)                            ; 369FA  08ee00060022  estado
    bne.b   loc_36A20                               ; 36A00  661e
    move.w  #$80, $40(a6)                           ; 36A02  3d7c00800040  vel_x
    move.w  #$1000, $10(a6)                         ; 36A08  3d7c10000010  x
    move.w  #$1112, $14(a6)                         ; 36A0E  3d7c11120014  z
    move.w  #$1300, $18(a6)                         ; 36A14  3d7c13000018  y
    move.b  #$1f, $e(a6)                            ; 36A1A  1d7c001f000e
loc_36A20:
    jsr     integra_x                               ; 36A20  4eb900004594
    bsr.w   script_simples_do_final                 ; 36A26  61000008  Copia do interpretador curto com deslocamento reduzido na segunda cena.
    jmp     desenha_base_centro                     ; 36A2A  4ef9000041fa

; --------------------------------------------------------------------------------
; Copia do interpretador curto com deslocamento reduzido na segunda cena.
script_simples_do_final:
    move.w  $10(a6), $2c(a6)                        ; 36A30  3d6e0010002c  x; x_base
    move.w  $14(a6), $30(a6)                        ; 36A36  3d6e00140030  z; z_base
    move.w  $18(a6), $34(a6)                        ; 36A3C  3d6e00180034  y; y_base
    movea.l $28(a6), a0                             ; 36A42  206e0028  script
    moveq   #$0, d0                                 ; 36A46  7000
    move.b  $23(a6), d0                             ; 36A48  102e0023  passo_do_script
    subq.b  #$1, $24(a6)                            ; 36A4C  532e0024  duracao_do_passo
    beq.b   loc_36A5A                               ; 36A50  6708
    addq.l  #$3, a0                                 ; 36A52  5688
    bsr.w   sub_36ACA                               ; 36A54  61000074
    bra.b   loc_36A6A                               ; 36A58  6010
loc_36A5A:
    addq.w  #$1, d0                                 ; 36A5A  5240
    cmp.w   (a0)+, d0                               ; 36A5C  b058
    bcs.b   loc_36A62                               ; 36A5E  6502
    moveq   #$0, d0                                 ; 36A60  7000
loc_36A62:
    bsr.w   sub_36ACA                               ; 36A62  61000066
    move.b  (a0)+, $24(a6)                          ; 36A66  1d580024  duracao_do_passo
loc_36A6A:
    bclr.b  #$0, $0(a6)                             ; 36A6A  08ae00000000  flags
    bclr.b  #$1, $0(a6)                             ; 36A70  08ae00010000  flags
    move.b  (a0)+, d0                               ; 36A76  1018
    or.b    d0, $0(a6)                              ; 36A78  812e0000  flags
    move.w  (a0)+, d0                               ; 36A7C  3018
    move.w  (a0)+, d1                               ; 36A7E  3218
    cmpi.w  #$1300, $ed36.w                         ; 36A80  0c781300ed36
    bne.b   loc_36A8C                               ; 36A86  6604
    asr.w   #$1, d0                                 ; 36A88  e240
    asr.w   #$1, d1                                 ; 36A8A  e241
loc_36A8C:
    btst.b  #$7, $c(a6)                             ; 36A8C  082e0007000c  direcao(b7)/costas(b4)
    beq.b   loc_36A9C                               ; 36A92  6708
    bchg.b  #$0, $0(a6)                             ; 36A94  086e00000000  flags
    neg.w   d0                                      ; 36A9A  4440
loc_36A9C:
    btst.b  #$5, $c(a6)                             ; 36A9C  082e0005000c  direcao(b7)/costas(b4)
    beq.b   loc_36AAC                               ; 36AA2  6708
    bchg.b  #$1, $0(a6)                             ; 36AA4  086e00010000  flags
    neg.w   d1                                      ; 36AAA  4441
loc_36AAC:
    move.w  d0, $2e(a6)                             ; 36AAC  3d40002e
    add.w   $10(a6), d0                             ; 36AB0  d06e0010  x
    move.w  d0, $10(a6)                             ; 36AB4  3d400010  x
    move.w  d1, $36(a6)                             ; 36AB8  3d410036
    add.w   $18(a6), d1                             ; 36ABC  d26e0018  y
    move.w  d1, $18(a6)                             ; 36AC0  3d410018  y
    move.w  (a0), $6(a6)                            ; 36AC4  3d500006  quadro
    rts                                             ; 36AC8  4e75

; --------------------------------------------------------------------------------
sub_36ACA:
    move.b  d0, $23(a6)                             ; 36ACA  1d400023  passo_do_script
    add.w   d0, d0                                  ; 36ACE  d040
    add.w   d0, d0                                  ; 36AD0  d040
    add.w   d0, d0                                  ; 36AD2  d040
    adda.w  d0, a0                                  ; 36AD4  d0c0
    rts                                             ; 36AD6  4e75

; --------------------------------------------------------------------------------
sub_36AD8:
    lea.l   $100000.l, a1                           ; 36AD8  43f900100000
    adda.w  (a0)+, a1                               ; 36ADE  d2d8
    move.l  (a0)+, d7                               ; 36AE0  2e18
    move.w  d7, d6                                  ; 36AE2  3c07
    swap    d7                                      ; 36AE4  4847
loc_36AE6:
    swap    d7                                      ; 36AE6  4847
    movea.l a1, a2                                  ; 36AE8  2449
loc_36AEA:
    move.w  (a0)+, (a1)+                            ; 36AEA  32d8
    dbra    d7, loc_36AEA                           ; 36AEC  51cffffc
    lea.l   $80(a2), a1                             ; 36AF0  43ea0080
    move.w  d6, d7                                  ; 36AF4  3e06
    swap    d7                                      ; 36AF6  4847
    dbra    d7, loc_36AE6                           ; 36AF8  51cfffec
    rts                                             ; 36AFC  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 36AFE
    dc.w    $4E71,$4E71,$4E71,$4E71,$0500,$0F00,$0F77,$0F99; 36B0E
    dc.w    $0FBB,$0FDD,$0FEE,$0FFF,$5052,$4553,$454E,$5445; 36B1E
    dc.w    $4420,$464F,$5220,$594F,$5520,$4259,$2053,$4545; 36B2E
    dc.w    $2059,$4F55,$204E,$4558,$5420,$4741,$4D45,$0000; 36B3E
    dc.w    $0001,$0002,$0003,$0004,$0005,$0006,$0007,$0008; 36B4E
    dc.w    $0009,$000A,$000B,$000C,$000D,$000E,$000F,$0010; 36B5E
    dc.w    $0011,$0012,$0013,$0014,$0015,$0016,$0017,$0018; 36B6E
    dc.w    $0019,$001A,$001B,$001C,$001D,$001E,$001F,$0020; 36B7E
    dc.w    $0021,$0022,$0023,$0024,$0025,$0024,$0026   ; 36B8E

script_36B9C:                    ; 36B9C  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   2  flags 1  dx    0  dy  -22  quadro  564
    ; dur   4  flags 1  dx    0  dy   -5  quadro  562
    ; dur   4  flags 1  dx    0  dy   -5  quadro  563
    dc.b    $02,$01,$00,$00,$FF,$EA,$02,$34
    dc.b    $04,$01,$00,$00,$FF,$FB,$02,$32
    dc.b    $04,$01,$00,$00,$FF,$FB,$02,$33
    dc.w    $3D7C,$1318,$0018,$10AC,$0C86,$1318,$0003,$6BF8; 36BB6
    dc.w    $0003,$6C46,$0188,$0088,$8A00,$10A0,$0C86,$1318; 36BC6
    dc.w    $0003,$6C12,$0003,$6C68,$0178,$0078,$8B01,$1094; 36BD6
    dc.w    $0C86,$1318,$0003,$6C2C,$0003,$6C8A,$0180,$0080; 36BE6
    dc.w    $8C02                                       ; 36BF6

script_36BF8:                    ; 36BF8  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur 255  flags 0  dx    6  dy    0  quadro 1058
    ; dur 120  flags 0  dx    0  dy    0  quadro 1057
    ; dur  40  flags 0  dx    6  dy    0  quadro 1058
    dc.b    $FF,$00,$00,$06,$00,$00,$04,$22
    dc.b    $78,$00,$00,$00,$00,$00,$04,$21
    dc.b    $28,$00,$00,$06,$00,$00,$04,$22

script_36C12:                    ; 36C12  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur 255  flags 0  dx    0  dy    0  quadro 1064
    ; dur 120  flags 0  dx    1  dy    0  quadro 1063
    ; dur  40  flags 0  dx    0  dy    0  quadro 1064
    dc.b    $FF,$00,$00,$00,$00,$00,$04,$28
    dc.b    $78,$00,$00,$01,$00,$00,$04,$27
    dc.b    $28,$00,$00,$00,$00,$00,$04,$28

script_36C2C:                    ; 36C2C  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur 255  flags 0  dx  -20  dy    5  quadro 1070
    ; dur 120  flags 0  dx    0  dy    0  quadro 1069
    ; dur  40  flags 0  dx  -20  dy    5  quadro 1070
    dc.b    $FF,$00,$FF,$EC,$00,$05,$04,$2E
    dc.b    $78,$00,$00,$00,$00,$00,$04,$2D
    dc.b    $28,$00,$FF,$EC,$00,$05,$04,$2E

script_36C46:                    ; 36C46  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 0  dx    0  dy    0  quadro 1062
    ; dur   6  flags 0  dx    0  dy    0  quadro 1059
    ; dur   6  flags 0  dx    0  dy    0  quadro 1060
    ; dur   6  flags 0  dx    0  dy    0  quadro 1061
    dc.b    $06,$00,$00,$00,$00,$00,$04,$26
    dc.b    $06,$00,$00,$00,$00,$00,$04,$23
    dc.b    $06,$00,$00,$00,$00,$00,$04,$24
    dc.b    $06,$00,$00,$00,$00,$00,$04,$25

script_36C68:                    ; 36C68  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   5  flags 0  dx    0  dy    0  quadro 1068
    ; dur   5  flags 0  dx    0  dy    0  quadro 1065
    ; dur   5  flags 0  dx    0  dy    0  quadro 1066
    ; dur   5  flags 0  dx    0  dy    0  quadro 1067
    dc.b    $05,$00,$00,$00,$00,$00,$04,$2C
    dc.b    $05,$00,$00,$00,$00,$00,$04,$29
    dc.b    $05,$00,$00,$00,$00,$00,$04,$2A
    dc.b    $05,$00,$00,$00,$00,$00,$04,$2B

script_36C8A:                    ; 36C8A  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 0  dx  -20  dy    0  quadro 1074
    ; dur   6  flags 0  dx  -20  dy    0  quadro 1071
    ; dur   6  flags 0  dx  -20  dy    0  quadro 1072
    ; dur   6  flags 0  dx  -20  dy    0  quadro 1073
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$32
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$2F
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$30
    dc.b    $06,$00,$FF,$EC,$00,$00,$04,$31
    dc.w    $1A6E,$0003,$6D26,$0003,$6D38,$7846,$0003,$6D6A; 36CAC
    dc.w    $0003,$6D7C,$3850,$0003,$6E2E,$0003,$6E40,$2369; 36CBC
    dc.w    $0003,$6EB6,$0003,$6EC0,$6228,$0003,$6DAE,$0003; 36CCC
    dc.w    $6DC0,$4428,$0003,$6EE2,$0003,$6EEC,$6F5A,$0003; 36CDC
    dc.w    $6DF2,$0003,$6DFC,$3D64,$0003,$6F0E,$0003,$6F28; 36CEC
    dc.w    $8814,$0003,$6E72,$0003,$6E84,$13D2,$0003,$6F6A; 36CFC
    dc.w    $0003,$6F74,$14BE,$0003,$6FA6,$0003,$6FB0,$15FF; 36D0C
    dc.w    $0003,$6FE2,$0003,$6FEC,$FFFF               ; 36D1C

script_36D26:                    ; 36D26  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx   -8  dy    2  quadro  123
    ; dur  32  flags 1  dx   -2  dy    5  quadro  163
    dc.b    $10,$01,$FF,$F8,$00,$02,$00,$7B
    dc.b    $20,$01,$FF,$FE,$00,$05,$00,$A3

script_36D38:                    ; 36D38  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  137
    ; dur   6  flags 1  dx   -6  dy    0  quadro  138
    ; dur   6  flags 1  dx   -3  dy    0  quadro  139
    ; dur   6  flags 1  dx    0  dy    0  quadro  140
    ; dur   6  flags 1  dx   -8  dy    0  quadro  141
    ; dur   6  flags 1  dx   -5  dy    0  quadro  142
    dc.b    $06,$01,$00,$00,$00,$00,$00,$89
    dc.b    $06,$01,$FF,$FA,$00,$00,$00,$8A
    dc.b    $06,$01,$FF,$FD,$00,$00,$00,$8B
    dc.b    $06,$01,$00,$00,$00,$00,$00,$8C
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$8D
    dc.b    $06,$01,$FF,$FB,$00,$00,$00,$8E

script_36D6A:                    ; 36D6A  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx    2  dy    2  quadro  985
    ; dur  32  flags 1  dx    4  dy    2  quadro  986
    dc.b    $10,$01,$00,$02,$00,$02,$03,$D9
    dc.b    $20,$01,$00,$04,$00,$02,$03,$DA

script_36D7C:                    ; 36D7C  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    2  dy    0  quadro  978
    ; dur   6  flags 1  dx    2  dy    0  quadro  979
    ; dur   6  flags 1  dx    2  dy    0  quadro  980
    ; dur   6  flags 1  dx    2  dy    0  quadro  981
    ; dur   6  flags 1  dx    2  dy    0  quadro  982
    ; dur   6  flags 1  dx    2  dy    0  quadro  983
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D2
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D3
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D4
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D5
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D6
    dc.b    $06,$01,$00,$02,$00,$00,$03,$D7

script_36DAE:                    ; 36DAE  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur   6  flags 1  dx    0  dy    0  quadro  764
    ; dur  12  flags 1  dx    0  dy    0  quadro  763
    dc.b    $06,$01,$00,$00,$00,$00,$02,$FC
    dc.b    $0C,$01,$00,$00,$00,$00,$02,$FB

script_36DC0:                    ; 36DC0  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  712
    ; dur   6  flags 1  dx    1  dy    0  quadro  713
    ; dur   6  flags 1  dx    6  dy    0  quadro  714
    ; dur   6  flags 1  dx    1  dy    0  quadro  715
    ; dur   6  flags 1  dx    0  dy    0  quadro  716
    ; dur   6  flags 1  dx    5  dy    0  quadro  717
    dc.b    $06,$01,$00,$00,$00,$00,$02,$C8
    dc.b    $06,$01,$00,$01,$00,$00,$02,$C9
    dc.b    $06,$01,$00,$06,$00,$00,$02,$CA
    dc.b    $06,$01,$00,$01,$00,$00,$02,$CB
    dc.b    $06,$01,$00,$00,$00,$00,$02,$CC
    dc.b    $06,$01,$00,$05,$00,$00,$02,$CD

script_36DF2:                    ; 36DF2  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur  16  flags 1  dx    8  dy    0  quadro  791
    dc.b    $10,$01,$00,$08,$00,$00,$03,$17

script_36DFC:                    ; 36DFC  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   3  flags 1  dx    0  dy    0  quadro  797
    ; dur   3  flags 1  dx    0  dy    0  quadro  798
    ; dur   6  flags 1  dx    0  dy    0  quadro  799
    ; dur   3  flags 1  dx    0  dy    0  quadro  800
    ; dur   3  flags 1  dx    0  dy    0  quadro  801
    ; dur   6  flags 1  dx    0  dy    0  quadro  802
    dc.b    $03,$01,$00,$00,$00,$00,$03,$1D
    dc.b    $03,$01,$00,$00,$00,$00,$03,$1E
    dc.b    $06,$01,$00,$00,$00,$00,$03,$1F
    dc.b    $03,$01,$00,$00,$00,$00,$03,$20
    dc.b    $03,$01,$00,$00,$00,$00,$03,$21
    dc.b    $06,$01,$00,$00,$00,$00,$03,$22

script_36E2E:                    ; 36E2E  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur  10  flags 1  dx   -7  dy    6  quadro  271
    ; dur  10  flags 1  dx   -8  dy    6  quadro  270
    dc.b    $0A,$01,$FF,$F9,$00,$06,$01,$0F
    dc.b    $0A,$01,$FF,$F8,$00,$06,$01,$0E

script_36E40:                    ; 36E40  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro  247
    ; dur   6  flags 1  dx    0  dy    0  quadro  248
    ; dur   6  flags 1  dx    0  dy    0  quadro  249
    ; dur   6  flags 1  dx    0  dy    0  quadro  250
    ; dur   6  flags 1  dx    0  dy    0  quadro  251
    ; dur   6  flags 1  dx    0  dy    0  quadro  252
    dc.b    $06,$01,$00,$00,$00,$00,$00,$F7
    dc.b    $06,$01,$00,$00,$00,$00,$00,$F8
    dc.b    $06,$01,$00,$00,$00,$00,$00,$F9
    dc.b    $06,$01,$00,$00,$00,$00,$00,$FA
    dc.b    $06,$01,$00,$00,$00,$00,$00,$FB
    dc.b    $06,$01,$00,$00,$00,$00,$00,$FC

script_36E72:                    ; 36E72  script de 8 bytes por passo, 2 passos
    dc.w    2
    ; dur  16  flags 1  dx    0  dy    5  quadro 1088
    ; dur  32  flags 1  dx   -1  dy    6  quadro 1089
    dc.b    $10,$01,$00,$00,$00,$05,$04,$40
    dc.b    $20,$01,$FF,$FF,$00,$06,$04,$41

script_36E84:                    ; 36E84  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   8  flags 1  dx    0  dy    6  quadro 1086
    ; dur   8  flags 1  dx   -1  dy    5  quadro 1087
    ; dur   8  flags 1  dx    0  dy    5  quadro 1088
    ; dur   8  flags 1  dx   -1  dy    6  quadro 1089
    ; dur   8  flags 1  dx    0  dy    3  quadro 1090
    ; dur   8  flags 1  dx   -1  dy    2  quadro 1091
    dc.b    $08,$01,$00,$00,$00,$06,$04,$3E
    dc.b    $08,$01,$FF,$FF,$00,$05,$04,$3F
    dc.b    $08,$01,$00,$00,$00,$05,$04,$40
    dc.b    $08,$01,$FF,$FF,$00,$06,$04,$41
    dc.b    $08,$01,$00,$00,$00,$03,$04,$42
    dc.b    $08,$01,$FF,$FF,$00,$02,$04,$43

script_36EB6:                    ; 36EB6  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203
    dc.b    $0C,$01,$FF,$FC,$00,$00,$00,$CB

script_36EC0:                    ; 36EC0  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -8  dy    0  quadro  189
    ; dur   6  flags 1  dx   -8  dy    0  quadro  194
    ; dur   6  flags 1  dx   -8  dy    0  quadro  190
    ; dur   6  flags 1  dx   -8  dy    0  quadro  195
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$BD
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$C2
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$BE
    dc.b    $06,$01,$FF,$F8,$00,$00,$00,$C3

script_36EE2:                    ; 36EE2  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637
    dc.b    $08,$01,$00,$05,$00,$00,$02,$7D

script_36EEC:                    ; 36EEC  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx    2  dy    0  quadro  621
    ; dur   6  flags 1  dx   -5  dy    0  quadro  622
    ; dur   6  flags 1  dx   -2  dy   -2  quadro  623
    ; dur   6  flags 1  dx   -5  dy   -2  quadro  624
    dc.b    $06,$01,$00,$02,$00,$00,$02,$6D
    dc.b    $06,$01,$FF,$FB,$00,$00,$02,$6E
    dc.b    $06,$01,$FF,$FE,$FF,$FE,$02,$6F
    dc.b    $06,$01,$FF,$FB,$FF,$FE,$02,$70

script_36F0E:                    ; 36F0E  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur  15  flags 1  dx   -4  dy    1  quadro  509
    ; dur  15  flags 1  dx    0  dy    1  quadro  510
    ; dur  60  flags 1  dx   -4  dy    1  quadro  509
    dc.b    $0F,$01,$FF,$FC,$00,$01,$01,$FD
    dc.b    $0F,$01,$00,$00,$00,$01,$01,$FE
    dc.b    $3C,$01,$FF,$FC,$00,$01,$01,$FD

script_36F28:                    ; 36F28  script de 8 bytes por passo, 8 passos
    dc.w    8
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  490
    ; dur   2  flags 1  dx   -2  dy    0  quadro  491
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  492
    ; dur   4  flags 1  dx   -1  dy   -3  quadro  493
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  492
    ; dur   2  flags 1  dx   -2  dy    0  quadro  491
    ; dur   2  flags 1  dx   -2  dy   -1  quadro  490
    ; dur   4  flags 1  dx   -2  dy   -3  quadro  489
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EA
    dc.b    $02,$01,$FF,$FE,$00,$00,$01,$EB
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EC
    dc.b    $04,$01,$FF,$FF,$FF,$FD,$01,$ED
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EC
    dc.b    $02,$01,$FF,$FE,$00,$00,$01,$EB
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$01,$EA
    dc.b    $04,$01,$FF,$FE,$FF,$FD,$01,$E9

script_36F6A:                    ; 36F6A  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx    0  dy    0  quadro   14
    dc.b    $01,$01,$00,$00,$00,$00,$00,$0E

script_36F74:                    ; 36F74  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   6  flags 1  dx    0  dy    0  quadro   32
    ; dur   6  flags 1  dx   -2  dy    0  quadro   33
    ; dur   6  flags 1  dx   -2  dy    0  quadro   34
    ; dur   6  flags 1  dx    0  dy    0  quadro   35
    ; dur   6  flags 1  dx    1  dy    0  quadro   36
    ; dur   6  flags 1  dx   -2  dy    0  quadro   37
    dc.b    $06,$01,$00,$00,$00,$00,$00,$20
    dc.b    $06,$01,$FF,$FE,$00,$00,$00,$21
    dc.b    $06,$01,$FF,$FE,$00,$00,$00,$22
    dc.b    $06,$01,$00,$00,$00,$00,$00,$23
    dc.b    $06,$01,$00,$01,$00,$00,$00,$24
    dc.b    $06,$01,$FF,$FE,$00,$00,$00,$25

script_36FA6:                    ; 36FA6  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -1  dy    0  quadro  311
    dc.b    $01,$01,$FF,$FF,$00,$00,$01,$37

script_36FB0:                    ; 36FB0  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  326
    ; dur   4  flags 1  dx    0  dy    0  quadro  327
    ; dur   4  flags 1  dx    0  dy    0  quadro  328
    ; dur   4  flags 1  dx    0  dy    0  quadro  329
    ; dur   4  flags 1  dx    0  dy    0  quadro  330
    ; dur   4  flags 1  dx    0  dy    0  quadro  331
    dc.b    $04,$01,$00,$00,$00,$00,$01,$46
    dc.b    $04,$01,$00,$00,$00,$00,$01,$47
    dc.b    $04,$01,$00,$00,$00,$00,$01,$48
    dc.b    $04,$01,$00,$00,$00,$00,$01,$49
    dc.b    $04,$01,$00,$00,$00,$00,$01,$4A
    dc.b    $04,$01,$00,$00,$00,$00,$01,$4B

script_36FE2:                    ; 36FE2  script de 8 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -5  dy    0  quadro  884
    dc.b    $01,$01,$FF,$FB,$00,$00,$03,$74

script_36FEC:                    ; 36FEC  script de 8 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  902
    ; dur   4  flags 1  dx   -3  dy    0  quadro  903
    ; dur   4  flags 1  dx   -2  dy    2  quadro  904
    ; dur   4  flags 1  dx    0  dy    0  quadro  905
    ; dur   4  flags 1  dx   -3  dy    0  quadro  906
    ; dur   4  flags 1  dx   -2  dy    2  quadro  907
    dc.b    $04,$01,$00,$00,$00,$00,$03,$86
    dc.b    $04,$01,$FF,$FD,$00,$00,$03,$87
    dc.b    $04,$01,$FF,$FE,$00,$02,$03,$88
    dc.b    $04,$01,$00,$00,$00,$00,$03,$89
    dc.b    $04,$01,$FF,$FD,$00,$00,$03,$8A
    dc.b    $04,$01,$FF,$FE,$00,$02,$03,$8B
    dc.w    $4E71,$4E71                                 ; 3701E
