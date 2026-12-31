* Golden Axe (Sega System 16B): Aparicao dos inimigos, reforcos e limites do chao
* $0C0DA a $0C38F

sub_0C0DA:
    lea.l   loc_0CDB2(pc),a0                            ; 0C0DA
    move.w  $10(a6),d0                                  ; 0C0DE x
    sub.w   $ed32.w,d0                                  ; 0C0E2 camera_x
    add.w   $ed3c.w,d0                                  ; 0C0E6
    bra.w   sub_0C348                                   ; 0C0EA

sub_0C0EE:
    lea.l   loc_0CDB2(pc),a0                            ; 0C0EE
    move.w  $10(a6),d0                                  ; 0C0F2 x
    sub.w   $ed32.w,d0                                  ; 0C0F6 camera_x
    add.w   $ed3c.w,d0                                  ; 0C0FA
    cmpi.w  #$32a0,d0                                   ; 0C0FE
    bcs.b   loc_0C12A                                   ; 0C102
    cmpi.w  #$3310,d0                                   ; 0C104
    bcc.b   loc_0C12A                                   ; 0C108
    move.w  #$1310,d0                                   ; 0C10A
    move.w  #$1320,d1                                   ; 0C10E
    move.w  #$1060,d6                                   ; 0C112
    move.w  d6,$14(a6)                                  ; 0C116 z
    move.w  d6,$30(a6)                                  ; 0C11A z_base
    move.w  d6,$1e(a6)                                  ; 0C11E
    move.w  d1,$54(a6)                                  ; 0C122 altura_do_chao
    bra.w   loc_0C15A                                   ; 0C126
loc_0C12A:
    bsr.w   sub_0C348                                   ; 0C12A
    move.w  d6,$14(a6)                                  ; 0C12E z
    move.w  d6,$30(a6)                                  ; 0C132 z_base
    move.w  d6,$1e(a6)                                  ; 0C136
loc_0C13A:
    moveq   #$0,d0                                      ; 0C13A
    move.l  d0,$18(a6)                                  ; 0C13C y
    move.w  d0,$34(a6)                                  ; 0C140 y_base
    move.w  d0,$20(a6)                                  ; 0C144
    move.w  d0,$54(a6)                                  ; 0C148 altura_do_chao
    jsr     colisao_cenario.l                           ; 0C14C Compara com o mapa de alturas.
    move.w  $10(a6),d0                                  ; 0C152 x
    move.w  $54(a6),d1                                  ; 0C156 altura_do_chao
loc_0C15A:
    move.w  d0,$10(a6)                                  ; 0C15A x
    move.w  d0,$2c(a6)                                  ; 0C15E x_base
    move.w  d0,$1c(a6)                                  ; 0C162
    move.w  d1,$18(a6)                                  ; 0C166 y
    move.w  d1,$34(a6)                                  ; 0C16A y_base
    move.w  d1,$20(a6)                                  ; 0C16E
    rts                                                 ; 0C172

sub_0C174:
    move.w  $10(a6),d0                                  ; 0C174 x
    move.w  d0,$2c(a6)                                  ; 0C178 x_base
    move.w  d0,$1c(a6)                                  ; 0C17C
    move.w  $14(a6),d0                                  ; 0C180 z
    move.w  d0,$30(a6)                                  ; 0C184 z_base
    move.w  d0,$1e(a6)                                  ; 0C188
    bra.b   loc_0C13A                                   ; 0C18C

sub_0C18E:
    lea.l   $c400.w,a6                                  ; 0C18E
    move.w  #$f,d0                                      ; 0C192
loc_0C196:
    tst.b   $0.w(a6)                                    ; 0C196 flags
    bne.b   loc_0C1A2                                   ; 0C19A
    tst.b   $80(a6)                                     ; 0C19C objeto_acoplado
    beq.b   loc_0C1B0                                   ; 0C1A0
loc_0C1A2:
    lea.l   $100(a6),a6                                 ; 0C1A2 acoplado.objeto_acoplado
    dbra    d0,loc_0C196                                ; 0C1A6
    move.w  #$0,ccr                                     ; 0C1AA
    rts                                                 ; 0C1AE
loc_0C1B0:
    addq.w  #$1,$ed5a.w                                 ; 0C1B0 inimigos_vivos
    bsr.w   limpa_slot                                  ; 0C1B4 Zera os dois objetos do inimigo.
    move.w  #$8000,$0.w(a6)                             ; 0C1B8 flags
    bsr.w   cria_registro_de_ia                         ; 0C1BE Registro de 10 bytes em $ED60.
    move.w  #$1,ccr                                     ; 0C1C2
    rts                                                 ; 0C1C6

* Usa a tabela $38EF6.
aparicao_bonus:
    lea.l   loc_38EF6.l,a0                              ; 0C1C8
    bra.b   loc_0C1F6                                   ; 0C1CE

sub_0C1D0:
    btst.b  #$0,$ec26.w                                 ; 0C1D0
    beq.b   aparicao_fase                               ; 0C1D6
    cmpi.b  #$2,$eccd.w                                 ; 0C1D8 numero_da_demo
    bcs.b   aparicao_fase                               ; 0C1DE
    lea.l   loc_38F0C.l,a0                              ; 0C1E0
    clr.w   $ed5a.w                                     ; 0C1E6 inimigos_vivos
    move.l  a0,$ed56.w                                  ; 0C1EA
    rts                                                 ; 0C1EE

* Usa a tabela $38EE2.
aparicao_fase:
    lea.l   loc_38EE2.l,a0                              ; 0C1F0
loc_0C1F6:
    moveq   #$0,d0                                      ; 0C1F6
    move.w  d0,$ed5a.w                                  ; 0C1F8 inimigos_vivos
    move.b  $ed4a.w,d0                                  ; 0C1FC fase
    add.w   d0,d0                                       ; 0C200
    add.w   d0,d0                                       ; 0C202
    move.l  (a0,d0.w),d0                                ; 0C204
    move.l  d0,$ed56.w                                  ; 0C208
    rts                                                 ; 0C20C

* Dois esqueletos nos lados da tela.
aparicao_reforco:
    move.w  #$80,d7                                     ; 0C20E
    bsr.b   sub_0C218                                   ; 0C212
    move.w  #$c0,d7                                     ; 0C214

sub_0C218:
    lea.l   $c400.w,a6                                  ; 0C218
    move.w  #$f,d0                                      ; 0C21C
loc_0C220:
    tst.b   $0.w(a6)                                    ; 0C220 flags
    bne.b   loc_0C22C                                   ; 0C224
    tst.b   $80(a6)                                     ; 0C226 objeto_acoplado
    beq.b   loc_0C236                                   ; 0C22A
loc_0C22C:
    lea.l   $100(a6),a6                                 ; 0C22C acoplado.objeto_acoplado
    dbra    d0,loc_0C220                                ; 0C230
    rts                                                 ; 0C234
loc_0C236:
    addq.w  #$1,$ed5a.w                                 ; 0C236 inimigos_vivos
    bsr.w   limpa_slot                                  ; 0C23A Zera os dois objetos do inimigo.
    move.w  #$8000,$0.w(a6)                             ; 0C23E flags
    move.w  $ed32.w,d0                                  ; 0C244 camera_x
    add.w   d7,d0                                       ; 0C248
    move.w  d0,$10(a6)                                  ; 0C24A x
    move.w  d0,$2c(a6)                                  ; 0C24E x_base
    move.w  d0,$1c(a6)                                  ; 0C252
    bsr.w   sub_0C0EE                                   ; 0C256
    move.w  $30(a6),d0                                  ; 0C25A z_base
    move.w  d0,$14(a6)                                  ; 0C25E z
    move.w  d0,$30(a6)                                  ; 0C262 z_base
    move.w  d0,$1e(a6)                                  ; 0C266
    jsr     sub_26B1E.l                                 ; 0C26A
    bra.w   cria_registro_de_ia                         ; 0C270

* Cria objetos cujo X de camera ja foi atingido.
aparicao_le_tabela:
    movea.l $ed56.w,a5                                  ; 0C274
    move.w  $ed32.w,d0                                  ; 0C278 camera_x
    cmp.w   (a5)+,d0                                    ; 0C27C
    bcs.b   loc_0C29C                                   ; 0C27E
    lea.l   $c400.w,a6                                  ; 0C280
    move.w  #$f,d0                                      ; 0C284
loc_0C288:
    tst.b   $0.w(a6)                                    ; 0C288 flags
    bne.b   loc_0C294                                   ; 0C28C
    tst.b   $80(a6)                                     ; 0C28E objeto_acoplado
    beq.b   loc_0C29E                                   ; 0C292
loc_0C294:
    lea.l   $100(a6),a6                                 ; 0C294 acoplado.objeto_acoplado
    dbra    d0,loc_0C288                                ; 0C298
loc_0C29C:
    rts                                                 ; 0C29C
loc_0C29E:
    addi.l  #$c,$ed56.w                                 ; 0C29E
    addq.w  #$1,$ed5a.w                                 ; 0C2A6 inimigos_vivos
    bsr.b   limpa_slot                                  ; 0C2AA Zera os dois objetos do inimigo.
    move.w  #$8000,$0.w(a6)                             ; 0C2AC flags
    move.w  (a5)+,$10(a6)                               ; 0C2B2 x
    move.w  (a5)+,$14(a6)                               ; 0C2B6 z
    move.w  (a5)+,$74(a6)                               ; 0C2BA parametro_de_aparicao
    movea.l (a5),a0                                     ; 0C2BE
    jsr     (a0)                                        ; 0C2C0
    bsr.b   cria_registro_de_ia                         ; 0C2C2 Registro de 10 bytes em $ED60.
    bra.w   aparicao_le_tabela                          ; 0C2C4

* Zera os dois objetos do inimigo.
limpa_slot:
    movea.l a6,a0                                       ; 0C2C8
    move.w  #$3f,d0                                     ; 0C2CA
    moveq   #$0,d1                                      ; 0C2CE
    move.b  $8(a6),d2                                   ; 0C2D0 numero_do_slot
    move.b  $88(a6),d3                                  ; 0C2D4 acoplado.numero_do_slot
loc_0C2D8:
    move.l  d1,(a0)+                                    ; 0C2D8
    dbra    d0,loc_0C2D8                                ; 0C2DA
    move.b  d2,$8(a6)                                   ; 0C2DE numero_do_slot
    move.b  #$2,$9(a6)                                  ; 0C2E2 ordem_de_desenho
    move.b  #$1,$d(a6)                                  ; 0C2E8
    move.b  #$80,$c(a6)                                 ; 0C2EE direcao(b7)/costas(b4)
    move.b  d3,$88(a6)                                  ; 0C2F4 acoplado.numero_do_slot
    move.b  #$2,$89(a6)                                 ; 0C2F8 acoplado.ordem_de_desenho
    move.b  #$1,$8d(a6)                                 ; 0C2FE
    rts                                                 ; 0C304

* Registro de 10 bytes em $ED60.
cria_registro_de_ia:
    lea.l   $ed60.w,a4                                  ; 0C306 registros_de_ia
    moveq   #$0,d0                                      ; 0C30A
    move.b  $8(a6),d0                                   ; 0C30C numero_do_slot
    move.b  d0,d1                                       ; 0C310
    subq.w  #$8,d0                                      ; 0C312
    andi.w  #$1e,d0                                     ; 0C314
    move.w  d0,d2                                       ; 0C318
    add.w   d0,d0                                       ; 0C31A
    add.w   d0,d0                                       ; 0C31C
    add.w   d2,d0                                       ; 0C31E
    adda.w  d0,a4                                       ; 0C320
    clr.l   (a4)                                        ; 0C322
    move.b  d1,(a4)                                     ; 0C324
    move.w  a4,$38(a6)                                  ; 0C326 registro_de_ia
    lsr.w   #$1,d2                                      ; 0C32A
    andi.w  #$7,d2                                      ; 0C32C
    move.b  d2,$f(a6)                                   ; 0C330 fase_de_decisao
    rts                                                 ; 0C334

* Z minimo e maximo do trecho.
limites_do_chao:
    lea.l   loc_0CD4A(pc),a0                            ; 0C336
    bsr.b   sub_0C342                                   ; 0C33A
    move.w  d6,d7                                       ; 0C33C
    lea.l   loc_0CCFA(pc),a0                            ; 0C33E

sub_0C342:
    moveq   #$0,d0                                      ; 0C342
    move.w  $ed3c.w,d0                                  ; 0C344

sub_0C348:
    cmp.w   $6(a0),d0                                   ; 0C348
    bls.b   loc_0C352                                   ; 0C34C
    addq.l  #$6,a0                                      ; 0C34E
    bra.b   sub_0C348                                   ; 0C350
loc_0C352:
    move.w  $2(a0),d6                                   ; 0C352
    move.b  $4(a0),d2                                   ; 0C356
    beq.b   loc_0C36C                                   ; 0C35A
    ext.w   d2                                          ; 0C35C
    move.b  $5(a0),d1                                   ; 0C35E
    ext.w   d1                                          ; 0C362
    sub.w   (a0),d0                                     ; 0C364
    muls.w  d1,d0                                       ; 0C366
    divs.w  d2,d0                                       ; 0C368
    add.w   d0,d6                                       ; 0C36A
loc_0C36C:
    rts                                                 ; 0C36C

sub_0C36E:
    lea.l   loc_38EA4.l,a0                              ; 0C36E
    moveq   #$0,d1                                      ; 0C374
    move.b  $ed4a.w,d1                                  ; 0C376 fase
    add.w   d1,d1                                       ; 0C37A
    move.w  (a0,d1.w),d1                                ; 0C37C
    adda.w  d1,a0                                       ; 0C380
    moveq   #$0,d1                                      ; 0C382
    move.b  $ed44.w,d1                                  ; 0C384
    add.w   d1,d1                                       ; 0C388
    move.w  (a0,d1.w),d1                                ; 0C38A
    rts                                                 ; 0C38E
