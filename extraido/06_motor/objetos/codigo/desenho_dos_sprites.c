/*
 * Golden Axe (Sega System 16B) - Desenho: quadro, zoom, recorte e registro de sprite do hardware
 * Pseudo-C do Ghidra 12.1.3, ROM $040C4 a $0458D. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define NUMERO_DO_SLOT             0x08
#define ORDEM_DE_DESENHO           0x09
#define DIRECAO_B7_COSTAS_B4       0x0C
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define Z_BASE                     0x30
#define Y_BASE                     0x34

/* $040C4  Le a tabela de quadros $61320. */
void quadro_para_sprite(void)

{
  return;
}

/* $040E6 */
void sub_040E6(void)

{
  undefined4 uVar1;
  short sVar2;
  short sVar3;
  ushort uVar4;
  byte bVar5;
  ushort *puVar6;
  ushort *puVar7;
  ushort *puVar8;
  bool bVar9;
  
  puVar6 = (ushort *)&ram_E604;
  puVar7 = (ushort *)&ram_E604;
  sVar2 = ram_E602;
  if (-1 < ram_E602) {
    while( true ) {
      puVar7 = puVar6 + 3;
      bVar9 = sVar2 == 0;
      sVar2 = sVar2 + -1;
      if (bVar9) break;
      uVar4 = *puVar6;
      bVar5 = *(byte *)(puVar6 + 2);
      sVar3 = sVar2;
      puVar8 = puVar6;
      do {
        if ((*puVar7 <= uVar4) && ((uVar4 != *puVar7 || (bVar5 < *(byte *)(puVar7 + 2))))) {
          uVar4 = *puVar7;
          bVar5 = *(byte *)(puVar7 + 2);
          puVar8 = puVar7;
        }
        puVar7 = puVar7 + 3;
        sVar3 = sVar3 + -1;
      } while (sVar3 != -1);
      uVar1 = *(undefined4 *)puVar8;
      uVar4 = puVar8[2];
      *(undefined4 *)puVar8 = *(undefined4 *)puVar6;
      puVar8[2] = puVar6[2];
      puVar7 = puVar6 + 2;
      *(undefined4 *)puVar6 = uVar1;
      puVar6 = puVar6 + 3;
      *puVar7 = uVar4;
    }
  }
  puVar7[0] = 0xffff;
  puVar7[1] = 0xffff;
  puVar7[2] = 0xffff;
  return;
}

/* $0413E */
void sub_0413E(void)

{
  undefined1 uVar1;
  int extraout_A0;
  int obj;
  
  uVar1 = sub_04192();
  *(undefined1 *)(extraout_A0 + (short)((ushort)(*(byte *)(obj + 0xd) & 3) << 6)) = uVar1;
  return;
}

/* $04152  Altura e largura depois do zoom. */
void dimensoes_do_quadro(void)

{
  byte bVar1;
  undefined1 uVar2;
  short sVar3;
  int extraout_A0;
  short *psVar4;
  int obj;
  
  uVar2 = sub_04198();
  bVar1 = *(byte *)(obj + 0xd) & 3;
  if (bVar1 == 1) {
    psVar4 = (short *)(int)ram_E600;
    sVar3 = *(short *)(obj + Z_BASE) * 2;
    if ((*(byte *)(obj + 0xd) & 0x80) != 0) {
      sVar3 = sVar3 + 1;
    }
    *psVar4 = sVar3;
    psVar4[1] = *(short *)(obj + Y_BASE);
    *(undefined1 *)(psVar4 + 2) = *(undefined1 *)(obj + NUMERO_DO_SLOT);
    ram_E600 = ram_E600 + 6;
    ram_E602 = ram_E602 + 1;
  }
  *(undefined1 *)(extraout_A0 + (short)((ushort)bVar1 << 6)) = uVar2;
  return;
}

/* $04192 */
void sub_04192(void)

{
  int iVar1;
  int obj;
  
  iVar1 = (int)(short)(ushort)*(byte *)(obj + NUMERO_DO_SLOT);
  (&ram_EB00)[iVar1] = 0xff;
  *(undefined1 *)(iVar1 + -0x14c0) = 0xff;
  *(undefined1 *)(iVar1 + -0x1480) = 0xff;
  *(undefined1 *)(iVar1 + -0x1440) = 0xff;
  return;
}

/* $04198 */
void sub_04198(void)

{
  ushort uVar1;
  int obj;
  
  uVar1 = (ushort)*(byte *)(obj + NUMERO_DO_SLOT);
  (&ram_EA00)[(short)uVar1] = 0xff;
  (&ram_EA40)[(short)uVar1] = 0xff;
  (&ram_EA80)[(short)uVar1] = 0xff;
  (&ram_EAC0)[(short)uVar1] = 0xff;
  return;
}

/* $041B6 */
uint6 sub_041B6(void)

{
  ushort uVar1;
  int obj;
  
  uVar1 = *(byte *)(obj + 0xe) & 0x1f;
  return CONCAT24(uVar1 * 4,(uint)(ushort)(0x40 - uVar1)) & 0x3fffffffff;
}

/* $041FA  Ancora: centro em X e base em Y. */
void desenha_base_centro(void)

{
  byte bVar1;
  undefined1 uVar3;
  short sVar2;
  short sVar4;
  ushort uVar5;
  short unaff_D3w;
  short unaff_D6w;
  short sVar6;
  ushort unaff_D7w;
  ushort uVar7;
  short *extraout_A0;
  undefined1 *puVar8;
  uint extraout_A1;
  uint uVar9;
  byte *obj;
  
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar6 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar2 = sVar6 - unaff_D6w;
  if (sVar6 < 0) {
oculta_sprite:
    *obj = *obj & 0xf7;
    *(undefined4 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00) = 0;
    if ((obj[0xd] == 1) && (-1 < (char)(&ram_EA40)[(short)(ushort)obj[NUMERO_DO_SLOT]])) {
      ram_E600 = ram_E600 + -6;
      ram_E602 = ram_E602 + -1;
    }
    sub_04198();
    return;
  }
  sVar4 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar5 = sVar4 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar5) || ((ushort)(((short)unaff_D7w >> 1) + sVar4) < 0xb9)) goto oculta_sprite;
  bVar1 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar1 = bVar1 ^ 2;
  }
  uVar7 = 0;
  uVar9 = extraout_A1;
  if ((bVar1 & 1) != 0) {
    uVar9 = (int)unaff_D3w + (extraout_A1 - 2);
    uVar7 = 0x100;
  }
  if (0xdf < sVar2) goto oculta_sprite;
  sVar4 = sVar2;
  if ((sVar2 < 0) && (sVar4 = 0, (controle_de_video & 0x40) == 0)) {
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)(short)(-sVar2 * unaff_D3w) + uVar9;
    }
    else {
      uVar9 = uVar9 - (int)(short)(-sVar2 * unaff_D3w);
    }
  }
  sVar2 = sVar6;
  if ((short)(sVar6 + -0xe0) < 0) {
LAB_00004398:
    uVar3 = (undefined1)sVar2;
    if ((bVar1 & 2) == 0) goto LAB_000043aa;
  }
  else {
    sVar2 = 0xe0;
    uVar3 = 0xe0;
    if ((controle_de_video & 0x40) == 0) goto LAB_00004398;
    sVar6 = (sVar6 + -0xe0) * unaff_D3w;
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)sVar6 + uVar9;
      goto LAB_000043aa;
    }
    uVar9 = uVar9 - (int)sVar6;
    uVar3 = 0xe0;
  }
  uVar9 = (int)*extraout_A0 + uVar9;
  unaff_D3w = -unaff_D3w;
LAB_000043aa:
  *obj = *obj | 8;
  puVar8 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar8 = uVar3;
  puVar8[1] = (char)sVar4;
  *(ushort *)(puVar8 + 2) = uVar5;
  *(ushort *)(puVar8 + 4) = uVar7 | unaff_D3w >> 1 & 0xffU;
  *(short *)(puVar8 + 6) = (short)(uVar9 >> 1);
  puVar8[8] = (byte)((uVar9 >> 1) >> 0x10) | 0xf0;
  puVar8[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar5 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar5 = (uVar5 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar8 + 10) = uVar5;
  return;
}

/* $04232  Ancora: centro em X e topo em Y. */
void desenha_topo_centro(void)

{
  byte bVar1;
  undefined1 uVar3;
  short sVar2;
  short sVar4;
  ushort uVar5;
  short unaff_D3w;
  short unaff_D6w;
  short sVar6;
  ushort unaff_D7w;
  ushort uVar7;
  short *extraout_A0;
  undefined1 *puVar8;
  uint extraout_A1;
  uint uVar9;
  byte *obj;
  
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar2 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar6 = unaff_D6w + sVar2;
  if (sVar6 < 0) {
oculta_sprite:
    *obj = *obj & 0xf7;
    *(undefined4 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00) = 0;
    if ((obj[0xd] == 1) && (-1 < (char)(&ram_EA40)[(short)(ushort)obj[NUMERO_DO_SLOT]])) {
      ram_E600 = ram_E600 + -6;
      ram_E602 = ram_E602 + -1;
    }
    sub_04198();
    return;
  }
  sVar4 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar5 = sVar4 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar5) || ((ushort)(((short)unaff_D7w >> 1) + sVar4) < 0xb9)) goto oculta_sprite;
  bVar1 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar1 = bVar1 ^ 2;
  }
  uVar7 = 0;
  uVar9 = extraout_A1;
  if ((bVar1 & 1) != 0) {
    uVar9 = (int)unaff_D3w + (extraout_A1 - 2);
    uVar7 = 0x100;
  }
  if (0xdf < sVar2) goto oculta_sprite;
  sVar4 = sVar2;
  if ((sVar2 < 0) && (sVar4 = 0, (controle_de_video & 0x40) == 0)) {
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)(short)(-sVar2 * unaff_D3w) + uVar9;
    }
    else {
      uVar9 = uVar9 - (int)(short)(-sVar2 * unaff_D3w);
    }
  }
  sVar2 = sVar6;
  if ((short)(sVar6 + -0xe0) < 0) {
LAB_00004398:
    uVar3 = (undefined1)sVar2;
    if ((bVar1 & 2) == 0) goto LAB_000043aa;
  }
  else {
    sVar2 = 0xe0;
    uVar3 = 0xe0;
    if ((controle_de_video & 0x40) == 0) goto LAB_00004398;
    sVar6 = (sVar6 + -0xe0) * unaff_D3w;
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)sVar6 + uVar9;
      goto LAB_000043aa;
    }
    uVar9 = uVar9 - (int)sVar6;
    uVar3 = 0xe0;
  }
  uVar9 = (int)*extraout_A0 + uVar9;
  unaff_D3w = -unaff_D3w;
LAB_000043aa:
  *obj = *obj | 8;
  puVar8 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar8 = uVar3;
  puVar8[1] = (char)sVar4;
  *(ushort *)(puVar8 + 2) = uVar5;
  *(ushort *)(puVar8 + 4) = uVar7 | unaff_D3w >> 1 & 0xffU;
  *(short *)(puVar8 + 6) = (short)(uVar9 >> 1);
  puVar8[8] = (byte)((uVar9 >> 1) >> 0x10) | 0xf0;
  puVar8[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar5 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar5 = (uVar5 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar8 + 10) = uVar5;
  return;
}

/* $0426A  Ancora: lado do sprite em X e centro em Y. */
void desenha_lado(void)

{
  byte bVar1;
  undefined1 uVar2;
  short sVar3;
  short sVar4;
  ushort uVar5;
  short unaff_D3w;
  ushort unaff_D6w;
  short sVar6;
  short unaff_D7w;
  ushort uVar7;
  short *extraout_A0;
  undefined1 *puVar8;
  uint extraout_A1;
  uint uVar9;
  byte *obj;
  
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar6 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar3 = sVar6 - ((ushort)((unaff_D6w & 1) != 0) + ((short)unaff_D6w >> 1));
  sVar6 = ((short)unaff_D6w >> 1) + sVar6;
  if (sVar6 < 0) {
oculta_sprite:
    *obj = *obj & 0xf7;
    *(undefined4 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00) = 0;
    if ((obj[0xd] == 1) && (-1 < (char)(&ram_EA40)[(short)(ushort)obj[NUMERO_DO_SLOT]])) {
      ram_E600 = ram_E600 + -6;
      ram_E602 = ram_E602 + -1;
    }
    sub_04198();
    return;
  }
  uVar7 = (ram_ED20 + ram_ECF8 + *(short *)(obj + X)) - 0xf40;
  uVar5 = uVar7;
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
    uVar5 = uVar7 - unaff_D7w;
  }
  if ((0x1ff < uVar5) || ((ushort)(unaff_D7w + uVar7) < 0xb9)) goto oculta_sprite;
  bVar1 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar1 = bVar1 ^ 2;
  }
  uVar7 = 0;
  uVar9 = extraout_A1;
  if ((bVar1 & 1) != 0) {
    uVar9 = (int)unaff_D3w + (extraout_A1 - 2);
    uVar7 = 0x100;
  }
  if (0xdf < sVar3) goto oculta_sprite;
  sVar4 = sVar3;
  if ((sVar3 < 0) && (sVar4 = 0, (controle_de_video & 0x40) == 0)) {
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)(short)(-sVar3 * unaff_D3w) + uVar9;
    }
    else {
      uVar9 = uVar9 - (int)(short)(-sVar3 * unaff_D3w);
    }
  }
  sVar3 = sVar6;
  if ((short)(sVar6 + -0xe0) < 0) {
LAB_00004398:
    uVar2 = (undefined1)sVar3;
    if ((bVar1 & 2) == 0) goto LAB_000043aa;
  }
  else {
    sVar3 = 0xe0;
    uVar2 = 0xe0;
    if ((controle_de_video & 0x40) == 0) goto LAB_00004398;
    sVar6 = (sVar6 + -0xe0) * unaff_D3w;
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)sVar6 + uVar9;
      goto LAB_000043aa;
    }
    uVar9 = uVar9 - (int)sVar6;
    uVar2 = 0xe0;
  }
  uVar9 = (int)*extraout_A0 + uVar9;
  unaff_D3w = -unaff_D3w;
LAB_000043aa:
  *obj = *obj | 8;
  puVar8 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar8 = uVar2;
  puVar8[1] = (char)sVar4;
  *(ushort *)(puVar8 + 2) = uVar5;
  *(ushort *)(puVar8 + 4) = uVar7 | unaff_D3w >> 1 & 0xffU;
  *(short *)(puVar8 + 6) = (short)(uVar9 >> 1);
  puVar8[8] = (byte)((uVar9 >> 1) >> 0x10) | 0xf0;
  puVar8[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar7 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar7 = (uVar7 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar8 + 10) = uVar7;
  return;
}

/* $042C6  Ancora: centro em X e em Y. */
void desenha_centro(void)

{
  byte bVar1;
  undefined1 uVar2;
  short sVar3;
  short sVar4;
  ushort uVar5;
  short unaff_D3w;
  ushort unaff_D6w;
  short sVar6;
  ushort unaff_D7w;
  ushort uVar7;
  short *extraout_A0;
  undefined1 *puVar8;
  uint extraout_A1;
  uint uVar9;
  byte *obj;
  
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar6 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar3 = sVar6 - ((ushort)((unaff_D6w & 1) != 0) + ((short)unaff_D6w >> 1));
  sVar6 = ((short)unaff_D6w >> 1) + sVar6;
  if (sVar6 < 0) {
oculta_sprite:
    *obj = *obj & 0xf7;
    *(undefined4 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00) = 0;
    if ((obj[0xd] == 1) && (-1 < (char)(&ram_EA40)[(short)(ushort)obj[NUMERO_DO_SLOT]])) {
      ram_E600 = ram_E600 + -6;
      ram_E602 = ram_E602 + -1;
    }
    sub_04198();
    return;
  }
  sVar4 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar5 = sVar4 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar5) || ((ushort)(((short)unaff_D7w >> 1) + sVar4) < 0xb9)) goto oculta_sprite;
  bVar1 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar1 = bVar1 ^ 2;
  }
  uVar7 = 0;
  uVar9 = extraout_A1;
  if ((bVar1 & 1) != 0) {
    uVar9 = (int)unaff_D3w + (extraout_A1 - 2);
    uVar7 = 0x100;
  }
  if (0xdf < sVar3) goto oculta_sprite;
  sVar4 = sVar3;
  if ((sVar3 < 0) && (sVar4 = 0, (controle_de_video & 0x40) == 0)) {
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)(short)(-sVar3 * unaff_D3w) + uVar9;
    }
    else {
      uVar9 = uVar9 - (int)(short)(-sVar3 * unaff_D3w);
    }
  }
  sVar3 = sVar6;
  if ((short)(sVar6 + -0xe0) < 0) {
LAB_00004398:
    uVar2 = (undefined1)sVar3;
    if ((bVar1 & 2) == 0) goto LAB_000043aa;
  }
  else {
    sVar3 = 0xe0;
    uVar2 = 0xe0;
    if ((controle_de_video & 0x40) == 0) goto LAB_00004398;
    sVar6 = (sVar6 + -0xe0) * unaff_D3w;
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)sVar6 + uVar9;
      goto LAB_000043aa;
    }
    uVar9 = uVar9 - (int)sVar6;
    uVar2 = 0xe0;
  }
  uVar9 = (int)*extraout_A0 + uVar9;
  unaff_D3w = -unaff_D3w;
LAB_000043aa:
  *obj = *obj | 8;
  puVar8 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar8 = uVar2;
  puVar8[1] = (char)sVar4;
  *(ushort *)(puVar8 + 2) = uVar5;
  *(ushort *)(puVar8 + 4) = uVar7 | unaff_D3w >> 1 & 0xffU;
  *(short *)(puVar8 + 6) = (short)(uVar9 >> 1);
  puVar8[8] = (byte)((uVar9 >> 1) >> 0x10) | 0xf0;
  puVar8[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar5 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar5 = (uVar5 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar8 + 10) = uVar5;
  return;
}

/* $04400  Marca o registro de sprite como escondido. */
void oculta_sprite(void)

{
  byte *obj;
  
  *obj = *obj & 0xf7;
  *(undefined4 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00) = 0;
  if ((obj[0xd] == 1) && (-1 < (char)(&ram_EA40)[(short)(ushort)obj[NUMERO_DO_SLOT]])) {
    ram_E600 = ram_E600 + -6;
    ram_E602 = ram_E602 + -1;
  }
  sub_04198();
  return;
}

/* $0443C */
void sub_0443C(void)

{
  byte *obj;
  
  *obj = *obj & 0xf7;
  *(undefined4 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0x800) = 0;
  sub_04192();
  return;
}

/* $04458  Variante com prioridade de fundo. */
void desenha_no_fundo(void)

{
  byte bVar1;
  undefined1 uVar3;
  short sVar2;
  short sVar4;
  ushort uVar5;
  ushort unaff_D3w;
  short unaff_D6w;
  short sVar6;
  ushort unaff_D7w;
  ushort uVar7;
  short *extraout_A0;
  undefined1 *puVar8;
  uint extraout_A1;
  uint uVar9;
  byte *obj;
  
  sub_0413E();
  quadro_para_sprite();
  sub_041B6();
  sVar6 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar2 = sVar6 - unaff_D6w;
  if (sVar6 < 0) {
sub_0443C:
    *obj = *obj & 0xf7;
    *(undefined4 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0x800) = 0;
    sub_04192();
    return;
  }
  sVar4 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar5 = sVar4 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar5) || ((ushort)(((short)unaff_D7w >> 1) + sVar4) < 0xb9)) goto sub_0443C;
  bVar1 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar1 = bVar1 ^ 2;
  }
  uVar7 = 0;
  uVar9 = extraout_A1;
  if ((bVar1 & 1) != 0) {
    uVar9 = (int)(short)unaff_D3w + (extraout_A1 - 2);
    uVar7 = 0x100;
  }
  if (0xdf < sVar2) goto sub_0443C;
  sVar4 = sVar2;
  if ((sVar2 < 0) && (sVar4 = 0, (controle_de_video & 0x40) == 0)) {
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)(short)(-sVar2 * unaff_D3w) + uVar9;
    }
    else {
      uVar9 = uVar9 - (int)(short)(-sVar2 * unaff_D3w);
    }
  }
  sVar2 = sVar6;
  if ((short)(sVar6 + -0xe0) < 0) {
LAB_00004526:
    uVar3 = (undefined1)sVar2;
    if ((bVar1 & 2) == 0) goto LAB_0000453c;
  }
  else {
    sVar2 = 0xe0;
    uVar3 = 0xe0;
    if ((controle_de_video & 0x40) == 0) goto LAB_00004526;
    sVar6 = (sVar6 + -0xe0) * unaff_D3w;
    if ((bVar1 & 2) == 0) {
      uVar9 = (int)sVar6 + uVar9;
      goto LAB_0000453c;
    }
    uVar9 = uVar9 - (int)sVar6;
    uVar3 = 0xe0;
  }
  uVar9 = (int)*extraout_A0 + uVar9;
  unaff_D3w = -unaff_D3w & 0xff;
LAB_0000453c:
  *obj = *obj | 8;
  puVar8 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0x800);
  *puVar8 = uVar3;
  puVar8[1] = (char)sVar4;
  *(ushort *)(puVar8 + 2) = uVar5;
  *(ushort *)(puVar8 + 4) = uVar7 | CONCAT11((char)(unaff_D3w >> 8),(char)unaff_D3w >> 1);
  *(short *)(puVar8 + 6) = (short)(uVar9 >> 1);
  puVar8[8] = (byte)((uVar9 >> 1) >> 0x10) | 0xf0;
  puVar8[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar5 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar5 = (uVar5 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar8 + 10) = uVar5;
  return;
}
