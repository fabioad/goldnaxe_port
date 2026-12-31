* Menu do Start: ARCADE e OPTIONS (SOUND TEST, BRAZILIAN SKIN, EXIT). Codigo novo, em 68000: ferramentas/menu.py monta e o tradutor
* passa para 65816 junto com o jogo. O fundo e' a tela de titulo ja' parada.
espera_quadro   equ $3c90
toca_som        equ $3616
prepara_titulo  equ $53d8
laco_do_titulo  equ $5580
laco_dos_objetos equ $3cc8
laco_da_atracao equ $64c
comeca_p1       equ $31fe
comeca_p2       equ $31d4
lista_de_sons   equ $6a0a	; a do modo de teste: 13 musicas, 40 efeitos, 20 vozes

SONS    equ 73
CALA    equ $ce	; comando de som proprio: para tudo
MUSICA  equ $c5
MOVE    equ $9f
ESCOLHE equ $9e
CREDITOS equ 5                          ; creditos no comeco de cada jogo
PREMIO  equ 5                           ; creditos que o codigo secreto da'
MAXIMO  equ 99                          ; o mostrador tem dois algarismos
MOEDA   equ $9c                         ; som do premio: o da ficha do fliperama
ESPERA  equ 1800	; quadros sem mexer ate voltar para a apresentacao
LINHA0  equ $110b42                         ; so' em OPTIONS
LINHA1  equ $110c42
LINHA2  equ $110d42

ant1    equ $e040	; botoes do quadro anterior
ant2    equ $e041
pagina  equ $e042	; 0 = menu, 1 = opcoes
item    equ $e043
som     equ $e044
segura  equ $e045	; quadros com esquerda ou direita apertada
parado  equ $e046
pele    equ $fd00                       ; palavra, 0 = BRAZILIAN SKIN ligado (tyris.PELE): fica fora do que o jogo limpa
codigos equ $ec38                       ; livre no original: botoes anteriores e posicao no codigo, para cada controle

* Remendos no original (menu.py poe um jmp em cada endereco):
* $0319A, Start na apresentacao: sem credito ele e' ignorado, como no fliperama (acontece no fim de jogo, ate o ranking)
r_start:
        tst.b   $ec00.w
        bne.w   menu
        jmp     $316e.l
* $00650, a cada tela da apresentacao: completa os creditos, que assim valem para o jogo seguinte
r_atracao:
        lea.l   $ff00.w,a7
        move.w  #$2300,sr
        bsr.w   completa
        jmp     $658.l
* $013CC e $014D2, CONTINUE sem nenhum credito: nao ha ficha para esperar, a contagem acaba na hora
r_sem_1:
        clr.w   $e02e.w
        lea.l   $2b9a.l,a0
        jmp     $1402.l
r_sem_2:
        clr.w   $e0ae.w
        lea.l   $2b9c.l,a0
        jmp     $14fc.l

* $03110, a cada quadro, na interrupcao: na apresentacao, confere o codigo secreto
r_quadro:
        btst.b  #0,$ec26.w
        bne.b   q_1
        jmp     $3118.l
q_1:    tst.b   $ec00.w                 ; zero so' no fim de jogo, antes da apresentacao recomecar
        beq.b   q_2
        bsr.b   codigo
q_2:    jmp     $3148.l
* $03F36, mostrador de creditos (d2 = quantos, a1 = destino): agora com dois algarismos
r_numero:
        moveq   #$30,d0
        cmpi.b  #10,d2
        bcs.b   u_2
u_1:    subi.b  #10,d2
        addq.b  #1,d0
        cmpi.b  #10,d2
        bcc.b   u_1
        move.b  d0,(a1)
        addq.l  #2,a1
u_2:    addi.b  #$30,d2
        move.b  d2,(a1)
        rts

* Codigo secreto: cima cima baixo baixo esquerda direita esquerda direita B A, num mesmo controle, quantas vezes quiser.
codigo: lea.l   $ecd0.w,a0
        lea.l   codigos.w,a1
        moveq   #1,d7
k_1:    move.b  (a0)+,d0
        not.b   d0
        move.b  (a1),d1
        move.b  d0,(a1)+
        not.b   d1
        and.b   d0,d1                   ; apertados agora
        beq.b   k_prox
        moveq   #0,d2
        move.b  (a1),d2
        lea.l   sequencia(pc),a2
        cmp.b   (a2,d2.w),d1
        beq.b   k_certo
        cmpi.b  #$20,d1                 ; errou: outro "cima" ainda pode ser o comeco
        bne.b   k_zera
        cmpi.b  #2,d2
        beq.b   k_prox
        moveq   #1,d2
        bra.b   k_poe
k_certo:
        addq.b  #1,d2
        cmpi.b  #10,d2
        bcs.b   k_poe
        move.b  $ec00.w,d0
        addi.b  #PREMIO,d0
        cmpi.b  #MAXIMO,d0
        bcs.b   k_cred
        moveq   #MAXIMO,d0
k_cred: move.b  d0,$ec00.w
        movem.l d7/a0-a1,-(a7)
        move.b  #MOEDA,d0
        jsr     $32b6.l                 ; toca_som_na_interrupcao
        movem.l (a7)+,d7/a0-a1
k_zera: moveq   #0,d2
k_poe:  move.b  d2,(a1)
k_prox: addq.l  #1,a1
        dbra    d7,k_1
        rts
sequencia:
        dc.b    $20,$20,$10,$10,$80,$40,$80,$40,$01,$04

completa:
        cmpi.b  #CREDITOS,$ec00.w       ; se ja' houver mais, ficam
        bcc.b   c_fim
        move.b  #CREDITOS,$ec00.w
c_fim:  rts

menu:   lea.l   $ff00.w,a7
        move.w  #$2300,sr
        bsr.w   completa
        move.b  #$80,$ec26.w	; nem apresentacao nem partida
        move.b  #1,$ec95.w
        bclr.b  #5,$ec18.w	; video desligado
        moveq   #0,d0
        jsr     espera_quadro.l
        clr.b   $ec3c.w
        move.w  #$ec40,$ec3e.w
        jsr     $3962.l	; a mesma limpeza que a apresentacao faz entre as telas
        jsr     $399e.l
        jsr     $39b2.l
        jsr     $3c64.l
        jsr     $3f48.l
        jsr     $1c4c.l
        jsr     $39e4.l
        jsr     $3a0a.l
        jsr     prepara_titulo.l
        move.w  #1,$c42a.w	; escurece o fundo como a animacao do titulo faz em 24 quadros
        moveq   #23,d6
m_esc:  move.w  d6,-(a7)
        jsr     laco_do_titulo.l
        move.w  (a7)+,d6
        dbra    d6,m_esc
        move.w  #$24,$c42a.w	; fim da animacao: sem as letras, so' a sombra e o sangue
        move.w  #$200,$ece8.w
        lea.l   $c000.w,a0
        moveq   #0,d0
        moveq   #8,d1
m_let:  move.w  d0,(a0)
        lea.l   $80(a0),a0
        dbra    d1,m_let
        lea.l   cores(pc),a0
        lea.l   $140010.l,a1
        moveq   #15,d1	; paletas 1 (item escolhido) e 2 (apagado)
m_cor:  move.w  (a0)+,(a1)+
        dbra    d1,m_cor
        moveq   #-1,d0	; o Start que abriu o menu nao vale como escolha
        move.b  d0,ant1.w
        move.b  d0,ant2.w
        moveq   #0,d0
        move.b  d0,pagina.w
        move.b  d0,item.w
        move.b  d0,som.w
        move.b  d0,segura.w
        move.w  d0,parado.w
        bsr.w   desenha
liga:   bset.b  #5,$ec18.w	; aqui entra rt_tl_menu (ferramentas/ganchos.py)
        moveq   #0,d0
        jsr     espera_quadro.l

m_laco: move.b  #8,$c50e.w	; o sangue nao termina: no fim ele desenharia o (c) SEGA por cima do menu
        jsr     laco_dos_objetos.l
        moveq   #0,d0
        jsr     espera_quadro.l
        bsr.w   le
        move.b  d2,d5
        or.b    d3,d5	; apertados agora, nos dois controles
        tst.b   d4
        beq.b   m_p
        clr.w   parado.w
m_p:    move.b  d5,d0
        andi.b  #$30,d0	; cima ou baixo, dando a volta: dois itens no menu, tres em OPTIONS
        beq.b   m_1
        moveq   #1,d1
        add.b   pagina.w,d1             ; ultimo item
        move.b  item.w,d6
        btst.l  #5,d0
        bne.b   m_cima
        addq.b  #1,d6
        cmp.b   d6,d1
        bcc.b   m_item
        moveq   #0,d6
        bra.b   m_item
m_cima: subq.b  #1,d6
        bcc.b   m_item
        move.b  d1,d6
m_item: move.b  d6,item.w
        clr.b   segura.w
        move.b  #MOVE,d0
        jsr     toca_som.l
        bra.w   m_fim
m_1:    tst.b   pagina.w
        bne.w   opcoes
        move.b  d5,d0
        andi.b  #$f,d0	; qualquer botao ou Start
        beq.w   m_tempo
        tst.b   item.w
        bne.b   m_opt
        move.b  #ESCOLHE,d0
        jsr     toca_som.l
        subq.b  #1,$ec00.w
        andi.b  #$f,d2	; ARCADE: joga quem escolheu
        beq.b   m_p2
        jmp     comeca_p1.l
m_p2:   jmp     comeca_p2.l
m_opt:  move.b  #1,pagina.w
        clr.b   item.w
        move.b  #CALA,d0
        jsr     toca_som.l
        bra.w   m_fim
m_tempo:
        addq.w  #1,parado.w
        cmpi.w  #ESPERA,parado.w
        bcs.w   m_fim
        jmp     laco_da_atracao.l

opcoes: move.b  d5,d0
        andi.b  #$f,d0
        beq.w   o_num
        cmpi.b  #1,item.w
        beq.b   o_pele
        bhi.b   o_sai
        move.b  #CALA,d0	; um som por vez
        jsr     toca_som.l
        moveq   #0,d1
        move.b  som.w,d1
        lea.l   lista_de_sons.l,a0
        move.b  (a0,d1.w),d0
        jsr     toca_som.l
        bra.w   m_fim
o_sai:  clr.b   pagina.w
        move.b  #1,item.w
        clr.w   parado.w
        move.b  #MUSICA,d0
        jsr     toca_som.l
        bra.w   m_fim
o_pele: eori.w  #1,pele.w
        move.b  #MOVE,d0
        jsr     toca_som.l
        bra.w   m_fim
o_num:  cmpi.b  #1,item.w
        bhi.w   m_fim
        bne.b   o_som
        andi.b  #$c0,d5                 ; esquerda ou direita tambem trocam ON e OFF
        bne.b   o_pele
        bra.w   m_fim
o_som:
        andi.b  #$c0,d4	; esquerda ou direita: muda ao apertar e, segurando, a cada 5 quadros
        beq.b   o_solto
        addq.b  #1,segura.w
        cmpi.b  #1,segura.w
        beq.b   o_muda
        cmpi.b  #30,segura.w
        bcs.w   m_fim
        move.b  #25,segura.w
o_muda: move.b  som.w,d0
        btst.l  #6,d4
        bne.b   o_dir
        subq.b  #1,d0
        bcc.b   o_poe
        moveq   #SONS-1,d0
        bra.b   o_poe
o_dir:  addq.b  #1,d0
        cmpi.b  #SONS,d0
        bcs.b   o_poe
        moveq   #0,d0
o_poe:  move.b  d0,som.w
        bra.w   m_fim
o_solto:
        clr.b   segura.w
m_fim:  bsr.b   desenha
        bra.w   m_laco

* d2/d3 = botoes apertados agora pelo jogador 1/2, d4 = botoes segurados: 7 esq 6 dir 5 cima 4 baixo 3 Start 2-0 botoes
le:     move.b  $ecd0.w,d0
        move.b  $ecd1.w,d1
        not.b   d0
        not.b   d1
        andi.b  #$f7,d0
        andi.b  #$f7,d1
        btst.b  #4,$ec96.w
        bne.b   l_1
        ori.b   #8,d0
l_1:    btst.b  #5,$ec96.w
        bne.b   l_2
        ori.b   #8,d1
l_2:    move.b  ant1.w,d2
        move.b  ant2.w,d3
        not.b   d2
        not.b   d3
        and.b   d0,d2
        and.b   d1,d3
        move.b  d0,ant1.w
        move.b  d1,ant2.w
        move.b  d0,d4
        or.b    d1,d4
        rts

* As linhas do menu, sempre com 23 letras: assim uma pagina apaga a outra. A de cima fica vazia fora de OPTIONS.
desenha:
        lea.l   menu_1(pc),a0
        moveq   #12,d7	; posicao da seta
        tst.b   pagina.w
        beq.b   d_1
        lea.l   opcoes_1(pc),a0
        moveq   #0,d7
d_1:    moveq   #-1,d6
        add.b   pagina.w,d6             ; numero do item da linha de cima: -1 no menu, 0 em OPTIONS
        lea.l   LINHA0.l,a1
        bsr.w   linha
        addq.b  #1,d6
        lea.l   LINHA1.l,a1
        bsr.w   linha
        addq.b  #1,d6
        lea.l   LINHA2.l,a1
        bsr.w   linha
        tst.b   pagina.w
        beq.w   d_fim
        lea.l   (LINHA1+40).l,a1        ; ON e OFF: o que nao vale fica apagado (paleta 2)
        moveq   #2,d1                   ; letras de "OFF"
        tst.w   pele.w
        beq.b   d_apaga
        lea.l   -6(a1),a1
        moveq   #1,d1                   ; de "ON"
d_apaga:
        move.w  (a1),d0
        andi.w  #$ff,d0
        ori.w   #$8400,d0
        move.w  d0,(a1)+
        dbra    d1,d_apaga
        moveq   #0,d0	; tipo e numero do som, a partir de 01
        move.b  som.w,d0
        lea.l   tipos(pc),a0
        cmpi.b  #13,d0
        bcs.b   d_2
        subi.b  #13,d0
        addq.l  #6,a0
        cmpi.b  #40,d0
        bcs.b   d_2
        subi.b  #40,d0
        addq.l  #6,a0
d_2:    lea.l   (LINHA0+29).l,a1
        moveq   #4,d1
d_tipo: move.b  (a0)+,(a1)
        addq.l  #2,a1
        dbra    d1,d_tipo
        addq.l  #2,a1
        addq.b  #1,d0
        moveq   #$30,d1
d_dez:  cmpi.b  #10,d0
        bcs.b   d_uni
        subi.b  #10,d0
        addq.b  #1,d1
        bra.b   d_dez
d_uni:  move.b  d1,(a1)
        addi.b  #$30,d0
        move.b  d0,2(a1)
d_fim:  rts

* a0 = texto, a1 = destino, d6 = numero do item, d7 = posicao da seta
linha:  move.w  #$8000,d0
        cmp.b   item.w,d6
        bne.b   n_1
        move.w  #$8200,d0	; item escolhido: paleta 1
n_1:    lea.l   (a1),a2
        moveq   #22,d1
n_2:    move.b  (a0)+,d0
        move.w  d0,(a1)+
        dbra    d1,n_2
        cmp.b   item.w,d6
        bne.b   n_3
        move.b  #$3e,d0
        move.w  d0,(a2,d7.w)
n_3:    rts

cores:  dc.w    $0000,$30ff,$0008,$0fff,$0fff,$0fff,$0fff,$0fff
        dc.w    $0000,$0777,$0000,$0777,$0777,$0777,$0777,$0777
menu_1: dc.b    '                       '
        dc.b    '        ARCADE         '
        dc.b    '        OPTIONS        '
opcoes_1:
        dc.b    '  SOUND TEST           '
        dc.b    '  BRAZILIAN SKIN ON OFF'
        dc.b    '  EXIT                 '
tipos:  dc.b    'BGM   SFX   VOICE '
        even
