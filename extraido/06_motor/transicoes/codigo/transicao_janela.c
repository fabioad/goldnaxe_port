/*
 * Golden Axe (Sega System 16B) - Transicao comum: janela retangular na camada de texto
 * Pseudo-C do Ghidra 12.1.3, ROM $019AC a $01ACF. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $019AC  Cobre a tela com o tile 1 na camada de texto. */
void transicao_preenche(void)

{
  short sVar1;
  short sVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  
  sVar1 = 0x1b;
  puVar3 = &DAT_00110030;
  do {
    sVar2 = 0x27;
    puVar4 = puVar3;
    do {
      *puVar4 = 1;
      sVar2 = sVar2 + -1;
      puVar4 = puVar4 + 1;
    } while (sVar2 != -1);
    sVar1 = sVar1 + -1;
    puVar3 = puVar3 + 0x40;
  } while (sVar1 != -1);
  return;
}

/* $019CC  Fecha a janela retangular. */
void transicao_fecha(void)

{
  transicao_passo();
  if (((ram_EC26 & 1) == 0) && (ram_ECCA < '\0')) {
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  return;
}

/* $01A08  Abre a janela retangular. */
void transicao_abre(void)

{
  undefined2 *puVar1;
  short sVar2;
  short sVar3;
  short sVar4;
  short sVar5;
  short sVar6;
  undefined2 *puVar7;
  short sVar8;
  
  puVar7 = (undefined2 *)&DAT_001106ca;
  sVar4 = 0xd;
  sVar3 = 1;
  sVar6 = 0xd;
  sVar8 = 0x26;
  sVar2 = sVar4;
  while( true ) {
    do {
      *puVar7 = 0;
      sVar4 = sVar4 + -1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      sVar5 = sVar3;
    } while (sVar4 != -1);
    do {
      puVar7 = puVar1;
      *puVar7 = 0;
      sVar5 = sVar5 + -1;
      puVar1 = puVar7 + 0x40;
      sVar4 = sVar2;
    } while (sVar5 != -1);
    do {
      *puVar7 = 0;
      sVar4 = sVar4 + -1;
      puVar1 = puVar7;
      puVar7 = puVar7 + -1;
      sVar5 = sVar3;
    } while (sVar4 != -1);
    do {
      puVar7 = puVar1;
      *puVar7 = 0;
      sVar5 = sVar5 + -1;
      puVar1 = puVar7 + -0x40;
    } while (sVar5 != -1);
    sVar4 = sVar2 + 2;
    sVar3 = sVar3 + 2;
    puVar7 = puVar7 + -0x41;
    if (((ram_EC26 & 1) == 0) && (ram_ECCA < '\0')) break;
    espera_quadro(sVar8);
    sVar8 = sVar8 + 2;
    sVar6 = sVar6 + -1;
    sVar2 = sVar4;
    if (sVar6 == -1) {
      return;
    }
  }
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $01A20  14 passos, um a cada 4 quadros. */
void transicao_passo(void)

{
  undefined2 *puVar1;
  short in_D0w;
  short in_D1w;
  short sVar2;
  short unaff_D2w;
  short unaff_D3w;
  short sVar3;
  short sVar4;
  short unaff_D4w;
  short unaff_D5w;
  short unaff_D6w;
  undefined2 unaff_D7w;
  undefined2 *in_A0;
  undefined2 *puVar5;
  
  sVar2 = in_D1w;
  while( true ) {
    do {
      *in_A0 = unaff_D7w;
      in_D1w = in_D1w + -1;
      puVar1 = in_A0;
      in_A0 = in_A0 + 1;
      sVar3 = unaff_D2w;
    } while (in_D1w != -1);
    do {
      puVar5 = puVar1;
      *puVar5 = unaff_D7w;
      sVar3 = sVar3 + -1;
      puVar1 = puVar5 + 0x40;
      sVar4 = sVar2;
    } while (sVar3 != -1);
    do {
      *puVar5 = unaff_D7w;
      sVar4 = sVar4 + -1;
      puVar1 = puVar5;
      puVar5 = puVar5 + -1;
      sVar3 = unaff_D2w;
    } while (sVar4 != -1);
    do {
      puVar5 = puVar1;
      *puVar5 = unaff_D7w;
      sVar3 = sVar3 + -1;
      puVar1 = puVar5 + -0x40;
    } while (sVar3 != -1);
    in_D1w = unaff_D4w + sVar2;
    unaff_D2w = unaff_D4w + unaff_D2w;
    in_A0 = (undefined2 *)((int)unaff_D5w + (int)puVar5);
    if (((ram_EC26 & 1) == 0) && (ram_ECCA < '\0')) break;
    espera_quadro(in_D0w);
    in_D0w = unaff_D3w + in_D0w;
    unaff_D6w = unaff_D6w + -1;
    sVar2 = in_D1w;
    if (unaff_D6w == -1) {
      return;
    }
  }
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $01A8E */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_01A8E(void)

{
  char cVar1;
  ushort uVar2;
  short sVar3;
  char *pcVar4;
  char *pcVar5;
  
  if (((camera_x < 0x1400) || ((contador_de_quadros & 3) != 0)) || (ram_EC9C < 0x20)) {
    return;
  }
  ram_EC9C = ram_EC9C - 1;
  cVar1 = *(char *)((short)(ushort)fase + 0x2a36);
  if (0x1f < ram_EC9C) {
    cVar1 = (char)ram_EC9C;
  }
  if (cVar1 != '\0') {
    if ((((ram_EC26 & 1) == 0) || ((ram_EC1B & 2) == 0)) || (cVar1 == -100)) {
      pcVar4 = (char *)(int)ram_EC3E;
      uVar2 = (ushort)ram_EC3C;
      if (uVar2 != 0) {
        if (uVar2 == 0x20) {
          DAT_00000001 = 3;
        }
        sVar3 = uVar2 - 1;
        pcVar5 = pcVar4;
        do {
          pcVar4 = pcVar5 + 1;
          if (cVar1 == *pcVar5) {
            return;
          }
          if (pcVar4 == (char *)0xffffec60) {
            pcVar4 = &fila_de_som;
          }
          sVar3 = sVar3 + -1;
          pcVar5 = pcVar4;
        } while (sVar3 != -1);
      }
      *pcVar4 = cVar1;
      ram_EC3C = ram_EC3C + 1;
    }
    return;
  }
  ram_EC3C = cVar1;
  DAT_00fe0007 = cVar1;
  return;
}
