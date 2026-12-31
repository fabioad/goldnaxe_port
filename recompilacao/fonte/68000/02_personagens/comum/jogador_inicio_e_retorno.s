* Golden Axe (Sega System 16B): Jogadores: criacao, volta apos a morte, vitoria e magia recebida
* $0A668 a $0A8CF

sub_0A668:
    lea.l   loc_0D33A.l,a0                              ; 0A668
    move.w  (a0),d0                                     ; 0A66E
    lea.l   loc_0D33F.l,a0                              ; 0A670
    btst.l  d0,(a0)                                     ; 0A676
    bne.b   loc_0A67C                                   ; 0A678
    rts                                                 ; 0A67A
loc_0A67C:
    lea.l   $110132.l,a0                                ; 0A67C
    lea.l   loc_0D2D2(pc),a1                            ; 0A682
    move.w  #$200,d0                                    ; 0A686
    moveq   #$0,d1                                      ; 0A68A
    move.b  $ed4a.w,d1                                  ; 0A68C fase
    tst.b   $ecc0.w                                     ; 0A690 bonus_dos_gnomos
    beq.b   loc_0A698                                   ; 0A694
    addq.b  #$5,d1                                      ; 0A696
loc_0A698:
    lsl.w   #$3,d1                                      ; 0A698
    adda.w  d1,a1                                       ; 0A69A
    moveq   #$7,d2                                      ; 0A69C

sub_0A69E:
    moveq   #$0,d1                                      ; 0A69E
    move.b  (a1)+,d1                                    ; 0A6A0
    add.w   d0,d1                                       ; 0A6A2
    move.w  d1,(a0)+                                    ; 0A6A4
    dbra    d2,sub_0A69E                                ; 0A6A6
loc_0A6AA:
    rts                                                 ; 0A6AA

sub_0A6AC:
    tst.b   $ecc0.w                                     ; 0A6AC bonus_dos_gnomos
    beq.b   loc_0A6AA                                   ; 0A6B0
    lea.l   loc_0D33A.l,a0                              ; 0A6B2
    move.w  (a0),d0                                     ; 0A6B8
    lea.l   loc_0D33D.l,a0                              ; 0A6BA
    btst.l  d0,(a0)                                     ; 0A6C0
    bne.b   loc_0A6C6                                   ; 0A6C2
    rts                                                 ; 0A6C4
loc_0A6C6:
    cmpi.w  #$1,$ec2a.w                                 ; 0A6C6 contador_de_quadros
    beq.b   loc_0A6DC                                   ; 0A6CC
    cmpi.w  #$78,$ec2a.w                                ; 0A6CE contador_de_quadros
    bne.b   loc_0A6AA                                   ; 0A6D4
    jmp     sub_03976.l                                 ; 0A6D6
loc_0A6DC:
    lea.l   $1102cc.l,a0                                ; 0A6DC
    lea.l   loc_0D31A(pc),a1                            ; 0A6E2
    move.w  #$200,d0                                    ; 0A6E6
    moveq   #$a,d2                                      ; 0A6EA
    bsr.w   sub_0A69E                                   ; 0A6EC
    lea.l   $1103c4.l,a0                                ; 0A6F0
    move.w  #$0,d0                                      ; 0A6F6
    moveq   #$13,d2                                     ; 0A6FA
    bra.w   sub_0A69E                                   ; 0A6FC

cria_jogador_1:
    lea.l   $ec28.w,a0                                  ; 0A700
    lea.l   $c000.w,a6                                  ; 0A704 objetos
    move.b  #$0,$ed09.w                                 ; 0A708
    lea.l   $e000.w,a5                                  ; 0A70E jogador1
    move.w  #$ffd0,d3                                   ; 0A712
    moveq   #$18,d7                                     ; 0A716
    btst.b  #$6,$ec26.w                                 ; 0A718
    bne.b   cria_jogador                                ; 0A71E
    tst.b   $ecc9.w                                     ; 0A720 magia_pedida
    bne.b   cria_jogador                                ; 0A724
    move.w  #$80,d3                                     ; 0A726
    moveq   #$0,d7                                      ; 0A72A
    tst.b   $ecc0.w                                     ; 0A72C bonus_dos_gnomos
    beq.b   cria_jogador                                ; 0A730
    move.w  #$70,d3                                     ; 0A732
    bra.b   cria_jogador                                ; 0A736

cria_jogador_2:
    lea.l   $ec29.w,a0                                  ; 0A738
    lea.l   $c200.w,a6                                  ; 0A73C objeto_jogador2
    move.b  #$4,$ed09.w                                 ; 0A740
    lea.l   $e080.w,a5                                  ; 0A746 jogador2
    move.w  #$ffe0,d3                                   ; 0A74A
    moveq   #$20,d7                                     ; 0A74E
    btst.b  #$6,$ec26.w                                 ; 0A750
    bne.b   cria_jogador                                ; 0A756
    tst.b   $ecc9.w                                     ; 0A758 magia_pedida
    bne.b   cria_jogador                                ; 0A75C
    move.w  #$a0,d3                                     ; 0A75E
    moveq   #$0,d7                                      ; 0A762
    tst.b   $ecc0.w                                     ; 0A764 bonus_dos_gnomos
    beq.b   cria_jogador                                ; 0A768
    move.w  #$d0,d3                                     ; 0A76A

* Parte comum.
cria_jogador:
    move.w  a0,$1c(a5)                                  ; 0A76E
    movea.l a6,a0                                       ; 0A772
    moveq   #$0,d0                                      ; 0A774
    move.w  #$1f,d1                                     ; 0A776
    move.b  $8(a6),d2                                   ; 0A77A numero_do_slot
loc_0A77E:
    move.l  d0,(a0)+                                    ; 0A77E
    dbra    d1,loc_0A77E                                ; 0A780
    move.w  #$8000,$0.w(a6)                             ; 0A784 flags
    move.b  d2,$8(a6)                                   ; 0A78A numero_do_slot
    move.b  #$2,$9(a6)                                  ; 0A78E ordem_de_desenho
    move.b  #$1,$24(a6)                                 ; 0A794 duracao_do_passo
    move.b  #$1,$d(a6)                                  ; 0A79A
    move.b  $38(a5),d0                                  ; 0A7A0
    bne.b   loc_0A7AA                                   ; 0A7A4
    move.b  $ec9e.w,d0                                  ; 0A7A6
loc_0A7AA:
    move.b  d0,$70(a6)                                  ; 0A7AA energia
    move.w  #$f808,$52(a6)                              ; 0A7AE
    move.w  a5,$38(a6)                                  ; 0A7B4 registro_de_ia
    move.w  $ed32.w,d0                                  ; 0A7B8 camera_x
    add.w   d3,d0                                       ; 0A7BC
    move.w  d0,$10(a6)                                  ; 0A7BE x
    move.w  d0,$2c(a6)                                  ; 0A7C2 x_base
    move.w  d0,$1c(a6)                                  ; 0A7C6
    bsr.w   sub_0C0EE                                   ; 0A7CA
    move.w  $30(a6),d0                                  ; 0A7CE z_base
    add.w   d7,d0                                       ; 0A7D2
    move.w  d0,$14(a6)                                  ; 0A7D4 z
    move.w  d0,$30(a6)                                  ; 0A7D8 z_base
    move.w  d0,$1e(a6)                                  ; 0A7DC
    lea.l   tabela_0CCD6(pc),a0                         ; 0A7E0 tabela_0CCD6
    moveq   #$0,d0                                      ; 0A7E4
    move.b  $37(a5),d0                                  ; 0A7E6
    add.w   d0,d0                                       ; 0A7EA
    add.w   d0,d0                                       ; 0A7EC
    movea.l (a0,d0.w),a0                                ; 0A7EE
    jmp     (a0)                                        ; 0A7F2

sub_0A7F4:
    lea.l   $110376.l,a0                                ; 0A7F4
    lea.l   loc_0D2A8(pc),a1                            ; 0A7FA
    move.w  (a1),(a0)                                   ; 0A7FE
    rts                                                 ; 0A800

sub_0A802:
    move.w  a6,-(a7)                                    ; 0A802
    cmpi.b  #$1,$ec28.w                                 ; 0A804
    bne.b   loc_0A812                                   ; 0A80A
    move.b  #$1,$ecce.w                                 ; 0A80C
loc_0A812:
    cmpi.b  #$1,$ec29.w                                 ; 0A812
    bne.b   loc_0A820                                   ; 0A818
    move.b  #$1,$eccf.w                                 ; 0A81A
loc_0A820:
    movea.w (a7)+,a6                                    ; 0A820
    rts                                                 ; 0A822

sub_0A824:
    movea.w $38(a6),a1                                  ; 0A824 registro_de_ia
    adda.w  #$3b,a1                                     ; 0A828
    moveq   #$0,d0                                      ; 0A82C
    move.b  $ed4a.w,d0                                  ; 0A82E fase
    add.w   d0,d0                                       ; 0A832
    adda.w  d0,a1                                       ; 0A834
    addq.b  #$1,(a1)                                    ; 0A836
    rts                                                 ; 0A838

sub_0A83A:
    lea.l   sub_0A868(pc),a0                            ; 0A83A
    move.l  a0,$2(a6)                                   ; 0A83E manipulador
    lea.l   script_0D2AA(pc),a0                         ; 0A842 script_0D2AA
    move.l  a0,$28(a6)                                  ; 0A846 script
    move.b  #$60,$b(a6)                                 ; 0A84A paleta
    clr.b   $c(a6)                                      ; 0A850 direcao(b7)/costas(b4)
    clr.b   $e(a6)                                      ; 0A854
    clr.b   $23(a6)                                     ; 0A858 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0A85C duracao_do_passo
    jsr     libera_paleta.l                             ; 0A862 Libera a linha de paleta do objeto.

sub_0A868:
    cmpi.b  #$2,$eccc.w                                 ; 0A868
    bne.b   loc_0A89A                                   ; 0A86E
    jsr     restaura_posicao.l                          ; 0A870 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 0A876 passo_do_script
    bne.b   loc_0A894                                   ; 0A87A
    cmpi.b  #$2,$24(a6)                                 ; 0A87C duracao_do_passo
    bne.b   loc_0A894                                   ; 0A882
    clr.w   $0.w(a6)                                    ; 0A884 flags
    jsr     libera_paleta.l                             ; 0A888 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 0A88E
loc_0A894:
    jsr     script_com_caixa_salvando.l                 ; 0A894 Salva a posicao base e cai em $BD66.
loc_0A89A:
    jmp     desenha_base_centro.l                       ; 0A89A

sub_0A8A0:
    btst.b  #$3,$0.w(a6)                                ; 0A8A0 flags
    beq.w   loc_0A936                                   ; 0A8A6
    move.b  #$5,$79(a6)                                 ; 0A8AA golpe_recebido
    move.b  $eca0.w,$7a(a6)                             ; 0A8B0
    clr.b   $5b(a6)                                     ; 0A8B6
    cmpi.b  #$4,$eca1.w                                 ; 0A8BA
    bcs.b   loc_0A8C8                                   ; 0A8C0
    move.b  #$1,$5b(a6)                                 ; 0A8C2
loc_0A8C8:
    move.b  $a(a6),d0                                   ; 0A8C8
    move.w  $6(a6),d1                                   ; 0A8CC quadro
