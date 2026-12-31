/*
 * Golden Axe (Sega System 16B) - Aparicao dos inimigos, reforcos e limites do chao
 * Pseudo-C do Ghidra 12.1.3, ROM $0C0DA a $0C38F. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define NUMERO_DO_SLOT             0x08
#define ORDEM_DE_DESENHO           0x09
#define FASE_DE_DECISAO            0x0F
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define Y_BASE                     0x34
#define REGISTRO_DE_IA             0x38
#define ALTURA_DO_CHAO             0x54

/* $0C0DA */
void sub_0C0DA(void)

{
  sub_0C348();
  return;
}

/* $0C0EE */
void sub_0C0EE(void)

{
  ushort uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_D6w;
  int obj;
  
  uVar1 = ram_ED3C + (*(short *)(obj + X) - camera_x);
  if ((uVar1 < 0x32a0) || (0x330f < uVar1)) {
    sub_0C348();
    *(undefined2 *)(obj + Z) = unaff_D6w;
    *(undefined2 *)(obj + Z_BASE) = unaff_D6w;
    *(undefined2 *)(obj + 0x1e) = unaff_D6w;
    *(undefined4 *)(obj + Y) = 0;
    *(undefined2 *)(obj + Y_BASE) = 0;
    *(undefined2 *)(obj + 0x20) = 0;
    *(undefined2 *)(obj + ALTURA_DO_CHAO) = 0;
    colisao_cenario();
    uVar2 = *(undefined2 *)(obj + X);
    uVar3 = *(undefined2 *)(obj + ALTURA_DO_CHAO);
  }
  else {
    uVar2 = 0x1310;
    uVar3 = 0x1320;
    *(undefined2 *)(obj + Z) = 0x1060;
    *(undefined2 *)(obj + Z_BASE) = 0x1060;
    *(undefined2 *)(obj + 0x1e) = 0x1060;
    *(undefined2 *)(obj + ALTURA_DO_CHAO) = 0x1320;
  }
  *(undefined2 *)(obj + X) = uVar2;
  *(undefined2 *)(obj + X_BASE) = uVar2;
  *(undefined2 *)(obj + 0x1c) = uVar2;
  *(undefined2 *)(obj + Y) = uVar3;
  *(undefined2 *)(obj + Y_BASE) = uVar3;
  *(undefined2 *)(obj + 0x20) = uVar3;
  return;
}

/* $0C174 */
void sub_0C174(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int obj;
  
  *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
  *(undefined2 *)(obj + 0x1c) = *(undefined2 *)(obj + X);
  *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
  *(undefined2 *)(obj + 0x1e) = *(undefined2 *)(obj + Z);
  *(undefined4 *)(obj + Y) = 0;
  *(undefined2 *)(obj + Y_BASE) = 0;
  *(undefined2 *)(obj + 0x20) = 0;
  *(undefined2 *)(obj + ALTURA_DO_CHAO) = 0;
  colisao_cenario();
  uVar1 = *(undefined2 *)(obj + X);
  uVar2 = *(undefined2 *)(obj + ALTURA_DO_CHAO);
  *(undefined2 *)(obj + X) = uVar1;
  *(undefined2 *)(obj + X_BASE) = uVar1;
  *(undefined2 *)(obj + 0x1c) = uVar1;
  *(undefined2 *)(obj + Y) = uVar2;
  *(undefined2 *)(obj + Y_BASE) = uVar2;
  *(undefined2 *)(obj + 0x20) = uVar2;
  return;
}

/* $0C18E */
void sub_0C18E(void)

{
  short sVar1;
  char *pcVar2;
  
  pcVar2 = &ram_C400;
  sVar1 = 0xf;
  while ((*pcVar2 != '\0' || (pcVar2[0x80] != '\0'))) {
    pcVar2 = pcVar2 + 0x100;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      return;
    }
  }
  inimigos_vivos = inimigos_vivos + 1;
  limpa_slot();
  pcVar2[0] = -0x80;
  pcVar2[1] = '\0';
  cria_registro_de_ia();
  return;
}

/* $0C1C8  Usa a tabela $38EF6. */
void aparicao_bonus(void)

{
  inimigos_vivos = 0;
  ram_ED56 = *(undefined4 *)((short)((ushort)fase << 2) + 0x38ef6);
  return;
}

/* $0C1D0 */
void sub_0C1D0(void)

{
  if (((ram_EC26 & 1) != 0) && (1 < numero_da_demo)) {
    inimigos_vivos = 0;
    ram_ED56 = &DAT_00038f0c;
    return;
  }
  inimigos_vivos = 0;
  ram_ED56 = (undefined *)*(undefined4 *)(&DAT_00038ee2 + (short)((ushort)fase << 2));
  return;
}

/* $0C20E  Dois esqueletos nos lados da tela. */
void aparicao_reforco(void)

{
  undefined2 uVar1;
  short sVar2;
  char *pcVar3;
  
  sub_0C218();
  pcVar3 = &ram_C400;
  sVar2 = 0xf;
  while ((*pcVar3 != '\0' || (pcVar3[0x80] != '\0'))) {
    pcVar3 = pcVar3 + 0x100;
    sVar2 = sVar2 + -1;
    if (sVar2 == -1) {
      return;
    }
  }
  inimigos_vivos = inimigos_vivos + 1;
  limpa_slot();
  pcVar3[0] = -0x80;
  pcVar3[1] = '\0';
  sVar2 = camera_x + 0xc0;
  *(short *)(pcVar3 + 0x10) = sVar2;
  *(short *)(pcVar3 + 0x2c) = sVar2;
  *(short *)(pcVar3 + 0x1c) = sVar2;
  sub_0C0EE();
  uVar1 = *(undefined2 *)(pcVar3 + 0x30);
  *(undefined2 *)(pcVar3 + 0x14) = uVar1;
  *(undefined2 *)(pcVar3 + 0x30) = uVar1;
  *(undefined2 *)(pcVar3 + 0x1e) = uVar1;
  sub_26B1E();
  cria_registro_de_ia();
  return;
}

/* $0C218 */
void sub_0C218(void)

{
  undefined2 uVar1;
  short sVar2;
  short unaff_D7w;
  char *pcVar3;
  
  pcVar3 = &ram_C400;
  sVar2 = 0xf;
  while ((*pcVar3 != '\0' || (pcVar3[0x80] != '\0'))) {
    pcVar3 = pcVar3 + 0x100;
    sVar2 = sVar2 + -1;
    if (sVar2 == -1) {
      return;
    }
  }
  inimigos_vivos = inimigos_vivos + 1;
  limpa_slot();
  pcVar3[0] = -0x80;
  pcVar3[1] = '\0';
  sVar2 = unaff_D7w + camera_x;
  *(short *)(pcVar3 + 0x10) = sVar2;
  *(short *)(pcVar3 + 0x2c) = sVar2;
  *(short *)(pcVar3 + 0x1c) = sVar2;
  sub_0C0EE();
  uVar1 = *(undefined2 *)(pcVar3 + 0x30);
  *(undefined2 *)(pcVar3 + 0x14) = uVar1;
  *(undefined2 *)(pcVar3 + 0x30) = uVar1;
  *(undefined2 *)(pcVar3 + 0x1e) = uVar1;
  sub_26B1E();
  cria_registro_de_ia();
  return;
}

/* $0C274  Cria objetos cujo X de camera ja foi atingido. */
void aparicao_le_tabela(void)

{
  ushort *puVar1;
  short sVar2;
  ushort *puVar3;
  char *pcVar4;
  
  do {
    puVar1 = ram_ED56;
    puVar3 = ram_ED56 + 1;
    if (camera_x < *ram_ED56) {
      return;
    }
    pcVar4 = &ram_C400;
    sVar2 = 0xf;
    while ((*pcVar4 != '\0' || (pcVar4[0x80] != '\0'))) {
      pcVar4 = pcVar4 + 0x100;
      sVar2 = sVar2 + -1;
      if (sVar2 == -1) {
        return;
      }
    }
    ram_ED56 = ram_ED56 + 6;
    inimigos_vivos = inimigos_vivos + 1;
    limpa_slot();
    pcVar4[0] = -0x80;
    pcVar4[1] = '\0';
    *(ushort *)(pcVar4 + 0x10) = *puVar3;
    *(ushort *)(pcVar4 + 0x14) = puVar1[2];
    *(ushort *)(pcVar4 + 0x74) = puVar1[3];
    (**(code **)(puVar1 + 4))();
    cria_registro_de_ia();
  } while( true );
}

/* $0C2C8  Zera os dois objetos do inimigo. */
void limpa_slot(void)

{
  undefined1 uVar1;
  undefined1 uVar2;
  short sVar3;
  undefined4 *puVar4;
  undefined4 *obj;
  
  sVar3 = 0x3f;
  uVar1 = *(undefined1 *)(obj + MANIPULADOR);
  uVar2 = *(undefined1 *)(obj + ESTADO);
  puVar4 = obj;
  do {
    *puVar4 = 0;
    sVar3 = sVar3 + -1;
    puVar4 = puVar4 + 1;
  } while (sVar3 != -1);
  *(undefined1 *)(obj + MANIPULADOR) = uVar1;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
  *(undefined1 *)((int)obj + 0xd) = 1;
  *(undefined1 *)(obj + 3) = 0x80;
  *(undefined1 *)(obj + ESTADO) = uVar2;
  *(undefined1 *)((int)obj + 0x89) = 2;
  *(undefined1 *)((int)obj + 0x8d) = 1;
  return;
}

/* $0C306  Registro de 10 bytes em $ED60. */
void cria_registro_de_ia(void)

{
  byte bVar1;
  ushort uVar2;
  byte *pbVar3;
  int obj;
  
  bVar1 = *(byte *)(obj + NUMERO_DO_SLOT);
  uVar2 = bVar1 - 8 & 0x1e;
  pbVar3 = (byte *)((int)&registros_de_ia + (int)(short)(uVar2 * 5));
  pbVar3[0] = 0;
  pbVar3[1] = 0;
  pbVar3[2] = 0;
  pbVar3[3] = 0;
  *pbVar3 = bVar1;
  *(short *)(obj + REGISTRO_DE_IA) = (short)pbVar3;
  *(byte *)(obj + FASE_DE_DECISAO) = (byte)(uVar2 >> 1) & 7;
  return;
}

/* $0C336  Z minimo e maximo do trecho. */
uint limites_do_chao(void)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  short *psVar4;
  
  sub_0C342();
  uVar3 = (uint)ram_ED3C;
  for (psVar4 = (short *)&DAT_0000ccfa; (ushort)psVar4[3] < ram_ED3C; psVar4 = psVar4 + 3) {
  }
  if (*(char *)(psVar4 + 2) != '\0') {
    iVar2 = (int)(short)(ram_ED3C - *psVar4) * (int)(short)*(char *)((int)psVar4 + 5);
    iVar1 = (int)(short)*(char *)(psVar4 + 2);
    uVar3 = iVar2 % iVar1 << 0x10 | iVar2 / iVar1 & 0xffffU;
  }
  return uVar3;
}

/* $0C342 */
uint sub_0C342(void)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  short *in_A0;
  
  uVar3 = (uint)ram_ED3C;
  for (; (ushort)in_A0[3] < ram_ED3C; in_A0 = in_A0 + 3) {
  }
  if (*(char *)(in_A0 + 2) != '\0') {
    iVar2 = (int)(short)(ram_ED3C - *in_A0) * (int)(short)*(char *)((int)in_A0 + 5);
    iVar1 = (int)(short)*(char *)(in_A0 + 2);
    uVar3 = iVar2 % iVar1 << 0x10 | iVar2 / iVar1 & 0xffffU;
  }
  return uVar3;
}

/* $0C348 */
void sub_0C348(void)

{
  ushort in_D0w;
  int in_A0;
  
  for (; *(ushort *)(in_A0 + 6) < in_D0w; in_A0 = in_A0 + 6) {
  }
  return;
}

/* $0C36E */
void sub_0C36E(void)

{
  return;
}
