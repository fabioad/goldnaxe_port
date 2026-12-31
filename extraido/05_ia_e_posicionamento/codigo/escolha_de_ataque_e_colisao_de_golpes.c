/*
 * Golden Axe (Sega System 16B) - Escolha do ataque por alcance e colisao entre golpe e corpo
 * Pseudo-C do Ghidra 12.1.3, ROM $0A8D0 a $0AEAF. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define Z                          0x14
#define Y                          0x18
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define SCRIPT                     0x28
#define Z_BASE                     0x30
#define SOM_DO_GOLPE               0x3E
#define GOLPES_QUE_DA              0x73

/* $0A938  Toca +$3E no segundo passo do script. */
char toca_som_do_golpe(void)

{
  int obj;
  
  if (((*(char *)(obj + SOM_DO_GOLPE) != '\0') && (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01')) &&
     (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    *(undefined1 *)(obj + SOM_DO_GOLPE) = 0;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  return *(char *)(obj + SOM_DO_GOLPE);
}

/* $0A95A  IA: testa os jogadores e devolve em D3 o ataque possivel, ou -1. */
void ia_escolhe_ataque(void)

{
  if (ram_ECCC == '\0') {
    if (objetos._0_1_ < '\0') {
      ia_classifica_ataque();
    }
    if (objeto_jogador2._0_1_ < '\0') {
      ia_classifica_ataque();
      return;
    }
  }
  return;
}

/* $0A98E  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo. */
/* WARNING: Removing unreachable block (ram,0x0000a9ac) */
/* WARNING: Removing unreachable block (ram,0x0000a9b2) */
/* WARNING: Removing unreachable block (ram,0x0000a9be) */

void jogador_escolhe_ataque(void)

{
  short sVar1;
  char *pcVar2;
  
  pcVar2 = &ram_C400;
  sVar1 = 0x1f;
  do {
    if (*pcVar2 < '\0') {
      sub_0A9F2();
    }
    pcVar2 = pcVar2 + 0x80;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  pcVar2 = (char *)&objeto_jogador2;
  if (ram_ED09 != '\0') {
    pcVar2 = (char *)&objetos;
  }
  if (*pcVar2 < '\0') {
    sub_0A9F2();
  }
  return;
}

/* $0A9F2 */
/* WARNING: Removing unreachable block (ram,0x0000ac12) */
/* WARNING: Removing unreachable block (ram,0x0000ac18) */
/* WARNING: Removing unreachable block (ram,0x0000ac20) */
/* WARNING: Removing unreachable block (ram,0x0000ac44) */
/* WARNING: Removing unreachable block (ram,0x0000ac4a) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_0A9F2(void)

{
  int iVar1;
  ushort uVar2;
  short unaff_D3w;
  short sVar3;
  int extraout_A1;
  int a5;
  int obj;
  
  uVar2 = distancia_ate_a_caixa();
  if (unaff_D3w < 0) {
    return;
  }
  if (((*(byte *)(a5 + 0x72) & 1) == 0) || (1 < *(byte *)(a5 + 0x7b))) {
    if ((((*(byte *)(a5 + 0x72) & 0x10) == 0) || (sVar3 = 4, uVar2 < 0x20)) &&
       (((((*(byte *)(a5 + 0x72) & 0x40) == 0 || ((*(byte *)(obj + GOLPES_QUE_DA) & 0x40) == 0))
         || (sVar3 = 6, 0x17 < uVar2)) &&
        ((((sVar3 = 5, *(byte *)(a5 + 0x7b) < 4 && ((*(byte *)(a5 + 0x72) & 4) != 0)) &&
          (sVar3 = 2, *(char *)(a5 + 0x7b) != '\x02')) &&
         (sVar3 = 3, (*(byte *)(a5 + 0x72) & 8) == 0)))))) {
      FUN_0000ab58();
      return;
    }
  }
  else {
    sVar3 = 0;
    if (*(char *)(obj + 0x78) == '\x01') {
      FUN_0000ab58();
      return;
    }
  }
  iVar1 = *(int *)(extraout_A1 + (short)(sVar3 * 4));
  _DAT_001f0000 = (ushort)*(byte *)(iVar1 + -5);
  _DAT_001f0002 = 0xc;
  _DAT_001e0008 = 0;
  sVar3 = (short)(*(short *)(a5 + 0x6e) - *(short *)(a5 + 0x6c)) >> 1;
  _DAT_001e0002 = (*(short *)(obj + Y) + (short)*(char *)(iVar1 + -2)) - sVar3;
  _DAT_001e0000 = sVar3 + *(short *)(obj + Y) + (short)*(char *)(iVar1 + -1);
  _DAT_001e0004 = *(short *)(a5 + 0x6c) + sVar3;
  return;
}

/* $0AA7E  IA: golpe, sequencia, arremesso ou investida segundo distancia e alvo. */
/* WARNING: Removing unreachable block (ram,0x0000ac12) */
/* WARNING: Removing unreachable block (ram,0x0000ac18) */
/* WARNING: Removing unreachable block (ram,0x0000ac20) */
/* WARNING: Removing unreachable block (ram,0x0000ac44) */
/* WARNING: Removing unreachable block (ram,0x0000ac4a) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ia_classifica_ataque(void)

{
  int iVar1;
  ushort uVar2;
  short unaff_D3w;
  short sVar3;
  int extraout_A1;
  int a5;
  int obj;
  
  uVar2 = distancia_ate_a_caixa();
  if (unaff_D3w < 0) {
    return;
  }
  if (((*(byte *)(obj + GOLPES_QUE_DA) & 1) == 0) || (1 < *(byte *)(a5 + 0x7b))) {
    if ((((*(byte *)(obj + GOLPES_QUE_DA) & 0x10) == 0) || (sVar3 = 4, uVar2 < 0x20)) &&
       (((((*(byte *)(obj + GOLPES_QUE_DA) & 0x40) == 0 || ((*(byte *)(a5 + 0x72) & 0x40) == 0))
         || (sVar3 = 6, 0x17 < uVar2)) &&
        ((((sVar3 = 5, *(byte *)(a5 + 0x7b) < 4 && ((*(byte *)(obj + GOLPES_QUE_DA) & 4) != 0)) &&
          (sVar3 = 2, *(char *)(a5 + 0x7b) != '\x02')) &&
         (sVar3 = 3, (*(byte *)(obj + GOLPES_QUE_DA) & 8) == 0)))))) {
      FUN_0000ab58();
      return;
    }
  }
  else {
    sVar3 = 0;
    if (*(char *)(obj + 0x78) == '\x01') {
      FUN_0000ab58();
      return;
    }
  }
  iVar1 = *(int *)(extraout_A1 + (short)(sVar3 * 4));
  _DAT_001f0000 = (ushort)*(byte *)(iVar1 + -5);
  _DAT_001f0002 = 0xc;
  _DAT_001e0008 = 0;
  sVar3 = (short)(*(short *)(a5 + 0x6e) - *(short *)(a5 + 0x6c)) >> 1;
  _DAT_001e0002 = (*(short *)(obj + Y) + (short)*(char *)(iVar1 + -2)) - sVar3;
  _DAT_001e0000 = sVar3 + *(short *)(obj + Y) + (short)*(char *)(iVar1 + -1);
  _DAT_001e0004 = *(short *)(a5 + 0x6c) + sVar3;
  return;
}

/* $0AB0A  Falha se Z >= D2 ou diferenca de chao >= $20; D0 = distancia ate a caixa do alvo. */
void distancia_ate_a_caixa(void)

{
  return;
}

/* $0AC50 */
void sub_0AC50(void)

{
  int in_A0;
  int obj;
  
  *(undefined1 *)(obj + 0x76) = *(undefined1 *)(in_A0 + -8);
  *(undefined1 *)(obj + 0x77) = *(undefined1 *)(in_A0 + -7);
  return;
}

/* $0AC94 */
/* WARNING: Type propagation algorithm not settling */

void sub_0AC94(void)

{
  if (ram_ECCC == '\0') {
    if ((objetos._0_1_ < '\0') && (-1 < ram_C07B)) {
      sub_0ACD4();
    }
    if ((objeto_jogador2._0_1_ < '\0') && (-1 < ram_C27B)) {
      return;
    }
  }
  return;
}

/* $0ACD4 */
void sub_0ACD4(void)

{
  return;
}

/* $0AD26  Colisao golpe contra corpo; escreve +$79 no alvo. */
short aplica_golpe(void)

{
  char cVar1;
  short sVar2;
  short sVar3;
  short sVar4;
  char *pcVar5;
  int obj;
  
  cVar1 = *(char *)(*(int *)(obj + SCRIPT) + -5);
  if ((-1 < cVar1) && (cVar1 == *(char *)(obj + PASSO_DO_SCRIPT))) {
    sub_0AC50();
    pcVar5 = &ram_C400;
    sVar3 = 0x1f;
    sVar4 = 0;
    do {
      if ((*pcVar5 < '\0') && (sVar2 = sub_0AE10(), sVar2 != 0)) {
        sVar4 = sVar4 + 1;
        pcVar5[0x5b] = '\0';
        if (3 < ram_ED09) {
          pcVar5[0x5b] = '\x01';
        }
      }
      pcVar5 = pcVar5 + 0x80;
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    pcVar5 = (char *)&objeto_jogador2;
    if (3 < ram_ED09) {
      pcVar5 = (char *)&objetos;
    }
    if ((*pcVar5 < '\0') && (sVar3 = sub_0AE10(), sVar3 != 0)) {
      sVar4 = sVar4 + 1;
    }
    return sVar4;
  }
  return 0;
}

/* $0ADB2 */
short sub_0ADB2(void)

{
  char cVar1;
  short sVar2;
  short sVar3;
  int obj;
  
  if (((ram_ECCC == '\0') && (cVar1 = *(char *)(*(int *)(obj + SCRIPT) + -5), -1 < cVar1)) &&
     (cVar1 == *(char *)(obj + PASSO_DO_SCRIPT))) {
    sub_0AC50();
    sVar3 = 0;
    if (objetos._0_1_ < '\0') {
      sVar2 = sub_0AE10();
      if (sVar2 != 0) {
        sVar3 = 1;
      }
    }
    if (objeto_jogador2._0_1_ < '\0') {
      sVar2 = sub_0AE10();
      if (sVar2 != 0) {
        sVar3 = sVar3 + 1;
      }
    }
    return sVar3;
  }
  return 0;
}

/* $0AE10 */
/* WARNING: Removing unreachable block (ram,0x0000ae88) */
/* WARNING: Removing unreachable block (ram,0x0000aea2) */
/* WARNING: Removing unreachable block (ram,0x0000aea8) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 sub_0AE10(void)

{
  ushort uVar1;
  ushort unaff_D2w;
  short unaff_D6w;
  short unaff_D7w;
  int a5;
  int obj;
  
  if ((-1 < *(char *)(a5 + 0x7b)) && (*(short *)(a5 + 0x68) != 0)) {
    uVar1 = *(short *)(a5 + 0x30) - *(short *)(obj + Z_BASE);
    if ((short)uVar1 < 0) {
      uVar1 = -uVar1;
    }
    if (uVar1 < unaff_D2w) {
      _DAT_001f1008 = 0;
      _DAT_001f1004 = (short)(*(short *)(a5 + 0x6e) - *(short *)(a5 + 0x6c)) >> 1;
      _DAT_001f1002 = unaff_D6w - _DAT_001f1004;
      _DAT_001f1000 = _DAT_001f1004 + unaff_D7w;
      _DAT_001f1004 = *(short *)(a5 + 0x6c) + _DAT_001f1004;
    }
  }
  return 0;
}
