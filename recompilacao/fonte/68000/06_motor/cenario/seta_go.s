* Golden Axe (Sega System 16B): Aviso GO!
* $0C390 a $0C42B

cria_aviso_go:
    cmpi.w  #$41,$ec9a.w                                ; 0C390
    bne.b   loc_0C3A2                                   ; 0C396
    lea.l   $df80.w,a6                                  ; 0C398
    tst.b   $0.w(a6)                                    ; 0C39C flags
    beq.b   loc_0C3A4                                   ; 0C3A0
loc_0C3A2:
    rts                                                 ; 0C3A2
loc_0C3A4:
    move.w  #$8000,$0.w(a6)                             ; 0C3A4 flags
    lea.l   aviso_go(pc),a0                             ; 0C3AA aviso_go
    move.l  a0,$2(a6)                                   ; 0C3AE manipulador
    move.w  #$1000,$14(a6)                              ; 0C3B2 z
    clr.b   $e(a6)                                      ; 0C3B8
    clr.b   $c(a6)                                      ; 0C3BC direcao(b7)/costas(b4)
    move.b  #$3,$d(a6)                                  ; 0C3C0
    move.b  #$49,$b(a6)                                 ; 0C3C6 paleta
    move.w  #$286,$6(a6)                                ; 0C3CC quadro
    jmp     aloca_paleta.l                              ; 0C3D2

* Manipulador de objeto.
aviso_go:
    subq.w  #$1,$ec9a.w                                 ; 0C3D8
    beq.b   loc_0C41C                                   ; 0C3DC
    move.w  $ed32.w,d0                                  ; 0C3DE camera_x
    addi.w  #$100,d0                                    ; 0C3E2
    move.w  d0,$10(a6)                                  ; 0C3E6 x
    move.w  $ed36.w,d0                                  ; 0C3EA
    addi.w  #$40,d0                                     ; 0C3EE
    move.w  d0,$18(a6)                                  ; 0C3F2 y
    btst.b  #$3,$ec9b.w                                 ; 0C3F6
    beq.b   loc_0C426                                   ; 0C3FC
    move.w  $ec9a.w,d0                                  ; 0C3FE
    andi.w  #$7,d0                                      ; 0C402
    cmpi.w  #$7,d0                                      ; 0C406
    bne.b   loc_0C416                                   ; 0C40A
    move.w  #$aa,d0                                     ; 0C40C
    jsr     toca_som.l                                  ; 0C410 Poe o comando D0 na fila $EC40.
loc_0C416:
    jmp     desenha_centro.l                            ; 0C416
loc_0C41C:
    clr.w   $0.w(a6)                                    ; 0C41C flags
    jsr     libera_paleta.l                             ; 0C420 Libera a linha de paleta do objeto.
loc_0C426:
    jmp     oculta_sprite.l                             ; 0C426
