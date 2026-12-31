/*
 * Golden Axe (Sega System 16B) - Limpeza da memoria de video e carga das paletas de fase ($66E90)
 * Pseudo-C do Ghidra 12.1.3, ROM $03960 a $03CC7. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define QUADRO                     0x06
#define DIRECAO_B7_COSTAS_B4       0x0C
#define FASE_DE_DECISAO            0x0F

/* $03962 */
void sub_03962(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  sVar1 = 0x3ff;
  puVar2 = &DAT_00110000;
  do {
    *puVar2 = 0;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  return;
}

/* $03976 */
void sub_03976(void)

{
  short sVar1;
  short sVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  puVar3 = (undefined4 *)&DAT_00110030;
  sVar1 = 0x1b;
  do {
    sVar2 = 0x13;
    puVar4 = puVar3;
    do {
      *puVar4 = 0;
      sVar2 = sVar2 + -1;
      puVar4 = puVar4 + 1;
    } while (sVar2 != -1);
    puVar3 = puVar3 + 0x20;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $03980 */
void sub_03980(void)

{
  short sVar1;
  short sVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  puVar3 = (undefined4 *)&DAT_00110030;
  sVar1 = 0x1b;
  do {
    sVar2 = 0x13;
    puVar4 = puVar3;
    do {
      *puVar4 = 0;
      sVar2 = sVar2 + -1;
      puVar4 = puVar4 + 1;
    } while (sVar2 != -1);
    puVar3 = puVar3 + 0x20;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $0399E */
void sub_0399E(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  sVar1 = 0x3fff;
  puVar2 = &DAT_00100000;
  do {
    *puVar2 = 0;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  return;
}

/* $039B2 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_039B2(void)

{
  short sVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  espera_quadro();
  puVar3 = &ram_F400;
  sVar1 = 0x4f;
  puVar2 = ram_ECC4;
  do {
    *puVar2 = 0;
    puVar2[1] = 0;
    *puVar3 = 0;
    puVar3[1] = 0;
    puVar2 = puVar2 + 4;
    puVar3 = puVar3 + 4;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  *(undefined2 *)puVar2 = 0xffff;
  sub_03A02();
  sVar1 = 0x3f;
  puVar2 = (undefined4 *)&ram_EB00;
  do {
    *puVar2 = 0xffffffff;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  return;
}

/* $039E4 */
void sub_039E4(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  sub_03A02();
  sVar1 = 0x3f;
  puVar2 = (undefined4 *)&ram_EB00;
  do {
    *puVar2 = 0xffffffff;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  return;
}

/* $03A02 */
void sub_03A02(void)

{
  undefined4 in_D0;
  short in_D1w;
  undefined4 *in_A0;
  
  do {
    *in_A0 = in_D0;
    in_D1w = in_D1w + -1;
    in_A0 = in_A0 + 1;
  } while (in_D1w != -1);
  return;
}

/* $03A0A */
void sub_03A0A(void)

{
  ram_E600 = 0xe604;
  ram_E604 = 0xffffffff;
  ram_E602 = 0xffff;
  return;
}

/* $03A20 */
/* WARNING: Removing unreachable block (ram,0x00003aa0) */

void sub_03A20(void)

{
  char *pcVar1;
  int a5;
  
  pcVar1 = (char *)(a5 + 7);
  *pcVar1 = *pcVar1 + ram_EC35;
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(a5 + 6);
  *pcVar1 = *pcVar1 + ram_EC34;
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(a5 + 5);
  *pcVar1 = *pcVar1 + ram_EC33;
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(a5 + 4);
  *pcVar1 = *pcVar1 + ram_EC32;
  bcdAdjust(*pcVar1);
  return;
}

/* $03A2C */
void sub_03A2C(void)

{
  if ((ram_EC26 & 1) != 0) {
    return;
  }
  if ((ram_EC28 & 1) != 0) {
    sub_03A64();
  }
  ram_E004 = 0;
  if ((ram_EC29 & 1) != 0) {
    sub_03A64();
  }
  ram_E084 = 0;
  return;
}

/* $03A64 */
/* WARNING: Removing unreachable block (ram,0x00003aa0) */

void sub_03A64(void)

{
  uint *extraout_A0;
  char *pcVar1;
  int obj;
  
  sub_03A8E();
  sub_03AEA();
  if (ram_EC10 <= *extraout_A0) {
    ram_EC10 = *extraout_A0;
    sub_03AEA();
  }
  pcVar1 = (char *)(obj + FASE_DE_DECISAO);
  *pcVar1 = *pcVar1 + *(char *)(obj + 7);
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(obj + 0xe);
  *pcVar1 = *pcVar1 + *(char *)(obj + QUADRO);
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(obj + 0xd);
  *pcVar1 = *pcVar1 + *(char *)(obj + 5);
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(obj + DIRECAO_B7_COSTAS_B4);
  *pcVar1 = *pcVar1 + *(char *)(obj + 4);
  bcdAdjust(*pcVar1);
  return;
}

/* $03A8E */
/* WARNING: Removing unreachable block (ram,0x00003aa0) */

void sub_03A8E(void)

{
  int in_A0;
  char *pcVar1;
  int obj;
  
  pcVar1 = (char *)(in_A0 + -1);
  *pcVar1 = *pcVar1 + *(char *)(obj + 7);
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(in_A0 + -2);
  *pcVar1 = *pcVar1 + *(char *)(obj + QUADRO);
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(in_A0 + -3);
  *pcVar1 = *pcVar1 + *(char *)(obj + 5);
  bcdAdjust(*pcVar1);
  pcVar1 = (char *)(in_A0 + -4);
  *pcVar1 = *pcVar1 + *(char *)(obj + 4);
  bcdAdjust(*pcVar1);
  return;
}

/* $03AA8 */
void sub_03AA8(void)

{
  sub_03AEA();
  return;
}

/* $03AB4 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_03AB4(void)

{
  uint uVar1;
  undefined *puVar2;
  uint uVar3;
  byte bVar4;
  short sVar5;
  byte *pbVar6;
  undefined *puVar7;
  
  sub_03B72();
  sub_03AEA();
  if ((ram_EC26 & 4) != 0) {
    if ((ram_EC26 & 2) == 0) {
      sub_03AEA();
      sub_03AEA();
      return;
    }
    sub_03AEA();
  }
  sVar5 = 7;
  uVar3 = _DAT_00000000;
  puVar2 = &DAT_001100d2;
  do {
    puVar7 = puVar2;
    uVar1 = uVar3 >> 0x1c;
    uVar3 = uVar3 << 4 | uVar1;
    bVar4 = (byte)uVar3;
    if (uVar1 != 0) {
      while( true ) {
        pbVar6 = puVar7 + 1;
        puVar7 = puVar7 + 2;
        *pbVar6 = bVar4 & 0xf | 0x30;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) break;
        uVar3 = uVar3 << 4 | uVar3 >> 0x1c;
        bVar4 = (byte)uVar3;
      }
      return;
    }
    puVar7[1] = 0x20;
    sVar5 = sVar5 + -1;
    puVar2 = puVar7 + 2;
  } while (sVar5 != -1);
  puVar7[1] = 0x30;
  return;
}

/* $03AEA */
void sub_03AEA(void)

{
  uint uVar1;
  uint uVar2;
  byte bVar3;
  short sVar4;
  uint *in_A0;
  int unaff_A2;
  byte *pbVar5;
  int iVar6;
  
  sVar4 = 7;
  uVar2 = *in_A0;
  do {
    iVar6 = unaff_A2;
    uVar1 = uVar2 >> 0x1c;
    uVar2 = uVar2 << 4 | uVar1;
    bVar3 = (byte)uVar2;
    if (uVar1 != 0) {
      while( true ) {
        pbVar5 = (byte *)(iVar6 + 1);
        iVar6 = iVar6 + 2;
        *pbVar5 = bVar3 & 0xf | 0x30;
        sVar4 = sVar4 + -1;
        if (sVar4 == -1) break;
        uVar2 = uVar2 << 4 | uVar2 >> 0x1c;
        bVar3 = (byte)uVar2;
      }
      return;
    }
    *(undefined1 *)(iVar6 + 1) = 0x20;
    sVar4 = sVar4 + -1;
    unaff_A2 = iVar6 + 2;
  } while (sVar4 != -1);
  *(undefined1 *)(iVar6 + 1) = 0x30;
  return;
}

/* $03B24 */
void sub_03B24(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  short *psVar4;
  short *psVar5;
  
  if ((ram_EC26 & 1) != 0) {
    sVar1 = -0x52d0;
    psVar4 = &DAT_0011024c;
    sVar3 = 5;
    do {
      sVar2 = 0xb;
      do {
        psVar5 = psVar4;
        *psVar5 = sVar1;
        sVar1 = sVar1 + 1;
        sVar2 = sVar2 + -1;
        psVar4 = psVar5 + 1;
      } while (sVar2 != -1);
      psVar4 = psVar5 + 0x35;
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    return;
  }
  return;
}

/* $03B52 */
void sub_03B52(void)

{
  short sVar1;
  char *pcVar2;
  undefined4 *puVar3;
  
  sVar1 = 7;
  pcVar2 = s_abcdefghijqrstuvwxyz_000046d6 + (short)((ushort)fase << 5) + 0x14;
  puVar3 = &DAT_00140040;
  do {
    *puVar3 = *(undefined4 *)pcVar2;
    sVar1 = sVar1 + -1;
    pcVar2 = pcVar2 + 4;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}

/* $03B72 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint sub_03B72(void)

{
  undefined3 uVar1;
  undefined3 extraout_var;
  uint in_D0;
  uint uVar2;
  
  if ((ram_EC26 & 1) != 0) {
    return in_D0;
  }
  uVar1 = (undefined3)(in_D0 >> 8);
  if (((ram_EC28 & 1) != 0) && ((ram_EC28 & 0x14) == 0)) {
    sub_03BAE();
    uVar1 = extraout_var;
  }
  uVar2 = CONCAT31(uVar1,ram_EC29);
  if (((ram_EC29 & 1) != 0) &&
     (uVar2 = CONCAT31(uVar1,ram_EC29) & 0xffffff14, (ram_EC29 & 0x14) == 0)) {
    sub_03BBC();
    uVar2 = FUN_00003bd2();
    return uVar2;
  }
  return uVar2;
}

/* $03BAE */
void sub_03BAE(void)

{
  sub_03BBC();
  FUN_00003bd2();
  return;
}

/* $03BBC */
void sub_03BBC(void)

{
  short sVar1;
  undefined2 *in_A0;
  
  sVar1 = 6;
  do {
    *in_A0 = 0xa000;
    in_A0[0x40] = 0xa000;
    sVar1 = sVar1 + -1;
    in_A0 = in_A0 + 1;
  } while (sVar1 != -1);
  return;
}

/* $03C3C */
void sub_03C3C(void)

{
  byte in_D0b;
  ushort uVar1;
  byte bVar2;
  undefined1 uVar3;
  undefined2 unaff_D3w;
  byte unaff_D4b;
  byte bVar4;
  char unaff_D5b;
  undefined2 *in_A0;
  int in_A1;
  bool bVar5;
  
  bVar2 = 0;
  uVar1 = 0;
  bVar4 = unaff_D4b - in_D0b;
  if (unaff_D4b < in_D0b) {
    if (unaff_D5b == '\0') {
      return;
    }
  }
  else {
    do {
      bVar2 = bVar2 + 1;
      uVar1 = (ushort)bVar2;
      bVar5 = in_D0b <= bVar4;
      bVar4 = bVar4 - in_D0b;
    } while (bVar5);
  }
  uVar3 = (undefined1)((ushort)unaff_D3w >> 8);
  *in_A0 = CONCAT11(uVar3,*(undefined1 *)(in_A1 + (short)uVar1));
  in_A0[0x40] = CONCAT11(uVar3,*(undefined1 *)(in_A1 + 10 + (int)(short)uVar1));
  return;
}

/* $03C64 */
void sub_03C64(void)

{
  short sVar1;
  undefined4 *extraout_A0;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  sub_03C84();
  sVar1 = 0xff;
  puVar2 = extraout_A0;
  puVar3 = (undefined4 *)((short)((banco_de_tiles & 3) << 10) + 0x66e90);
  do {
    *puVar2 = *puVar3;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}

/* $03C84 */
void sub_03C84(void)

{
  short sVar1;
  undefined4 *in_A0;
  undefined4 *in_A1;
  
  sVar1 = 0xff;
  do {
    *in_A0 = *in_A1;
    sVar1 = sVar1 + -1;
    in_A0 = in_A0 + 1;
    in_A1 = in_A1 + 1;
  } while (sVar1 != -1);
  return;
}

/* $03C90  Espera a interrupcao de quadro. */
/* WARNING: Removing unreachable block (ram,0x00003cba) */
/* WARNING: Removing unreachable block (ram,0x00003ca2) */
/* WARNING: Removing unreachable block (ram,0x00003caa) */
/* WARNING: Removing unreachable block (ram,0x00003cb2) */
/* WARNING: Removing unreachable block (ram,0x00003cc2) */
/* WARNING: Removing unreachable block (ram,0x00003cc6) */

void espera_quadro(void)

{
                    /* WARNING: Do nothing block with infinite loop */
  do {
  } while( true );
}
