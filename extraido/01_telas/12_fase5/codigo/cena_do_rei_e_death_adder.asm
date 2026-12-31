; ====================================================================================================
; Golden Axe (Sega System 16B) - Fase 5: rei e rainha presos e entrada de Death Adder
; ROM do 68000: $0B650 a $0BD2D
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Manipulador de objeto.
rainha_presa:
    cmpi.b  #$12, $ecca.w                           ; 0B650  0c380012ecca
    beq.b   loc_0B6BA                               ; 0B656  6762
    bra.b   loc_0B664                               ; 0B658  600a

; --------------------------------------------------------------------------------
; Manipulador de objeto.
rei_preso:
    cmpi.b  #$12, $ecca.w                           ; 0B65A  0c380012ecca
    beq.w   loc_0B7B0                               ; 0B660  6700014e
loc_0B664:
    jsr     restaura_posicao                        ; 0B664  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$14c0, $ed32.w                         ; 0B66A  0c7814c0ed32  camera_x
    bcs.b   loc_0B6AE                               ; 0B670  653c
    btst.b  #$2, $ec2b.w                            ; 0B672  08380002ec2b  contador_de_quadros_baixo
    beq.b   loc_0B6AE                               ; 0B678  6734
    addq.w  #$1, $18(a6)                            ; 0B67A  526e0018  y
    cmpi.b  #$10, $ecca.w                           ; 0B67E  0c380010ecca
    bcc.b   loc_0B696                               ; 0B684  6410
    cmpi.w  #$12a4, $18(a6)                         ; 0B686  0c6e12a40018  y
    bcs.b   loc_0B6AE                               ; 0B68C  6520
    move.w  #$12a4, $18(a6)                         ; 0B68E  3d7c12a40018  y
    bra.b   loc_0B6AE                               ; 0B694  6018
loc_0B696:
    cmpi.w  #$12e0, $18(a6)                         ; 0B696  0c6e12e00018  y
    bcs.b   loc_0B6AE                               ; 0B69C  6510
    move.w  #$12e0, $18(a6)                         ; 0B69E  3d7c12e00018  y
    tst.b   $ed09.w                                 ; 0B6A4  4a38ed09
    bne.b   loc_0B6AE                               ; 0B6A8  6604
    addq.b  #$1, $ecca.w                            ; 0B6AA  5238ecca
loc_0B6AE:
    jsr     script_simples_salvando                 ; 0B6AE  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B6B4  4ef900004458
loc_0B6BA:
    lea.l   $b6d4(pc), a0                           ; 0B6BA  41fa0018  rainha_solta_a
    move.l  a0, $2(a6)                              ; 0B6BE  2d480002  manipulador
    lea.l   $d070(pc), a0                           ; 0B6C2  41fa19ac  script_0D070
    move.l  a0, $28(a6)                             ; 0B6C6  2d480028  script
    clr.b   $23(a6)                                 ; 0B6CA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B6CE  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
rainha_solta_a:
    jsr     restaura_posicao                        ; 0B6D4  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    addq.w  #$2, $18(a6)                            ; 0B6DA  546e0018  y
    cmpi.w  #$1300, $18(a6)                         ; 0B6DE  0c6e13000018  y
    bcs.b   loc_0B6EC                               ; 0B6E4  6506
    move.w  #$1300, $18(a6)                         ; 0B6E6  3d7c13000018  y
loc_0B6EC:
    tst.b   $23(a6)                                 ; 0B6EC  4a2e0023  passo_do_script
    bne.b   loc_0B6FA                               ; 0B6F0  6608
    cmpi.b  #$2, $24(a6)                            ; 0B6F2  0c2e00020024  duracao_do_passo
    beq.b   loc_0B706                               ; 0B6F8  670c
loc_0B6FA:
    jsr     script_simples_salvando                 ; 0B6FA  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B700  4ef900004458
loc_0B706:
    lea.l   $b720(pc), a0                           ; 0B706  41fa0018  rainha_solta_b
    move.l  a0, $2(a6)                              ; 0B70A  2d480002  manipulador
    lea.l   $d092(pc), a0                           ; 0B70E  41fa1982  script_0D092
    move.l  a0, $28(a6)                             ; 0B712  2d480028  script
    clr.b   $23(a6)                                 ; 0B716  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B71A  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
rainha_solta_b:
    jsr     restaura_posicao                        ; 0B720  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    btst.b  #$0, $ec2b.w                            ; 0B726  08380000ec2b  contador_de_quadros_baixo
    beq.b   loc_0B732                               ; 0B72C  6704
    subq.w  #$1, $10(a6)                            ; 0B72E  536e0010  x
loc_0B732:
    cmpi.w  #$1540, $10(a6)                         ; 0B732  0c6e15400010  x
    bcs.b   loc_0B746                               ; 0B738  650c
    jsr     script_simples_salvando                 ; 0B73A  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B740  4ef900004458
loc_0B746:
    move.w  #$1540, $2c(a6)                         ; 0B746  3d7c1540002c  x_base
    lea.l   $b766(pc), a0                           ; 0B74C  41fa0018  rainha_solta_c
    move.l  a0, $2(a6)                              ; 0B750  2d480002  manipulador
    lea.l   $d0ac(pc), a0                           ; 0B754  41fa1956  script_0D0AC
    move.l  a0, $28(a6)                             ; 0B758  2d480028  script
    clr.b   $23(a6)                                 ; 0B75C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B760  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
rainha_solta_c:
    jsr     restaura_posicao                        ; 0B766  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 0B76C  4a2e0023  passo_do_script
    bne.b   loc_0B782                               ; 0B770  6610
    cmpi.b  #$2, $24(a6)                            ; 0B772  0c2e00020024  duracao_do_passo
    bne.b   loc_0B782                               ; 0B778  6608
    addq.b  #$1, $24(a6)                            ; 0B77A  522e0024  duracao_do_passo
    clr.b   $ecca.w                                 ; 0B77E  4238ecca
loc_0B782:
    cmpi.b  #$2, $23(a6)                            ; 0B782  0c2e00020023  passo_do_script
    bne.b   loc_0B7A4                               ; 0B788  661a
    cmpi.b  #$1, $24(a6)                            ; 0B78A  0c2e00010024  duracao_do_passo
    bne.b   loc_0B7A4                               ; 0B790  6612
    move.b  #$5b, $b(a6)                            ; 0B792  1d7c005b000b  paleta
    jsr     libera_paleta                           ; 0B798  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 0B79E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
loc_0B7A4:
    jsr     script_simples_salvando                 ; 0B7A4  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B7AA  4ef900004458
loc_0B7B0:
    lea.l   $b7ca(pc), a0                           ; 0B7B0  41fa0018  rei_solto
    move.l  a0, $2(a6)                              ; 0B7B4  2d480002  manipulador
    lea.l   $d0d0(pc), a0                           ; 0B7B8  41fa1916  script_0D0D0
    move.l  a0, $28(a6)                             ; 0B7BC  2d480028  script
    clr.b   $23(a6)                                 ; 0B7C0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B7C4  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
rei_solto:
    jsr     restaura_posicao                        ; 0B7CA  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    addq.w  #$2, $18(a6)                            ; 0B7D0  546e0018  y
    cmpi.w  #$1300, $18(a6)                         ; 0B7D4  0c6e13000018  y
    bcs.b   loc_0B7E2                               ; 0B7DA  6506
    move.w  #$1300, $18(a6)                         ; 0B7DC  3d7c13000018  y
loc_0B7E2:
    tst.b   $23(a6)                                 ; 0B7E2  4a2e0023  passo_do_script
    bne.b   loc_0B7F4                               ; 0B7E6  660c
    cmpi.b  #$2, $24(a6)                            ; 0B7E8  0c2e00020024  duracao_do_passo
    bcs.b   loc_0B7F4                               ; 0B7EE  6504
    addq.b  #$1, $24(a6)                            ; 0B7F0  522e0024  duracao_do_passo
loc_0B7F4:
    jsr     script_simples_salvando                 ; 0B7F4  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B7FA  4ef900004458

; --------------------------------------------------------------------------------
; Manipulador de objeto.
corrente_a:
    cmpi.b  #$12, $ecca.w                           ; 0B800  0c380012ecca
    beq.b   loc_0B86A                               ; 0B806  6762
    jsr     restaura_posicao                        ; 0B808  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    lea.l   -$40(a6), a5                            ; 0B80E  4beeffc0
    move.w  $2c(a5), $10(a6)                        ; 0B812  3d6d002c0010  x
    move.w  $30(a5), $14(a6)                        ; 0B818  3d6d00300014  z
    move.w  $34(a5), $18(a6)                        ; 0B81E  3d6d00340018  y
    jsr     script_simples_salvando                 ; 0B824  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B82A  4ef900004458

; --------------------------------------------------------------------------------
; Manipulador de objeto.
corrente_b:
    cmpi.b  #$12, $ecca.w                           ; 0B830  0c380012ecca
    beq.b   loc_0B860                               ; 0B836  6728
    jsr     restaura_posicao                        ; 0B838  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    lea.l   -$40(a6), a5                            ; 0B83E  4beeffc0
    move.w  $2c(a5), $10(a6)                        ; 0B842  3d6d002c0010  x
    move.w  $30(a5), $14(a6)                        ; 0B848  3d6d00300014  z
    move.w  $34(a5), $18(a6)                        ; 0B84E  3d6d00340018  y
    jsr     script_simples_salvando                 ; 0B854  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B85A  4ef900004458
loc_0B860:
    lea.l   $d18a(pc), a0                           ; 0B860  41fa1928  script_0D18A
    move.l  a0, $28(a6)                             ; 0B864  2d480028  script
    bra.b   loc_0B872                               ; 0B868  6008
loc_0B86A:
    lea.l   $d180(pc), a0                           ; 0B86A  41fa1914  script_0D180
    move.l  a0, $28(a6)                             ; 0B86E  2d480028  script
loc_0B872:
    lea.l   $b87a(pc), a0                           ; 0B872  41fa0006  corrente_c
    move.l  a0, $2(a6)                              ; 0B876  2d480002  manipulador

; --------------------------------------------------------------------------------
; Manipulador de objeto.
corrente_c:
    jsr     restaura_posicao                        ; 0B87A  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando                 ; 0B880  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B886  4ef900004458

; --------------------------------------------------------------------------------
sub_0B88C:
    move.l  a6, -(a7)                               ; 0B88C  2f0e
    lea.l   $e200.w, a6                             ; 0B88E  4df8e200
    lea.l   $d194(pc), a4                           ; 0B892  49fa1900  script_0D194
    lea.l   $e140.w, a5                             ; 0B896  4bf8e140
    bsr.b   sub_0B8AA                               ; 0B89A  610e
    lea.l   $d19e(pc), a4                           ; 0B89C  49fa1900  script_0D19E
    lea.l   $e1c0.w, a5                             ; 0B8A0  4bf8e1c0
    bsr.b   sub_0B8AA                               ; 0B8A4  6104
    movea.l (a7)+, a6                               ; 0B8A6  2c5f
    rts                                             ; 0B8A8  4e75

; --------------------------------------------------------------------------------
sub_0B8AA:
    moveq   #$5, d0                                 ; 0B8AA  7005
loc_0B8AC:
    move.w  d0, -(a7)                               ; 0B8AC  3f00
    move.w  a5, $38(a6)                             ; 0B8AE  3d4d0038  registro_de_ia
    move.b  d0, $22(a6)                             ; 0B8B2  1d400022  estado
    move.w  #$8000, $0(a6)                          ; 0B8B6  3d7c80000000  flags
    lea.l   $b8fe(pc), a0                           ; 0B8BC  41fa0040  corrente_d
    move.l  a0, $2(a6)                              ; 0B8C0  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B8C4  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 0B8CA  1d7c0000000d
    move.b  #$8d, $b(a6)                            ; 0B8D0  1d7c008d000b  paleta
    move.l  a4, $28(a6)                             ; 0B8D6  2d4c0028  script
    clr.b   $23(a6)                                 ; 0B8DA  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B8DE  1d7c00010024  duracao_do_passo
    clr.b   $c(a6)                                  ; 0B8E4  422e000c  direcao(b7)/costas(b4)
    clr.b   $e(a6)                                  ; 0B8E8  422e000e
    jsr     aloca_paleta                            ; 0B8EC  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B8F2  4dee0040  vel_x
    move.w  (a7)+, d0                               ; 0B8F6  301f
    dbra    d0, loc_0B8AC                           ; 0B8F8  51c8ffb2
    rts                                             ; 0B8FC  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
corrente_d:
    jsr     restaura_posicao                        ; 0B8FE  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    movea.w $38(a6), a5                             ; 0B904  3a6e0038  registro_de_ia
    move.w  $2c(a5), $10(a6)                        ; 0B908  3d6d002c0010  x
    move.w  $30(a5), $14(a6)                        ; 0B90E  3d6d00300014  z
    move.w  $34(a5), $18(a6)                        ; 0B914  3d6d00340018  y
    moveq   #$0, d0                                 ; 0B91A  7000
    move.b  $22(a6), d0                             ; 0B91C  102e0022  estado
    mulu.w  #$a, d0                                 ; 0B920  c0fc000a
    sub.w   d0, $18(a6)                             ; 0B924  916e0018  y
    jsr     script_simples_salvando                 ; 0B928  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0B92E  4ef900004458

; --------------------------------------------------------------------------------
sub_0B934:
    tst.b   $ecca.w                                 ; 0B934  4a38ecca
    bmi.w   loc_0B9AC                               ; 0B938  6b000072
    move.l  a6, -(a7)                               ; 0B93C  2f0e
    moveq   #$7, d0                                 ; 0B93E  7007
loc_0B940:
    move.w  d0, -(a7)                               ; 0B940  3f00
    move.w  #$8000, $0(a6)                          ; 0B942  3d7c80000000  flags
    lea.l   $b9ae(pc), a0                           ; 0B948  41fa0064  serpente
    move.l  a0, $2(a6)                              ; 0B94C  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0B950  1d7c00020009  ordem_de_desenho
    move.b  #$0, $d(a6)                             ; 0B956  1d7c0000000d
    move.b  #$90, $b(a6)                            ; 0B95C  1d7c0090000b  paleta
    move.w  #$12f8, $34(a6)                         ; 0B962  3d7c12f80034  y_base
    lea.l   $d218(pc), a0                           ; 0B968  41fa18ae
    move.b  $8(a6), d0                              ; 0B96C  102e0008  numero_do_slot
    move.w  d0, d1                                  ; 0B970  3200
    andi.w  #$7, d0                                 ; 0B972  02400007
    lsl.w   #$3, d0                                 ; 0B976  e748
    adda.w  d0, a0                                  ; 0B978  d0c0
    addq.l  #$4, a0                                 ; 0B97A  5888
    move.w  (a0)+, $2c(a6)                          ; 0B97C  3d58002c  x_base
    move.w  (a0)+, $30(a6)                          ; 0B980  3d580030  z_base
    lea.l   $d1d4(pc), a0                           ; 0B984  41fa184e  script_0D1D4
    move.l  a0, $28(a6)                             ; 0B988  2d480028  script
    andi.w  #$3, d1                                 ; 0B98C  02410003
    move.b  d1, $23(a6)                             ; 0B990  1d410023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B994  1d7c00010024  duracao_do_passo
    jsr     aloca_paleta                            ; 0B99A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0B9A0  4dee0040  vel_x
    move.w  (a7)+, d0                               ; 0B9A4  301f
    dbra    d0, loc_0B940                           ; 0B9A6  51c8ff98
    movea.l (a7)+, a6                               ; 0B9AA  2c5f
loc_0B9AC:
    rts                                             ; 0B9AC  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
serpente:
    jsr     restaura_posicao                        ; 0B9AE  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$100f, $14(a6)                         ; 0B9B4  0c6e100f0014  z
    bcs.w   pilha_de_corpos_b                       ; 0B9BA  650000f6
    lea.l   $d218(pc), a0                           ; 0B9BE  41fa1858
    move.b  $8(a6), d0                              ; 0B9C2  102e0008  numero_do_slot
    andi.w  #$7, d0                                 ; 0B9C6  02400007
    lsl.w   #$3, d0                                 ; 0B9CA  e748
    adda.w  d0, a0                                  ; 0B9CC  d0c0
    move.w  (a0)+, d0                               ; 0B9CE  3018
    move.w  (a0)+, d1                               ; 0B9D0  3218
    ext.l   d0                                      ; 0B9D2  48c0
    ext.l   d1                                      ; 0B9D4  48c1
    lsl.l   #$8, d0                                 ; 0B9D6  e188
    lsl.l   #$8, d1                                 ; 0B9D8  e189
    cmpi.b  #$2, $ecca.w                            ; 0B9DA  0c380002ecca
    bne.b   loc_0B9EE                               ; 0B9E0  660c
    lsl.l   #$3, d0                                 ; 0B9E2  e788
    lsl.l   #$3, d1                                 ; 0B9E4  e789
    lea.l   $d1f6(pc), a0                           ; 0B9E6  41fa180e  script_0D1F6
    move.l  a0, $28(a6)                             ; 0B9EA  2d480028  script
loc_0B9EE:
    add.l   d0, $10(a6)                             ; 0B9EE  d1ae0010  x
    add.l   d1, $14(a6)                             ; 0B9F2  d3ae0014  z
    clr.b   $c(a6)                                  ; 0B9F6  422e000c  direcao(b7)/costas(b4)
    tst.l   d0                                      ; 0B9FA  4a80
    bpl.b   loc_0BA04                               ; 0B9FC  6a06
    move.b  #$80, $c(a6)                            ; 0B9FE  1d7c0080000c  direcao(b7)/costas(b4)
loc_0BA04:
    jsr     script_simples_salvando                 ; 0BA04  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BA0A  4ef900004458

; --------------------------------------------------------------------------------
; Manipulador de objeto.
pilha_de_corpos_a:
    jsr     restaura_posicao                        ; 0BA10  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$4, $ecca.w                            ; 0BA16  0c380004ecca
    beq.b   loc_0BA2A                               ; 0BA1C  670c
    jsr     script_simples_salvando                 ; 0BA1E  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BA24  4ef900004458
loc_0BA2A:
    moveq   #$a0, d0                                ; 0BA2A  70a0
    jsr     toca_som                                ; 0BA2C  4eb900003616  Poe o comando D0 na fila $EC40.
    lea.l   $bab2(pc), a0                           ; 0BA32  41fa007e  pilha_de_corpos_b
    move.l  a0, $2(a6)                              ; 0BA36  2d480002  manipulador
    move.l  a6, -(a7)                               ; 0BA3A  2f0e
    lea.l   $40(a6), a6                             ; 0BA3C  4dee0040  vel_x
    jsr     libera_paleta                           ; 0BA40  4eb90000400e  Libera a linha de paleta do objeto.
    moveq   #$7, d0                                 ; 0BA46  7007
loc_0BA48:
    move.w  d0, -(a7)                               ; 0BA48  3f00
    move.w  #$8000, $0(a6)                          ; 0BA4A  3d7c80000000  flags
    lea.l   $bad4(pc), a0                           ; 0BA50  41fa0082  pilha_de_corpos_pedacos
    move.l  a0, $2(a6)                              ; 0BA54  2d480002  manipulador
    move.b  #$2, $9(a6)                             ; 0BA58  1d7c00020009  ordem_de_desenho
    move.b  #$3, $d(a6)                             ; 0BA5E  1d7c0003000d
    move.b  #$93, $b(a6)                            ; 0BA64  1d7c0093000b  paleta
    move.w  #$1008, $14(a6)                         ; 0BA6A  3d7c10080014  z
    move.w  #$12f0, $18(a6)                         ; 0BA70  3d7c12f00018  y
    lea.l   $d258(pc), a0                           ; 0BA76  41fa17e0
    move.b  $8(a6), d0                              ; 0BA7A  102e0008  numero_do_slot
    andi.w  #$7, d0                                 ; 0BA7E  02400007
    add.w   d0, d0                                  ; 0BA82  d040
    move.w  (a0, d0.w), $10(a6)                     ; 0BA84  3d7000000010  x
    clr.w   $26(a6)                                 ; 0BA8A  426e0026  temporizador
    move.b  #$1f, $e(a6)                            ; 0BA8E  1d7c001f000e
    jsr     aloca_paleta                            ; 0BA94  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6), a6                             ; 0BA9A  4dee0040  vel_x
    move.w  (a7)+, d0                               ; 0BA9E  301f
    dbra    d0, loc_0BA48                           ; 0BAA0  51c8ffa6
    movea.l (a7)+, a6                               ; 0BAA4  2c5f
    jsr     script_simples_salvando                 ; 0BAA6  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BAAC  4ef900004458

; --------------------------------------------------------------------------------
; Manipulador de objeto.
pilha_de_corpos_b:
    clr.w   $0(a6)                                  ; 0BAB2  426e0000  flags
    jsr     libera_paleta                           ; 0BAB6  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     sub_0443C                               ; 0BABC  4ef90000443c

; --------------------------------------------------------------------------------
; Manipulador de objeto.
pilha_de_corpos_serpentes:
    jsr     restaura_posicao                        ; 0BAC2  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando                 ; 0BAC8  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BACE  4ef900004458

; --------------------------------------------------------------------------------
; Manipulador de objeto.
pilha_de_corpos_pedacos:
    addq.w  #$1, $26(a6)                            ; 0BAD4  526e0026  temporizador
    cmpi.w  #$78, $26(a6)                           ; 0BAD8  0c6e00780026  temporizador
    bcc.b   pilha_de_corpos_b                       ; 0BADE  64d2
    lea.l   $d268(pc), a0                           ; 0BAE0  41fa1786
    move.b  $8(a6), d0                              ; 0BAE4  102e0008  numero_do_slot
    andi.w  #$7, d0                                 ; 0BAE8  02400007
    lsl.w   #$3, d0                                 ; 0BAEC  e748
    adda.w  d0, a0                                  ; 0BAEE  d0c0
    move.w  (a0)+, $6(a6)                           ; 0BAF0  3d580006  quadro
    move.w  (a0)+, d0                               ; 0BAF4  3018
    move.w  (a0)+, d1                               ; 0BAF6  3218
    move.w  (a0)+, d2                               ; 0BAF8  3418
    ext.l   d0                                      ; 0BAFA  48c0
    ext.l   d1                                      ; 0BAFC  48c1
    lsl.l   #$8, d0                                 ; 0BAFE  e188
    lsl.l   #$8, d1                                 ; 0BB00  e189
    add.l   d0, $10(a6)                             ; 0BB02  d1ae0010  x
    add.l   d1, $18(a6)                             ; 0BB06  d3ae0018  y
    sub.b   d2, $e(a6)                              ; 0BB0A  952e000e
    bcc.b   loc_0BB14                               ; 0BB0E  6404
    clr.b   $e(a6)                                  ; 0BB10  422e000e
loc_0BB14:
    moveq   #$0, d0                                 ; 0BB14  7000
    move.w  $26(a6), d0                             ; 0BB16  302e0026  temporizador
    moveq   #$c, d1                                 ; 0BB1A  720c
    lsl.l   d1, d0                                  ; 0BB1C  e3a8
    add.l   d0, $18(a6)                             ; 0BB1E  d1ae0018  y
    jmp     desenha_no_fundo                        ; 0BB22  4ef900004458

; --------------------------------------------------------------------------------
; Manipulador de objeto.
death_adder_surgindo_a:
    tst.b   $ecca.w                                 ; 0BB28  4a38ecca
    bpl.b   loc_0BB40                               ; 0BB2C  6a12
    cmpi.w  #$1325, $ed32.w                         ; 0BB2E  0c781325ed32  camera_x
    bcs.b   loc_0BB40                               ; 0BB34  650a
    move.b  #$1, $ecca.w                            ; 0BB36  11fc0001ecca
    addq.w  #$1, $ed5a.w                            ; 0BB3C  5278ed5a  inimigos_vivos
loc_0BB40:
    jsr     restaura_posicao                        ; 0BB40  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$14c0, $ed32.w                         ; 0BB46  0c7814c0ed32  camera_x
    bcs.b   loc_0BB54                               ; 0BB4C  6506
    subq.w  #$1, $26(a6)                            ; 0BB4E  536e0026  temporizador
    beq.b   loc_0BB60                               ; 0BB52  670c
loc_0BB54:
    jsr     script_simples_salvando                 ; 0BB54  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BB5A  4ef900004458
loc_0BB60:
    move.b  #$2, $ecca.w                            ; 0BB60  11fc0002ecca
    lea.l   $bb90(pc), a0                           ; 0BB66  41fa0028  death_adder_surgindo_b
    move.l  a0, $2(a6)                              ; 0BB6A  2d480002  manipulador
    lea.l   $d106(pc), a0                           ; 0BB6E  41fa1596  script_0D106
    move.l  a0, $28(a6)                             ; 0BB72  2d480028  script
    clr.b   $23(a6)                                 ; 0BB76  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0BB7A  1d7c00010024  duracao_do_passo
    clr.b   $25(a6)                                 ; 0BB80  422e0025
    move.b  #$48, $26(a6)                           ; 0BB84  1d7c00480026  temporizador
    move.b  #$3c, $27(a6)                           ; 0BB8A  1d7c003c0027

; --------------------------------------------------------------------------------
; Manipulador de objeto.
death_adder_surgindo_b:
    jsr     restaura_posicao                        ; 0BB90  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando                 ; 0BB96  4eb90000be22  Salva a posicao base e cai em $BE34.
    tst.b   $27(a6)                                 ; 0BB9C  4a2e0027
    beq.b   loc_0BBA8                               ; 0BBA0  6706
    subq.b  #$1, $27(a6)                            ; 0BBA2  532e0027
    bra.b   loc_0BBCA                               ; 0BBA6  6022
loc_0BBA8:
    move.w  $ec2a.w, d0                             ; 0BBA8  3038ec2a  contador_de_quadros
    andi.w  #$1, d0                                 ; 0BBAC  02400001
    bne.b   loc_0BBCA                               ; 0BBB0  6618
    addq.b  #$1, $25(a6)                            ; 0BBB2  522e0025
    cmpi.b  #$28, $25(a6)                           ; 0BBB6  0c2e00280025
    bcs.b   loc_0BBCA                               ; 0BBBC  650c
    move.b  #$28, $25(a6)                           ; 0BBBE  1d7c00280025
    subq.b  #$1, $26(a6)                            ; 0BBC4  532e0026  temporizador
    beq.b   loc_0BBE8                               ; 0BBC8  671e
loc_0BBCA:
    move.b  $25(a6), d0                             ; 0BBCA  102e0025
    move.b  d0, d1                                  ; 0BBCE  1200
    andi.w  #$7, d0                                 ; 0BBD0  02400007
    sub.w   d0, $18(a6)                             ; 0BBD4  916e0018  y
    andi.w  #$38, d1                                ; 0BBD8  02410038
    lsr.w   #$3, d1                                 ; 0BBDC  e649
    sub.w   d1, $6(a6)                              ; 0BBDE  936e0006  quadro
    jmp     desenha_no_fundo                        ; 0BBE2  4ef900004458
loc_0BBE8:
    lea.l   $bc02(pc), a0                           ; 0BBE8  41fa0018  death_adder_surgindo_c
    move.l  a0, $2(a6)                              ; 0BBEC  2d480002  manipulador
    lea.l   $d120(pc), a0                           ; 0BBF0  41fa152e  script_0D120
    move.l  a0, $28(a6)                             ; 0BBF4  2d480028  script
    clr.b   $23(a6)                                 ; 0BBF8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0BBFC  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
death_adder_surgindo_c:
    jsr     restaura_posicao                        ; 0BC02  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 0BC08  4a2e0023  passo_do_script
    bne.b   loc_0BC16                               ; 0BC0C  6608
    cmpi.b  #$2, $24(a6)                            ; 0BC0E  0c2e00020024  duracao_do_passo
    beq.b   loc_0BC22                               ; 0BC14  670c
loc_0BC16:
    jsr     script_simples_salvando                 ; 0BC16  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BC1C  4ef900004458
loc_0BC22:
    lea.l   $d15a(pc), a0                           ; 0BC22  41fa1536  script_0D15A
    move.l  a0, $28(a6)                             ; 0BC26  2d480028  script
    move.b  #$4, $ecca.w                            ; 0BC2A  11fc0004ecca
    lea.l   $bc6e(pc), a0                           ; 0BC30  41fa003c  death_adder_surgindo_d
    move.l  a0, $2(a6)                              ; 0BC34  2d480002  manipulador
    move.w  #$78, $26(a6)                           ; 0BC38  3d7c00780026  temporizador
    move.b  $a(a6), $38(a6)                         ; 0BC3E  1d6e000a0038  registro_de_ia
    move.b  $a(a6), $3a(a6)                         ; 0BC44  1d6e000a003a
    move.b  #$e, $b(a6)                             ; 0BC4A  1d7c000e000b  paleta
    jsr     aloca_paleta                            ; 0BC50  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  $a(a6), $39(a6)                         ; 0BC56  1d6e000a0039
    move.b  #$12, $b(a6)                            ; 0BC5C  1d7c0012000b  paleta
    jsr     aloca_paleta                            ; 0BC62  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  $a(a6), $3b(a6)                         ; 0BC68  1d6e000a003b

; --------------------------------------------------------------------------------
; Manipulador de objeto.
death_adder_surgindo_d:
    jsr     restaura_posicao                        ; 0BC6E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    subq.w  #$1, $26(a6)                            ; 0BC74  536e0026  temporizador
    bcs.w   loc_0BD1A                               ; 0BC78  650000a0
    move.w  $26(a6), d0                             ; 0BC7C  302e0026  temporizador
    lsr.w   #$1, d0                                 ; 0BC80  e248
    andi.w  #$3, d0                                 ; 0BC82  02400003
    move.b  $38(a6, d0.w), $a(a6)                   ; 0BC86  1d760038000a
    cmpi.b  #$1, $23(a6)                            ; 0BC8C  0c2e00010023  passo_do_script
    bne.b   loc_0BCBE                               ; 0BC92  662a
    cmpi.b  #$1, $24(a6)                            ; 0BC94  0c2e00010024  duracao_do_passo
    bne.b   loc_0BCBE                               ; 0BC9A  6622
    move.b  #$50, $b(a6)                            ; 0BC9C  1d7c0050000b  paleta
    jsr     aloca_paleta                            ; 0BCA2  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  $a(a6), $38(a6)                         ; 0BCA8  1d6e000a0038  registro_de_ia
    move.b  $a(a6), $3a(a6)                         ; 0BCAE  1d6e000a003a
    lea.l   $40(a6), a5                             ; 0BCB4  4bee0040  vel_x
    move.b  #$1, $1(a5)                             ; 0BCB8  1b7c00010001
loc_0BCBE:
    jsr     script_simples_salvando                 ; 0BCBE  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BCC4  4ef900004458

; --------------------------------------------------------------------------------
; Manipulador de objeto.
machado_de_death_adder:
    move.b  $25(a6), $a(a6)                         ; 0BCCA  1d6e0025000a
    jsr     restaura_posicao                        ; 0BCD0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$3, $ecca.w                            ; 0BCD6  0c380003ecca
    beq.w   pilha_de_corpos_b                       ; 0BCDC  6700fdd4
    cmpi.b  #$1, $1(a6)                             ; 0BCE0  0c2e00010001
    beq.w   pilha_de_corpos_b                       ; 0BCE6  6700fdca
    cmpi.b  #$4, $ecca.w                            ; 0BCEA  0c380004ecca
    bne.b   loc_0BD04                               ; 0BCF0  6612
    lea.l   -$40(a6), a5                            ; 0BCF2  4beeffc0
    btst.b  #$1, $27(a5)                            ; 0BCF6  082d00010027
    beq.b   loc_0BD04                               ; 0BCFC  6706
    move.b  $a(a5), $a(a6)                          ; 0BCFE  1d6d000a000a
loc_0BD04:
    cmpi.b  #$6, $ecca.w                            ; 0BD04  0c380006ecca
    beq.w   pilha_de_corpos_b                       ; 0BD0A  6700fda6
    jsr     script_simples_salvando                 ; 0BD0E  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo                        ; 0BD14  4ef900004458
loc_0BD1A:
    move.b  #$6, $ecca.w                            ; 0BD1A  11fc0006ecca
    bsr.w   pilha_de_corpos_b                       ; 0BD20  6100fd90  Manipulador de objeto.
    bsr.w   sub_0B88C                               ; 0BD24  6100fb66
    jmp     cria_death_adder                        ; 0BD28  4ef900034d40
