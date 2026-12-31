* Golden Axe (Sega System 16B): Transicao comum: janela retangular na camada de texto
* $019AC a $01ACF

* Cobre a tela com o tile 1 na camada de texto.
transicao_preenche:
    lea.l   $110030.l,a0                                ; 019AC
    moveq   #$1b,d0                                     ; 019B2
    move.w  #$1,d1                                      ; 019B4
loc_019B8:
    movea.l a0,a1                                       ; 019B8
    lea.l   $80(a0),a0                                  ; 019BA
    moveq   #$27,d2                                     ; 019BE
loc_019C0:
    move.w  d1,(a1)+                                    ; 019C0
    dbra    d2,loc_019C0                                ; 019C2
    dbra    d0,loc_019B8                                ; 019C6
    rts                                                 ; 019CA

* Fecha a janela retangular.
transicao_fecha:
    lea.l   $110030.l,a0                                ; 019CC
    moveq   #$27,d1                                     ; 019D2
    moveq   #$1b,d2                                     ; 019D4
    moveq   #-$2,d4                                     ; 019D6
    move.w  #$82,d5                                     ; 019D8
    moveq   #$d,d6                                      ; 019DC
    move.w  #$1,d7                                      ; 019DE
    moveq   #$40,d0                                     ; 019E2
    moveq   #-$2,d3                                     ; 019E4
    bsr.b   transicao_passo                             ; 019E6 14 passos, um a cada 4 quadros.
    btst.b  #$0,$ec26.w                                 ; 019E8
    bne.b   loc_01A06                                   ; 019EE
    tst.b   $ecca.w                                     ; 019F0
    bpl.b   loc_01A06                                   ; 019F4
    moveq   #$0,d0                                      ; 019F6
    jsr     toca_som.l                                  ; 019F8 Poe o comando D0 na fila $EC40.
    moveq   #$0,d0                                      ; 019FE
    jmp     espera_quadro.l                             ; 01A00
loc_01A06:
    rts                                                 ; 01A06

* Abre a janela retangular.
transicao_abre:
    lea.l   $1106ca.l,a0                                ; 01A08
    moveq   #$d,d1                                      ; 01A0E
    moveq   #$1,d2                                      ; 01A10
    moveq   #$2,d4                                      ; 01A12
    move.w  #$ff7e,d5                                   ; 01A14
    moveq   #$d,d6                                      ; 01A18
    moveq   #$0,d7                                      ; 01A1A
    moveq   #$26,d0                                     ; 01A1C
    moveq   #$2,d3                                      ; 01A1E

* 14 passos, um a cada 4 quadros.
transicao_passo:
    move.w  d3,-(a7)                                    ; 01A20
    move.w  d1,d3                                       ; 01A22
loc_01A24:
    move.w  d7,(a0)                                     ; 01A24
    addq.l  #$2,a0                                      ; 01A26
    dbra    d3,loc_01A24                                ; 01A28
    subq.l  #$2,a0                                      ; 01A2C
    move.w  d2,d3                                       ; 01A2E
loc_01A30:
    move.w  d7,(a0)                                     ; 01A30
    adda.w  #$80,a0                                     ; 01A32
    dbra    d3,loc_01A30                                ; 01A36
    suba.w  #$80,a0                                     ; 01A3A
    move.w  d1,d3                                       ; 01A3E
loc_01A40:
    move.w  d7,(a0)                                     ; 01A40
    subq.l  #$2,a0                                      ; 01A42
    dbra    d3,loc_01A40                                ; 01A44
    addq.l  #$2,a0                                      ; 01A48
    move.w  d2,d3                                       ; 01A4A
loc_01A4C:
    move.w  d7,(a0)                                     ; 01A4C
    suba.w  #$80,a0                                     ; 01A4E
    dbra    d3,loc_01A4C                                ; 01A52
    adda.w  #$80,a0                                     ; 01A56
    add.w   d4,d1                                       ; 01A5A
    add.w   d4,d2                                       ; 01A5C
    adda.w  d5,a0                                       ; 01A5E
    move.w  (a7)+,d3                                    ; 01A60
    movem.l d0-d7/a0,-(a7)                              ; 01A62
    btst.b  #$0,$ec26.w                                 ; 01A66
    bne.b   loc_01A7A                                   ; 01A6C
    tst.b   $ecca.w                                     ; 01A6E
    bpl.b   loc_01A7A                                   ; 01A72
    jsr     toca_som.l                                  ; 01A74 Poe o comando D0 na fila $EC40.
loc_01A7A:
    moveq   #$3,d0                                      ; 01A7A
    jsr     espera_quadro.l                             ; 01A7C Espera a interrupcao de quadro.
    movem.l (a7)+,d0-d7/a0                              ; 01A82
    add.w   d3,d0                                       ; 01A86
    dbra    d6,transicao_passo                          ; 01A88
    rts                                                 ; 01A8C

sub_01A8E:
    cmpi.w  #$1400,$ed32.w                              ; 01A8E camera_x
    bcs.b   loc_01ACE                                   ; 01A94
    move.w  $ffffec2a.l,d0                              ; 01A96
    andi.w  #$3,d0                                      ; 01A9C
    bne.b   loc_01ACE                                   ; 01AA0
    cmpi.w  #$20,$ec9c.w                                ; 01AA2
    bcs.b   loc_01ACE                                   ; 01AA8
    subq.w  #$1,$ec9c.w                                 ; 01AAA
    lea.l   loc_02A36(pc),a0                            ; 01AAE
    moveq   #$0,d0                                      ; 01AB2
    move.b  $ed4a.w,d0                                  ; 01AB4 fase
    move.b  (a0,d0.w),d0                                ; 01AB8
    cmpi.w  #$20,$ec9c.w                                ; 01ABC
    bcs.b   loc_01AC8                                   ; 01AC2
    move.w  $ec9c.w,d0                                  ; 01AC4
loc_01AC8:
    jmp     toca_som.l                                  ; 01AC8
loc_01ACE:
    rts                                                 ; 01ACE
