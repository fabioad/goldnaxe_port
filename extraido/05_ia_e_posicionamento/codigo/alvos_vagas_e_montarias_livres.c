/*
 * Golden Axe (Sega System 16B) - Distancias, vagas de ataque ao redor dos jogadores e disputa por montaria
 * Pseudo-C do Ghidra 12.1.3, ROM $0C924 a $0CBD1. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define QUADRO                     0x06
#define NUMERO_DO_SLOT             0x08
#define DIRECAO_B7_COSTAS_B4       0x0C
#define X                          0x10
#define Y                          0x18
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define REGISTRO_DE_IA             0x38
#define ALTURA_DO_CHAO             0x54
#define PARAMETRO_DE_APARICAO      0x74
#define VULNERABILIDADE            0x7B

/* $0C924  Procura montaria sem dono mais proxima que o jogador. */
void ia_montaria_livre(void)

{
  short sVar1;
  ushort uVar2;
  byte *pbVar3;
  int iVar4;
  int obj;
  
  pbVar3 = &montarias_livres;
  sVar1 = 0xf;
  do {
    if ((*pbVar3 != 0) && (*(byte *)(obj + NUMERO_DO_SLOT) == pbVar3[1])) goto LAB_0000c95e;
    pbVar3 = pbVar3 + 2;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  pbVar3 = &montarias_livres;
  sVar1 = 0xf;
  while ((*pbVar3 == 0 || (pbVar3[1] != 0))) {
    pbVar3 = pbVar3 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      return;
    }
  }
  pbVar3[1] = *(byte *)(obj + NUMERO_DO_SLOT);
LAB_0000c95e:
  if ((((*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) && (-1 < *(char *)(obj + VULNERABILIDADE))) &&
      (iVar4 = (int)(short)((ushort)*pbVar3 << 7), (*(byte *)(iVar4 + -0x4000) & 8) != 0)) &&
     (*(short *)((int)&ram_C054 + iVar4) == *(short *)(obj + ALTURA_DO_CHAO))) {
    uVar2 = *(short *)((int)&ram_C02C + iVar4) - *(short *)(obj + X_BASE);
    if ((short)uVar2 < 0) {
      uVar2 = -uVar2;
    }
    if (uVar2 < 0xa0) {
      iVar4 = (int)*(short *)(obj + REGISTRO_DE_IA);
      *(undefined1 *)(iVar4 + 1) = 0;
      *(undefined4 *)(iVar4 + 2) = 0xffffffff;
      *(undefined4 *)(iVar4 + 6) = 0xffffffff;
      return;
    }
  }
  pbVar3[1] = 0;
  return;
}

/* $0C9BC */
void sub_0C9BC(void)

{
  undefined1 unaff_D7b;
  undefined2 *obj;
  bool bVar1;
  
  if ((((objetos._0_1_ < '\0') && (objetos._1_1_ == '\0')) &&
      (bVar1 = ram_C022 < 2, bVar1)) && (sub_0C9F6(), bVar1)) {
    return;
  }
  if ((((((char)objeto_jogador2._0_1_ < '\0') && (objeto_jogador2._1_1_ == '\0')) &&
       ((ram_C222 < 2 &&
        ((ram_C254 == obj[0x2a] &&
         ((ushort)obj[0x16] <= (ushort)(ram_C22C + 0x10U))))))) &&
      ((ushort)((ram_C22C + 0x10U) - obj[0x16]) < 0x20)) &&
     (((ushort)obj[Y] <= (ushort)(ram_C230 + 2U) &&
      ((ushort)((ram_C230 + 2U) - obj[Y]) < 4)))) {
    objeto_jogador2._0_1_ = objeto_jogador2._0_1_ | 4;
    ram_C22C = obj[NUMERO_DO_SLOT];
    ram_C230 = obj[10];
    ram_C234 = obj[DIRECAO_B7_COSTAS_B4];
    ram_C20C = *(undefined1 *)(obj + QUADRO);
    ram_C265 = *(undefined1 *)((int)obj + 0x65);
    objeto_jogador2._1_1_ = unaff_D7b;
    *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  return;
}

/* $0C9F6 */
void sub_0C9F6(void)

{
  byte unaff_D7b;
  byte *a5;
  undefined2 *obj;
  
  if ((((*(short *)(a5 + 0x54) == obj[0x2a]) &&
       ((ushort)obj[0x16] <= (ushort)(*(short *)(a5 + 0x2c) + 0x10U))) &&
      ((ushort)((*(short *)(a5 + 0x2c) + 0x10U) - obj[0x16]) < 0x20)) &&
     (((ushort)obj[Y] <= (ushort)(*(short *)(a5 + 0x30) + 2U) &&
      ((ushort)((*(short *)(a5 + 0x30) + 2U) - obj[Y]) < 4)))) {
    *a5 = *a5 | 4;
    a5[1] = unaff_D7b;
    *(undefined2 *)(a5 + 0x2c) = obj[NUMERO_DO_SLOT];
    *(undefined2 *)(a5 + 0x30) = obj[10];
    *(undefined2 *)(a5 + 0x34) = obj[DIRECAO_B7_COSTAS_B4];
    a5[0xc] = *(byte *)(obj + QUADRO);
    a5[0x65] = *(byte *)((int)obj + 0x65);
    *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  return;
}

/* $0CA6E  Distancia ao quadrado ate cada jogador e escolha do alvo. */
void ia_distancias(void)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int obj;
  
  iVar3 = (int)*(short *)(obj + REGISTRO_DE_IA);
  *(undefined1 *)(iVar3 + 1) = 0;
  if ((-1 < *(char *)(obj + VULNERABILIDADE)) && (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0)) {
    iVar1 = sub_0CAAE();
    *(int *)(iVar3 + 2) = iVar1;
    if (-1 < iVar1) {
      *(undefined1 *)(iVar3 + 1) = 1;
    }
    uVar2 = sub_0CAAE();
    *(uint *)(iVar3 + 6) = uVar2;
    if ((-1 < (int)uVar2) && (uVar2 < *(uint *)(iVar3 + 2))) {
      *(undefined1 *)(iVar3 + 1) = 2;
    }
  }
  return;
}

/* $0CAAE */
int sub_0CAAE(void)

{
  int iVar1;
  ushort uVar2;
  ushort uVar3;
  char *a5;
  int obj;
  
  iVar1 = -1;
  if ((*a5 != '\0') && (-1 < a5[0x7b])) {
    uVar2 = *(ushort *)(a5 + 0x2c) - *(ushort *)(obj + X_BASE);
    if (*(ushort *)(a5 + 0x2c) < *(ushort *)(obj + X_BASE)) {
      uVar2 = -uVar2;
    }
    uVar3 = *(ushort *)(a5 + 0x30) - *(ushort *)(obj + Z_BASE);
    if (*(ushort *)(a5 + 0x30) < *(ushort *)(obj + Z_BASE)) {
      uVar3 = -uVar3;
    }
    iVar1 = (uint)uVar3 * (uint)uVar3 + (uint)uVar2 * (uint)uVar2;
  }
  return iVar1;
}

/* $0CADC  Entrega as quatro vagas de ataque em $ED5C-$ED5F. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ia_distribui_vagas(void)

{
  ushort uVar1;
  ushort uVar2;
  
  uVar2 = vaga_p2_esquerda;
  uVar1 = vaga_p1_esquerda;
  ia_calcula_vagas();
  if ((((char)uVar1 != '\0') && ((char)(uVar1 >> 8) != '\0')) &&
     ((ushort)(uVar1 << 8 | uVar1 >> 8) == vaga_p1_esquerda)) {
    vaga_p1_esquerda = uVar1;
  }
  if ((((char)uVar2 != '\0') && ((char)(uVar2 >> 8) != '\0')) &&
     ((ushort)(uVar2 << 8 | uVar2 >> 8) == vaga_p2_esquerda)) {
    vaga_p2_esquerda = uVar2;
  }
  return;
}

/* $0CB1C  Dois inimigos mais proximos por jogador. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ia_calcula_vagas(void)

{
  undefined2 unaff_D2w;
  
  vaga_p1_esquerda = 0;
  ia_dois_mais_proximos();
  vaga_p1_esquerda = unaff_D2w;
  ia_dois_mais_proximos();
  vaga_p1_esquerda = CONCAT22(vaga_p1_esquerda,unaff_D2w);
  return;
}

/* $0CB42  Escolhe o lado de cada um pelo X. */
/* WARNING: Removing unreachable block (ram,0x0000cb5e) */
/* WARNING: Removing unreachable block (ram,0x0000cb6e) */
/* WARNING: Removing unreachable block (ram,0x0000cb70) */
/* WARNING: Removing unreachable block (ram,0x0000cb74) */
/* WARNING: Removing unreachable block (ram,0x0000cb82) */
/* WARNING: Removing unreachable block (ram,0x0000cb84) */
/* WARNING: Removing unreachable block (ram,0x0000cb88) */
/* WARNING: Removing unreachable block (ram,0x0000cb8c) */
/* WARNING: Removing unreachable block (ram,0x0000cb98) */

undefined4 ia_dois_mais_proximos(void)

{
  undefined4 uVar1;
  
  uVar1 = ia_varre_registros();
  return uVar1;
}

/* $0CBA0  Varre os 16 registros de $ED60. */
void ia_varre_registros(void)

{
  uint uVar1;
  uint in_D0;
  uint uVar2;
  uint in_D1;
  uint uVar3;
  short unaff_D4w;
  char unaff_D6b;
  short unaff_D7w;
  int unaff_A4;
  
  do {
    uVar2 = in_D0;
    uVar3 = in_D1;
    if (((unaff_D6b == *(char *)(unaff_A4 + 1)) &&
        (uVar1 = *(uint *)(unaff_A4 + unaff_D7w), uVar2 = uVar1, uVar3 = in_D0, in_D0 <= uVar1)) &&
       (uVar2 = in_D0, uVar3 = in_D1, uVar1 < in_D1)) {
      uVar3 = uVar1;
    }
    unaff_A4 = unaff_A4 + 10;
    unaff_D4w = unaff_D4w + -1;
    in_D0 = uVar2;
    in_D1 = uVar3;
  } while (unaff_D4w != -1);
  return;
}
