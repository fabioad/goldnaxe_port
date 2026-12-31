* Golden Axe (Sega System 16B): Tyris Flare montada: tres montarias
* $12134 a $14459
    dc.w    $0000,$0168,$FFFF,$4E71,$4E71               ; 12134

sub_1213E:
    lea.l   sub_12190(pc),a0                            ; 1213E
    move.l  a0,$2(a6)                                   ; 12142 manipulador
    move.w  #$f40c,$52(a6)                              ; 12146
    move.b  #$23,$b(a6)                                 ; 1214C paleta
    move.b  #$1,$24(a6)                                 ; 12152 duracao_do_passo
    move.b  #$10,$73(a6)                                ; 12158 golpes_que_da
    move.b  #$30,$72(a6)                                ; 1215E golpes_que_recebe
    bsr.w   sub_126BE                                   ; 12164
    jsr     libera_paleta.l                             ; 12168 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1216E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 12174
    lea.l   $80(a6),a6                                  ; 12176 objeto_acoplado
    jsr     libera_paleta.l                             ; 1217A Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 12180 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 12186
    moveq   #$14,d0                                     ; 12188
    jmp     monta_cavaleiro.l                           ; 1218A

sub_12190:
    tst.b   $ec9f.w                                     ; 12190 magia_em_curso
    beq.b   loc_121A4                                   ; 12194
    cmpi.b  #$2,$ec9f.w                                 ; 12196 magia_em_curso
    beq.b   loc_121A4                                   ; 1219C
    jmp     desenha_base_centro.l                       ; 1219E
loc_121A4:
    jsr     restaura_posicao.l                          ; 121A4 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 121AA
    movea.w $38(a6),a5                                  ; 121B0 registro_de_ia
    tst.b   $79(a6)                                     ; 121B4 golpe_recebido
    beq.b   loc_121D0                                   ; 121B8
    lea.l   tabela_de_reacoes_tyris_na_cauda(pc),a0     ; 121BA tabela_de_reacoes_tyris_na_cauda
    moveq   #$0,d0                                      ; 121BE
    move.b  $79(a6),d0                                  ; 121C0 golpe_recebido
    subq.w  #$1,d0                                      ; 121C4
    add.w   d0,d0                                       ; 121C6
    add.w   d0,d0                                       ; 121C8
    movea.l (a0,d0.w),a0                                ; 121CA
    jsr     (a0)                                        ; 121CE
loc_121D0:
    btst.b  #$3,$0.w(a6)                                ; 121D0 flags
    bne.b   loc_121F4                                   ; 121D6
    cmpi.b  #$13,$22(a6)                                ; 121D8 estado
    beq.b   loc_121F4                                   ; 121DE
    cmpi.w  #$1500,$54(a6)                              ; 121E0 altura_do_chao
    bcs.b   loc_121F4                                   ; 121E6
    cmpi.w  #$1400,$18(a6)                              ; 121E8 y
    bcs.b   loc_121F4                                   ; 121EE
    bsr.w   sub_1279E                                   ; 121F0
loc_121F4:
    move.b  $1e(a5),d6                                  ; 121F4
    move.b  $20(a5),d7                                  ; 121F8
    not.b   d7                                          ; 121FC
    and.b   d6,d7                                       ; 121FE
    lea.l   tabela_de_estados_tyris_na_cauda(pc),a0     ; 12200 tabela_de_estados_tyris_na_cauda
    moveq   #$0,d0                                      ; 12204
    move.b  $22(a6),d0                                  ; 12206 estado
    add.w   d0,d0                                       ; 1220A
    add.w   d0,d0                                       ; 1220C
    movea.l (a0,d0.w),a0                                ; 1220E
    jmp     (a0)                                        ; 12212

sub_12214:
    btst.b  #$0,d7                                      ; 12214
    beq.b   loc_12234                                   ; 12218
    btst.b  #$4,$58(a6)                                 ; 1221A colisao
    beq.b   loc_12234                                   ; 12220
    tst.b   $30(a5)                                     ; 12222
    beq.b   loc_12234                                   ; 12226
    tst.b   $ec9f.w                                     ; 12228 magia_em_curso
    bne.b   loc_12234                                   ; 1222C
    jmp     magia_tyris.l                               ; 1222E
loc_12234:
    move.w  #$1,ccr                                     ; 12234
    rts                                                 ; 12238
loc_1223A:
    move.b  #$2,$ec9f.w                                 ; 1223A magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 12240
    move.b  #$1f,$22(a6)                                ; 12246 estado
    lea.l   script_1299E(pc),a0                         ; 1224C script_1299E
    bra.w   loc_12630                                   ; 12250

tyris_na_cauda_estado_31:
    tst.b   $ec9f.w                                     ; 12254 magia_em_curso
    bne.w   loc_1280E                                   ; 12258
    clr.b   $30(a5)                                     ; 1225C
    bra.w   loc_12264                                   ; 12260
loc_12264:
    move.b  #$0,$22(a6)                                 ; 12264 estado
    lea.l   script_129E8(pc),a0                         ; 1226A script_129E8
    move.l  a0,$28(a6)                                  ; 1226E script
    clr.b   $23(a6)                                     ; 12272 passo_do_script
    move.b  #$1,$24(a6)                                 ; 12276 duracao_do_passo
    moveq   #$0,d0                                      ; 1227C
    move.w  d0,$40(a6)                                  ; 1227E vel_x
    move.w  d0,$44(a6)                                  ; 12282 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 12286 vel_z
    move.w  d0,$4a(a6)                                  ; 1228A alvo_vel_z
    moveq   #$0,d6                                      ; 1228E
    moveq   #$0,d7                                      ; 12290

tyris_na_cauda_estado_00:
    bsr.w   sub_12214                                   ; 12292
    bcc.w   loc_1223A                                   ; 12296
    btst.b  #$1,d7                                      ; 1229A
    bne.w   tyris_na_cauda_estado_29                    ; 1229E
    btst.b  #$2,d7                                      ; 122A2
    beq.b   loc_122B2                                   ; 122A6
    btst.b  #$4,$58(a6)                                 ; 122A8 colisao
    bne.w   loc_124F0                                   ; 122AE
loc_122B2:
    andi.w  #$f0,d6                                     ; 122B2
    bne.w   loc_122BE                                   ; 122B6
    bra.w   loc_1280E                                   ; 122BA
loc_122BE:
    move.b  #$1,$22(a6)                                 ; 122BE estado
    clr.b   $23(a6)                                     ; 122C4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 122C8 duracao_do_passo

tyris_na_cauda_estado_01:
    bsr.w   sub_12214                                   ; 122CE
    bcc.w   loc_1223A                                   ; 122D2
    tst.b   $2d(a5)                                     ; 122D6
    bne.w   loc_123D4                                   ; 122DA
    btst.b  #$1,d7                                      ; 122DE
    bne.w   tyris_na_cauda_estado_29                    ; 122E2
    btst.b  #$2,d7                                      ; 122E6
    beq.b   loc_122F6                                   ; 122EA
    btst.b  #$4,$58(a6)                                 ; 122EC colisao
    bne.w   loc_124F0                                   ; 122F2
loc_122F6:
    moveq   #$20,d0                                     ; 122F6
    move.w  d0,$42(a6)                                  ; 122F8 acel_x
    move.w  d0,$48(a6)                                  ; 122FC acel_z
    andi.w  #$f0,d6                                     ; 12300
    bne.b   loc_12330                                   ; 12304
    subq.b  #$1,$25(a6)                                 ; 12306
    beq.w   loc_12264                                   ; 1230A
    moveq   #$0,d0                                      ; 1230E
    move.w  d0,$44(a6)                                  ; 12310 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 12314 alvo_vel_z
    tst.w   $40(a6)                                     ; 12318 vel_x
    bne.w   loc_1280E                                   ; 1231C
    tst.w   $46(a6)                                     ; 12320 vel_z
    bne.w   loc_1280E                                   ; 12324
    addq.b  #$1,$24(a6)                                 ; 12328 duracao_do_passo
    bra.w   loc_1280E                                   ; 1232C
loc_12330:
    move.b  #$3c,$25(a6)                                ; 12330
    move.b  d6,d0                                       ; 12336
    andi.b  #$c0,d0                                     ; 12338
    beq.b   loc_12374                                   ; 1233C
    move.b  d6,d0                                       ; 1233E
    andi.b  #$30,d0                                     ; 12340
    beq.b   loc_12396                                   ; 12344
    moveq   #$16,d0                                     ; 12346
    move.w  d0,$42(a6)                                  ; 12348 acel_x
    move.w  d0,$48(a6)                                  ; 1234C acel_z
    move.w  #$fef0,$44(a6)                              ; 12350 alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 12356 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 1235C direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 12362
    bne.b   loc_123A6                                   ; 12366
    neg.w   $4a(a6)                                     ; 12368 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 1236C direcao(b7)/costas(b4)
    bra.b   loc_123A6                                   ; 12372
loc_12374:
    clr.w   $44(a6)                                     ; 12374 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 12378 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 1237E direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 12384
    bne.b   loc_123BC                                   ; 12388
    neg.w   $4a(a6)                                     ; 1238A alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 1238E direcao(b7)/costas(b4)
    bra.b   loc_123BC                                   ; 12394
loc_12396:
    bset.b  #$4,$c(a6)                                  ; 12396 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 1239C alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 123A0 alvo_vel_x
loc_123A6:
    bset.b  #$7,$c(a6)                                  ; 123A6 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 123AC
    bne.b   loc_123BC                                   ; 123B0
    neg.w   $44(a6)                                     ; 123B2 alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 123B6 direcao(b7)/costas(b4)
loc_123BC:
    lea.l   script_12A02(pc),a0                         ; 123BC script_12A02
    btst.b  #$4,$c(a6)                                  ; 123C0 direcao(b7)/costas(b4)
    bne.b   loc_123CC                                   ; 123C6
    lea.l   script_12A96(pc),a0                         ; 123C8 script_12A96
loc_123CC:
    move.l  a0,$28(a6)                                  ; 123CC script
    bra.w   loc_1280E                                   ; 123D0
loc_123D4:
    move.b  #$2,$22(a6)                                 ; 123D4 estado
    moveq   #$0,d0                                      ; 123DA
    move.w  d0,$46(a6)                                  ; 123DC vel_z
    move.w  d0,$4a(a6)                                  ; 123E0 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 123E4 passo_do_script
    move.b  #$1,$24(a6)                                 ; 123E8 duracao_do_passo
    lea.l   script_12B2A(pc),a0                         ; 123EE script_12B2A
    move.l  a0,$28(a6)                                  ; 123F2 script

tyris_na_cauda_estado_02:
    bsr.w   sub_12214                                   ; 123F6
    bcc.w   loc_1223A                                   ; 123FA
    btst.b  #$1,d7                                      ; 123FE
    bne.w   loc_12476                                   ; 12402
    btst.b  #$2,d7                                      ; 12406
    beq.b   loc_12428                                   ; 1240A
    btst.b  #$4,$58(a6)                                 ; 1240C colisao
    beq.b   loc_12428                                   ; 12412
    move.w  #$100,d0                                    ; 12414
    tst.w   $40(a6)                                     ; 12418 vel_x
    bpl.b   loc_12420                                   ; 1241C
    neg.w   d0                                          ; 1241E
loc_12420:
    move.w  d0,$40(a6)                                  ; 12420 vel_x
    bra.w   loc_124E8                                   ; 12424
loc_12428:
    move.b  $58(a6),d0                                  ; 12428 colisao
    andi.w  #$c0,d0                                     ; 1242C
    bne.w   loc_12264                                   ; 12430
    andi.w  #$f0,d6                                     ; 12434
    move.w  #$80,$42(a6)                                ; 12438 acel_x
    cmpi.w  #$80,d6                                     ; 1243E
    beq.b   loc_12466                                   ; 12442
    cmpi.w  #$40,d6                                     ; 12444
    beq.b   loc_12456                                   ; 12448
    lea.l   script_12A02(pc),a0                         ; 1244A script_12A02
    move.l  a0,$28(a6)                                  ; 1244E script
    bra.w   loc_122BE                                   ; 12452
loc_12456:
    bclr.b  #$7,$c(a6)                                  ; 12456 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 1245C alvo_vel_x
    bra.w   loc_1280E                                   ; 12462
loc_12466:
    bset.b  #$7,$c(a6)                                  ; 12466 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 1246C alvo_vel_x
    bra.w   loc_1280E                                   ; 12472
loc_12476:
    move.b  #$3,$22(a6)                                 ; 12476 estado
    move.w  #$fd00,$4c(a6)                              ; 1247C vel_y
    clr.b   $23(a6)                                     ; 12482 passo_do_script
    move.b  #$1,$24(a6)                                 ; 12486 duracao_do_passo
    lea.l   script_12BEE(pc),a0                         ; 1248C script_12BEE
    move.l  a0,$28(a6)                                  ; 12490 script
    bclr.b  #$4,$58(a6)                                 ; 12494 colisao
    clr.b   $25(a6)                                     ; 1249A

tyris_na_cauda_estado_03:
    btst.b  #$4,$58(a6)                                 ; 1249E colisao
    bne.b   loc_124D0                                   ; 124A4
    tst.b   $25(a6)                                     ; 124A6
    bne.b   loc_124C4                                   ; 124AA
    move.b  $58(a6),d0                                  ; 124AC colisao
    andi.w  #$c0,d0                                     ; 124B0
    bne.b   loc_124C4                                   ; 124B4
    moveq   #$1,d5                                      ; 124B6
    move.l  a5,-(a7)                                    ; 124B8
    moveq   #$0,d0                                      ; 124BA
    movea.l (a7)+,a5                                    ; 124BC
    tst.b   d0                                          ; 124BE
    beq.w   loc_1280E                                   ; 124C0
loc_124C4:
    clr.w   $40(a6)                                     ; 124C4 vel_x
    clr.w   $44(a6)                                     ; 124C8 alvo_vel_x
    bra.w   loc_1280E                                   ; 124CC
loc_124D0:
    move.b  #$80,d6                                     ; 124D0
    moveq   #$0,d7                                      ; 124D4
    btst.b  #$7,$c(a6)                                  ; 124D6 direcao(b7)/costas(b4)
    bne.w   loc_122BE                                   ; 124DC
    move.b  #$40,d6                                     ; 124E0
    bra.w   loc_122BE                                   ; 124E4
loc_124E8:
    move.b  #$5,$22(a6)                                 ; 124E8 estado
    bra.b   loc_124F6                                   ; 124EE
loc_124F0:
    move.b  #$4,$22(a6)                                 ; 124F0 estado
loc_124F6:
    lea.l   script_12C18(pc),a0                         ; 124F6 script_12C18
    move.l  a0,$28(a6)                                  ; 124FA script
    move.b  #$7,$24(a6)                                 ; 124FE duracao_do_passo
    moveq   #$0,d0                                      ; 12504
    move.b  d0,$23(a6)                                  ; 12506 passo_do_script
    move.w  d0,$40(a6)                                  ; 1250A vel_x
    move.w  d0,$42(a6)                                  ; 1250E acel_x
    move.w  d0,$44(a6)                                  ; 12512 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 12516 vel_z
    move.w  d0,$48(a6)                                  ; 1251A acel_z
    move.w  d0,$4a(a6)                                  ; 1251E alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 12522 colisao

tyris_na_cauda_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 12528 passo_do_script
    bcs.w   loc_1280E                                   ; 1252E
    bne.b   loc_1257E                                   ; 12532
    cmpi.b  #$1,$24(a6)                                 ; 12534 duracao_do_passo
    bne.w   loc_1280E                                   ; 1253A
    move.w  #$fa00,d0                                   ; 1253E
    cmpi.b  #$4,$22(a6)                                 ; 12542 estado
    beq.b   loc_1254E                                   ; 12548
    move.w  #$f800,d0                                   ; 1254A
loc_1254E:
    move.w  d0,$4c(a6)                                  ; 1254E vel_y
    andi.w  #$c0,d6                                     ; 12552
    beq.w   loc_1280E                                   ; 12556
    move.w  #$ff00,d1                                   ; 1255A
    bset.b  #$7,$c(a6)                                  ; 1255E direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 12564
    bne.b   loc_12572                                   ; 12568
    bclr.b  #$7,$c(a6)                                  ; 1256A direcao(b7)/costas(b4)
    neg.w   d1                                          ; 12570
loc_12572:
    move.w  d1,$40(a6)                                  ; 12572 vel_x
    move.w  d1,$44(a6)                                  ; 12576 alvo_vel_x
    bra.w   loc_1280E                                   ; 1257A
loc_1257E:
    btst.b  #$4,$58(a6)                                 ; 1257E colisao
    bne.b   loc_125D0                                   ; 12584
    move.b  #$ff,$24(a6)                                ; 12586 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1258C passo_do_script
    tst.b   $4c(a6)                                     ; 12592 vel_y
    bmi.b   loc_1259E                                   ; 12596
    move.b  #$3,$23(a6)                                 ; 12598 passo_do_script
loc_1259E:
    clr.w   $44(a6)                                     ; 1259E alvo_vel_x
    move.w  #$10,$42(a6)                                ; 125A2 acel_x
    andi.w  #$c0,d6                                     ; 125A8
    beq.w   loc_1280E                                   ; 125AC
    move.w  #$ff00,d1                                   ; 125B0
    bset.b  #$7,$c(a6)                                  ; 125B4 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 125BA
    bne.b   loc_125C8                                   ; 125BE
    bclr.b  #$7,$c(a6)                                  ; 125C0 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 125C6
loc_125C8:
    move.w  d1,$44(a6)                                  ; 125C8 alvo_vel_x
    bra.w   loc_1280E                                   ; 125CC
loc_125D0:
    cmpi.b  #$4,$23(a6)                                 ; 125D0 passo_do_script
    beq.b   loc_12600                                   ; 125D6
    move.b  #$4,$22(a6)                                 ; 125D8 estado
    lea.l   script_12C18(pc),a0                         ; 125DE script_12C18
    move.l  a0,$28(a6)                                  ; 125E2 script
    move.b  #$4,$23(a6)                                 ; 125E6 passo_do_script
    move.b  #$7,$24(a6)                                 ; 125EC duracao_do_passo
    moveq   #$0,d0                                      ; 125F2
    move.w  d0,$40(a6)                                  ; 125F4 vel_x
    move.w  d0,$42(a6)                                  ; 125F8 acel_x
    move.w  d0,$44(a6)                                  ; 125FC alvo_vel_x
loc_12600:
    cmpi.b  #$1,$24(a6)                                 ; 12600 duracao_do_passo
    beq.w   loc_12264                                   ; 12606
    bra.w   loc_1280E                                   ; 1260A

tyris_na_cauda_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_tyris_na_cauda(pc),a1; 1260E tabela_de_alcance_dos_golpes_tyris_na_cauda
    jsr     jogador_escolhe_ataque.l                    ; 12612 Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_tyris_na_cauda(pc),a0      ; 12618 tabela_de_golpes_tyris_na_cauda
    add.w   d3,d3                                       ; 1261C
    add.w   d3,d3                                       ; 1261E
    movea.l (a0,d3.w),a0                                ; 12620
    jmp     (a0)                                        ; 12624

tyris_na_cauda_golpe_0:
    move.b  #$16,$22(a6)                                ; 12626 estado
    lea.l   script_12B74(pc),a0                         ; 1262C script_12B74
loc_12630:
    move.l  a0,$28(a6)                                  ; 12630 script
    move.b  #$1,$24(a6)                                 ; 12634 duracao_do_passo
    moveq   #$0,d0                                      ; 1263A
    move.b  d0,$23(a6)                                  ; 1263C passo_do_script
    move.w  d0,$40(a6)                                  ; 12640 vel_x
    move.w  d0,$42(a6)                                  ; 12644 acel_x
    move.w  d0,$44(a6)                                  ; 12648 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1264C vel_z
    move.w  d0,$48(a6)                                  ; 12650 acel_z
    move.w  d0,$4a(a6)                                  ; 12654 alvo_vel_z
    moveq   #-$5e,d0                                    ; 12658
    jsr     toca_som.l                                  ; 1265A Poe o comando D0 na fila $EC40.

tyris_na_cauda_estado_20:
    tst.b   $23(a6)                                     ; 12660 passo_do_script
    bne.b   loc_126A0                                   ; 12664
    cmpi.b  #$2,$24(a6)                                 ; 12666 duracao_do_passo
    bcs.w   loc_1280E                                   ; 1266C
    beq.w   loc_12264                                   ; 12670
    bsr.w   sub_12214                                   ; 12674
    bcc.w   loc_1223A                                   ; 12678
    btst.b  #$1,d7                                      ; 1267C
    bne.w   tyris_na_cauda_estado_29                    ; 12680
    btst.b  #$2,d7                                      ; 12684
    beq.b   loc_12694                                   ; 12688
    btst.b  #$4,$58(a6)                                 ; 1268A colisao
    bne.w   loc_124F0                                   ; 12690
loc_12694:
    andi.w  #$f0,d6                                     ; 12694
    bne.w   loc_122BE                                   ; 12698
    bra.w   loc_1280E                                   ; 1269C
loc_126A0:
    cmpi.b  #$6,$23(a6)                                 ; 126A0 passo_do_script
    bne.w   loc_1280E                                   ; 126A6
    cmpi.b  #$2,$24(a6)                                 ; 126AA duracao_do_passo
    bcc.w   loc_1280E                                   ; 126B0
    bchg.b  #$7,$c(a6)                                  ; 126B4 direcao(b7)/costas(b4)
    bra.w   loc_1280E                                   ; 126BA

sub_126BE:
    move.b  #$b,$22(a6)                                 ; 126BE estado
    lea.l   script_12D2C(pc),a0                         ; 126C4 script_12D2C
    move.b  #$ff,$79(a6)                                ; 126C8 golpe_recebido
    clr.b   $7a(a6)                                     ; 126CE
    bra.b   loc_126F8                                   ; 126D2

tyris_na_cauda_reacao_00:
    moveq   #-$6b,d0                                    ; 126D4
    jsr     toca_som.l                                  ; 126D6 Poe o comando D0 na fila $EC40.
    jsr     sub_2B1B0.l                                 ; 126DC
    jmp     sub_10C32.l                                 ; 126E2
    move.b  #$6,$22(a6)                                 ; 126E8 estado
    lea.l   script_12CC2(pc),a0                         ; 126EE script_12CC2
    move.b  #$ff,$79(a6)                                ; 126F2 golpe_recebido
loc_126F8:
    move.b  $79(a6),$7b(a6)                             ; 126F8 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 126FE golpe_recebido
    move.l  a0,$28(a6)                                  ; 12702 script
    clr.b   $23(a6)                                     ; 12706 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1270A duracao_do_passo
    moveq   #$0,d0                                      ; 12710
    move.w  d0,$40(a6)                                  ; 12712 vel_x
    move.w  d0,$44(a6)                                  ; 12716 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1271A vel_z
    move.w  d0,$4a(a6)                                  ; 1271E alvo_vel_z
    move.b  $7a(a6),d0                                  ; 12722
    jmp     desconta_energia.l                          ; 12726

tyris_na_cauda_estado_06:
    tst.b   $23(a6)                                     ; 1272C passo_do_script
    bne.w   loc_1280E                                   ; 12730
    cmpi.b  #$2,$24(a6)                                 ; 12734 duracao_do_passo
    bne.w   loc_1280E                                   ; 1273A
    clr.b   $7b(a6)                                     ; 1273E vulnerabilidade
    bra.w   loc_12264                                   ; 12742
    tst.b   $70(a6)                                     ; 12746 energia
    beq.w   sub_1279E                                   ; 1274A
    move.b  #$ff,$7b(a6)                                ; 1274E vulnerabilidade
    clr.b   $79(a6)                                     ; 12754 golpe_recebido
    move.b  #$12,$22(a6)                                ; 12758 estado
    lea.l   script_12D76(pc),a0                         ; 1275E script_12D76
    move.l  a0,$28(a6)                                  ; 12762 script
    clr.b   $23(a6)                                     ; 12766 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1276A duracao_do_passo
    moveq   #$0,d0                                      ; 12770
    move.w  d0,$40(a6)                                  ; 12772 vel_x
    move.w  d0,$44(a6)                                  ; 12776 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1277A vel_z
    move.w  d0,$4a(a6)                                  ; 1277E alvo_vel_z
    rts                                                 ; 12782

tyris_na_cauda_estado_18:
    tst.b   $23(a6)                                     ; 12784 passo_do_script
    bne.w   loc_1280E                                   ; 12788
    cmpi.b  #$2,$24(a6)                                 ; 1278C duracao_do_passo
    bne.w   loc_1280E                                   ; 12792
    clr.b   $7b(a6)                                     ; 12796 vulnerabilidade
    bra.w   loc_12264                                   ; 1279A

sub_1279E:
    jsr     sub_0A824.l                                 ; 1279E
    clr.b   $70(a6)                                     ; 127A4 energia
    move.b  #$ff,$7b(a6)                                ; 127A8 vulnerabilidade
    clr.b   $79(a6)                                     ; 127AE golpe_recebido
    move.b  #$13,$22(a6)                                ; 127B2 estado
    lea.l   script_12D76(pc),a0                         ; 127B8 script_12D76
    move.l  a0,$28(a6)                                  ; 127BC script
    clr.b   $23(a6)                                     ; 127C0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 127C4 duracao_do_passo
    moveq   #$0,d0                                      ; 127CA
    move.w  d0,$40(a6)                                  ; 127CC vel_x
    move.w  d0,$44(a6)                                  ; 127D0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 127D4 vel_z
    move.w  d0,$4a(a6)                                  ; 127D8 alvo_vel_z
    rts                                                 ; 127DC

tyris_na_cauda_estado_19:
    tst.b   $23(a6)                                     ; 127DE passo_do_script
    bne.w   loc_1280E                                   ; 127E2
    cmpi.b  #$2,$24(a6)                                 ; 127E6 duracao_do_passo
    bne.w   loc_1280E                                   ; 127EC
    jsr     libera_paleta.l                             ; 127F0 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 127F6 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 127FA
    bset.b  #$5,(a0)                                    ; 127FE
    jsr     oculta_sprite.l                             ; 12802 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 12808 flags
    rts                                                 ; 1280C
loc_1280E:
    jsr     acelera_x.l                                 ; 1280E Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 12814 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1281A Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 12820 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 12826
    jsr     colisao_cenario.l                           ; 1282C Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 12832 Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 12838 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 1283E
    beq.b   loc_12850                                   ; 12840
    cmpi.b  #$3,$22(a6)                                 ; 12842 estado
    bne.b   loc_12850                                   ; 12848
    move.b  #$1,$25(a6)                                 ; 1284A
loc_12850:
    jmp     desenha_base_centro.l                       ; 12850
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 12856
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 12866
tabela_de_estados_tyris_na_cauda:
    dc.l    tyris_na_cauda_estado_00
    dc.l    tyris_na_cauda_estado_01
    dc.l    tyris_na_cauda_estado_02
    dc.l    tyris_na_cauda_estado_03
    dc.l    tyris_na_cauda_estado_04
    dc.l    tyris_na_cauda_estado_04
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_06
    dc.l    tyris_na_cauda_estado_18
    dc.l    tyris_na_cauda_estado_19
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_20
    dc.l    tyris_na_cauda_estado_29
    dc.l    tyris_na_cauda_estado_29
    dc.l    tyris_na_cauda_estado_31
tabela_de_reacoes_tyris_na_cauda:
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
    dc.l    tyris_na_cauda_reacao_00
tabela_de_alcance_dos_golpes_tyris_na_cauda:
    dc.w    $0001,$2B74,$0001,$2B74,$0001,$2B74,$0001,$2B74; 1291E
    dc.w    $0001,$2B74,$0001,$2B74,$0001,$2B74         ; 1292E
tabela_de_golpes_tyris_na_cauda:
    dc.l    tyris_na_cauda_golpe_0
    dc.l    tyris_na_cauda_golpe_0
    dc.l    tyris_na_cauda_golpe_0
    dc.l    tyris_na_cauda_golpe_0
    dc.l    tyris_na_cauda_golpe_0
    dc.l    tyris_na_cauda_golpe_0
    dc.l    tyris_na_cauda_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 12956
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 12966
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 12976
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 12986
    dc.w    $0000,$00FF,$0000,$0000                     ; 12996
script_1299E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.b    $06,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 6 dx -4 dy 0 quadro 203
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.w    $8342,$FA00,$8341,$0000,$8342,$FA00,$8342,$FA00; 129D0
    dc.w    $0000,$00FF,$0000,$0000                     ; 129E0
script_129E8:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 1 dx -8 dy 0 quadro 191
    dc.w    $8186,$10F0,$0000,$00FF,$0000,$0000         ; 129F6
script_12A02:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.w    $8184,$0CF2,$8184,$0AF4,$8184,$0AF7,$8184,$0AF9; 12A34
    dc.w    $0000,$00FF,$0000,$0000                     ; 12A44
script_12A4C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.w    $8184,$0AF9,$8184,$0AF7,$8184,$0AF4,$8184,$0CF2; 12A7E
    dc.w    $0000,$00FF,$0000,$0000                     ; 12A8E
script_12A96:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.w    $8185,$09F0,$8185,$0BF0,$8185,$08EF,$8185,$0AF0; 12AC8
    dc.w    $0000,$00FF,$0000,$0000                     ; 12AD8
script_12AE0:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.w    $8185,$0AF0,$8185,$08EF,$8185,$0BF0,$8185,$09F0; 12B12
    dc.w    $0000,$00FF,$0000,$0000                     ; 12B22
script_12B2A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $8186,$10F0,$8186,$0FF0,$8186,$0EF0,$8186,$0FF0; 12B5C
    dc.w    $0508,$0005,$F828,$F8FE                     ; 12B6C
script_12B74:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $04,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 4 dx 8 dy 0 quadro 191
    dc.w    $8186,$10F0,$8185,$12F0,$0185,$03F0,$0186,$F0F0; 12BCA
    dc.w    $0186,$E4F0,$0186,$E4F0,$0186,$F0F0,$0504,$0000; 12BDA
    dc.w    $102E,$E0F8                                 ; 12BEA
script_12BEE:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA     ; dur 255 dx -20 dy 0 quadro 202
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8     ; dur 8 dx 0 dy 12 quadro 200
    dc.w    $8186,$17FC,$8187,$02EE,$0000,$00FF,$0000,$0000; 12C08
script_12C18:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $8187,$02EE,$8187,$02EE,$8187,$FCE3,$8187,$FCE3; 12C56
    dc.w    $8187,$02EE,$0401,$0000,$000C,$F40C,$B8F4,$00C8; 12C66
    dc.w    $0201,$0000,$000C,$F40C,$B8F4,$00C8,$3C01,$0000; 12C76
    dc.w    $000C,$F40C,$B8F4,$00C8,$3C01,$FFEC,$0000,$0820; 12C86
    dc.w    $C400,$00CA,$0801,$0000,$000C,$F40C,$B8F4,$00C8; 12C96
    dc.w    $8188,$02F2,$8188,$02F2,$8188,$02F2,$8189,$17FC; 12CA6
    dc.w    $8188,$02F2,$0000,$00FF,$0000,$0000         ; 12CB6
script_12CC2:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 30 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 4 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 4 dx -8 dy 0 quadro 192
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 4 dx -8 dy 0 quadro 193
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 8 dx -8 dy 0 quadro 193
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 12 dx -8 dy 0 quadro 192
    dc.w    $8000,$0000,$8186,$0FF3,$8000,$0FF0,$8000,$0FF0; 12D0C
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 12D1C
script_12D2C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 10 dx -10 dy 6 quadro 181
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.w    $8184,$08F1,$8189,$0000,$8188,$0B00,$8186,$0C00; 12D5E
    dc.w    $0000,$00FF,$0000,$0000                     ; 12D6E
script_12D76:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.w    $FFFF,$4E71,$4E71                           ; 12D84

sub_12D8A:
    lea.l   sub_12DDC(pc),a0                            ; 12D8A
    move.l  a0,$2(a6)                                   ; 12D8E manipulador
    move.w  #$f40c,$52(a6)                              ; 12D92
    move.b  #$43,$b(a6)                                 ; 12D98 paleta
    move.b  #$1,$24(a6)                                 ; 12D9E duracao_do_passo
    move.b  #$10,$73(a6)                                ; 12DA4 golpes_que_da
    move.b  #$30,$72(a6)                                ; 12DAA golpes_que_recebe
    bsr.w   sub_13304                                   ; 12DB0
    jsr     libera_paleta.l                             ; 12DB4 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 12DBA Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 12DC0
    lea.l   $80(a6),a6                                  ; 12DC2 objeto_acoplado
    jsr     libera_paleta.l                             ; 12DC6 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 12DCC Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 12DD2
    moveq   #$14,d0                                     ; 12DD4
    jmp     monta_cavaleiro.l                           ; 12DD6

sub_12DDC:
    tst.b   $ec9f.w                                     ; 12DDC magia_em_curso
    beq.b   loc_12DF0                                   ; 12DE0
    cmpi.b  #$2,$ec9f.w                                 ; 12DE2 magia_em_curso
    beq.b   loc_12DF0                                   ; 12DE8
    jmp     desenha_base_centro.l                       ; 12DEA
loc_12DF0:
    jsr     restaura_posicao.l                          ; 12DF0 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 12DF6
    movea.w $38(a6),a5                                  ; 12DFC registro_de_ia
    tst.b   $79(a6)                                     ; 12E00 golpe_recebido
    beq.b   loc_12E1C                                   ; 12E04
    lea.l   tabela_de_reacoes_tyris_no_azul(pc),a0      ; 12E06 tabela_de_reacoes_tyris_no_azul
    moveq   #$0,d0                                      ; 12E0A
    move.b  $79(a6),d0                                  ; 12E0C golpe_recebido
    subq.w  #$1,d0                                      ; 12E10
    add.w   d0,d0                                       ; 12E12
    add.w   d0,d0                                       ; 12E14
    movea.l (a0,d0.w),a0                                ; 12E16
    jsr     (a0)                                        ; 12E1A
loc_12E1C:
    btst.b  #$3,$0.w(a6)                                ; 12E1C flags
    bne.b   loc_12E40                                   ; 12E22
    cmpi.b  #$13,$22(a6)                                ; 12E24 estado
    beq.b   loc_12E40                                   ; 12E2A
    cmpi.w  #$1500,$54(a6)                              ; 12E2C altura_do_chao
    bcs.b   loc_12E40                                   ; 12E32
    cmpi.w  #$1400,$18(a6)                              ; 12E34 y
    bcs.b   loc_12E40                                   ; 12E3A
    bsr.w   sub_133E4                                   ; 12E3C
loc_12E40:
    move.b  $1e(a5),d6                                  ; 12E40
    move.b  $20(a5),d7                                  ; 12E44
    not.b   d7                                          ; 12E48
    and.b   d6,d7                                       ; 12E4A
    lea.l   tabela_de_estados_tyris_no_azul(pc),a0      ; 12E4C tabela_de_estados_tyris_no_azul
    moveq   #$0,d0                                      ; 12E50
    move.b  $22(a6),d0                                  ; 12E52 estado
    add.w   d0,d0                                       ; 12E56
    add.w   d0,d0                                       ; 12E58
    movea.l (a0,d0.w),a0                                ; 12E5A
    jmp     (a0)                                        ; 12E5E

sub_12E60:
    btst.b  #$0,d7                                      ; 12E60
    beq.b   loc_12E80                                   ; 12E64
    btst.b  #$4,$58(a6)                                 ; 12E66 colisao
    beq.b   loc_12E80                                   ; 12E6C
    tst.b   $30(a5)                                     ; 12E6E
    beq.b   loc_12E80                                   ; 12E72
    tst.b   $ec9f.w                                     ; 12E74 magia_em_curso
    bne.b   loc_12E80                                   ; 12E78
    jmp     magia_tyris.l                               ; 12E7A
loc_12E80:
    move.w  #$1,ccr                                     ; 12E80
    rts                                                 ; 12E84
loc_12E86:
    move.b  #$2,$ec9f.w                                 ; 12E86 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 12E8C
    move.b  #$1f,$22(a6)                                ; 12E92 estado
    lea.l   script_135E4(pc),a0                         ; 12E98 script_135E4
    bra.w   loc_1327C                                   ; 12E9C

tyris_no_azul_estado_31:
    tst.b   $ec9f.w                                     ; 12EA0 magia_em_curso
    bne.w   loc_13454                                   ; 12EA4
    clr.b   $30(a5)                                     ; 12EA8
    bra.w   loc_12EB0                                   ; 12EAC
loc_12EB0:
    move.b  #$0,$22(a6)                                 ; 12EB0 estado
    lea.l   script_1362E(pc),a0                         ; 12EB6 script_1362E
    move.l  a0,$28(a6)                                  ; 12EBA script
    clr.b   $23(a6)                                     ; 12EBE passo_do_script
    move.b  #$1,$24(a6)                                 ; 12EC2 duracao_do_passo
    moveq   #$0,d0                                      ; 12EC8
    move.w  d0,$40(a6)                                  ; 12ECA vel_x
    move.w  d0,$44(a6)                                  ; 12ECE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 12ED2 vel_z
    move.w  d0,$4a(a6)                                  ; 12ED6 alvo_vel_z
    moveq   #$0,d6                                      ; 12EDA
    moveq   #$0,d7                                      ; 12EDC

tyris_no_azul_estado_00:
    bsr.w   sub_12E60                                   ; 12EDE
    bcc.w   loc_12E86                                   ; 12EE2
    btst.b  #$1,d7                                      ; 12EE6
    bne.w   tyris_no_azul_estado_29                     ; 12EEA
    btst.b  #$2,d7                                      ; 12EEE
    beq.b   loc_12EFE                                   ; 12EF2
    btst.b  #$4,$58(a6)                                 ; 12EF4 colisao
    bne.w   loc_1313C                                   ; 12EFA
loc_12EFE:
    andi.w  #$f0,d6                                     ; 12EFE
    bne.w   loc_12F0A                                   ; 12F02
    bra.w   loc_13454                                   ; 12F06
loc_12F0A:
    move.b  #$1,$22(a6)                                 ; 12F0A estado
    clr.b   $23(a6)                                     ; 12F10 passo_do_script
    move.b  #$1,$24(a6)                                 ; 12F14 duracao_do_passo

tyris_no_azul_estado_01:
    bsr.w   sub_12E60                                   ; 12F1A
    bcc.w   loc_12E86                                   ; 12F1E
    tst.b   $2d(a5)                                     ; 12F22
    bne.w   loc_13020                                   ; 12F26
    btst.b  #$1,d7                                      ; 12F2A
    bne.w   tyris_no_azul_estado_29                     ; 12F2E
    btst.b  #$2,d7                                      ; 12F32
    beq.b   loc_12F42                                   ; 12F36
    btst.b  #$4,$58(a6)                                 ; 12F38 colisao
    bne.w   loc_1313C                                   ; 12F3E
loc_12F42:
    moveq   #$20,d0                                     ; 12F42
    move.w  d0,$42(a6)                                  ; 12F44 acel_x
    move.w  d0,$48(a6)                                  ; 12F48 acel_z
    andi.w  #$f0,d6                                     ; 12F4C
    bne.b   loc_12F7C                                   ; 12F50
    subq.b  #$1,$25(a6)                                 ; 12F52
    beq.w   loc_12EB0                                   ; 12F56
    moveq   #$0,d0                                      ; 12F5A
    move.w  d0,$44(a6)                                  ; 12F5C alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 12F60 alvo_vel_z
    tst.w   $40(a6)                                     ; 12F64 vel_x
    bne.w   loc_13454                                   ; 12F68
    tst.w   $46(a6)                                     ; 12F6C vel_z
    bne.w   loc_13454                                   ; 12F70
    addq.b  #$1,$24(a6)                                 ; 12F74 duracao_do_passo
    bra.w   loc_13454                                   ; 12F78
loc_12F7C:
    move.b  #$3c,$25(a6)                                ; 12F7C
    move.b  d6,d0                                       ; 12F82
    andi.b  #$c0,d0                                     ; 12F84
    beq.b   loc_12FC0                                   ; 12F88
    move.b  d6,d0                                       ; 12F8A
    andi.b  #$30,d0                                     ; 12F8C
    beq.b   loc_12FE2                                   ; 12F90
    moveq   #$16,d0                                     ; 12F92
    move.w  d0,$42(a6)                                  ; 12F94 acel_x
    move.w  d0,$48(a6)                                  ; 12F98 acel_z
    move.w  #$fef0,$44(a6)                              ; 12F9C alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 12FA2 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 12FA8 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 12FAE
    bne.b   loc_12FF2                                   ; 12FB2
    neg.w   $4a(a6)                                     ; 12FB4 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 12FB8 direcao(b7)/costas(b4)
    bra.b   loc_12FF2                                   ; 12FBE
loc_12FC0:
    clr.w   $44(a6)                                     ; 12FC0 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 12FC4 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 12FCA direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 12FD0
    bne.b   loc_13008                                   ; 12FD4
    neg.w   $4a(a6)                                     ; 12FD6 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 12FDA direcao(b7)/costas(b4)
    bra.b   loc_13008                                   ; 12FE0
loc_12FE2:
    bset.b  #$4,$c(a6)                                  ; 12FE2 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 12FE8 alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 12FEC alvo_vel_x
loc_12FF2:
    bset.b  #$7,$c(a6)                                  ; 12FF2 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 12FF8
    bne.b   loc_13008                                   ; 12FFC
    neg.w   $44(a6)                                     ; 12FFE alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 13002 direcao(b7)/costas(b4)
loc_13008:
    lea.l   script_13648(pc),a0                         ; 13008 script_13648
    btst.b  #$4,$c(a6)                                  ; 1300C direcao(b7)/costas(b4)
    bne.b   loc_13018                                   ; 13012
    lea.l   script_13692(pc),a0                         ; 13014 script_13692
loc_13018:
    move.l  a0,$28(a6)                                  ; 13018 script
    bra.w   loc_13454                                   ; 1301C
loc_13020:
    move.b  #$2,$22(a6)                                 ; 13020 estado
    moveq   #$0,d0                                      ; 13026
    move.w  d0,$46(a6)                                  ; 13028 vel_z
    move.w  d0,$4a(a6)                                  ; 1302C alvo_vel_z
    move.b  d0,$23(a6)                                  ; 13030 passo_do_script
    move.b  #$1,$24(a6)                                 ; 13034 duracao_do_passo
    lea.l   script_136DC(pc),a0                         ; 1303A script_136DC
    move.l  a0,$28(a6)                                  ; 1303E script

tyris_no_azul_estado_02:
    bsr.w   sub_12E60                                   ; 13042
    bcc.w   loc_12E86                                   ; 13046
    btst.b  #$1,d7                                      ; 1304A
    bne.w   loc_130C2                                   ; 1304E
    btst.b  #$2,d7                                      ; 13052
    beq.b   loc_13074                                   ; 13056
    btst.b  #$4,$58(a6)                                 ; 13058 colisao
    beq.b   loc_13074                                   ; 1305E
    move.w  #$100,d0                                    ; 13060
    tst.w   $40(a6)                                     ; 13064 vel_x
    bpl.b   loc_1306C                                   ; 13068
    neg.w   d0                                          ; 1306A
loc_1306C:
    move.w  d0,$40(a6)                                  ; 1306C vel_x
    bra.w   loc_13134                                   ; 13070
loc_13074:
    move.b  $58(a6),d0                                  ; 13074 colisao
    andi.w  #$c0,d0                                     ; 13078
    bne.w   loc_12EB0                                   ; 1307C
    andi.w  #$f0,d6                                     ; 13080
    move.w  #$80,$42(a6)                                ; 13084 acel_x
    cmpi.w  #$80,d6                                     ; 1308A
    beq.b   loc_130B2                                   ; 1308E
    cmpi.w  #$40,d6                                     ; 13090
    beq.b   loc_130A2                                   ; 13094
    lea.l   script_13648(pc),a0                         ; 13096 script_13648
    move.l  a0,$28(a6)                                  ; 1309A script
    bra.w   loc_12F0A                                   ; 1309E
loc_130A2:
    bclr.b  #$7,$c(a6)                                  ; 130A2 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 130A8 alvo_vel_x
    bra.w   loc_13454                                   ; 130AE
loc_130B2:
    bset.b  #$7,$c(a6)                                  ; 130B2 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 130B8 alvo_vel_x
    bra.w   loc_13454                                   ; 130BE
loc_130C2:
    move.b  #$3,$22(a6)                                 ; 130C2 estado
    move.w  #$fd00,$4c(a6)                              ; 130C8 vel_y
    clr.b   $23(a6)                                     ; 130CE passo_do_script
    move.b  #$1,$24(a6)                                 ; 130D2 duracao_do_passo
    lea.l   script_137A0(pc),a0                         ; 130D8 script_137A0
    move.l  a0,$28(a6)                                  ; 130DC script
    bclr.b  #$4,$58(a6)                                 ; 130E0 colisao
    clr.b   $25(a6)                                     ; 130E6

tyris_no_azul_estado_03:
    btst.b  #$4,$58(a6)                                 ; 130EA colisao
    bne.b   loc_1311C                                   ; 130F0
    tst.b   $25(a6)                                     ; 130F2
    bne.b   loc_13110                                   ; 130F6
    move.b  $58(a6),d0                                  ; 130F8 colisao
    andi.w  #$c0,d0                                     ; 130FC
    bne.b   loc_13110                                   ; 13100
    moveq   #$1,d5                                      ; 13102
    move.l  a5,-(a7)                                    ; 13104
    moveq   #$0,d0                                      ; 13106
    movea.l (a7)+,a5                                    ; 13108
    tst.b   d0                                          ; 1310A
    beq.w   loc_13454                                   ; 1310C
loc_13110:
    clr.w   $40(a6)                                     ; 13110 vel_x
    clr.w   $44(a6)                                     ; 13114 alvo_vel_x
    bra.w   loc_13454                                   ; 13118
loc_1311C:
    move.b  #$80,d6                                     ; 1311C
    moveq   #$0,d7                                      ; 13120
    btst.b  #$7,$c(a6)                                  ; 13122 direcao(b7)/costas(b4)
    bne.w   loc_12F0A                                   ; 13128
    move.b  #$40,d6                                     ; 1312C
    bra.w   loc_12F0A                                   ; 13130
loc_13134:
    move.b  #$5,$22(a6)                                 ; 13134 estado
    bra.b   loc_13142                                   ; 1313A
loc_1313C:
    move.b  #$4,$22(a6)                                 ; 1313C estado
loc_13142:
    lea.l   script_137BA(pc),a0                         ; 13142 script_137BA
    move.l  a0,$28(a6)                                  ; 13146 script
    move.b  #$7,$24(a6)                                 ; 1314A duracao_do_passo
    moveq   #$0,d0                                      ; 13150
    move.b  d0,$23(a6)                                  ; 13152 passo_do_script
    move.w  d0,$40(a6)                                  ; 13156 vel_x
    move.w  d0,$42(a6)                                  ; 1315A acel_x
    move.w  d0,$44(a6)                                  ; 1315E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13162 vel_z
    move.w  d0,$48(a6)                                  ; 13166 acel_z
    move.w  d0,$4a(a6)                                  ; 1316A alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 1316E colisao

tyris_no_azul_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 13174 passo_do_script
    bcs.w   loc_13454                                   ; 1317A
    bne.b   loc_131CA                                   ; 1317E
    cmpi.b  #$1,$24(a6)                                 ; 13180 duracao_do_passo
    bne.w   loc_13454                                   ; 13186
    move.w  #$fa00,d0                                   ; 1318A
    cmpi.b  #$4,$22(a6)                                 ; 1318E estado
    beq.b   loc_1319A                                   ; 13194
    move.w  #$f800,d0                                   ; 13196
loc_1319A:
    move.w  d0,$4c(a6)                                  ; 1319A vel_y
    andi.w  #$c0,d6                                     ; 1319E
    beq.w   loc_13454                                   ; 131A2
    move.w  #$ff00,d1                                   ; 131A6
    bset.b  #$7,$c(a6)                                  ; 131AA direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 131B0
    bne.b   loc_131BE                                   ; 131B4
    bclr.b  #$7,$c(a6)                                  ; 131B6 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 131BC
loc_131BE:
    move.w  d1,$40(a6)                                  ; 131BE vel_x
    move.w  d1,$44(a6)                                  ; 131C2 alvo_vel_x
    bra.w   loc_13454                                   ; 131C6
loc_131CA:
    btst.b  #$4,$58(a6)                                 ; 131CA colisao
    bne.b   loc_1321C                                   ; 131D0
    move.b  #$ff,$24(a6)                                ; 131D2 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 131D8 passo_do_script
    tst.b   $4c(a6)                                     ; 131DE vel_y
    bmi.b   loc_131EA                                   ; 131E2
    move.b  #$3,$23(a6)                                 ; 131E4 passo_do_script
loc_131EA:
    clr.w   $44(a6)                                     ; 131EA alvo_vel_x
    move.w  #$10,$42(a6)                                ; 131EE acel_x
    andi.w  #$c0,d6                                     ; 131F4
    beq.w   loc_13454                                   ; 131F8
    move.w  #$ff00,d1                                   ; 131FC
    bset.b  #$7,$c(a6)                                  ; 13200 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 13206
    bne.b   loc_13214                                   ; 1320A
    bclr.b  #$7,$c(a6)                                  ; 1320C direcao(b7)/costas(b4)
    neg.w   d1                                          ; 13212
loc_13214:
    move.w  d1,$44(a6)                                  ; 13214 alvo_vel_x
    bra.w   loc_13454                                   ; 13218
loc_1321C:
    cmpi.b  #$4,$23(a6)                                 ; 1321C passo_do_script
    beq.b   loc_1324C                                   ; 13222
    move.b  #$4,$22(a6)                                 ; 13224 estado
    lea.l   script_137BA(pc),a0                         ; 1322A script_137BA
    move.l  a0,$28(a6)                                  ; 1322E script
    move.b  #$4,$23(a6)                                 ; 13232 passo_do_script
    move.b  #$7,$24(a6)                                 ; 13238 duracao_do_passo
    moveq   #$0,d0                                      ; 1323E
    move.w  d0,$40(a6)                                  ; 13240 vel_x
    move.w  d0,$42(a6)                                  ; 13244 acel_x
    move.w  d0,$44(a6)                                  ; 13248 alvo_vel_x
loc_1324C:
    cmpi.b  #$1,$24(a6)                                 ; 1324C duracao_do_passo
    beq.w   loc_12EB0                                   ; 13252
    bra.w   loc_13454                                   ; 13256

tyris_no_azul_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_tyris_no_azul(pc),a1; 1325A tabela_de_alcance_dos_golpes_tyris_no_azul
    jsr     jogador_escolhe_ataque.l                    ; 1325E Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_tyris_no_azul(pc),a0       ; 13264 tabela_de_golpes_tyris_no_azul
    add.w   d3,d3                                       ; 13268
    add.w   d3,d3                                       ; 1326A
    movea.l (a0,d3.w),a0                                ; 1326C
    jmp     (a0)                                        ; 13270

tyris_no_azul_golpe_0:
    move.b  #$16,$22(a6)                                ; 13272 estado
    lea.l   script_13726(pc),a0                         ; 13278 script_13726
loc_1327C:
    move.l  a0,$28(a6)                                  ; 1327C script
    move.b  #$1,$24(a6)                                 ; 13280 duracao_do_passo
    moveq   #$0,d0                                      ; 13286
    move.b  d0,$23(a6)                                  ; 13288 passo_do_script
    move.w  d0,$40(a6)                                  ; 1328C vel_x
    move.w  d0,$42(a6)                                  ; 13290 acel_x
    move.w  d0,$44(a6)                                  ; 13294 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13298 vel_z
    move.w  d0,$48(a6)                                  ; 1329C acel_z
    move.w  d0,$4a(a6)                                  ; 132A0 alvo_vel_z

tyris_no_azul_estado_20:
    tst.b   $23(a6)                                     ; 132A4 passo_do_script
    bne.w   loc_132E6                                   ; 132A8
    cmpi.b  #$2,$24(a6)                                 ; 132AC duracao_do_passo
    bcs.w   loc_13454                                   ; 132B2
    beq.w   loc_12EB0                                   ; 132B6
    bsr.w   sub_12E60                                   ; 132BA
    bcc.w   loc_12E86                                   ; 132BE
    btst.b  #$1,d7                                      ; 132C2
    bne.w   tyris_no_azul_estado_29                     ; 132C6
    btst.b  #$2,d7                                      ; 132CA
    beq.b   loc_132DA                                   ; 132CE
    btst.b  #$4,$58(a6)                                 ; 132D0 colisao
    bne.w   loc_1313C                                   ; 132D6
loc_132DA:
    andi.w  #$f0,d6                                     ; 132DA
    bne.w   loc_12F0A                                   ; 132DE
    bra.w   loc_13454                                   ; 132E2
loc_132E6:
    cmpi.b  #$3,$23(a6)                                 ; 132E6 passo_do_script
    bne.w   loc_13454                                   ; 132EC
    cmpi.b  #$1,$24(a6)                                 ; 132F0 duracao_do_passo
    bne.w   loc_13454                                   ; 132F6
    jsr     sub_2EC90.l                                 ; 132FA
    bra.w   loc_13454                                   ; 13300

sub_13304:
    move.b  #$b,$22(a6)                                 ; 13304 estado
    lea.l   script_13868(pc),a0                         ; 1330A script_13868
    move.b  #$ff,$79(a6)                                ; 1330E golpe_recebido
    clr.b   $7a(a6)                                     ; 13314
    bra.b   loc_1333E                                   ; 13318

tyris_no_azul_reacao_00:
    moveq   #-$6b,d0                                    ; 1331A
    jsr     toca_som.l                                  ; 1331C Poe o comando D0 na fila $EC40.
    jsr     sub_2E498.l                                 ; 13322
    jmp     sub_10C32.l                                 ; 13328
    move.b  #$6,$22(a6)                                 ; 1332E estado
    lea.l   script_13814(pc),a0                         ; 13334 script_13814
    move.b  #$ff,$79(a6)                                ; 13338 golpe_recebido
loc_1333E:
    move.b  $79(a6),$7b(a6)                             ; 1333E golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 13344 golpe_recebido
    move.l  a0,$28(a6)                                  ; 13348 script
    clr.b   $23(a6)                                     ; 1334C passo_do_script
    move.b  #$1,$24(a6)                                 ; 13350 duracao_do_passo
    moveq   #$0,d0                                      ; 13356
    move.w  d0,$40(a6)                                  ; 13358 vel_x
    move.w  d0,$44(a6)                                  ; 1335C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13360 vel_z
    move.w  d0,$4a(a6)                                  ; 13364 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 13368
    jmp     desconta_energia.l                          ; 1336C

tyris_no_azul_estado_06:
    tst.b   $23(a6)                                     ; 13372 passo_do_script
    bne.w   loc_13454                                   ; 13376
    cmpi.b  #$2,$24(a6)                                 ; 1337A duracao_do_passo
    bne.w   loc_13454                                   ; 13380
    clr.b   $7b(a6)                                     ; 13384 vulnerabilidade
    bra.w   loc_12EB0                                   ; 13388
    tst.b   $70(a6)                                     ; 1338C energia
    beq.w   sub_133E4                                   ; 13390
    move.b  #$ff,$7b(a6)                                ; 13394 vulnerabilidade
    clr.b   $79(a6)                                     ; 1339A golpe_recebido
    move.b  #$12,$22(a6)                                ; 1339E estado
    lea.l   script_138B2(pc),a0                         ; 133A4 script_138B2
    move.l  a0,$28(a6)                                  ; 133A8 script
    clr.b   $23(a6)                                     ; 133AC passo_do_script
    move.b  #$1,$24(a6)                                 ; 133B0 duracao_do_passo
    moveq   #$0,d0                                      ; 133B6
    move.w  d0,$40(a6)                                  ; 133B8 vel_x
    move.w  d0,$44(a6)                                  ; 133BC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 133C0 vel_z
    move.w  d0,$4a(a6)                                  ; 133C4 alvo_vel_z
    rts                                                 ; 133C8

tyris_no_azul_estado_18:
    tst.b   $23(a6)                                     ; 133CA passo_do_script
    bne.w   loc_13454                                   ; 133CE
    cmpi.b  #$2,$24(a6)                                 ; 133D2 duracao_do_passo
    bne.w   loc_13454                                   ; 133D8
    clr.b   $7b(a6)                                     ; 133DC vulnerabilidade
    bra.w   loc_12EB0                                   ; 133E0

sub_133E4:
    jsr     sub_0A824.l                                 ; 133E4
    clr.b   $70(a6)                                     ; 133EA energia
    move.b  #$ff,$7b(a6)                                ; 133EE vulnerabilidade
    clr.b   $79(a6)                                     ; 133F4 golpe_recebido
    move.b  #$13,$22(a6)                                ; 133F8 estado
    lea.l   script_138B2(pc),a0                         ; 133FE script_138B2
    move.l  a0,$28(a6)                                  ; 13402 script
    clr.b   $23(a6)                                     ; 13406 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1340A duracao_do_passo
    moveq   #$0,d0                                      ; 13410
    move.w  d0,$40(a6)                                  ; 13412 vel_x
    move.w  d0,$44(a6)                                  ; 13416 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1341A vel_z
    move.w  d0,$4a(a6)                                  ; 1341E alvo_vel_z
    rts                                                 ; 13422

tyris_no_azul_estado_19:
    tst.b   $23(a6)                                     ; 13424 passo_do_script
    bne.w   loc_13454                                   ; 13428
    cmpi.b  #$2,$24(a6)                                 ; 1342C duracao_do_passo
    bne.w   loc_13454                                   ; 13432
    jsr     libera_paleta.l                             ; 13436 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 1343C vulnerabilidade
    movea.w $1c(a5),a0                                  ; 13440
    bset.b  #$5,(a0)                                    ; 13444
    jsr     oculta_sprite.l                             ; 13448 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 1344E flags
    rts                                                 ; 13452
loc_13454:
    jsr     acelera_x.l                                 ; 13454 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 1345A Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 13460 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 13466 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 1346C
    jsr     colisao_cenario.l                           ; 13472 Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 13478 Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 1347E Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 13484
    beq.b   loc_13496                                   ; 13486
    cmpi.b  #$3,$22(a6)                                 ; 13488 estado
    bne.b   loc_13496                                   ; 1348E
    move.b  #$1,$25(a6)                                 ; 13490
loc_13496:
    jmp     desenha_base_centro.l                       ; 13496
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1349C
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 134AC
tabela_de_estados_tyris_no_azul:
    dc.l    tyris_no_azul_estado_00
    dc.l    tyris_no_azul_estado_01
    dc.l    tyris_no_azul_estado_02
    dc.l    tyris_no_azul_estado_03
    dc.l    tyris_no_azul_estado_04
    dc.l    tyris_no_azul_estado_04
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_06
    dc.l    tyris_no_azul_estado_18
    dc.l    tyris_no_azul_estado_19
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_20
    dc.l    tyris_no_azul_estado_29
    dc.l    tyris_no_azul_estado_29
    dc.l    tyris_no_azul_estado_31
tabela_de_reacoes_tyris_no_azul:
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
    dc.l    tyris_no_azul_reacao_00
tabela_de_alcance_dos_golpes_tyris_no_azul:
    dc.w    $0001,$3726,$0001,$3726,$0001,$3726,$0001,$3726; 13564
    dc.w    $0001,$3726,$0001,$3726,$0001,$3726         ; 13574
tabela_de_golpes_tyris_no_azul:
    dc.l    tyris_no_azul_golpe_0
    dc.l    tyris_no_azul_golpe_0
    dc.l    tyris_no_azul_golpe_0
    dc.l    tyris_no_azul_golpe_0
    dc.l    tyris_no_azul_golpe_0
    dc.l    tyris_no_azul_golpe_0
    dc.l    tyris_no_azul_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 1359C
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 135AC
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 135BC
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 135CC
    dc.w    $0000,$00FF,$0000,$0000                     ; 135DC
script_135E4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 6 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.w    $8342,$F100,$8341,$F700,$8342,$F100,$8342,$F100; 13616
    dc.w    $0000,$00FF,$0000,$0000                     ; 13626
script_1362E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 6 dx -6 dy 0 quadro 625
    dc.w    $8186,$0EE6,$0000,$00FF,$0000,$0000         ; 1363C
script_13648:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $8184,$FCE8,$8184,$FDE8,$8184,$00F1,$8184,$FFF1; 1367A
    dc.w    $0000,$00FF,$0000,$0000                     ; 1368A
script_13692:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $8185,$0CEE,$8185,$0DEA,$8185,$03EB,$8185,$0BEC; 136C4
    dc.w    $0000,$00FF,$0000,$0000                     ; 136D4
script_136DC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $8186,$05E6,$8186,$0CE4,$8186,$09E8,$8186,$0CE6; 1370E
    dc.w    $0508,$0005,$3060,$E8FE                     ; 1371E
script_13726:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75     ; dur 4 dx -4 dy 0 quadro 629
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76     ; dur 4 dx -4 dy 0 quadro 630
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 4 dx -2 dy 0 quadro 631
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 26 dx -2 dy 0 quadro 631
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 2 dx -6 dy 0 quadro 625
    dc.w    $8186,$0EE6,$8186,$0EE6,$8186,$0BE6,$8186,$0BE5; 1377C
    dc.w    $8186,$0BE7,$8186,$0BE7,$8186,$0EE6,$0504,$0000; 1378C
    dc.w    $0034,$D0F0                                 ; 1379C
script_137A0:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $8186,$07EA,$0000,$00FF,$0000,$0000         ; 137AE
script_137BA:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $8187,$F9E4,$8187,$F9E4,$8187,$F9E4,$8187,$03E2; 137F8
    dc.w    $8187,$F9E4,$0000,$00FF,$0000,$0000         ; 13808
script_13814:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 1385E
script_13868:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $8186,$0EE6,$8189,$F800,$8188,$0000,$8186,$00FA; 1389A
    dc.w    $0000,$00FF,$0000,$0000                     ; 138AA
script_138B2:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 138C0

sub_138C6:
    lea.l   tyris_flare_no_dragao_vermelho(pc),a0       ; 138C6 tyris_flare_no_dragao_vermelho
    move.l  a0,$2(a6)                                   ; 138CA manipulador
    move.w  #$f40c,$52(a6)                              ; 138CE
    move.b  #$44,$b(a6)                                 ; 138D4 paleta
    move.b  #$1,$24(a6)                                 ; 138DA duracao_do_passo
    move.b  #$10,$73(a6)                                ; 138E0 golpes_que_da
    move.b  #$30,$72(a6)                                ; 138E6 golpes_que_recebe
    bsr.w   sub_13E4A                                   ; 138EC
    jsr     libera_paleta.l                             ; 138F0 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 138F6 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 138FC
    lea.l   $80(a6),a6                                  ; 138FE objeto_acoplado
    jsr     libera_paleta.l                             ; 13902 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 13908 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 1390E
    moveq   #$14,d0                                     ; 13910
    jmp     monta_cavaleiro.l                           ; 13912

* Manipulador de objeto.
tyris_flare_no_dragao_vermelho:
    tst.b   $ec9f.w                                     ; 13918 magia_em_curso
    beq.b   loc_1392C                                   ; 1391C
    cmpi.b  #$2,$ec9f.w                                 ; 1391E magia_em_curso
    beq.b   loc_1392C                                   ; 13924
    jmp     desenha_base_centro.l                       ; 13926
loc_1392C:
    jsr     restaura_posicao.l                          ; 1392C Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 13932
    movea.w $38(a6),a5                                  ; 13938 registro_de_ia
    tst.b   $79(a6)                                     ; 1393C golpe_recebido
    beq.b   loc_13958                                   ; 13940
    lea.l   tabela_de_reacoes_tyris_no_vermelho(pc),a0  ; 13942 tabela_de_reacoes_tyris_no_vermelho
    moveq   #$0,d0                                      ; 13946
    move.b  $79(a6),d0                                  ; 13948 golpe_recebido
    subq.w  #$1,d0                                      ; 1394C
    add.w   d0,d0                                       ; 1394E
    add.w   d0,d0                                       ; 13950
    movea.l (a0,d0.w),a0                                ; 13952
    jsr     (a0)                                        ; 13956
loc_13958:
    btst.b  #$3,$0.w(a6)                                ; 13958 flags
    bne.b   loc_1397C                                   ; 1395E
    cmpi.b  #$13,$22(a6)                                ; 13960 estado
    beq.b   loc_1397C                                   ; 13966
    cmpi.w  #$1500,$54(a6)                              ; 13968 altura_do_chao
    bcs.b   loc_1397C                                   ; 1396E
    cmpi.w  #$1400,$18(a6)                              ; 13970 y
    bcs.b   loc_1397C                                   ; 13976
    bsr.w   sub_13F2A                                   ; 13978
loc_1397C:
    move.b  $1e(a5),d6                                  ; 1397C
    move.b  $20(a5),d7                                  ; 13980
    not.b   d7                                          ; 13984
    and.b   d6,d7                                       ; 13986
    lea.l   tabela_de_estados_tyris_no_vermelho(pc),a0  ; 13988 tabela_de_estados_tyris_no_vermelho
    moveq   #$0,d0                                      ; 1398C
    move.b  $22(a6),d0                                  ; 1398E estado
    add.w   d0,d0                                       ; 13992
    add.w   d0,d0                                       ; 13994
    movea.l (a0,d0.w),a0                                ; 13996
    jmp     (a0)                                        ; 1399A

sub_1399C:
    btst.b  #$0,d7                                      ; 1399C
    beq.b   loc_139BC                                   ; 139A0
    btst.b  #$4,$58(a6)                                 ; 139A2 colisao
    beq.b   loc_139BC                                   ; 139A8
    tst.b   $30(a5)                                     ; 139AA
    beq.b   loc_139BC                                   ; 139AE
    tst.b   $ec9f.w                                     ; 139B0 magia_em_curso
    bne.b   loc_139BC                                   ; 139B4
    jmp     magia_tyris.l                               ; 139B6
loc_139BC:
    move.w  #$1,ccr                                     ; 139BC
    rts                                                 ; 139C0
loc_139C2:
    move.b  #$2,$ec9f.w                                 ; 139C2 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 139C8
    move.b  #$1f,$22(a6)                                ; 139CE estado
    lea.l   script_1412A(pc),a0                         ; 139D4 script_1412A
    bra.w   loc_13DB8                                   ; 139D8

tyris_no_vermelho_estado_31:
    tst.b   $ec9f.w                                     ; 139DC magia_em_curso
    bne.w   loc_13F9A                                   ; 139E0
    clr.b   $30(a5)                                     ; 139E4
    bra.w   loc_139EC                                   ; 139E8
loc_139EC:
    move.b  #$0,$22(a6)                                 ; 139EC estado
    lea.l   script_14174(pc),a0                         ; 139F2 script_14174
    move.l  a0,$28(a6)                                  ; 139F6 script
    clr.b   $23(a6)                                     ; 139FA passo_do_script
    move.b  #$1,$24(a6)                                 ; 139FE duracao_do_passo
    moveq   #$0,d0                                      ; 13A04
    move.w  d0,$40(a6)                                  ; 13A06 vel_x
    move.w  d0,$44(a6)                                  ; 13A0A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13A0E vel_z
    move.w  d0,$4a(a6)                                  ; 13A12 alvo_vel_z
    moveq   #$0,d6                                      ; 13A16
    moveq   #$0,d7                                      ; 13A18

tyris_no_vermelho_estado_00:
    bsr.w   sub_1399C                                   ; 13A1A
    bcc.w   loc_139C2                                   ; 13A1E
    btst.b  #$1,d7                                      ; 13A22
    bne.w   tyris_no_vermelho_estado_29                 ; 13A26
    btst.b  #$2,d7                                      ; 13A2A
    beq.b   loc_13A3A                                   ; 13A2E
    btst.b  #$4,$58(a6)                                 ; 13A30 colisao
    bne.w   loc_13C78                                   ; 13A36
loc_13A3A:
    andi.w  #$f0,d6                                     ; 13A3A
    bne.w   loc_13A46                                   ; 13A3E
    bra.w   loc_13F9A                                   ; 13A42
loc_13A46:
    move.b  #$1,$22(a6)                                 ; 13A46 estado
    clr.b   $23(a6)                                     ; 13A4C passo_do_script
    move.b  #$1,$24(a6)                                 ; 13A50 duracao_do_passo

tyris_no_vermelho_estado_01:
    bsr.w   sub_1399C                                   ; 13A56
    bcc.w   loc_139C2                                   ; 13A5A
    tst.b   $2d(a5)                                     ; 13A5E
    bne.w   loc_13B5C                                   ; 13A62
    btst.b  #$1,d7                                      ; 13A66
    bne.w   tyris_no_vermelho_estado_29                 ; 13A6A
    btst.b  #$2,d7                                      ; 13A6E
    beq.b   loc_13A7E                                   ; 13A72
    btst.b  #$4,$58(a6)                                 ; 13A74 colisao
    bne.w   loc_13C78                                   ; 13A7A
loc_13A7E:
    moveq   #$20,d0                                     ; 13A7E
    move.w  d0,$42(a6)                                  ; 13A80 acel_x
    move.w  d0,$48(a6)                                  ; 13A84 acel_z
    andi.w  #$f0,d6                                     ; 13A88
    bne.b   loc_13AB8                                   ; 13A8C
    subq.b  #$1,$25(a6)                                 ; 13A8E
    beq.w   loc_139EC                                   ; 13A92
    moveq   #$0,d0                                      ; 13A96
    move.w  d0,$44(a6)                                  ; 13A98 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 13A9C alvo_vel_z
    tst.w   $40(a6)                                     ; 13AA0 vel_x
    bne.w   loc_13F9A                                   ; 13AA4
    tst.w   $46(a6)                                     ; 13AA8 vel_z
    bne.w   loc_13F9A                                   ; 13AAC
    addq.b  #$1,$24(a6)                                 ; 13AB0 duracao_do_passo
    bra.w   loc_13F9A                                   ; 13AB4
loc_13AB8:
    move.b  #$3c,$25(a6)                                ; 13AB8
    move.b  d6,d0                                       ; 13ABE
    andi.b  #$c0,d0                                     ; 13AC0
    beq.b   loc_13AFC                                   ; 13AC4
    move.b  d6,d0                                       ; 13AC6
    andi.b  #$30,d0                                     ; 13AC8
    beq.b   loc_13B1E                                   ; 13ACC
    moveq   #$16,d0                                     ; 13ACE
    move.w  d0,$42(a6)                                  ; 13AD0 acel_x
    move.w  d0,$48(a6)                                  ; 13AD4 acel_z
    move.w  #$fef0,$44(a6)                              ; 13AD8 alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 13ADE alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 13AE4 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 13AEA
    bne.b   loc_13B2E                                   ; 13AEE
    neg.w   $4a(a6)                                     ; 13AF0 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 13AF4 direcao(b7)/costas(b4)
    bra.b   loc_13B2E                                   ; 13AFA
loc_13AFC:
    clr.w   $44(a6)                                     ; 13AFC alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 13B00 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 13B06 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 13B0C
    bne.b   loc_13B44                                   ; 13B10
    neg.w   $4a(a6)                                     ; 13B12 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 13B16 direcao(b7)/costas(b4)
    bra.b   loc_13B44                                   ; 13B1C
loc_13B1E:
    bset.b  #$4,$c(a6)                                  ; 13B1E direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 13B24 alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 13B28 alvo_vel_x
loc_13B2E:
    bset.b  #$7,$c(a6)                                  ; 13B2E direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 13B34
    bne.b   loc_13B44                                   ; 13B38
    neg.w   $44(a6)                                     ; 13B3A alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 13B3E direcao(b7)/costas(b4)
loc_13B44:
    lea.l   script_1418E(pc),a0                         ; 13B44 script_1418E
    btst.b  #$4,$c(a6)                                  ; 13B48 direcao(b7)/costas(b4)
    bne.b   loc_13B54                                   ; 13B4E
    lea.l   script_141D8(pc),a0                         ; 13B50 script_141D8
loc_13B54:
    move.l  a0,$28(a6)                                  ; 13B54 script
    bra.w   loc_13F9A                                   ; 13B58
loc_13B5C:
    move.b  #$2,$22(a6)                                 ; 13B5C estado
    moveq   #$0,d0                                      ; 13B62
    move.w  d0,$46(a6)                                  ; 13B64 vel_z
    move.w  d0,$4a(a6)                                  ; 13B68 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 13B6C passo_do_script
    move.b  #$1,$24(a6)                                 ; 13B70 duracao_do_passo
    lea.l   script_14222(pc),a0                         ; 13B76 script_14222
    move.l  a0,$28(a6)                                  ; 13B7A script

tyris_no_vermelho_estado_02:
    bsr.w   sub_1399C                                   ; 13B7E
    bcc.w   loc_139C2                                   ; 13B82
    btst.b  #$1,d7                                      ; 13B86
    bne.w   loc_13BFE                                   ; 13B8A
    btst.b  #$2,d7                                      ; 13B8E
    beq.b   loc_13BB0                                   ; 13B92
    btst.b  #$4,$58(a6)                                 ; 13B94 colisao
    beq.b   loc_13BB0                                   ; 13B9A
    move.w  #$100,d0                                    ; 13B9C
    tst.w   $40(a6)                                     ; 13BA0 vel_x
    bpl.b   loc_13BA8                                   ; 13BA4
    neg.w   d0                                          ; 13BA6
loc_13BA8:
    move.w  d0,$40(a6)                                  ; 13BA8 vel_x
    bra.w   loc_13C70                                   ; 13BAC
loc_13BB0:
    move.b  $58(a6),d0                                  ; 13BB0 colisao
    andi.w  #$c0,d0                                     ; 13BB4
    bne.w   loc_139EC                                   ; 13BB8
    andi.w  #$f0,d6                                     ; 13BBC
    move.w  #$80,$42(a6)                                ; 13BC0 acel_x
    cmpi.w  #$80,d6                                     ; 13BC6
    beq.b   loc_13BEE                                   ; 13BCA
    cmpi.w  #$40,d6                                     ; 13BCC
    beq.b   loc_13BDE                                   ; 13BD0
    lea.l   script_1418E(pc),a0                         ; 13BD2 script_1418E
    move.l  a0,$28(a6)                                  ; 13BD6 script
    bra.w   loc_13A46                                   ; 13BDA
loc_13BDE:
    bclr.b  #$7,$c(a6)                                  ; 13BDE direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 13BE4 alvo_vel_x
    bra.w   loc_13F9A                                   ; 13BEA
loc_13BEE:
    bset.b  #$7,$c(a6)                                  ; 13BEE direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 13BF4 alvo_vel_x
    bra.w   loc_13F9A                                   ; 13BFA
loc_13BFE:
    move.b  #$3,$22(a6)                                 ; 13BFE estado
    move.w  #$fd00,$4c(a6)                              ; 13C04 vel_y
    clr.b   $23(a6)                                     ; 13C0A passo_do_script
    move.b  #$1,$24(a6)                                 ; 13C0E duracao_do_passo
    lea.l   script_142E6(pc),a0                         ; 13C14 script_142E6
    move.l  a0,$28(a6)                                  ; 13C18 script
    bclr.b  #$4,$58(a6)                                 ; 13C1C colisao
    clr.b   $25(a6)                                     ; 13C22

tyris_no_vermelho_estado_03:
    btst.b  #$4,$58(a6)                                 ; 13C26 colisao
    bne.b   loc_13C58                                   ; 13C2C
    tst.b   $25(a6)                                     ; 13C2E
    bne.b   loc_13C4C                                   ; 13C32
    move.b  $58(a6),d0                                  ; 13C34 colisao
    andi.w  #$c0,d0                                     ; 13C38
    bne.b   loc_13C4C                                   ; 13C3C
    moveq   #$1,d5                                      ; 13C3E
    move.l  a5,-(a7)                                    ; 13C40
    moveq   #$0,d0                                      ; 13C42
    movea.l (a7)+,a5                                    ; 13C44
    tst.b   d0                                          ; 13C46
    beq.w   loc_13F9A                                   ; 13C48
loc_13C4C:
    clr.w   $40(a6)                                     ; 13C4C vel_x
    clr.w   $44(a6)                                     ; 13C50 alvo_vel_x
    bra.w   loc_13F9A                                   ; 13C54
loc_13C58:
    move.b  #$80,d6                                     ; 13C58
    moveq   #$0,d7                                      ; 13C5C
    btst.b  #$7,$c(a6)                                  ; 13C5E direcao(b7)/costas(b4)
    bne.w   loc_13A46                                   ; 13C64
    move.b  #$40,d6                                     ; 13C68
    bra.w   loc_13A46                                   ; 13C6C
loc_13C70:
    move.b  #$5,$22(a6)                                 ; 13C70 estado
    bra.b   loc_13C7E                                   ; 13C76
loc_13C78:
    move.b  #$4,$22(a6)                                 ; 13C78 estado
loc_13C7E:
    lea.l   script_14300(pc),a0                         ; 13C7E script_14300
    move.l  a0,$28(a6)                                  ; 13C82 script
    move.b  #$7,$24(a6)                                 ; 13C86 duracao_do_passo
    moveq   #$0,d0                                      ; 13C8C
    move.b  d0,$23(a6)                                  ; 13C8E passo_do_script
    move.w  d0,$40(a6)                                  ; 13C92 vel_x
    move.w  d0,$42(a6)                                  ; 13C96 acel_x
    move.w  d0,$44(a6)                                  ; 13C9A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13C9E vel_z
    move.w  d0,$48(a6)                                  ; 13CA2 acel_z
    move.w  d0,$4a(a6)                                  ; 13CA6 alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 13CAA colisao

tyris_no_vermelho_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 13CB0 passo_do_script
    bcs.w   loc_13F9A                                   ; 13CB6
    bne.b   loc_13D06                                   ; 13CBA
    cmpi.b  #$1,$24(a6)                                 ; 13CBC duracao_do_passo
    bne.w   loc_13F9A                                   ; 13CC2
    move.w  #$fa00,d0                                   ; 13CC6
    cmpi.b  #$4,$22(a6)                                 ; 13CCA estado
    beq.b   loc_13CD6                                   ; 13CD0
    move.w  #$f800,d0                                   ; 13CD2
loc_13CD6:
    move.w  d0,$4c(a6)                                  ; 13CD6 vel_y
    andi.w  #$c0,d6                                     ; 13CDA
    beq.w   loc_13F9A                                   ; 13CDE
    move.w  #$ff00,d1                                   ; 13CE2
    bset.b  #$7,$c(a6)                                  ; 13CE6 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 13CEC
    bne.b   loc_13CFA                                   ; 13CF0
    bclr.b  #$7,$c(a6)                                  ; 13CF2 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 13CF8
loc_13CFA:
    move.w  d1,$40(a6)                                  ; 13CFA vel_x
    move.w  d1,$44(a6)                                  ; 13CFE alvo_vel_x
    bra.w   loc_13F9A                                   ; 13D02
loc_13D06:
    btst.b  #$4,$58(a6)                                 ; 13D06 colisao
    bne.b   loc_13D58                                   ; 13D0C
    move.b  #$ff,$24(a6)                                ; 13D0E duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 13D14 passo_do_script
    tst.b   $4c(a6)                                     ; 13D1A vel_y
    bmi.b   loc_13D26                                   ; 13D1E
    move.b  #$3,$23(a6)                                 ; 13D20 passo_do_script
loc_13D26:
    clr.w   $44(a6)                                     ; 13D26 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 13D2A acel_x
    andi.w  #$c0,d6                                     ; 13D30
    beq.w   loc_13F9A                                   ; 13D34
    move.w  #$ff00,d1                                   ; 13D38
    bset.b  #$7,$c(a6)                                  ; 13D3C direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 13D42
    bne.b   loc_13D50                                   ; 13D46
    bclr.b  #$7,$c(a6)                                  ; 13D48 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 13D4E
loc_13D50:
    move.w  d1,$44(a6)                                  ; 13D50 alvo_vel_x
    bra.w   loc_13F9A                                   ; 13D54
loc_13D58:
    cmpi.b  #$4,$23(a6)                                 ; 13D58 passo_do_script
    beq.b   loc_13D88                                   ; 13D5E
    move.b  #$4,$22(a6)                                 ; 13D60 estado
    lea.l   script_14300(pc),a0                         ; 13D66 script_14300
    move.l  a0,$28(a6)                                  ; 13D6A script
    move.b  #$4,$23(a6)                                 ; 13D6E passo_do_script
    move.b  #$7,$24(a6)                                 ; 13D74 duracao_do_passo
    moveq   #$0,d0                                      ; 13D7A
    move.w  d0,$40(a6)                                  ; 13D7C vel_x
    move.w  d0,$42(a6)                                  ; 13D80 acel_x
    move.w  d0,$44(a6)                                  ; 13D84 alvo_vel_x
loc_13D88:
    cmpi.b  #$1,$24(a6)                                 ; 13D88 duracao_do_passo
    beq.w   loc_139EC                                   ; 13D8E
    bra.w   loc_13F9A                                   ; 13D92

tyris_no_vermelho_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_tyris_no_vermelho(pc),a1; 13D96 tabela_de_alcance_dos_golpes_tyris_no_vermelho
    jsr     jogador_escolhe_ataque.l                    ; 13D9A Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_tyris_no_vermelho(pc),a0   ; 13DA0 tabela_de_golpes_tyris_no_vermelho
    add.w   d3,d3                                       ; 13DA4
    add.w   d3,d3                                       ; 13DA6
    movea.l (a0,d3.w),a0                                ; 13DA8
    jmp     (a0)                                        ; 13DAC

tyris_no_vermelho_golpe_0:
    move.b  #$16,$22(a6)                                ; 13DAE estado
    lea.l   script_1426C(pc),a0                         ; 13DB4 script_1426C
loc_13DB8:
    move.l  a0,$28(a6)                                  ; 13DB8 script
    move.b  #$1,$24(a6)                                 ; 13DBC duracao_do_passo
    moveq   #$0,d0                                      ; 13DC2
    move.b  d0,$23(a6)                                  ; 13DC4 passo_do_script
    move.w  d0,$40(a6)                                  ; 13DC8 vel_x
    move.w  d0,$42(a6)                                  ; 13DCC acel_x
    move.w  d0,$44(a6)                                  ; 13DD0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13DD4 vel_z
    move.w  d0,$48(a6)                                  ; 13DD8 acel_z
    move.w  d0,$4a(a6)                                  ; 13DDC alvo_vel_z

tyris_no_vermelho_estado_20:
    tst.b   $23(a6)                                     ; 13DE0 passo_do_script
    bne.w   loc_13E22                                   ; 13DE4
    cmpi.b  #$2,$24(a6)                                 ; 13DE8 duracao_do_passo
    bcs.w   loc_13F9A                                   ; 13DEE
    beq.w   loc_139EC                                   ; 13DF2
    bsr.w   sub_1399C                                   ; 13DF6
    bcc.w   loc_139C2                                   ; 13DFA
    btst.b  #$1,d7                                      ; 13DFE
    bne.w   tyris_no_vermelho_estado_29                 ; 13E02
    btst.b  #$2,d7                                      ; 13E06
    beq.b   loc_13E16                                   ; 13E0A
    btst.b  #$4,$58(a6)                                 ; 13E0C colisao
    bne.w   loc_13C78                                   ; 13E12
loc_13E16:
    andi.w  #$f0,d6                                     ; 13E16
    bne.w   loc_13A46                                   ; 13E1A
    bra.w   loc_13F9A                                   ; 13E1E
loc_13E22:
    cmpi.b  #$3,$23(a6)                                 ; 13E22 passo_do_script
    bne.w   loc_13F9A                                   ; 13E28
    cmpi.b  #$1,$24(a6)                                 ; 13E2C duracao_do_passo
    bne.w   loc_13F9A                                   ; 13E32
    jsr     sub_32058.l                                 ; 13E36
    bcc.w   loc_13F9A                                   ; 13E3C
    move.b  #$5,$23(a6)                                 ; 13E40 passo_do_script
    bra.w   loc_13F9A                                   ; 13E46

sub_13E4A:
    move.b  #$b,$22(a6)                                 ; 13E4A estado
    lea.l   script_143AE(pc),a0                         ; 13E50 script_143AE
    move.b  #$ff,$79(a6)                                ; 13E54 golpe_recebido
    clr.b   $7a(a6)                                     ; 13E5A
    bra.b   loc_13E84                                   ; 13E5E

tyris_no_vermelho_reacao_00:
    moveq   #-$6b,d0                                    ; 13E60
    jsr     toca_som.l                                  ; 13E62 Poe o comando D0 na fila $EC40.
    jsr     sub_3185C.l                                 ; 13E68
    jmp     sub_10C32.l                                 ; 13E6E
    move.b  #$6,$22(a6)                                 ; 13E74 estado
    lea.l   script_1435A(pc),a0                         ; 13E7A script_1435A
    move.b  #$ff,$79(a6)                                ; 13E7E golpe_recebido
loc_13E84:
    move.b  $79(a6),$7b(a6)                             ; 13E84 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 13E8A golpe_recebido
    move.l  a0,$28(a6)                                  ; 13E8E script
    clr.b   $23(a6)                                     ; 13E92 passo_do_script
    move.b  #$1,$24(a6)                                 ; 13E96 duracao_do_passo
    moveq   #$0,d0                                      ; 13E9C
    move.w  d0,$40(a6)                                  ; 13E9E vel_x
    move.w  d0,$44(a6)                                  ; 13EA2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13EA6 vel_z
    move.w  d0,$4a(a6)                                  ; 13EAA alvo_vel_z
    move.b  $7a(a6),d0                                  ; 13EAE
    jmp     desconta_energia.l                          ; 13EB2

tyris_no_vermelho_estado_06:
    tst.b   $23(a6)                                     ; 13EB8 passo_do_script
    bne.w   loc_13F9A                                   ; 13EBC
    cmpi.b  #$2,$24(a6)                                 ; 13EC0 duracao_do_passo
    bne.w   loc_13F9A                                   ; 13EC6
    clr.b   $7b(a6)                                     ; 13ECA vulnerabilidade
    bra.w   loc_139EC                                   ; 13ECE
    tst.b   $70(a6)                                     ; 13ED2 energia
    beq.w   sub_13F2A                                   ; 13ED6
    move.b  #$ff,$7b(a6)                                ; 13EDA vulnerabilidade
    clr.b   $79(a6)                                     ; 13EE0 golpe_recebido
    move.b  #$12,$22(a6)                                ; 13EE4 estado
    lea.l   script_143F8(pc),a0                         ; 13EEA script_143F8
    move.l  a0,$28(a6)                                  ; 13EEE script
    clr.b   $23(a6)                                     ; 13EF2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 13EF6 duracao_do_passo
    moveq   #$0,d0                                      ; 13EFC
    move.w  d0,$40(a6)                                  ; 13EFE vel_x
    move.w  d0,$44(a6)                                  ; 13F02 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13F06 vel_z
    move.w  d0,$4a(a6)                                  ; 13F0A alvo_vel_z
    rts                                                 ; 13F0E

tyris_no_vermelho_estado_18:
    tst.b   $23(a6)                                     ; 13F10 passo_do_script
    bne.w   loc_13F9A                                   ; 13F14
    cmpi.b  #$2,$24(a6)                                 ; 13F18 duracao_do_passo
    bne.w   loc_13F9A                                   ; 13F1E
    clr.b   $7b(a6)                                     ; 13F22 vulnerabilidade
    bra.w   loc_139EC                                   ; 13F26

sub_13F2A:
    jsr     sub_0A824.l                                 ; 13F2A
    clr.b   $70(a6)                                     ; 13F30 energia
    move.b  #$ff,$7b(a6)                                ; 13F34 vulnerabilidade
    clr.b   $79(a6)                                     ; 13F3A golpe_recebido
    move.b  #$13,$22(a6)                                ; 13F3E estado
    lea.l   script_143F8(pc),a0                         ; 13F44 script_143F8
    move.l  a0,$28(a6)                                  ; 13F48 script
    clr.b   $23(a6)                                     ; 13F4C passo_do_script
    move.b  #$1,$24(a6)                                 ; 13F50 duracao_do_passo
    moveq   #$0,d0                                      ; 13F56
    move.w  d0,$40(a6)                                  ; 13F58 vel_x
    move.w  d0,$44(a6)                                  ; 13F5C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 13F60 vel_z
    move.w  d0,$4a(a6)                                  ; 13F64 alvo_vel_z
    rts                                                 ; 13F68

tyris_no_vermelho_estado_19:
    tst.b   $23(a6)                                     ; 13F6A passo_do_script
    bne.w   loc_13F9A                                   ; 13F6E
    cmpi.b  #$2,$24(a6)                                 ; 13F72 duracao_do_passo
    bne.w   loc_13F9A                                   ; 13F78
    jsr     libera_paleta.l                             ; 13F7C Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 13F82 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 13F86
    bset.b  #$5,(a0)                                    ; 13F8A
    jsr     oculta_sprite.l                             ; 13F8E Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 13F94 flags
    rts                                                 ; 13F98
loc_13F9A:
    jsr     acelera_x.l                                 ; 13F9A Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 13FA0 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 13FA6 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 13FAC Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 13FB2
    jsr     colisao_cenario.l                           ; 13FB8 Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 13FBE Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 13FC4 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 13FCA
    beq.b   loc_13FDC                                   ; 13FCC
    cmpi.b  #$3,$22(a6)                                 ; 13FCE estado
    bne.b   loc_13FDC                                   ; 13FD4
    move.b  #$1,$25(a6)                                 ; 13FD6
loc_13FDC:
    jmp     desenha_base_centro.l                       ; 13FDC
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 13FE2
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 13FF2
tabela_de_estados_tyris_no_vermelho:
    dc.l    tyris_no_vermelho_estado_00
    dc.l    tyris_no_vermelho_estado_01
    dc.l    tyris_no_vermelho_estado_02
    dc.l    tyris_no_vermelho_estado_03
    dc.l    tyris_no_vermelho_estado_04
    dc.l    tyris_no_vermelho_estado_04
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_06
    dc.l    tyris_no_vermelho_estado_18
    dc.l    tyris_no_vermelho_estado_19
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_20
    dc.l    tyris_no_vermelho_estado_29
    dc.l    tyris_no_vermelho_estado_29
    dc.l    tyris_no_vermelho_estado_31
tabela_de_reacoes_tyris_no_vermelho:
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
    dc.l    tyris_no_vermelho_reacao_00
tabela_de_alcance_dos_golpes_tyris_no_vermelho:
    dc.w    $0001,$426C,$0001,$426C,$0001,$426C,$0001,$426C; 140AA
    dc.w    $0001,$426C,$0001,$426C,$0001,$426C         ; 140BA
tabela_de_golpes_tyris_no_vermelho:
    dc.l    tyris_no_vermelho_golpe_0
    dc.l    tyris_no_vermelho_golpe_0
    dc.l    tyris_no_vermelho_golpe_0
    dc.l    tyris_no_vermelho_golpe_0
    dc.l    tyris_no_vermelho_golpe_0
    dc.l    tyris_no_vermelho_golpe_0
    dc.l    tyris_no_vermelho_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 140E2
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 140F2
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 14102
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 14112
    dc.w    $0000,$00FF,$0000,$0000                     ; 14122
script_1412A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 6 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.w    $8342,$F100,$8341,$F700,$8342,$F100,$8342,$F100; 1415C
    dc.w    $0000,$00FF,$0000,$0000                     ; 1416C
script_14174:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 6 dx -6 dy 0 quadro 625
    dc.w    $8186,$0EE6,$0000,$00FF,$0000,$0000         ; 14182
script_1418E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $8184,$FCE8,$8184,$FDE8,$8184,$00F1,$8184,$FFF1; 141C0
    dc.w    $0000,$00FF,$0000,$0000                     ; 141D0
script_141D8:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $8185,$0CEE,$8185,$0DEA,$8185,$03EB,$8185,$0BEC; 1420A
    dc.w    $0000,$00FF,$0000,$0000                     ; 1421A
script_14222:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $8186,$05E6,$8186,$0CE4,$8186,$09E8,$8186,$0CE6; 14254
    dc.w    $0000,$00FF,$0000,$0000                     ; 14264
script_1426C:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.b    $08,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 8 dx 4 dy 0 quadro 627
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74     ; dur 8 dx 8 dy 0 quadro 628
    dc.b    $10,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 16 dx 4 dy 0 quadro 627
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.w    $8186,$0EE6,$8186,$0EE6,$8186,$08E7,$8186,$04E8; 142C2
    dc.w    $8186,$FFE8,$8186,$04E8,$8186,$08E7,$0504,$0000; 142D2
    dc.w    $0034,$D0F0                                 ; 142E2
script_142E6:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $8186,$07EA,$0000,$00FF,$0000,$0000         ; 142F4
script_14300:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $8187,$F9E4,$8187,$F9E4,$8187,$F9E4,$8187,$03E2; 1433E
    dc.w    $8187,$F9E4,$0000,$00FF,$0000,$0000         ; 1434E
script_1435A:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 143A4
script_143AE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $8186,$0EE6,$8189,$F800,$8188,$0000,$8186,$00FA; 143E0
    dc.w    $0000,$00FF,$0000,$0000                     ; 143F0
script_143F8:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 14406

sub_1440C:
    move.b  #$15,$b(a6)                                 ; 1440C paleta
    clr.b   $1(a6)                                      ; 14412
    lea.l   gilius_thunderhead(pc),a0                   ; 14416 gilius_thunderhead
    move.l  a0,$2(a6)                                   ; 1441A manipulador
    move.b  #$1,$71(a6)                                 ; 1441E
    move.w  #$f808,$52(a6)                              ; 14424
    move.b  #$7f,$73(a6)                                ; 1442A golpes_que_da
    move.b  #$7f,$72(a6)                                ; 14430 golpes_que_recebe
    bsr.w   gilius_reacao_04                            ; 14436
    jsr     aloca_paleta.l                              ; 1443A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.w   gilius_thunderhead                          ; 14440
    move.l  a6,-(a7)                                    ; 14444
    lea.l   $80(a6),a6                                  ; 14446 objeto_acoplado
    jsr     libera_paleta.l                             ; 1444A Libera a linha de paleta do objeto.
    movea.l (a7)+,a6                                    ; 14450
    moveq   #$17,d0                                     ; 14452
    jmp     cria_arma.l                                 ; 14454
