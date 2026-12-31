.BANK 0 SLOT 0
.ORG $7FB0
.SECTION "cabecalho" FORCE
        .DB "GA", "AGAX", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
        .DB "GOLDEN AXE SA-1      "
        .DB $23, $35, $0D, $08, $01, $33, $00
        .DW $FFFF, $0000
        .DW nada, nada, nada, nada, nada, nmi, reset, irq
        .DW nada, nada, nada, nada, nada, nada, reset, nada
.ENDS
