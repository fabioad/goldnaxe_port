/*
 * Golden Axe (Sega System 16B) - Placar, creditos, textos fixos e chave de protecao
 * Pseudo-C do Ghidra 12.1.3, ROM $06A58 a $07109. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define DIRECAO_B7_COSTAS_B4       0x0C
#define X                          0x10
#define Z                          0x14
#define Y                          0x18

/* $06A58 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_06A58(void)

{
  uint uVar1;
  short sVar2;
  uint *puVar3;
  short *psVar4;
  int unaff_A4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  
  ram_FF1A = ram_FF1A + 1;
  func_0x00006b56();
  uVar1 = (uint)*(ushort *)(unaff_A4 + 0x10) * 0x3c;
  iRamffffff1e = uVar1 + iRamffffff1e;
  if (ram_FF22 <= uVar1) {
    ram_FF22 = uVar1;
  }
  psVar4 = (short *)0xffffff26;
  sVar2 = 8;
  puVar3 = (uint *)0x6f0e;
  do {
    if (uVar1 < *puVar3) break;
    psVar4 = psVar4 + 1;
    sVar2 = sVar2 + -1;
    puVar3 = puVar3 + 1;
  } while (sVar2 != -1);
  *psVar4 = *psVar4 + 1;
  ram_FF0E = sub_06B30();
  ram_FF00 = ram_FF80;
  sVar2 = 0x1f;
  puVar5 = (undefined4 *)&ram_FF80;
  puVar6 = (undefined4 *)&ram_FF00;
  do {
    *puVar5 = *puVar6;
    sVar2 = sVar2 + -1;
    puVar5 = puVar5 + 1;
    puVar6 = puVar6 + 1;
  } while (sVar2 != -1);
  return;
}

/* $06A9A */
void sub_06A9A(void)

{
  short in_D0w;
  short sVar1;
  uint uVar2;
  uint *puVar3;
  int obj;
  bool in_ZF;
  
  if (!in_ZF) {
    return;
  }
  if (in_D0w == 0) {
    uVar2 = 0;
    sVar1 = 0x1b;
    puVar3 = (uint *)(obj + X);
    do {
      uVar2 = *puVar3 | uVar2;
      sVar1 = sVar1 + -1;
      puVar3 = puVar3 + 1;
    } while (sVar1 != -1);
    if (uVar2 == 0) {
      return;
    }
  }
  return;
}

/* $06AC0 */
void sub_06AC0(void)

{
  short sVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  undefined1 in_CF;
  
  puVar2 = (undefined4 *)&ram_FF00;
  puVar3 = (undefined4 *)&ram_FF80;
  sub_06B30();
  sub_06A9A();
  if (!(bool)in_CF) {
    puVar3 = (undefined4 *)&ram_FF00;
    puVar2 = (undefined4 *)&ram_FF80;
    sub_06B30();
    sub_06A9A();
    if (!(bool)in_CF) {
      sub_06AF8();
      return;
    }
  }
  sVar1 = 0x1f;
  do {
    *puVar2 = *puVar3;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}

/* $06AF8 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_06AF8(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  ram_EC00 = 0;
  sVar1 = 0x7f;
  puVar2 = (undefined4 *)&ram_FC00;
  do {
    *puVar2 = 0;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  sVar1 = 0x1f;
  puVar2 = (undefined4 *)&ram_FF00;
  do {
    *puVar2 = 0;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  ram_FF80 = 0;
  ram_FF3A = 0xffff;
  ram_FF0E = sub_06B30();
  FUN_00006ade();
  return;
}

/* $06B30 */
void sub_06B30(void)

{
  sub_06B3C();
  return;
}

/* $06B3C */
void sub_06B3C(void)

{
  ushort uVar1;
  ushort uVar2;
  short sVar3;
  ushort *in_A0;
  
  uVar2 = 0;
  sVar3 = 0x37;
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

/* $06B56 */
void sub_06B56(void)

{
  short sVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  
  sVar1 = 8;
  puVar2 = &ram_FC00;
  puVar3 = (undefined2 *)0xffffff3c;
  do {
    *puVar3 = *puVar2;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}

/* $06B68 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_06B68(void)

{
  byte extraout_D1b;
  byte extraout_D1b_00;
  undefined1 uVar1;
  undefined1 uVar2;
  
  sub_06EC8();
  sub_06ED6();
  _DAT_00200004 = 0xffff;
  _DAT_00140000 = 0x888;
  _DAT_00140002 = 0xfff;
  _DAT_00140004 = 0x888;
  _DAT_00140006 = 0;
  DAT_00140010 = 0x888;
  DAT_00140012 = 0xff0;
  _DAT_00140014 = 0x888;
  _DAT_00140016 = 0;
  DAT_00140020._0_2_ = 0x888;
  DAT_00140020._2_2_ = 0xff;
  DAT_00140024._0_2_ = 0x888;
  DAT_00140024._2_2_ = 0;
  sub_06E88();
  ram_FF0C = 0xff;
  ram_FF00 = ram_FF80;
  uVar1 = ram_FF80 == 0;
  do {
    sub_06E9C();
    sub_06E54();
    sub_06C5A();
    do {
      uVar2 = uVar1;
      sub_06C26();
      uVar1 = 1;
    } while ((bool)uVar2);
    uVar1 = (extraout_D1b & 4) == 0;
    if (!(bool)uVar1) {
      return;
    }
    sub_06E9C();
    sub_06E54();
    sub_06C46();
    do {
      uVar2 = uVar1;
      sub_06C26();
      uVar1 = 1;
    } while ((bool)uVar2);
    uVar1 = true;
  } while ((extraout_D1b_00 & 4) == 0);
  return;
}

/* $06C26 */
void sub_06C26(void)

{
  undefined1 uVar1;
  int obj;
  
  stop();
  *(undefined1 *)(obj + 0xd) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
  uVar1 = DAT_00c41001;
  *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = uVar1;
  return;
}

/* $06C46 */
void sub_06C46(void)

{
  sub_06CD4();
  return;
}

/* $06C5A */
void sub_06C5A(void)

{
  undefined4 uVar1;
  int obj;
  
  *(short *)(obj + Y) =
       *(short *)(obj + 0x1c) + *(short *)(obj + 0x16) + *(short *)(obj + Z);
  uVar1 = sub_06E24();
  *(undefined4 *)(obj + 4) = uVar1;
  sub_06CC8();
  sub_06CA4();
  sub_06CA4();
  sub_06CA4();
  sub_06CF0();
  sub_06E7C();
  sub_06E7C();
  return;
}

/* $06CA4 */
void sub_06CA4(void)

{
  sub_06CF0();
  sub_06E7C();
  sub_06E7C();
  return;
}

/* $06CB4 */
void sub_06CB4(void)

{
  short unaff_D7w;
  
  do {
    sub_06CDC();
    sub_06E7C();
    sub_06E7C();
    sub_06E7C();
    unaff_D7w = unaff_D7w + -1;
  } while (unaff_D7w != -1);
  return;
}

/* $06CC8 */
void sub_06CC8(void)

{
  short unaff_D7w;
  
  do {
    sub_06CDC();
    sub_06E7C();
    unaff_D7w = unaff_D7w + -1;
  } while (unaff_D7w != -1);
  return;
}

/* $06CD4 */
void sub_06CD4(void)

{
  short unaff_D7w;
  
  do {
    sub_06CDC();
    unaff_D7w = unaff_D7w + -1;
  } while (unaff_D7w != -1);
  return;
}

/* $06CDC */
void sub_06CDC(void)

{
  sub_06DA0();
  sub_06D68();
  sub_06E7C();
  return;
}

/* $06CF0 */
void sub_06CF0(void)

{
  sub_06DA0();
  sub_06DA0();
  sub_06DA0();
  sub_06DA0();
  sub_06D68();
  sub_06E74();
  sub_06D4C();
  sub_06D58();
  sub_06D58();
  sub_06E74();
  return;
}

/* $06D4C */
void sub_06D4C(void)

{
  sub_06D58();
  sub_06D58();
  sub_06E74();
  return;
}

/* $06D58 */
void sub_06D58(void)

{
  ushort in_D0w;
  short *in_A0;
  
  *in_A0 = (in_D0w & 0xf) + 0x9230;
  sub_06E74();
  return;
}

/* $06D68 */
void sub_06D68(void)

{
  ushort extraout_D0u;
  undefined4 in_D0;
  ushort uVar1;
  short sVar2;
  short *in_A0;
  short *extraout_A0;
  undefined2 *extraout_A0_00;
  short *extraout_A0_01;
  
  sVar2 = 7;
  do {
    uVar1 = (ushort)((uint)in_D0 >> 0x1c);
    if (uVar1 != 0) {
      while( true ) {
        *in_A0 = uVar1 + 0x9230;
        sub_06E74();
        sVar2 = sVar2 + -1;
        if (sVar2 == -1) break;
        uVar1 = extraout_D0u >> 0xc;
        in_A0 = extraout_A0_01;
      }
      return;
    }
    in_D0 = sub_06E74();
    sVar2 = sVar2 + -1;
    in_A0 = extraout_A0;
  } while (sVar2 != -1);
  sub_06E78();
  *extraout_A0_00 = 0x9230;
  sub_06E74();
  return;
}

/* $06DA0 */
void sub_06DA0(void)

{
  short sVar1;
  
  sVar1 = 4;
  do {
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $06DC4 */
void sub_06DC4(void)

{
  short sVar1;
  
  sVar1 = 7;
  do {
    sub_06E0C();
    sub_06E0C();
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $06DE6 */
void sub_06DE6(void)

{
  short sVar1;
  
  sVar1 = 7;
  do {
    sub_06E3E();
    sub_06E3E();
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $06E0C */
void sub_06E0C(void)

{
  return;
}

/* $06E24 */
void sub_06E24(void)

{
  return;
}

/* $06E3E */
void sub_06E3E(void)

{
  uint in_D0;
  uint in_D1;
  uint uVar1;
  short sVar2;
  bool bVar3;
  
  uVar1 = 0;
  sVar2 = 0x1f;
  do {
    bVar3 = CARRY4(in_D0,in_D0);
    in_D0 = in_D0 * 2;
    uVar1 = uVar1 * 2 + (uint)bVar3;
    if (in_D1 <= uVar1) {
      uVar1 = uVar1 - in_D1;
      in_D0 = CONCAT22((short)(in_D0 >> 0x10),(short)in_D0 + 1);
    }
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  return;
}

/* $06E54 */
void sub_06E54(void)

{
  char cVar1;
  char *pcVar2;
  char *extraout_A0;
  char *extraout_A0_00;
  char *in_A1;
  char *extraout_A1;
  char *extraout_A1_00;
  
  pcVar2 = (char *)((int)&DAT_00110140 + 1);
  while( true ) {
    while (cVar1 = *in_A1, cVar1 == '\0') {
      sub_06E7C();
      pcVar2 = extraout_A0_00;
      in_A1 = extraout_A1_00;
    }
    if (cVar1 == -1) break;
    *pcVar2 = cVar1;
    sub_06E74();
    pcVar2 = extraout_A0;
    in_A1 = extraout_A1;
  }
  return;
}

/* $06E74 */
void sub_06E74(void)

{
  return;
}

/* $06E78 */
void sub_06E78(void)

{
  return;
}

/* $06E7C */
void sub_06E7C(void)

{
  return;
}

/* $06E82 */
void sub_06E82(void)

{
  return;
}

/* $06E88 */
void sub_06E88(void)

{
  undefined2 uVar1;
  short sVar2;
  short extraout_D1w;
  short sVar3;
  undefined2 *puVar4;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  
  puVar4 = (undefined2 *)&DAT_00110cc0;
  uVar1 = 0x9200;
  sVar2 = 0x17;
  sVar3 = 1;
  do {
    do {
      *puVar4 = uVar1;
      uVar1 = sub_06E74();
      sVar2 = sVar2 + -1;
      puVar4 = extraout_A0;
    } while (sVar2 != -1);
    uVar1 = sub_06E7C();
    sVar3 = sVar3 + -1;
    sVar2 = extraout_D1w;
    puVar4 = extraout_A0_00;
  } while (sVar3 != -1);
  return;
}

/* $06E9C */
void sub_06E9C(void)

{
  undefined2 uVar1;
  short sVar2;
  short extraout_D1w;
  short sVar3;
  undefined2 *puVar4;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  
  puVar4 = &DAT_00110140;
  uVar1 = 0x9000;
  sVar2 = 0x17;
  sVar3 = 0x16;
  do {
    do {
      *puVar4 = uVar1;
      uVar1 = sub_06E74();
      sVar2 = sVar2 + -1;
      puVar4 = extraout_A0;
    } while (sVar2 != -1);
    uVar1 = sub_06E7C();
    sVar3 = sVar3 + -1;
    sVar2 = extraout_D1w;
    puVar4 = extraout_A0_00;
  } while (sVar3 != -1);
  return;
}

/* $06EC8 */
void sub_06EC8(void)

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

/* $06ED6 */
void sub_06ED6(void)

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
