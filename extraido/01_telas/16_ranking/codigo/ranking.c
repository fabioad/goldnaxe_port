/*
 * Golden Axe (Sega System 16B) - Ranking: calculo da forca, letras e personagem
 * Pseudo-C do Ghidra 12.1.3, ROM $0480A a $053D7. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define ORDEM_DE_DESENHO           0x09
#define PALETA                     0x0B
#define DIRECAO_B7_COSTAS_B4       0x0C
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define DURACAO_DO_PASSO           0x24
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define Y_BASE                     0x34
#define VEL_X                      0x40
#define ACEL_Z                     0x48
#define OBJETO_ACOPLADO            0x80

/* $0480A */
undefined2 sub_0480A(void)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  char *extraout_A1;
  
  pcVar3 = (char *)0x1101cb;
  pcVar2 = (char *)0x522d;
  while( true ) {
    cVar1 = *pcVar2;
    *pcVar3 = cVar1;
    if (cVar1 == '\0') break;
    pcVar3 = pcVar3 + 2;
    pcVar2 = pcVar2 + 1;
  }
  sub_04F2E();
  pcVar2 = (char *)0x5231;
  pcVar3 = extraout_A1;
  do {
    pcVar3 = pcVar3 + 2;
    cVar1 = *pcVar2;
    *pcVar3 = cVar1;
    pcVar2 = pcVar2 + 1;
  } while (cVar1 != '\0');
  return 0x8200;
}

/* $0484A  Ranking. */
void tela_ranking(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $04A7A */
void sub_04A7A(void)

{
  short extraout_D1w;
  undefined1 uVar1;
  
  do {
    uVar1 = 1;
    espera_quadro();
    sub_04A90();
    if (!(bool)uVar1) {
      return;
    }
  } while (extraout_D1w != 0);
  return;
}

/* $04A90 */
void sub_04A90(void)

{
  return;
}

/* $04AA8 */
void sub_04AA8(void)

{
  ushort uVar1;
  uint in_D0;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  short sVar6;
  ushort in_D1w;
  undefined1 *in_A0;
  int unaff_A2;
  
  uVar2 = (in_D0 & 0xffff) * 100;
  uVar1 = (short)(uVar2 % (uint)in_D1w) * 2;
  iVar3 = CONCAT22((short)(uVar2 / in_D1w),uVar1);
  if (in_D1w <= uVar1) {
    iVar3 = iVar3 + 0x10000;
  }
  uVar4 = (uint)(short)((uint)iVar3 >> 0x10);
  uVar2 = uVar4 / 100;
  if (uVar2 != 0) {
    *in_A0 = *(undefined1 *)(unaff_A2 + (short)uVar2);
    in_A0[0x80] = *(undefined1 *)(unaff_A2 + 10 + (int)(short)uVar2);
  }
  uVar5 = (uint)(short)(uVar4 % 100);
  uVar4 = uVar5 / 10;
  if ((uVar4 != 0) || (uVar2 != 0)) {
    sVar6 = (short)uVar4;
    in_A0[2] = *(undefined1 *)(unaff_A2 + sVar6);
    in_A0[0x82] = *(undefined1 *)(unaff_A2 + 10 + (int)sVar6);
  }
  sVar6 = (short)(uVar5 % 10);
  in_A0[4] = *(undefined1 *)(unaff_A2 + sVar6);
  in_A0[0x84] = *(undefined1 *)(unaff_A2 + 10 + (int)sVar6);
  return;
}

/* $04AC2 */
void sub_04AC2(void)

{
  uint uVar1;
  short in_D0w;
  short sVar3;
  uint uVar2;
  uint unaff_D4;
  undefined1 *in_A0;
  int unaff_A2;
  
  uVar1 = (uint)(int)in_D0w / 100;
  if ((uVar1 != 0) || ((unaff_D4 & 1) != 0)) {
    sVar3 = (short)uVar1;
    *in_A0 = *(undefined1 *)(unaff_A2 + sVar3);
    in_A0[0x80] = *(undefined1 *)(unaff_A2 + 10 + (int)sVar3);
    unaff_D4 = unaff_D4 | 1;
  }
  uVar2 = (uint)(short)((uint)(int)in_D0w % 100);
  uVar1 = uVar2 / 10;
  if ((uVar1 != 0) || ((unaff_D4 & 1) != 0)) {
    sVar3 = (short)uVar1;
    in_A0[2] = *(undefined1 *)(unaff_A2 + sVar3);
    in_A0[0x82] = *(undefined1 *)(unaff_A2 + 10 + (int)sVar3);
  }
  sVar3 = (short)(uVar2 % 10);
  in_A0[4] = *(undefined1 *)(unaff_A2 + sVar3);
  in_A0[0x84] = *(undefined1 *)(unaff_A2 + 10 + (int)sVar3);
  return;
}

/* $04B0A */
void sub_04B0A(void)

{
  ushort in_D0w;
  char *pcVar1;
  char *in_A1;
  
  if (in_D0w < 1000) {
    return;
  }
  pcVar1 = s_GREAT__0000520c;
  if ((0x5db < in_D0w) && (pcVar1 = s_WONDERFUL__00005217, 1999 < in_D0w)) {
    sub_04DCE();
    return;
  }
  while( true ) {
    if (*pcVar1 == '\0') break;
    *in_A1 = *pcVar1;
    in_A1 = in_A1 + 2;
    pcVar1 = pcVar1 + 1;
  }
  return;
}

/* $04B30 */
void sub_04B30(void)

{
  ushort uVar1;
  char cVar2;
  byte bVar3;
  ushort uVar4;
  undefined2 in_D0w;
  ushort uVar5;
  short sVar6;
  char *pcVar7;
  undefined4 *puVar8;
  int in_A1;
  undefined2 *obj;
  
  *obj = 0x8000;
  *(code **)(obj + 1) = personagem_do_ranking;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
  *(undefined1 *)((int)obj + 0xd) = 0x81;
  *(undefined1 *)(obj + 0x12) = 1;
  puVar8 = (undefined4 *)
           ((int)(short)((ushort)*(byte *)(in_A1 + 0x37) << 2) +
           (short)((ushort)*(byte *)(in_A1 + 0x37) * 2) + 0x5176);
  *(undefined4 *)(obj + Z) = *puVar8;
  *(undefined1 *)((int)obj + PALETA) = *(undefined1 *)(puVar8 + 1);
  obj[0x16] = in_D0w;
  obj[Y] = 0x14a8;
  obj[0x1a] = 0x10c0;
  uVar4 = (ushort)*(byte *)((int)obj + PALETA);
  bVar3 = *(byte *)((short)uVar4 + -0xf00);
  uVar5 = (ushort)bVar3;
  if (0x3e < uVar5) {
    if (ram_F000 < 0x3f) {
      ram_F000 = ram_F000 + 1;
      sub_03FAC();
      FUN_0000402c();
      return;
    }
    if ((char)ram_F001 < '\0') {
      *(undefined1 *)(obj + 5) = 0;
      return;
    }
    sub_03FAC();
    FUN_0000402c();
    return;
  }
  *(byte *)(obj + 5) = bVar3;
  *(byte *)((short)uVar4 + -0xf00) = bVar3;
  uVar1 = *(ushort *)((short)(uVar5 << 1) + -0xf80);
  if ((-1 < (short)uVar1) && (uVar1 != uVar4)) {
    *(undefined1 *)((short)uVar1 + -0xf00) = 0xff;
  }
  *(ushort *)((short)(uVar5 << 1) + -0xf80) = uVar4;
  *(char *)((short)uVar5 + -0xfc0) = *(char *)((short)uVar5 + -0xfc0) + '\x01';
  if (bVar3 != ram_F001) {
    return;
  }
  sVar6 = 0x3e;
  pcVar7 = (char *)((short)uVar5 + -0xfbf);
  while ((uVar5 != 0x3e && (sVar6 = sVar6 + -1, sVar6 != -1))) {
LAB_00003fec:
    uVar5 = uVar5 + 1;
    cVar2 = *pcVar7;
    pcVar7 = pcVar7 + 1;
    if (cVar2 == '\0') {
LAB_00004008:
      ram_F001 = (char)uVar5;
      return;
    }
  }
  if (uVar5 == 0x3e) {
    pcVar7 = &ram_F040;
    uVar5 = 0xffff;
    sVar6 = sVar6 + -1;
    if (sVar6 != -1) goto LAB_00003fec;
  }
  uVar5 = 0xffff;
  goto LAB_00004008;
}

/* $04B80  Manipulador de objeto. */
void personagem_do_ranking(void)

{
  byte *pbVar1;
  byte bVar2;
  int obj;
  
  if (ram_EC2C != '\0') {
    pbVar1 = (byte *)(obj + ACEL_Z);
    bVar2 = *pbVar1;
    *pbVar1 = *pbVar1 | 0x80;
    if (bVar2 == 0) {
      sub_04B0A();
      sub_04BAC();
    }
  }
  restaura_posicao();
  script_simples_salvando();
  desenha_base_centro();
  return;
}

/* $04BAC */
void sub_04BAC(void)

{
  int obj;
  
  *(undefined2 *)(obj + OBJETO_ACOPLADO) = 0x8000;
  *(code **)(obj + 0x82) = espada_do_ranking;
  *(undefined1 *)(obj + 0x8c) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
  *(undefined1 *)(obj + 0x8b) = 0x12;
  *(undefined **)(obj + 0xa8) = &DAT_000051a6;
  *(undefined1 *)(obj + 0xa4) = 1;
  *(undefined2 *)(obj + 0xac) = *(undefined2 *)(obj + X_BASE);
  *(undefined2 *)(obj + 0xb0) = *(undefined2 *)(obj + Z_BASE);
  *(short *)(obj + 0xb4) = *(short *)(obj + VEL_X) + *(short *)(obj + Y_BASE) + -0x7e;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $04C00  Manipulador de objeto. */
void espada_do_ranking(void)

{
  undefined1 uVar1;
  int obj;
  
  restaura_posicao();
  uVar1 = 0x82;
  if (*(byte *)(obj + DURACAO_DO_PASSO) < 3) {
    uVar1 = 0x12;
  }
  *(undefined1 *)(obj + PALETA) = uVar1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $04C32 */
void sub_04C32(void)

{
  byte bVar1;
  byte bVar2;
  short sVar3;
  ushort uVar4;
  ushort uVar5;
  undefined4 uVar6;
  ushort uVar7;
  byte *pbVar8;
  byte *pbVar9;
  ushort *puVar10;
  int obj;
  
  if ((ram_EC2D != '\0') && (ram_ECE8 != 0xc0)) {
    ram_ECE8 = ram_ECE8 + 4;
    ram_C0B4 = ram_C0B4 + -4;
    ram_C1B4 = ram_C1B4 + -4;
  }
  if (ram_EC2C == '\0') {
    bVar1 = *(byte *)(obj + ESTADO);
    *(byte *)(obj + ESTADO) = bVar1 ^ 1;
    if ((bVar1 & 1) != 0) {
      return;
    }
    pbVar8 = &DAT_00102000;
    uVar5 = 0;
    uVar4 = 0;
    do {
      bVar1 = *pbVar8;
      *pbVar8 = *pbVar8 - 1;
      pbVar9 = pbVar8 + 2;
      if ((char)*pbVar9 < '\0') {
        uVar4 = uVar4 + 1;
        if (0x16 < uVar4) {
          ram_EC2C = 0xff;
          return;
        }
      }
      else {
        *pbVar9 = *pbVar9 - 1;
        sVar3 = (short)CONCAT31(0x1100,pbVar8[1]) * 2;
        uVar6 = CONCAT22(0x11,sVar3);
        bVar2 = bVar1;
        if (0x1b < bVar1) {
          bVar2 = bVar1 - 0x1c;
          uVar6 = CONCAT31((int3)((uint)uVar6 >> 8),(char)sVar3 + -0x48);
        }
        uVar7 = (ushort)pbVar8[3];
        puVar10 = (ushort *)
                  CONCAT22((short)((uint)uVar6 >> 0x10),(ushort)bVar2 * 0x80 + (short)uVar6);
        do {
          if (bVar1 != 0) {
            if (bVar1 == 0x1c) {
              puVar10[0x6e4] = *puVar10;
            }
            else {
              puVar10[-0x40] = *puVar10;
            }
          }
          *puVar10 = *puVar10 & 0xfe00;
          uVar7 = uVar7 - 1;
          puVar10 = puVar10 + 1;
        } while (uVar7 != 0xffff);
      }
      pbVar8 = pbVar8 + 4;
      uVar4 = uVar4 + 1;
      if (uVar4 == 0xc) {
        ram_EC2D = -1;
      }
      uVar5 = uVar5 + 1;
    } while (uVar5 < 0x17);
    return;
  }
  return;
}

/* $04CE2 */
void sub_04CE2(void)

{
  ushort uVar1;
  short sVar2;
  short unaff_D3w;
  ushort *puVar3;
  undefined4 *puVar4;
  short *psVar5;
  undefined4 *puVar6;
  
  func_0x00004dfc();
  if (-1 < unaff_D3w) {
    sub_04D76();
    uVar1 = sub_04DDA();
    if (ram_FC00 == -1) {
      uVar1 = sub_04DBC();
    }
    psVar5 = &ram_FC02;
    ram_FC00 = ram_FC00 + 1;
    puVar3 = &DAT_0000514a;
    while (uVar1 < *puVar3) {
      psVar5 = psVar5 + 1;
      puVar3 = puVar3 + 1;
    }
    *psVar5 = *psVar5 + 1;
    ram_FC1A = sub_04D50();
    sVar2 = 6;
    puVar4 = (undefined4 *)&ram_FC00;
    puVar6 = &ram_FC1C;
    do {
      *puVar6 = *puVar4;
      sVar2 = sVar2 + -1;
      puVar4 = puVar4 + 1;
      puVar6 = puVar6 + 1;
    } while (sVar2 != -1);
    return;
  }
  return;
}

/* $04CF6 */
void sub_04CF6(void)

{
  ushort uVar1;
  short sVar2;
  short unaff_D3w;
  ushort *puVar3;
  undefined4 *puVar4;
  short *psVar5;
  undefined4 *puVar6;
  
  func_0x00004e0c();
  if (-1 < unaff_D3w) {
    sub_04D76();
    uVar1 = sub_04DDA();
    if (ram_FC00 == -1) {
      uVar1 = sub_04DBC();
    }
    psVar5 = &ram_FC02;
    ram_FC00 = ram_FC00 + 1;
    puVar3 = &DAT_0000514a;
    while (uVar1 < *puVar3) {
      psVar5 = psVar5 + 1;
      puVar3 = puVar3 + 1;
    }
    *psVar5 = *psVar5 + 1;
    ram_FC1A = sub_04D50();
    sVar2 = 6;
    puVar4 = (undefined4 *)&ram_FC00;
    puVar6 = &ram_FC1C;
    do {
      *puVar6 = *puVar4;
      sVar2 = sVar2 + -1;
      puVar4 = puVar4 + 1;
      puVar6 = puVar6 + 1;
    } while (sVar2 != -1);
    return;
  }
  return;
}

/* $04D06 */
void sub_04D06(void)

{
  ushort uVar1;
  short sVar2;
  ushort *puVar3;
  undefined4 *puVar4;
  short *psVar5;
  undefined4 *puVar6;
  
  sub_04D76();
  uVar1 = sub_04DDA();
  if (ram_FC00 == -1) {
    uVar1 = sub_04DBC();
  }
  psVar5 = &ram_FC02;
  ram_FC00 = ram_FC00 + 1;
  puVar3 = &DAT_0000514a;
  while (uVar1 < *puVar3) {
    psVar5 = psVar5 + 1;
    puVar3 = puVar3 + 1;
  }
  *psVar5 = *psVar5 + 1;
  ram_FC1A = sub_04D50();
  sVar2 = 6;
  puVar4 = (undefined4 *)&ram_FC00;
  puVar6 = &ram_FC1C;
  do {
    *puVar6 = *puVar4;
    sVar2 = sVar2 + -1;
    puVar4 = puVar4 + 1;
    puVar6 = puVar6 + 1;
  } while (sVar2 != -1);
  return;
}

/* $04D50 */
void sub_04D50(void)

{
  sub_04D5C();
  return;
}

/* $04D5C */
void sub_04D5C(void)

{
  ushort uVar1;
  ushort uVar2;
  short sVar3;
  ushort *in_A0;
  
  uVar2 = 0;
  sVar3 = 0xc;
  do {
    uVar1 = *in_A0 ^ uVar2;
    uVar2 = uVar1 >> 1;
    if ((uVar1 & 1) != 0) {
      uVar2 = uVar2 ^ 0x8810;
    }
    sVar3 = sVar3 + -1;
    in_A0 = in_A0 + 1;
  } while (sVar3 != -1);
  return;
}

/* $04D76 */
void sub_04D76(void)

{
  short sVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  undefined1 in_CF;
  
  puVar3 = (undefined4 *)&ram_FC00;
  puVar2 = &ram_FC1C;
  sub_04D50();
  sub_04D96();
  if (!(bool)in_CF) {
    puVar2 = (undefined4 *)&ram_FC00;
    puVar3 = &ram_FC1C;
    sub_04D50();
    sub_04D96();
    if (!(bool)in_CF) {
      sub_04DBC();
      return;
    }
  }
  sVar1 = 6;
  do {
    *puVar3 = *puVar2;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}

/* $04D96 */
void sub_04D96(void)

{
  short in_D0w;
  short sVar1;
  uint uVar2;
  uint *unaff_A4;
  bool in_ZF;
  
  if (!in_ZF) {
    return;
  }
  if (in_D0w == 0) {
    uVar2 = 0;
    sVar1 = 5;
    do {
      uVar2 = *unaff_A4 | uVar2;
      sVar1 = sVar1 + -1;
      unaff_A4 = unaff_A4 + 1;
    } while (sVar1 != -1);
    if (uVar2 == 0) {
      return;
    }
  }
  return;
}

/* $04DBC */
void sub_04DBC(void)

{
  short sVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  
  sVar1 = 0xd;
  puVar2 = &DAT_0000515a;
  puVar3 = &ram_FC00;
  do {
    *puVar3 = *puVar2;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}

/* $04DCE */
void sub_04DCE(void)

{
  char *in_A0;
  char *in_A1;
  
  while( true ) {
    if (*in_A0 == '\0') break;
    *in_A1 = *in_A0;
    in_A1 = in_A1 + 2;
    in_A0 = in_A0 + 1;
  }
  return;
}

/* $04DDA */
void sub_04DDA(void)

{
  byte bVar1;
  ushort in_D0w;
  char unaff_D5b;
  ushort *puVar2;
  
  bVar1 = ram_E037;
  if (unaff_D5b != '\x01') {
    bVar1 = ram_E0B7;
  }
  puVar2 = (ushort *)((short)((ushort)bVar1 * 2) + -0x3ee);
  if (*puVar2 <= in_D0w) {
    *puVar2 = in_D0w;
  }
  return;
}

/* $04DFC */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_04DFC(void)

{
  short sVar2;
  int iVar1;
  ushort uVar3;
  ushort extraout_D1w;
  ushort extraout_D1w_00;
  ushort extraout_D1w_01;
  short sVar4;
  uint unaff_D4;
  char unaff_D5b;
  uint uVar5;
  uint uVar6;
  ushort uVar7;
  short *psVar8;
  char *pcVar9;
  int extraout_A1;
  char *pcVar10;
  
  pcVar9 = (char *)0x1100b5;
  uVar3 = (ushort)ram_ECCE;
  psVar8 = (short *)0xffffe044;
  sVar4 = 4;
  while (psVar8 = psVar8 + -1, *psVar8 == 0) {
    sVar4 = sVar4 + -1;
    if (sVar4 == -1) {
      return;
    }
  }
  if (unaff_D5b != '\0') {
    sub_04DCE();
    pcVar9 = (char *)(extraout_A1 + 0x5e);
    uVar3 = extraout_D1w;
  }
  sVar2 = 0;
  uVar7 = 1;
  do {
    pcVar9 = pcVar9 + 0x80;
    if (uVar7 <= (ushort)(sVar4 + 1U)) {
      sub_04FEE();
      sub_04F2E();
      unaff_D4 = 0;
      sVar2 = sub_04F2E();
      uVar3 = extraout_D1w_00;
    }
    uVar7 = uVar7 + 1;
  } while (uVar7 < 6);
  if (unaff_D5b != '\0') {
    iVar1 = CONCAT22((short)(((uint)pcVar9 & 0x100fff) >> 0x10),
                     (short)((uint)pcVar9 & 0x100fff) + -0x1000);
    sub_04DCE();
    sub_04F2E();
    sub_04DCE();
    sub_04F2E();
    sVar2 = sub_04DCE();
    unaff_D4 = 2;
    pcVar9 = (char *)(iVar1 + 0x590);
    uVar3 = extraout_D1w_01;
    if (unaff_D5b != '\x02') {
      pcVar9 = (char *)(iVar1 + 0x588);
    }
  }
  uVar7 = (short)((uint)(int)sVar2 % (uint)uVar3) * 2;
  iVar1 = CONCAT22((short)((uint)(int)sVar2 / (uint)uVar3),uVar7);
  if (uVar3 <= uVar7) {
    iVar1 = iVar1 + 0x10000;
  }
  sVar4 = (short)((uint)iVar1 >> 0x10);
  sVar2 = (short)unaff_D4;
  if (sVar2 == 2) {
    sVar4 = sVar4 + 300;
  }
  if (unaff_D5b != '\0') {
    uVar5 = (uint)sVar4;
    if (sVar2 != 0) {
      uVar6 = uVar5 / 1000;
      if (uVar6 != 0) {
        if (sVar2 == 2) {
          *pcVar9 = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 1];
          pcVar9[0x80] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 0xb];
        }
        else {
          *pcVar9 = (char)uVar6 + '0';
        }
        unaff_D4 = unaff_D4 | 0x80000000;
      }
      pcVar9 = pcVar9 + 2;
      uVar5 = (uint)(short)(uVar5 % 1000);
    }
    uVar6 = uVar5 / 100;
    if ((uVar6 != 0) || ((unaff_D4 & 0x80000000) != 0)) {
      if ((short)unaff_D4 == 2) {
        *pcVar9 = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 1];
        pcVar9[0x80] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 0xb];
      }
      else {
        *pcVar9 = (char)uVar6 + '0';
      }
      unaff_D4 = unaff_D4 | 0x80000000;
    }
    uVar6 = (uint)(short)(uVar5 % 100);
    uVar5 = uVar6 / 10;
    uVar6 = uVar6 % 10;
    uVar3 = (ushort)unaff_D4;
    sVar4 = (short)uVar5;
    if (uVar3 < 2) {
      if (((uVar3 == 1) || (sVar4 != 0)) || ((unaff_D4 & 0x80000000) != 0)) {
        pcVar9[2] = (char)uVar5 + '0';
      }
    }
    else {
      pcVar9[2] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 1];
      pcVar9[0x82] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 0xb];
    }
    sVar4 = (short)uVar6;
    pcVar10 = pcVar9 + 4;
    if (uVar3 != 0) {
      if (uVar3 != 1) {
        pcVar9[0x84] = '.';
        pcVar9[6] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 1];
        pcVar9[0x86] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 0xb];
        return;
      }
      *pcVar10 = '.';
      pcVar10 = pcVar9 + 6;
    }
    *pcVar10 = (char)uVar6 + '0';
    return;
  }
  return;
}

/* $04E0C */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_04E0C(void)

{
  short sVar2;
  int iVar1;
  ushort uVar3;
  ushort extraout_D1w;
  ushort extraout_D1w_00;
  ushort extraout_D1w_01;
  short sVar4;
  uint unaff_D4;
  char unaff_D5b;
  uint uVar5;
  uint uVar6;
  ushort uVar7;
  short *psVar8;
  char *pcVar9;
  int extraout_A1;
  char *pcVar10;
  
  pcVar9 = (char *)0x1100db;
  uVar3 = (ushort)ram_ECCF;
  psVar8 = (short *)0xffffe0c4;
  sVar4 = 4;
  while (psVar8 = psVar8 + -1, *psVar8 == 0) {
    sVar4 = sVar4 + -1;
    if (sVar4 == -1) {
      return;
    }
  }
  if (unaff_D5b != '\0') {
    sub_04DCE();
    pcVar9 = (char *)(extraout_A1 + 0x5e);
    uVar3 = extraout_D1w;
  }
  sVar2 = 0;
  uVar7 = 1;
  do {
    pcVar9 = pcVar9 + 0x80;
    if (uVar7 <= (ushort)(sVar4 + 1U)) {
      sub_04FEE();
      sub_04F2E();
      unaff_D4 = 0;
      sVar2 = sub_04F2E();
      uVar3 = extraout_D1w_00;
    }
    uVar7 = uVar7 + 1;
  } while (uVar7 < 6);
  if (unaff_D5b != '\0') {
    iVar1 = CONCAT22((short)(((uint)pcVar9 & 0x100fff) >> 0x10),
                     (short)((uint)pcVar9 & 0x100fff) + -0x1000);
    sub_04DCE();
    sub_04F2E();
    sub_04DCE();
    sub_04F2E();
    sVar2 = sub_04DCE();
    unaff_D4 = 2;
    pcVar9 = (char *)(iVar1 + 0x590);
    uVar3 = extraout_D1w_01;
    if (unaff_D5b != '\x02') {
      pcVar9 = (char *)(iVar1 + 0x588);
    }
  }
  uVar7 = (short)((uint)(int)sVar2 % (uint)uVar3) * 2;
  iVar1 = CONCAT22((short)((uint)(int)sVar2 / (uint)uVar3),uVar7);
  if (uVar3 <= uVar7) {
    iVar1 = iVar1 + 0x10000;
  }
  sVar4 = (short)((uint)iVar1 >> 0x10);
  sVar2 = (short)unaff_D4;
  if (sVar2 == 2) {
    sVar4 = sVar4 + 300;
  }
  if (unaff_D5b != '\0') {
    uVar5 = (uint)sVar4;
    if (sVar2 != 0) {
      uVar6 = uVar5 / 1000;
      if (uVar6 != 0) {
        if (sVar2 == 2) {
          *pcVar9 = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 1];
          pcVar9[0x80] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 0xb];
        }
        else {
          *pcVar9 = (char)uVar6 + '0';
        }
        unaff_D4 = unaff_D4 | 0x80000000;
      }
      pcVar9 = pcVar9 + 2;
      uVar5 = (uint)(short)(uVar5 % 1000);
    }
    uVar6 = uVar5 / 100;
    if ((uVar6 != 0) || ((unaff_D4 & 0x80000000) != 0)) {
      if ((short)unaff_D4 == 2) {
        *pcVar9 = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 1];
        pcVar9[0x80] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[(short)uVar6 + 0xb];
      }
      else {
        *pcVar9 = (char)uVar6 + '0';
      }
      unaff_D4 = unaff_D4 | 0x80000000;
    }
    uVar6 = (uint)(short)(uVar5 % 100);
    uVar5 = uVar6 / 10;
    uVar6 = uVar6 % 10;
    uVar3 = (ushort)unaff_D4;
    sVar4 = (short)uVar5;
    if (uVar3 < 2) {
      if (((uVar3 == 1) || (sVar4 != 0)) || ((unaff_D4 & 0x80000000) != 0)) {
        pcVar9[2] = (char)uVar5 + '0';
      }
    }
    else {
      pcVar9[2] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 1];
      pcVar9[0x82] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 0xb];
    }
    sVar4 = (short)uVar6;
    pcVar10 = pcVar9 + 4;
    if (uVar3 != 0) {
      if (uVar3 != 1) {
        pcVar9[0x84] = '.';
        pcVar9[6] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 1];
        pcVar9[0x86] = s__abcdefgh_ijklmnopqrSTAGE_SCORE_D_000051af[sVar4 + 0xb];
        return;
      }
      *pcVar10 = '.';
      pcVar10 = pcVar9 + 6;
    }
    *pcVar10 = (char)uVar6 + '0';
    return;
  }
  return;
}

/* $04F2E */
void sub_04F2E(void)

{
  uint unaff_D4;
  ushort uVar1;
  char unaff_D5b;
  short unaff_D6w;
  uint uVar2;
  uint uVar3;
  short sVar4;
  char *in_A1;
  char *pcVar5;
  int unaff_A3;
  
  if (unaff_D5b == '\0') {
    return;
  }
  uVar2 = (uint)unaff_D6w;
  if ((short)unaff_D4 != 0) {
    uVar3 = uVar2 / 1000;
    if (uVar3 != 0) {
      if ((short)unaff_D4 == 2) {
        *in_A1 = *(char *)(unaff_A3 + (short)uVar3);
        in_A1[0x80] = *(char *)(unaff_A3 + 10 + (int)(short)uVar3);
      }
      else {
        *in_A1 = (char)uVar3 + '0';
      }
      unaff_D4 = unaff_D4 | 0x80000000;
    }
    in_A1 = in_A1 + 2;
    uVar2 = (uint)(short)(uVar2 % 1000);
  }
  uVar3 = uVar2 / 100;
  if ((uVar3 != 0) || ((unaff_D4 & 0x80000000) != 0)) {
    if ((short)unaff_D4 == 2) {
      *in_A1 = *(char *)(unaff_A3 + (short)uVar3);
      in_A1[0x80] = *(char *)(unaff_A3 + 10 + (int)(short)uVar3);
    }
    else {
      *in_A1 = (char)uVar3 + '0';
    }
    unaff_D4 = unaff_D4 | 0x80000000;
  }
  uVar3 = (uint)(short)(uVar2 % 100);
  uVar2 = uVar3 / 10;
  uVar3 = uVar3 % 10;
  uVar1 = (ushort)unaff_D4;
  sVar4 = (short)uVar2;
  if (uVar1 < 2) {
    if (((uVar1 == 1) || (sVar4 != 0)) || ((unaff_D4 & 0x80000000) != 0)) {
      in_A1[2] = (char)uVar2 + '0';
    }
  }
  else {
    in_A1[2] = *(char *)(unaff_A3 + sVar4);
    in_A1[0x82] = *(char *)(unaff_A3 + 10 + (int)sVar4);
  }
  sVar4 = (short)uVar3;
  pcVar5 = in_A1 + 4;
  if (uVar1 != 0) {
    if (uVar1 != 1) {
      in_A1[0x84] = '.';
      in_A1[6] = *(char *)(unaff_A3 + sVar4);
      in_A1[0x86] = *(char *)(unaff_A3 + 10 + (int)sVar4);
      return;
    }
    *pcVar5 = '.';
    pcVar5 = in_A1 + 6;
  }
  *pcVar5 = (char)uVar3 + '0';
  return;
}

/* $04FEE */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_04FEE(void)

{
  char cVar1;
  char unaff_D5b;
  char unaff_D6b;
  int in_A1;
  
  if (unaff_D5b != '\0') {
    if ((DAT_0000d343 & '\x01' << (ram0x0000d33a & 7)) == 0) {
      cVar1 = unaff_D6b * '\x02' + '/';
      *(char *)(in_A1 + 2) = cVar1;
      if (cVar1 != '9') {
        *(undefined1 *)(in_A1 + 4) = 0x2d;
        *(char *)(in_A1 + 6) = unaff_D6b * '\x02' + '0';
      }
      return;
    }
    *(char *)(in_A1 + 4) = unaff_D6b + '0';
  }
  return;
}

/* $0502E */
void sub_0502E(void)

{
  short sVar1;
  short sVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  
  sub_05094();
  sub_05094();
  sub_05094();
  sub_05094();
  sub_05094();
  puVar3 = (undefined2 *)0x110286;
  sVar2 = 0xd;
  sVar1 = 2;
  puVar4 = puVar3;
  do {
    do {
      *puVar3 = 0x600;
      sVar1 = sVar1 + -1;
      puVar3 = puVar3 + 1;
    } while (sVar1 != -1);
    puVar3 = puVar4 + 0x40;
    sVar2 = sVar2 + -1;
    sVar1 = 2;
    puVar4 = puVar3;
  } while (sVar2 != -1);
  return;
}

/* $05094 */
void sub_05094(void)

{
  uint in_D0;
  uint uVar1;
  uint uVar2;
  short sVar3;
  short sVar4;
  char in_D1b;
  short *in_A0;
  short *psVar5;
  
  uVar1 = in_D0 << 0x10 | in_D0 >> 0x10;
  do {
    uVar2 = uVar1 << 0x10 | uVar1 >> 0x10;
    psVar5 = in_A0;
    do {
      *psVar5 = (ushort)(byte)(in_D1b * '\x02') << 8;
      sVar4 = (short)(uVar2 >> 0x10);
      sVar3 = (short)uVar2 + -1;
      uVar2 = CONCAT22(sVar4,sVar3);
      psVar5 = psVar5 + 1;
    } while (sVar3 != -1);
    in_A0 = in_A0 + 0x40;
    sVar4 = sVar4 + -1;
    uVar1 = CONCAT22((short)(uVar1 >> 0x10),sVar4);
  } while (sVar4 != -1);
  return;
}

/* $050B4 */
void sub_050B4(void)

{
  uint uVar1;
  uint uVar2;
  short sVar3;
  short sVar4;
  short *in_A0;
  undefined2 *puVar5;
  undefined2 *puVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  
  puVar5 = (undefined2 *)(&DAT_00100c00 + *in_A0);
  uVar1 = *(uint *)(in_A0 + 1);
  puVar7 = *(undefined2 **)(in_A0 + 3);
  uVar2 = uVar1 << 0x10 | uVar1 >> 0x10;
  do {
    uVar2 = uVar2 << 0x10 | uVar2 >> 0x10;
    puVar6 = puVar5;
    puVar8 = puVar7;
    do {
      puVar7 = puVar8 + 1;
      *puVar6 = *puVar8;
      sVar4 = (short)(uVar2 >> 0x10);
      sVar3 = (short)uVar2 + -1;
      uVar2 = CONCAT22(sVar4,sVar3);
      puVar6 = puVar6 + 1;
      puVar8 = puVar7;
    } while (sVar3 != -1);
    puVar5 = puVar5 + 0x40;
    sVar4 = sVar4 + -1;
    uVar2 = CONCAT22((short)uVar1,sVar4);
  } while (sVar4 != -1);
  return;
}
