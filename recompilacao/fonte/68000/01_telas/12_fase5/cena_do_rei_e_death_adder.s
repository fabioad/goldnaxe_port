* Golden Axe (Sega System 16B): Fase 5: rei e rainha presos e entrada de Death Adder
* $0B650 a $0BD2D

* Manipulador de objeto.
rainha_presa:
    cmpi.b  #$12,$ecca.w                                ; 0B650
    beq.b   loc_0B6BA                                   ; 0B656
    bra.b   loc_0B664                                   ; 0B658

* Manipulador de objeto.
rei_preso:
    cmpi.b  #$12,$ecca.w                                ; 0B65A
    beq.w   loc_0B7B0                                   ; 0B660
loc_0B664:
    jsr     restaura_posicao.l                          ; 0B664 Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$14c0,$ed32.w                              ; 0B66A camera_x
    bcs.b   loc_0B6AE                                   ; 0B670
    btst.b  #$2,$ec2b.w                                 ; 0B672 contador_de_quadros_baixo
    beq.b   loc_0B6AE                                   ; 0B678
    addq.w  #$1,$18(a6)                                 ; 0B67A y
    cmpi.b  #$10,$ecca.w                                ; 0B67E
    bcc.b   loc_0B696                                   ; 0B684
    cmpi.w  #$12a4,$18(a6)                              ; 0B686 y
    bcs.b   loc_0B6AE                                   ; 0B68C
    move.w  #$12a4,$18(a6)                              ; 0B68E y
    bra.b   loc_0B6AE                                   ; 0B694
loc_0B696:
    cmpi.w  #$12e0,$18(a6)                              ; 0B696 y
    bcs.b   loc_0B6AE                                   ; 0B69C
    move.w  #$12e0,$18(a6)                              ; 0B69E y
    tst.b   $ed09.w                                     ; 0B6A4
    bne.b   loc_0B6AE                                   ; 0B6A8
    addq.b  #$1,$ecca.w                                 ; 0B6AA
loc_0B6AE:
    jsr     script_simples_salvando.l                   ; 0B6AE Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B6B4
loc_0B6BA:
    lea.l   rainha_solta_a(pc),a0                       ; 0B6BA rainha_solta_a
    move.l  a0,$2(a6)                                   ; 0B6BE manipulador
    lea.l   script_0D070(pc),a0                         ; 0B6C2 script_0D070
    move.l  a0,$28(a6)                                  ; 0B6C6 script
    clr.b   $23(a6)                                     ; 0B6CA passo_do_script
    move.b  #$1,$24(a6)                                 ; 0B6CE duracao_do_passo

* Manipulador de objeto.
rainha_solta_a:
    jsr     restaura_posicao.l                          ; 0B6D4 Volta a posicao base antes do deslocamento do script.
    addq.w  #$2,$18(a6)                                 ; 0B6DA y
    cmpi.w  #$1300,$18(a6)                              ; 0B6DE y
    bcs.b   loc_0B6EC                                   ; 0B6E4
    move.w  #$1300,$18(a6)                              ; 0B6E6 y
loc_0B6EC:
    tst.b   $23(a6)                                     ; 0B6EC passo_do_script
    bne.b   loc_0B6FA                                   ; 0B6F0
    cmpi.b  #$2,$24(a6)                                 ; 0B6F2 duracao_do_passo
    beq.b   loc_0B706                                   ; 0B6F8
loc_0B6FA:
    jsr     script_simples_salvando.l                   ; 0B6FA Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B700
loc_0B706:
    lea.l   rainha_solta_b(pc),a0                       ; 0B706 rainha_solta_b
    move.l  a0,$2(a6)                                   ; 0B70A manipulador
    lea.l   script_0D092(pc),a0                         ; 0B70E script_0D092
    move.l  a0,$28(a6)                                  ; 0B712 script
    clr.b   $23(a6)                                     ; 0B716 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0B71A duracao_do_passo

* Manipulador de objeto.
rainha_solta_b:
    jsr     restaura_posicao.l                          ; 0B720 Volta a posicao base antes do deslocamento do script.
    btst.b  #$0,$ec2b.w                                 ; 0B726 contador_de_quadros_baixo
    beq.b   loc_0B732                                   ; 0B72C
    subq.w  #$1,$10(a6)                                 ; 0B72E x
loc_0B732:
    cmpi.w  #$1540,$10(a6)                              ; 0B732 x
    bcs.b   loc_0B746                                   ; 0B738
    jsr     script_simples_salvando.l                   ; 0B73A Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B740
loc_0B746:
    move.w  #$1540,$2c(a6)                              ; 0B746 x_base
    lea.l   rainha_solta_c(pc),a0                       ; 0B74C rainha_solta_c
    move.l  a0,$2(a6)                                   ; 0B750 manipulador
    lea.l   script_0D0AC(pc),a0                         ; 0B754 script_0D0AC
    move.l  a0,$28(a6)                                  ; 0B758 script
    clr.b   $23(a6)                                     ; 0B75C passo_do_script
    move.b  #$1,$24(a6)                                 ; 0B760 duracao_do_passo

* Manipulador de objeto.
rainha_solta_c:
    jsr     restaura_posicao.l                          ; 0B766 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 0B76C passo_do_script
    bne.b   loc_0B782                                   ; 0B770
    cmpi.b  #$2,$24(a6)                                 ; 0B772 duracao_do_passo
    bne.b   loc_0B782                                   ; 0B778
    addq.b  #$1,$24(a6)                                 ; 0B77A duracao_do_passo
    clr.b   $ecca.w                                     ; 0B77E
loc_0B782:
    cmpi.b  #$2,$23(a6)                                 ; 0B782 passo_do_script
    bne.b   loc_0B7A4                                   ; 0B788
    cmpi.b  #$1,$24(a6)                                 ; 0B78A duracao_do_passo
    bne.b   loc_0B7A4                                   ; 0B790
    move.b  #$5b,$b(a6)                                 ; 0B792 paleta
    jsr     libera_paleta.l                             ; 0B798 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 0B79E Procura ou carrega a paleta +$0B numa das linhas do hardware.
loc_0B7A4:
    jsr     script_simples_salvando.l                   ; 0B7A4 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B7AA
loc_0B7B0:
    lea.l   rei_solto(pc),a0                            ; 0B7B0 rei_solto
    move.l  a0,$2(a6)                                   ; 0B7B4 manipulador
    lea.l   script_0D0D0(pc),a0                         ; 0B7B8 script_0D0D0
    move.l  a0,$28(a6)                                  ; 0B7BC script
    clr.b   $23(a6)                                     ; 0B7C0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0B7C4 duracao_do_passo

* Manipulador de objeto.
rei_solto:
    jsr     restaura_posicao.l                          ; 0B7CA Volta a posicao base antes do deslocamento do script.
    addq.w  #$2,$18(a6)                                 ; 0B7D0 y
    cmpi.w  #$1300,$18(a6)                              ; 0B7D4 y
    bcs.b   loc_0B7E2                                   ; 0B7DA
    move.w  #$1300,$18(a6)                              ; 0B7DC y
loc_0B7E2:
    tst.b   $23(a6)                                     ; 0B7E2 passo_do_script
    bne.b   loc_0B7F4                                   ; 0B7E6
    cmpi.b  #$2,$24(a6)                                 ; 0B7E8 duracao_do_passo
    bcs.b   loc_0B7F4                                   ; 0B7EE
    addq.b  #$1,$24(a6)                                 ; 0B7F0 duracao_do_passo
loc_0B7F4:
    jsr     script_simples_salvando.l                   ; 0B7F4 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B7FA

* Manipulador de objeto.
corrente_a:
    cmpi.b  #$12,$ecca.w                                ; 0B800
    beq.b   loc_0B86A                                   ; 0B806
    jsr     restaura_posicao.l                          ; 0B808 Volta a posicao base antes do deslocamento do script.
    lea.l   -$40(a6),a5                                 ; 0B80E
    move.w  $2c(a5),$10(a6)                             ; 0B812 x
    move.w  $30(a5),$14(a6)                             ; 0B818 z
    move.w  $34(a5),$18(a6)                             ; 0B81E y
    jsr     script_simples_salvando.l                   ; 0B824 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B82A

* Manipulador de objeto.
corrente_b:
    cmpi.b  #$12,$ecca.w                                ; 0B830
    beq.b   loc_0B860                                   ; 0B836
    jsr     restaura_posicao.l                          ; 0B838 Volta a posicao base antes do deslocamento do script.
    lea.l   -$40(a6),a5                                 ; 0B83E
    move.w  $2c(a5),$10(a6)                             ; 0B842 x
    move.w  $30(a5),$14(a6)                             ; 0B848 z
    move.w  $34(a5),$18(a6)                             ; 0B84E y
    jsr     script_simples_salvando.l                   ; 0B854 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B85A
loc_0B860:
    lea.l   script_0D18A(pc),a0                         ; 0B860 script_0D18A
    move.l  a0,$28(a6)                                  ; 0B864 script
    bra.b   loc_0B872                                   ; 0B868
loc_0B86A:
    lea.l   script_0D180(pc),a0                         ; 0B86A script_0D180
    move.l  a0,$28(a6)                                  ; 0B86E script
loc_0B872:
    lea.l   corrente_c(pc),a0                           ; 0B872 corrente_c
    move.l  a0,$2(a6)                                   ; 0B876 manipulador

* Manipulador de objeto.
corrente_c:
    jsr     restaura_posicao.l                          ; 0B87A Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando.l                   ; 0B880 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B886

sub_0B88C:
    move.l  a6,-(a7)                                    ; 0B88C
    lea.l   $e200.w,a6                                  ; 0B88E
    lea.l   script_0D194(pc),a4                         ; 0B892 script_0D194
    lea.l   $e140.w,a5                                  ; 0B896
    bsr.b   sub_0B8AA                                   ; 0B89A
    lea.l   script_0D19E(pc),a4                         ; 0B89C script_0D19E
    lea.l   $e1c0.w,a5                                  ; 0B8A0
    bsr.b   sub_0B8AA                                   ; 0B8A4
    movea.l (a7)+,a6                                    ; 0B8A6
    rts                                                 ; 0B8A8

sub_0B8AA:
    moveq   #$5,d0                                      ; 0B8AA
loc_0B8AC:
    move.w  d0,-(a7)                                    ; 0B8AC
    move.w  a5,$38(a6)                                  ; 0B8AE registro_de_ia
    move.b  d0,$22(a6)                                  ; 0B8B2 estado
    move.w  #$8000,$0.w(a6)                             ; 0B8B6 flags
    lea.l   corrente_d(pc),a0                           ; 0B8BC corrente_d
    move.l  a0,$2(a6)                                   ; 0B8C0 manipulador
    move.b  #$2,$9(a6)                                  ; 0B8C4 ordem_de_desenho
    move.b  #$0,$d(a6)                                  ; 0B8CA
    move.b  #$8d,$b(a6)                                 ; 0B8D0 paleta
    move.l  a4,$28(a6)                                  ; 0B8D6 script
    clr.b   $23(a6)                                     ; 0B8DA passo_do_script
    move.b  #$1,$24(a6)                                 ; 0B8DE duracao_do_passo
    clr.b   $c(a6)                                      ; 0B8E4 direcao(b7)/costas(b4)
    clr.b   $e(a6)                                      ; 0B8E8
    jsr     aloca_paleta.l                              ; 0B8EC Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6),a6                                  ; 0B8F2 vel_x
    move.w  (a7)+,d0                                    ; 0B8F6
    dbra    d0,loc_0B8AC                                ; 0B8F8
    rts                                                 ; 0B8FC

* Manipulador de objeto.
corrente_d:
    jsr     restaura_posicao.l                          ; 0B8FE Volta a posicao base antes do deslocamento do script.
    movea.w $38(a6),a5                                  ; 0B904 registro_de_ia
    move.w  $2c(a5),$10(a6)                             ; 0B908 x
    move.w  $30(a5),$14(a6)                             ; 0B90E z
    move.w  $34(a5),$18(a6)                             ; 0B914 y
    moveq   #$0,d0                                      ; 0B91A
    move.b  $22(a6),d0                                  ; 0B91C estado
    mulu.w  #$a,d0                                      ; 0B920
    sub.w   d0,$18(a6)                                  ; 0B924 y
    jsr     script_simples_salvando.l                   ; 0B928 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0B92E

sub_0B934:
    tst.b   $ecca.w                                     ; 0B934
    bmi.w   loc_0B9AC                                   ; 0B938
    move.l  a6,-(a7)                                    ; 0B93C
    moveq   #$7,d0                                      ; 0B93E
loc_0B940:
    move.w  d0,-(a7)                                    ; 0B940
    move.w  #$8000,$0.w(a6)                             ; 0B942 flags
    lea.l   serpente(pc),a0                             ; 0B948 serpente
    move.l  a0,$2(a6)                                   ; 0B94C manipulador
    move.b  #$2,$9(a6)                                  ; 0B950 ordem_de_desenho
    move.b  #$0,$d(a6)                                  ; 0B956
    move.b  #$90,$b(a6)                                 ; 0B95C paleta
    move.w  #$12f8,$34(a6)                              ; 0B962 y_base
    lea.l   loc_0D218(pc),a0                            ; 0B968
    move.b  $8(a6),d0                                   ; 0B96C numero_do_slot
    move.w  d0,d1                                       ; 0B970
    andi.w  #$7,d0                                      ; 0B972
    lsl.w   #$3,d0                                      ; 0B976
    adda.w  d0,a0                                       ; 0B978
    addq.l  #$4,a0                                      ; 0B97A
    move.w  (a0)+,$2c(a6)                               ; 0B97C x_base
    move.w  (a0)+,$30(a6)                               ; 0B980 z_base
    lea.l   script_0D1D4(pc),a0                         ; 0B984 script_0D1D4
    move.l  a0,$28(a6)                                  ; 0B988 script
    andi.w  #$3,d1                                      ; 0B98C
    move.b  d1,$23(a6)                                  ; 0B990 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0B994 duracao_do_passo
    jsr     aloca_paleta.l                              ; 0B99A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6),a6                                  ; 0B9A0 vel_x
    move.w  (a7)+,d0                                    ; 0B9A4
    dbra    d0,loc_0B940                                ; 0B9A6
    movea.l (a7)+,a6                                    ; 0B9AA
loc_0B9AC:
    rts                                                 ; 0B9AC

* Manipulador de objeto.
serpente:
    jsr     restaura_posicao.l                          ; 0B9AE Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$100f,$14(a6)                              ; 0B9B4 z
    bcs.w   pilha_de_corpos_b                           ; 0B9BA
    lea.l   loc_0D218(pc),a0                            ; 0B9BE
    move.b  $8(a6),d0                                   ; 0B9C2 numero_do_slot
    andi.w  #$7,d0                                      ; 0B9C6
    lsl.w   #$3,d0                                      ; 0B9CA
    adda.w  d0,a0                                       ; 0B9CC
    move.w  (a0)+,d0                                    ; 0B9CE
    move.w  (a0)+,d1                                    ; 0B9D0
    ext.l   d0                                          ; 0B9D2
    ext.l   d1                                          ; 0B9D4
    lsl.l   #$8,d0                                      ; 0B9D6
    lsl.l   #$8,d1                                      ; 0B9D8
    cmpi.b  #$2,$ecca.w                                 ; 0B9DA
    bne.b   loc_0B9EE                                   ; 0B9E0
    lsl.l   #$3,d0                                      ; 0B9E2
    lsl.l   #$3,d1                                      ; 0B9E4
    lea.l   script_0D1F6(pc),a0                         ; 0B9E6 script_0D1F6
    move.l  a0,$28(a6)                                  ; 0B9EA script
loc_0B9EE:
    add.l   d0,$10(a6)                                  ; 0B9EE x
    add.l   d1,$14(a6)                                  ; 0B9F2 z
    clr.b   $c(a6)                                      ; 0B9F6 direcao(b7)/costas(b4)
    tst.l   d0                                          ; 0B9FA
    bpl.b   loc_0BA04                                   ; 0B9FC
    move.b  #$80,$c(a6)                                 ; 0B9FE direcao(b7)/costas(b4)
loc_0BA04:
    jsr     script_simples_salvando.l                   ; 0BA04 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BA0A

* Manipulador de objeto.
pilha_de_corpos_a:
    jsr     restaura_posicao.l                          ; 0BA10 Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$4,$ecca.w                                 ; 0BA16
    beq.b   loc_0BA2A                                   ; 0BA1C
    jsr     script_simples_salvando.l                   ; 0BA1E Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BA24
loc_0BA2A:
    moveq   #-$60,d0                                    ; 0BA2A
    jsr     toca_som.l                                  ; 0BA2C Poe o comando D0 na fila $EC40.
    lea.l   pilha_de_corpos_b(pc),a0                    ; 0BA32 pilha_de_corpos_b
    move.l  a0,$2(a6)                                   ; 0BA36 manipulador
    move.l  a6,-(a7)                                    ; 0BA3A
    lea.l   $40(a6),a6                                  ; 0BA3C vel_x
    jsr     libera_paleta.l                             ; 0BA40 Libera a linha de paleta do objeto.
    moveq   #$7,d0                                      ; 0BA46
loc_0BA48:
    move.w  d0,-(a7)                                    ; 0BA48
    move.w  #$8000,$0.w(a6)                             ; 0BA4A flags
    lea.l   pilha_de_corpos_pedacos(pc),a0              ; 0BA50 pilha_de_corpos_pedacos
    move.l  a0,$2(a6)                                   ; 0BA54 manipulador
    move.b  #$2,$9(a6)                                  ; 0BA58 ordem_de_desenho
    move.b  #$3,$d(a6)                                  ; 0BA5E
    move.b  #$93,$b(a6)                                 ; 0BA64 paleta
    move.w  #$1008,$14(a6)                              ; 0BA6A z
    move.w  #$12f0,$18(a6)                              ; 0BA70 y
    lea.l   loc_0D258(pc),a0                            ; 0BA76
    move.b  $8(a6),d0                                   ; 0BA7A numero_do_slot
    andi.w  #$7,d0                                      ; 0BA7E
    add.w   d0,d0                                       ; 0BA82
    move.w  (a0,d0.w),$10(a6)                           ; 0BA84 x
    clr.w   $26(a6)                                     ; 0BA8A temporizador
    move.b  #$1f,$e(a6)                                 ; 0BA8E
    jsr     aloca_paleta.l                              ; 0BA94 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $40(a6),a6                                  ; 0BA9A vel_x
    move.w  (a7)+,d0                                    ; 0BA9E
    dbra    d0,loc_0BA48                                ; 0BAA0
    movea.l (a7)+,a6                                    ; 0BAA4
    jsr     script_simples_salvando.l                   ; 0BAA6 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BAAC

* Manipulador de objeto.
pilha_de_corpos_b:
    clr.w   $0.w(a6)                                    ; 0BAB2 flags
    jsr     libera_paleta.l                             ; 0BAB6 Libera a linha de paleta do objeto.
    jmp     sub_0443C.l                                 ; 0BABC

* Manipulador de objeto.
pilha_de_corpos_serpentes:
    jsr     restaura_posicao.l                          ; 0BAC2 Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando.l                   ; 0BAC8 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BACE

* Manipulador de objeto.
pilha_de_corpos_pedacos:
    addq.w  #$1,$26(a6)                                 ; 0BAD4 temporizador
    cmpi.w  #$78,$26(a6)                                ; 0BAD8 temporizador
    bcc.b   pilha_de_corpos_b                           ; 0BADE
    lea.l   loc_0D268(pc),a0                            ; 0BAE0
    move.b  $8(a6),d0                                   ; 0BAE4 numero_do_slot
    andi.w  #$7,d0                                      ; 0BAE8
    lsl.w   #$3,d0                                      ; 0BAEC
    adda.w  d0,a0                                       ; 0BAEE
    move.w  (a0)+,$6(a6)                                ; 0BAF0 quadro
    move.w  (a0)+,d0                                    ; 0BAF4
    move.w  (a0)+,d1                                    ; 0BAF6
    move.w  (a0)+,d2                                    ; 0BAF8
    ext.l   d0                                          ; 0BAFA
    ext.l   d1                                          ; 0BAFC
    lsl.l   #$8,d0                                      ; 0BAFE
    lsl.l   #$8,d1                                      ; 0BB00
    add.l   d0,$10(a6)                                  ; 0BB02 x
    add.l   d1,$18(a6)                                  ; 0BB06 y
    sub.b   d2,$e(a6)                                   ; 0BB0A
    bcc.b   loc_0BB14                                   ; 0BB0E
    clr.b   $e(a6)                                      ; 0BB10
loc_0BB14:
    moveq   #$0,d0                                      ; 0BB14
    move.w  $26(a6),d0                                  ; 0BB16 temporizador
    moveq   #$c,d1                                      ; 0BB1A
    lsl.l   d1,d0                                       ; 0BB1C
    add.l   d0,$18(a6)                                  ; 0BB1E y
    jmp     desenha_no_fundo.l                          ; 0BB22

* Manipulador de objeto.
death_adder_surgindo_a:
    tst.b   $ecca.w                                     ; 0BB28
    bpl.b   loc_0BB40                                   ; 0BB2C
    cmpi.w  #$1325,$ed32.w                              ; 0BB2E camera_x
    bcs.b   loc_0BB40                                   ; 0BB34
    move.b  #$1,$ecca.w                                 ; 0BB36
    addq.w  #$1,$ed5a.w                                 ; 0BB3C inimigos_vivos
loc_0BB40:
    jsr     restaura_posicao.l                          ; 0BB40 Volta a posicao base antes do deslocamento do script.
    cmpi.w  #$14c0,$ed32.w                              ; 0BB46 camera_x
    bcs.b   loc_0BB54                                   ; 0BB4C
    subq.w  #$1,$26(a6)                                 ; 0BB4E temporizador
    beq.b   loc_0BB60                                   ; 0BB52
loc_0BB54:
    jsr     script_simples_salvando.l                   ; 0BB54 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BB5A
loc_0BB60:
    move.b  #$2,$ecca.w                                 ; 0BB60
    lea.l   death_adder_surgindo_b(pc),a0               ; 0BB66 death_adder_surgindo_b
    move.l  a0,$2(a6)                                   ; 0BB6A manipulador
    lea.l   script_0D106(pc),a0                         ; 0BB6E script_0D106
    move.l  a0,$28(a6)                                  ; 0BB72 script
    clr.b   $23(a6)                                     ; 0BB76 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0BB7A duracao_do_passo
    clr.b   $25(a6)                                     ; 0BB80
    move.b  #$48,$26(a6)                                ; 0BB84 temporizador
    move.b  #$3c,$27(a6)                                ; 0BB8A

* Manipulador de objeto.
death_adder_surgindo_b:
    jsr     restaura_posicao.l                          ; 0BB90 Volta a posicao base antes do deslocamento do script.
    jsr     script_simples_salvando.l                   ; 0BB96 Salva a posicao base e cai em $BE34.
    tst.b   $27(a6)                                     ; 0BB9C
    beq.b   loc_0BBA8                                   ; 0BBA0
    subq.b  #$1,$27(a6)                                 ; 0BBA2
    bra.b   loc_0BBCA                                   ; 0BBA6
loc_0BBA8:
    move.w  $ec2a.w,d0                                  ; 0BBA8 contador_de_quadros
    andi.w  #$1,d0                                      ; 0BBAC
    bne.b   loc_0BBCA                                   ; 0BBB0
    addq.b  #$1,$25(a6)                                 ; 0BBB2
    cmpi.b  #$28,$25(a6)                                ; 0BBB6
    bcs.b   loc_0BBCA                                   ; 0BBBC
    move.b  #$28,$25(a6)                                ; 0BBBE
    subq.b  #$1,$26(a6)                                 ; 0BBC4 temporizador
    beq.b   loc_0BBE8                                   ; 0BBC8
loc_0BBCA:
    move.b  $25(a6),d0                                  ; 0BBCA
    move.b  d0,d1                                       ; 0BBCE
    andi.w  #$7,d0                                      ; 0BBD0
    sub.w   d0,$18(a6)                                  ; 0BBD4 y
    andi.w  #$38,d1                                     ; 0BBD8
    lsr.w   #$3,d1                                      ; 0BBDC
    sub.w   d1,$6(a6)                                   ; 0BBDE quadro
    jmp     desenha_no_fundo.l                          ; 0BBE2
loc_0BBE8:
    lea.l   death_adder_surgindo_c(pc),a0               ; 0BBE8 death_adder_surgindo_c
    move.l  a0,$2(a6)                                   ; 0BBEC manipulador
    lea.l   script_0D120(pc),a0                         ; 0BBF0 script_0D120
    move.l  a0,$28(a6)                                  ; 0BBF4 script
    clr.b   $23(a6)                                     ; 0BBF8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0BBFC duracao_do_passo

* Manipulador de objeto.
death_adder_surgindo_c:
    jsr     restaura_posicao.l                          ; 0BC02 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 0BC08 passo_do_script
    bne.b   loc_0BC16                                   ; 0BC0C
    cmpi.b  #$2,$24(a6)                                 ; 0BC0E duracao_do_passo
    beq.b   loc_0BC22                                   ; 0BC14
loc_0BC16:
    jsr     script_simples_salvando.l                   ; 0BC16 Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BC1C
loc_0BC22:
    lea.l   script_0D15A(pc),a0                         ; 0BC22 script_0D15A
    move.l  a0,$28(a6)                                  ; 0BC26 script
    move.b  #$4,$ecca.w                                 ; 0BC2A
    lea.l   death_adder_surgindo_d(pc),a0               ; 0BC30 death_adder_surgindo_d
    move.l  a0,$2(a6)                                   ; 0BC34 manipulador
    move.w  #$78,$26(a6)                                ; 0BC38 temporizador
    move.b  $a(a6),$38(a6)                              ; 0BC3E registro_de_ia
    move.b  $a(a6),$3a(a6)                              ; 0BC44
    move.b  #$e,$b(a6)                                  ; 0BC4A paleta
    jsr     aloca_paleta.l                              ; 0BC50 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  $a(a6),$39(a6)                              ; 0BC56
    move.b  #$12,$b(a6)                                 ; 0BC5C paleta
    jsr     aloca_paleta.l                              ; 0BC62 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  $a(a6),$3b(a6)                              ; 0BC68

* Manipulador de objeto.
death_adder_surgindo_d:
    jsr     restaura_posicao.l                          ; 0BC6E Volta a posicao base antes do deslocamento do script.
    subq.w  #$1,$26(a6)                                 ; 0BC74 temporizador
    bcs.w   loc_0BD1A                                   ; 0BC78
    move.w  $26(a6),d0                                  ; 0BC7C temporizador
    lsr.w   #$1,d0                                      ; 0BC80
    andi.w  #$3,d0                                      ; 0BC82
    move.b  $38(a6,d0.w),$a(a6)                         ; 0BC86
    cmpi.b  #$1,$23(a6)                                 ; 0BC8C passo_do_script
    bne.b   loc_0BCBE                                   ; 0BC92
    cmpi.b  #$1,$24(a6)                                 ; 0BC94 duracao_do_passo
    bne.b   loc_0BCBE                                   ; 0BC9A
    move.b  #$50,$b(a6)                                 ; 0BC9C paleta
    jsr     aloca_paleta.l                              ; 0BCA2 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  $a(a6),$38(a6)                              ; 0BCA8 registro_de_ia
    move.b  $a(a6),$3a(a6)                              ; 0BCAE
    lea.l   $40(a6),a5                                  ; 0BCB4 vel_x
    move.b  #$1,$1(a5)                                  ; 0BCB8
loc_0BCBE:
    jsr     script_simples_salvando.l                   ; 0BCBE Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BCC4

* Manipulador de objeto.
machado_de_death_adder:
    move.b  $25(a6),$a(a6)                              ; 0BCCA
    jsr     restaura_posicao.l                          ; 0BCD0 Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$3,$ecca.w                                 ; 0BCD6
    beq.w   pilha_de_corpos_b                           ; 0BCDC
    cmpi.b  #$1,$1(a6)                                  ; 0BCE0
    beq.w   pilha_de_corpos_b                           ; 0BCE6
    cmpi.b  #$4,$ecca.w                                 ; 0BCEA
    bne.b   loc_0BD04                                   ; 0BCF0
    lea.l   -$40(a6),a5                                 ; 0BCF2
    btst.b  #$1,$27(a5)                                 ; 0BCF6
    beq.b   loc_0BD04                                   ; 0BCFC
    move.b  $a(a5),$a(a6)                               ; 0BCFE
loc_0BD04:
    cmpi.b  #$6,$ecca.w                                 ; 0BD04
    beq.w   pilha_de_corpos_b                           ; 0BD0A
    jsr     script_simples_salvando.l                   ; 0BD0E Salva a posicao base e cai em $BE34.
    jmp     desenha_no_fundo.l                          ; 0BD14
loc_0BD1A:
    move.b  #$6,$ecca.w                                 ; 0BD1A
    bsr.w   pilha_de_corpos_b                           ; 0BD20 Manipulador de objeto.
    bsr.w   sub_0B88C                                   ; 0BD24
    jmp     cria_death_adder.l                          ; 0BD28
