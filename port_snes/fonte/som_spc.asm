; ---------------------------------------------------------------------------
; Golden Axe / SNES - programa do SPC700: musica (8 canais do YM2151 refeitos com
; amostras), dois efeitos residentes e uma voz de fluxo (vozes e magias longas)
; Mapa: $0200 diretorio, $0300 programa, $0B00 pilhas, $0C00 anel do fluxo, efeitos, BMUS musica
; ---------------------------------------------------------------------------
.MEMORYMAP
DEFAULTSLOT 0
SLOTSIZE $0800
SLOT 0 $0300
.ENDME
.ROMBANKSIZE $0800
.ROMBANKS 1
.EMPTYFILL $00

.DEFINE PT     $00              ; ponteiro de trabalho
.DEFINE TA     $02
.DEFINE TB     $03
.DEFINE VOZ    $04
.DEFINE KON    $05              ; vozes a disparar neste tique
.DEFINE DONO   $06              ; vozes tomadas por efeitos
.DEFINE BIT    $07
.DEFINE ULT    $08              ; ultima mensagem atendida
.DEFINE GRP    $09              ; grupos de 3 bytes que faltam
.DEFINE DST    $0A
.DEFINE PG     $0C              ; ponteiro do instrumento
.DEFINE TIQ    $0E
.DEFINE GUARDA $0F
.DEFINE PL     $10
.DEFINE PH     $18
.DEFINE WL     $20              ; espera ate o proximo evento
.DEFINE WH     $28
.DEFINE GL     $30              ; tempo ate a soltura
.DEFINE GH     $38
.DEFINE NL     $40              ; altura da nota (1/32 de semitom)
.DEFINE NH     $48
.DEFINE SC     $50              ; tiques de deslize que faltam
.DEFINE RL     $58
.DEFINE RH     $60
.DEFINE FR     $68              ; deslize acumulado 8.8
.DEFINE OF     $70
.DEFINE PIL    $78              ; profundidade da pilha * 8 + voz
.DEFINE LL     $80              ; duracao e soltura correntes
.DEFINE LH     $88
.DEFINE KL     $90
.DEFINE KH     $98
.DEFINE SN     $A0
.DEFINE PRG    $A8
.DEFINE VA     $B0              ; voz tocando
.DEFINE REL    $B8
.DEFINE STL    $0B00
.DEFINE STH    $0B40
.DEFINE FLUXO  $0BF0            ; parametros do fluxo: altura, volume
.DEFINE ANEL   $0C00
.DEFINE BMUS   $7F00

.BANK 0 SLOT 0
.ORG 0
.SECTION "spc" FORCE
inicio: clrp
        mov x,#$EF
        mov sp,x
        mov a,#0
        mov x,#0
-       mov (x)+,a
        cmp x,#$F0
        bne -
        mov $F1,#$30           ; zera as portas, relogios parados
        mov x,#0
-       mov a,!dsp0+x
        cmp a,#$FF
        beq +
        mov $F2,a
        inc x
        mov a,!dsp0+x
        mov $F3,a
        inc x
        bra -
+       mov $FA,#67            ; 8000/67 Hz = 8,375 ms, o tique do driver original
        mov $F1,#$01
        mov $F4,#$00
        mov $F5,#$5A           ; pronto
laco:   mov a,$F4
        cmp a,ULT
        beq +
        cmp a,$F4
        bne laco
        call !mensagem
        bra laco
+       mov y,$FD
        beq laco
        mov TIQ,y
-       call !tique
        dec TIQ
        bne -
        bra laco
dsp0:   .db $6C,$20, $0C,$7F, $1C,$7F, $2C,0, $3C,0, $5C,0, $4C,0, $2D,0, $3D,0, $4D,0, $5D,$02, $7D,0, $7C,0
        .db $05,0,$07,0,$15,0,$17,0,$25,0,$27,0,$35,0,$37,0,$45,0,$47,0,$55,0,$57,0,$65,0,$67,0,$75,0,$77,0, $FF

; ------------------------------------------------------------ mensagens
mensagem:
        mov ULT,a
        mov x,$F5
        mov TA,$F6
        mov TB,$F7
        mov $F4,ULT
        cmp x,#1
        bne +
        mov DST,TA
        mov DST+1,TB
        ret
+       cmp x,#2
        bne +
        ; bloco: TA grupos de 3 bytes (ate 85) em sequencia; o SNES manda sem parar
        mov GRP,TA
        mov a,DST
        mov y,DST+1
        mov !rx_0+1,a
        mov !rx_0+2,y
        movw PT,ya
        incw PT
        movw ya,PT
        mov !rx_1+1,a
        mov !rx_1+2,y
        incw PT
        movw ya,PT
        mov !rx_2+1,a
        mov !rx_2+2,y
        mov x,#0
        mov y,ULT
        inc y
-       cmp y,$F4
        bne -
        mov a,$F5
rx_0:   mov !$1234+x,a
        mov a,$F6
rx_1:   mov !$1234+x,a
        mov a,$F7
rx_2:   mov !$1234+x,a
        mov $F4,y
        inc y
        inc x
        inc x
        inc x
        dbnz GRP,-
        dec y
        mov ULT,y
        mov a,x
        mov y,#0
        addw ya,DST
        movw DST,ya
        ret
+       cmp x,#3
        bne +
        jmp !efeito
+       cmp x,#4
        bne +
        jmp !fluxo
+       cmp x,#5
        bne +
        jmp !toca
+       cmp x,#6
        bne +
        jmp !para
+       cmp x,#7
        bne +
        mov $F2,#$55
        mov $F3,#0
        mov $F2,#$57
        mov $F3,#0
        clr1 DONO.5
+       ret

; efeito residente TA na voz TB (6 ou 7)
efeito: mov a,TA
        asl a
        asl a
        mov x,a                ; tabela: diretorio, volume, altura
        mov a,TB
        xcn a
        mov TB,a               ; registrador base
        mov $F2,a
        mov a,!EFEITOS+1+x
        mov $F3,a
        inc $F2
        mov $F3,a
        inc $F2
        mov a,!EFEITOS+2+x
        mov $F3,a
        inc $F2
        mov a,!EFEITOS+3+x
        mov $F3,a
        inc $F2
        mov a,!EFEITOS+x
        mov $F3,a
        inc $F2
        mov $F3,#$FF
        inc $F2
        mov $F3,#$E0
        mov a,TB
        cmp a,#$70
        beq +
        set1 DONO.6
        set1 KON.6
        bra ++
+       set1 DONO.7
        set1 KON.7
++      mov GUARDA,#3
        ret

fluxo:  mov $F2,#$50
        mov a,!FLUXO+2
        mov $F3,a
        inc $F2
        mov $F3,a
        inc $F2
        mov a,!FLUXO
        mov $F3,a
        inc $F2
        mov a,!FLUXO+1
        mov $F3,a
        inc $F2
        mov $F3,#0
        inc $F2
        mov $F3,#$FF
        inc $F2
        mov $F3,#$E0
        set1 DONO.5
        set1 KON.5
        ret

; silencia a musica
para:   mov x,#7
        mov BIT,#$80
-       mov a,#0
        mov VA+x,a
        mov a,BIT
        and a,DONO
        bne +
        mov a,x
        xcn a
        or a,#5
        mov $F2,a
        mov $F3,#0
        inc $F2
        inc $F2
        mov $F3,#0
        mov a,BIT
        eor a,#$FF
        and a,KON
        mov KON,a
+       lsr BIT
        dec x
        bpl -
        ret

toca:   mov x,#0
        mov y,#0
-       mov a,!BMUS+y
        mov PL+x,a
        inc y
        mov a,!BMUS+y
        mov PH+x,a
        inc y
        mov a,#1
        mov WL+x,a
        mov VA+x,a
        mov a,#0
        mov WH+x,a
        mov GL+x,a
        mov GH+x,a
        mov SC+x,a
        mov SN+x,a
        mov a,x
        mov PIL+x,a
        inc x
        cmp x,#8
        bne -
        ret

; ------------------------------------------------------------ tique
tique:  mov a,KON              ; dispara o que foi preparado
        beq +
        mov $F2,#$4C
        mov $F3,a
        mov KON,#0
+       mov a,GUARDA
        beq +
        dec GUARDA
        bra ++
+       mov a,DONO             ; efeitos que acabaram devolvem a voz
        and a,#$C0
        beq ++
        mov $F2,#$7C
        and a,$F3
        beq ++
        eor a,#$FF
        and a,DONO
        mov DONO,a
++      mov x,#0
        mov BIT,#1
t_voz:  mov a,VA+x
        beq t_prox
        ; soltura
        mov a,GL+x
        bne +
        mov a,GH+x
        beq t_desl
        dec GH+x
+       dec GL+x
        mov a,GL+x
        or a,GH+x
        bne t_desl
        mov a,BIT
        and a,DONO
        bne t_desl
        mov a,x
        xcn a
        or a,#7
        mov $F2,a
        mov a,REL+x
        mov $F3,a
        dec $F2
        dec $F2
        mov $F3,#0
t_desl: mov a,SC+x
        beq t_esp
        dec SC+x
        mov a,FR+x
        clrc
        adc a,RL+x
        mov FR+x,a
        mov a,OF+x
        adc a,RH+x
        mov OF+x,a
        mov a,BIT
        and a,DONO
        bne t_esp
        call !altura
t_esp:  mov a,WL+x
        bne +
        dec WH+x
+       dec WL+x
        mov a,WL+x
        or a,WH+x
        bne t_prox
        call !le
t_prox: asl BIT
        inc x
        cmp x,#8
        bne t_voz
        ret

; escreve a altura da voz X
altura: mov y,#0
        mov a,OF+x
        bpl +
        dec y
+       mov TA,a
        mov TB,y
        mov y,NH+x
        mov a,NL+x
        clrc
        addw ya,TA
        movw TA,ya             ; TA/TB = altura absoluta (1/384 de oitava)
        mov y,#7
        mov PT,y               ; deslocamentos a direita
-       mov a,TA
        setc
        sbc a,#$80
        mov PT+1,a
        mov a,TB
        sbc a,#$01
        bcc +
        mov TB,a
        mov TA,PT+1
        dec PT
        bne -
        ; oitava maxima
        mov a,TB
        cmp a,#1
        bcc +
        mov a,TA
        cmp a,#$80
        bcc +
        mov TA,#$7F
+       mov a,PT
        push a
        asl TA
        rol TB
        mov a,#<TABALT
        mov y,#>TABALT
        clrc
        addw ya,TA
        movw PT,ya
        mov y,#0
        mov a,[PT]+y
        mov TA,a
        inc y
        mov a,[PT]+y
        mov TB,a
        pop a
        mov y,a
        beq +
-       lsr TB
        ror TA
        dbnz y,-
+       mov a,x
        xcn a
        or a,#2
        mov $F2,a
        mov $F3,TA
        inc $F2
        mov $F3,TB
        ret

; le a sequencia da voz X ate a proxima espera
le:     mov a,PL+x
        mov PT,a
        mov a,PH+x
        mov PT+1,a
        mov y,#0
l_c:    mov a,[PT]+y
        incw PT
        cmp a,#$60
        bcs +
        jmp !l_nota
+       cmp a,#$80
        bcc +
        and a,#$7F
        mov PRG+x,a
        bra l_c
+       cmp a,#$61
        beq l_long
        cmp a,#$62
        beq l_dur
        cmp a,#$63
        beq l_sld
        cmp a,#$64
        bne +
        jmp !l_call
+       cmp a,#$65
        bne +
        jmp !l_ret
+       cmp a,#$66
        bne +
        jmp !l_jmp
+       cmp a,#$68
        bne +
        jmp !l_durl
+       mov a,#0               ; fim
        mov VA+x,a
        ret
l_long: mov a,[PT]+y
        incw PT
        mov WL+x,a
        mov a,[PT]+y
        incw PT
        mov WH+x,a
        jmp !l_sai
l_dur:  mov a,[PT]+y
        incw PT
        mov LL+x,a
        mov a,[PT]+y
        incw PT
        mov KL+x,a
        mov a,#0
        mov LH+x,a
        mov KH+x,a
        bra l_c
l_durl: mov a,[PT]+y
        incw PT
        mov LL+x,a
        mov a,[PT]+y
        incw PT
        mov LH+x,a
        mov a,[PT]+y
        incw PT
        mov KL+x,a
        mov a,[PT]+y
        incw PT
        mov KH+x,a
        bra l_c
l_sld:  mov a,[PT]+y
        incw PT
        mov RL+x,a
        mov a,[PT]+y
        incw PT
        mov RH+x,a
        mov a,[PT]+y
        incw PT
        mov SN+x,a
        jmp !l_c
l_call: mov a,[PT]+y
        incw PT
        mov TA,a
        mov a,[PT]+y
        incw PT
        mov TB,a
        mov a,PIL+x
        mov y,a
        mov a,PT
        mov !STL+y,a
        mov a,PT+1
        mov !STH+y,a
        mov a,y
        clrc
        adc a,#8
        mov PIL+x,a
        mov PT,TA
        mov PT+1,TB
        mov y,#0
        jmp !l_c
l_ret:  mov a,PIL+x
        setc
        sbc a,#8
        mov PIL+x,a
        mov y,a
        mov a,!STL+y
        mov PT,a
        mov a,!STH+y
        mov PT+1,a
        mov y,#0
        jmp !l_c
l_jmp:  mov a,[PT]+y
        incw PT
        mov TA,a
        mov a,[PT]+y
        mov PT+1,a
        mov PT,TA
        jmp !l_c
l_nota: mov TA,a
        mov a,PT
        mov PL+x,a
        mov a,PT+1
        mov PH+x,a
        mov a,LL+x
        mov WL+x,a
        mov a,LH+x
        mov WH+x,a
        mov a,KL+x
        mov GL+x,a
        mov a,KH+x
        mov GH+x,a
        mov a,SN+x
        mov SC+x,a
        mov a,#0
        mov FR+x,a
        mov OF+x,a
        ; instrumento: BMUS+16 + PRG*8
        mov a,PRG+x
        mov y,#8
        mul ya
        clrc
        adc a,#<(BMUS+16)
        mov PG,a
        mov a,y
        adc a,#>(BMUS+16)
        mov PG+1,a
        mov a,TA
        mov y,#32
        mul ya
        movw TA,ya
        mov y,#6
        mov a,[PG]+y
        clrc
        adc a,TA
        mov NL+x,a
        inc y
        mov a,[PG]+y
        adc a,TB
        mov NH+x,a
        mov y,#3
        mov a,[PG]+y
        mov REL+x,a
        mov a,BIT
        and a,DONO
        bne l_fim
        or a,KON
        or a,BIT
        mov KON,a
        mov a,x
        xcn a
        mov $F2,a
        mov y,#4
        mov a,[PG]+y
        mov $F3,a
        inc $F2
        inc y
        mov a,[PG]+y
        mov $F3,a
        call !altura
        inc $F2                ; amostra
        mov y,#0
        mov a,[PG]+y
        mov $F3,a
        inc $F2
        inc y
        mov a,[PG]+y
        mov $F3,a
        inc $F2
        inc y
        mov a,[PG]+y
        mov $F3,a
l_fim:  ret
l_sai:  mov a,PT
        mov PL+x,a
        mov a,PT+1
        mov PH+x,a
        ret
TABALT: .INCBIN "tabalt.bin"
.ENDS
