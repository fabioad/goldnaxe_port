/*
 * Golden Axe (Sega System 16B) - Impressao de texto e descompressao do cenario e do mapa de alturas
 * Pseudo-C do Ghidra 12.1.3, ROM $01FAA a $020A3. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $01FAA  Texto: offset.w, atributo.w, caracteres; 0 = nova linha, $FF = fim. */
void imprime_texto(void)

{
  char cVar1;
  short sVar2;
  short *in_A0;
  short *psVar3;
  short *psVar4;
  short *psVar5;
  
  sVar2 = in_A0[1];
  psVar3 = in_A0 + 2;
  psVar4 = (short *)((int)&DAT_00110000 + (int)*in_A0);
  psVar5 = (short *)((int)&DAT_00110000 + (int)*in_A0);
  while( true ) {
    while( true ) {
      cVar1 = *(char *)psVar3;
      sVar2 = CONCAT11((char)((ushort)sVar2 >> 8),cVar1);
      if (cVar1 != '\0') break;
      psVar4 = psVar5 + 0x40;
      psVar3 = (short *)((int)psVar3 + 1);
      psVar5 = psVar4;
    }
    if (cVar1 == -1) break;
    *psVar4 = sVar2;
    psVar3 = (short *)((int)psVar3 + 1);
    psVar4 = psVar4 + 1;
  }
  return;
}

/* $01FCE  Descomprime as duas camadas (0x3000 palavras cada) e o mapa de alturas. */
void carrega_cenario(void)

{
  descomprime_bytes_altos();
  descomprime_bytes_altos();
  descomprime_bytes_baixos();
  descomprime_bytes_baixos();
  FUN_00002044();
  return;
}

/* $02004  RLE: pares (contagem-1, valor) para o byte alto de cada tile. */
void descomprime_bytes_altos(void)

{
  byte bVar1;
  ushort uVar2;
  short sVar3;
  byte *in_A1;
  byte *pbVar4;
  byte *unaff_A2;
  bool bVar5;
  
  sVar3 = 0x2fff;
  do {
    pbVar4 = in_A1 + 1;
    uVar2 = (ushort)*in_A1;
    in_A1 = in_A1 + 2;
    bVar1 = *pbVar4;
    do {
      *unaff_A2 = bVar1;
      unaff_A2 = unaff_A2 + 2;
      bVar5 = sVar3 == 0;
      sVar3 = sVar3 + -1;
      if (bVar5) {
        return;
      }
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0xffff);
  } while( true );
}

/* $0201E  RLE de zeros: byte literal, ou 0 seguido de contagem-1. */
void descomprime_bytes_baixos(void)

{
  byte bVar1;
  ushort uVar2;
  short sVar3;
  byte *in_A1;
  byte *pbVar4;
  byte *unaff_A2;
  bool bVar5;
  
  sVar3 = 0x2fff;
  do {
    while( true ) {
      pbVar4 = in_A1 + 1;
      bVar1 = *in_A1;
      *unaff_A2 = bVar1;
      if (bVar1 == 0) break;
      unaff_A2 = unaff_A2 + 2;
      bVar5 = sVar3 == 0;
      sVar3 = sVar3 + -1;
      in_A1 = pbVar4;
      if (bVar5) {
        return;
      }
    }
    in_A1 = in_A1 + 2;
    uVar2 = (ushort)*pbVar4;
    do {
      *unaff_A2 = 0;
      unaff_A2 = unaff_A2 + 2;
      bVar5 = sVar3 == 0;
      sVar3 = sVar3 + -1;
      if (bVar5) {
        return;
      }
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0xffff);
  } while( true );
}

/* $02074 */
void sub_02074(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  
  sVar1 = DAT_00002d82;
  sVar2 = DAT_00002d80;
  puVar4 = (undefined2 *)((int)&DAT_00110000 + (int)DAT_00002d7c);
  do {
    sVar3 = sVar1;
    puVar5 = puVar4;
    do {
      *puVar5 = 0;
      sVar3 = sVar3 + -1;
      puVar5 = puVar5 + 1;
    } while (sVar3 != -1);
    sVar2 = sVar2 + -1;
    puVar4 = puVar4 + 0x40;
  } while (sVar2 != -1);
  return;
}

/* $0209E */
void sub_0209E(void)

{
  short sVar1;
  undefined2 uVar2;
  short sVar3;
  short sVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  
  sVar1 = DAT_00002d82;
  pcVar5 = s________0123456789_2_<_>__AB2CDEF_00002d84;
  uVar2 = DAT_00002d7e;
  sVar3 = DAT_00002d80;
  puVar7 = (undefined2 *)((int)&DAT_00110000 + (int)DAT_00002d7c);
  do {
    sVar4 = sVar1;
    pcVar6 = pcVar5;
    puVar8 = puVar7;
    do {
      pcVar5 = pcVar6 + 1;
      uVar2 = CONCAT11((char)((ushort)uVar2 >> 8),*pcVar6);
      *puVar8 = uVar2;
      sVar4 = sVar4 + -1;
      pcVar6 = pcVar5;
      puVar8 = puVar8 + 1;
    } while (sVar4 != -1);
    sVar3 = sVar3 + -1;
    puVar7 = puVar7 + 0x40;
  } while (sVar3 != -1);
  return;
}
