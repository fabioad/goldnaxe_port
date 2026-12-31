; ====================================================================================================
; Golden Axe (Sega System 16B) - Aviso GO!
; ROM do 68000: $0C390 a $0C42B
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_aviso_go:
    cmpi.w  #$41, $ec9a.w                           ; 0C390  0c780041ec9a
    bne.b   loc_0C3A2                               ; 0C396  660a
    lea.l   $df80.w, a6                             ; 0C398  4df8df80
    tst.b   $0(a6)                                  ; 0C39C  4a2e0000  flags
    beq.b   loc_0C3A4                               ; 0C3A0  6702
loc_0C3A2:
    rts                                             ; 0C3A2  4e75
loc_0C3A4:
    move.w  #$8000, $0(a6)                          ; 0C3A4  3d7c80000000  flags
    lea.l   $c3d8(pc), a0                           ; 0C3AA  41fa002c  aviso_go
    move.l  a0, $2(a6)                              ; 0C3AE  2d480002  manipulador
    move.w  #$1000, $14(a6)                         ; 0C3B2  3d7c10000014  z
    clr.b   $e(a6)                                  ; 0C3B8  422e000e
    clr.b   $c(a6)                                  ; 0C3BC  422e000c  direcao(b7)/costas(b4)
    move.b  #$3, $d(a6)                             ; 0C3C0  1d7c0003000d
    move.b  #$49, $b(a6)                            ; 0C3C6  1d7c0049000b  paleta
    move.w  #$286, $6(a6)                           ; 0C3CC  3d7c02860006  quadro
    jmp     aloca_paleta                            ; 0C3D2  4ef900003f6e

; --------------------------------------------------------------------------------
; Manipulador de objeto.
aviso_go:
    subq.w  #$1, $ec9a.w                            ; 0C3D8  5378ec9a
    beq.b   loc_0C41C                               ; 0C3DC  673e
    move.w  $ed32.w, d0                             ; 0C3DE  3038ed32  camera_x
    addi.w  #$100, d0                               ; 0C3E2  06400100
    move.w  d0, $10(a6)                             ; 0C3E6  3d400010  x
    move.w  $ed36.w, d0                             ; 0C3EA  3038ed36
    addi.w  #$40, d0                                ; 0C3EE  06400040
    move.w  d0, $18(a6)                             ; 0C3F2  3d400018  y
    btst.b  #$3, $ec9b.w                            ; 0C3F6  08380003ec9b
    beq.b   loc_0C426                               ; 0C3FC  6728
    move.w  $ec9a.w, d0                             ; 0C3FE  3038ec9a
    andi.w  #$7, d0                                 ; 0C402  02400007
    cmpi.w  #$7, d0                                 ; 0C406  0c400007
    bne.b   loc_0C416                               ; 0C40A  660a
    move.w  #$aa, d0                                ; 0C40C  303c00aa
    jsr     toca_som                                ; 0C410  4eb900003616  Poe o comando D0 na fila $EC40.
loc_0C416:
    jmp     desenha_centro                          ; 0C416  4ef9000042c6
loc_0C41C:
    clr.w   $0(a6)                                  ; 0C41C  426e0000  flags
    jsr     libera_paleta                           ; 0C420  4eb90000400e  Libera a linha de paleta do objeto.
loc_0C426:
    jmp     oculta_sprite                           ; 0C426  4ef900004400
