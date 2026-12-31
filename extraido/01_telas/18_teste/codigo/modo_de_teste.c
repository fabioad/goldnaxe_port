/*
 * Golden Axe (Sega System 16B) - Modo de teste e ajustes (servico)
 * Pseudo-C do Ghidra 12.1.3, ROM $05978 a $06A57. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $05978  Menu de servico. */
/* WARNING: This function may have set the stack pointer */

void modo_de_teste(void)

{
  byte bVar1;
  ushort uVar2;
  ushort uVar3;
  short sVar4;
  undefined4 *puVar5;
  
  ram_EC1E = 0xff;
  ram_ECFC = 0;
  bVar1 = DAT_00c40001;
  DAT_00c40001 = bVar1 & 0xbf;
  sVar4 = 5;
  puVar5 = &objetos;
  do {
    *puVar5 = 0;
    sVar4 = sVar4 + -1;
    puVar5 = puVar5 + 1;
  } while (sVar4 != -1);
  ram_C010 = 7;
  controle_de_video = controle_de_video | 0x20;
  DAT_00c40001 = controle_de_video;
LAB_000059ba:
  ram_FEFC = 0x59be;
  sub_05A5C();
  ram_FEFC = 0x59cc;
  sub_06448();
  uVar2 = (ushort)ram_C010;
  uVar3 = uVar2;
  do {
    *(undefined2 *)((int)&DAT_00110340 + (int)(short)(uVar2 << 8)) = 0;
    *(undefined2 *)((int)&DAT_00110340 + (int)(short)(uVar3 << 8)) = 0xa03e;
    do {
      ram_FEFC = 0x59da;
      sub_05B16();
      if ((ram_C008 & ~objetos._0_1_ & 4) != 0) {
        ram_FEFC = 0x5a4a;
        (*(code *)((int)*(short *)(&DAT_000064b8 + (short)((ushort)ram_C010 * 2)) +
                  (int)(&DAT_000064b8 + (short)((ushort)ram_C010 * 2))))();
        ram_C010 = ram_C010 + 1 & 7;
        goto LAB_000059ba;
      }
    } while (((objetos._0_1_ & 4) != 0) || ((objetos._1_1_ & ~ram_C009 & 0x30) == 0));
    uVar2 = (ushort)ram_C010;
    ram_C010 = ram_C010 & 7;
    uVar3 = (ushort)ram_C010;
  } while( true );
}

/* $05A5C */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_05A5C(void)

{
  sub_03962();
  sub_0399E();
  stop();
  _DAT_00200004 = 0xffff;
  _DAT_00110e80 = 0x7777;
  _DAT_00110e82 = 0;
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
  return;
}

/* $05AE6 */
void sub_05AE6(void)

{
  do {
    sub_05B16();
  } while ((ram_C008 & ~objetos._0_1_ & 4) == 0);
  return;
}

/* $05AFE */
byte sub_05AFE(void)

{
  byte bVar1;
  
  do {
    sub_05B16();
    bVar1 = ram_C008 & ~objetos._0_1_ & 0x34;
  } while (bVar1 == 0);
  return bVar1;
}

/* $05B16 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_05B16(void)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  byte *extraout_A0;
  
  stop();
  ram_C008 = objetos;
  ram_C00C = ram_C004._0_2_;
  sub_05B4E();
  sub_05B4E();
  sub_05B4E();
  sub_05B4E();
  bVar1 = DAT_00c42001;
  bVar2 = DAT_00c42001;
  bVar3 = DAT_00c42001;
  *extraout_A0 = ~bVar3 & ~bVar2 & ~bVar1;
  return;
}

/* $05B4E */
void sub_05B4E(void)

{
  byte *in_A0;
  byte *in_A1;
  
  *in_A0 = ~*in_A1 & ~*in_A1 & ~*in_A1;
  return;
}

/* $05B62 */
void sub_05B62(void)

{
  sub_03962();
  stop();
  sub_0643E();
  while( true ) {
    sub_05B16();
    if ((ram_C008 & ~objetos._0_1_ & 4) != 0) break;
    sub_05BBE();
    sub_05C02();
    sub_05BBE();
    sub_05CA0();
  }
  return;
}

/* $05BBE */
void sub_05BBE(void)

{
  undefined4 in_D0;
  undefined2 *puVar1;
  byte bVar2;
  short extraout_D1w;
  short extraout_D1w_00;
  short sVar3;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  undefined2 *extraout_A0_01;
  undefined2 *extraout_A0_02;
  int extraout_A1;
  int extraout_A1_00;
  int iVar4;
  byte *unaff_A2;
  short *unaff_A3;
  
  puVar1 = (undefined2 *)CONCAT22((short)((uint)in_D0 >> 0x10),*unaff_A3 + (short)in_D0);
  bVar2 = *unaff_A2;
  do {
    if ((bVar2 & 1) == 0) {
      *puVar1 = 0xa24f;
      sub_06470();
      *extraout_A0_01 = 0xa246;
      bVar2 = sub_06470();
      *extraout_A0_02 = 0xa246;
      sVar3 = extraout_D1w_00;
      iVar4 = extraout_A1_00;
    }
    else {
      *puVar1 = 0xa200;
      sub_06470();
      *extraout_A0 = 0xa24f;
      bVar2 = sub_06470();
      *extraout_A0_00 = 0xa24e;
      sVar3 = extraout_D1w;
      iVar4 = extraout_A1;
    }
    puVar1 = (undefined2 *)(iVar4 + 8);
  } while (sVar3 != 0);
  return;
}

/* $05C02 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_05C02(void)

{
  byte bVar1;
  char cVar2;
  byte extraout_D1b;
  short sVar3;
  short sVar4;
  undefined2 *puVar5;
  undefined2 *extraout_A0;
  int extraout_A1;
  
  puVar5 = &DAT_001104d8;
  sVar3 = 2;
  do {
    sVar4 = 0x10;
    do {
      *puVar5 = 0;
      cVar2 = sub_06470();
      sVar4 = sVar4 + -1;
      puVar5 = extraout_A0;
    } while (sVar4 != -1);
    puVar5 = (undefined2 *)(extraout_A1 + 0x80);
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  if (cVar2 != -1) {
    sub_06448();
    sub_06448();
    sub_05C68();
    bVar1 = (&DAT_000065bc)[(short)(ushort)(extraout_D1b >> 4)];
    if ((bVar1 & 0xf) != 0) {
      uRam001105f8 = 0xa053;
    }
    sRam001105e8 = (bVar1 & 0xf) + 0xa231;
    if (bVar1 >> 4 != 0) {
      uRam001105e4 = 0xa053;
    }
    _DAT_001105d8 = (bVar1 >> 4) + 0xa231;
    return;
  }
  sub_0644A();
  return;
}

/* $05C68 */
void sub_05C68(void)

{
  byte bVar1;
  ushort in_D0w;
  short *in_A0;
  
  bVar1 = (&DAT_000065bc)[(short)(in_D0w & 0xf)];
  if ((bVar1 & 0xf) != 0) {
    in_A0[0x10] = -0x5fad;
  }
  in_A0[8] = (bVar1 & 0xf) + 0xa231;
  if (bVar1 >> 4 != 0) {
    in_A0[6] = -0x5fad;
  }
  *in_A0 = (bVar1 >> 4) + 0xa231;
  return;
}

/* $05CA0 */
void sub_05CA0(void)

{
  short sVar1;
  
  sVar1 = 4;
  do {
    sub_0644A();
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $05CD2 */
uint sub_05CD2(void)

{
  byte bVar1;
  byte bVar2;
  uint uVar3;
  short *psVar4;
  undefined8 uVar5;
  
  sub_03962();
  stop();
  ram_ECFC = 0x40;
  sub_0643E();
  ram_C011 = 0;
  ram_C012 = 0;
  ram_C013 = 0xd;
  ram_C014 = 0x35;
  sub_05DFC();
  while( true ) {
    uVar5 = sub_05B16();
    if ((ram_C008 & ~objetos._0_1_ & 4) != 0) break;
    bVar2 = objetos._1_1_ & ~ram_C009;
    if (bVar2 != 0) {
      uVar3 = 0;
      do {
        if ((CONCAT31((int3)((ulonglong)uVar5 >> 8),bVar2) & 1 << (uVar3 & 0x1f)) != 0) {
          psVar4 = (short *)((int)&DAT_000064a8 + (int)(short)((short)uVar3 * 2));
          (*(code *)((int)*psVar4 + (int)psVar4))();
        }
        bVar1 = (char)uVar3 + 1;
        uVar3 = (uint)bVar1;
      } while (bVar1 < 8);
    }
  }
  ram_ECFC = 0;
  return CONCAT31((int3)((ulonglong)uVar5 >> 0x28),ram_C008 & ~objetos._0_1_) & 0xffffff04;
}

/* $05D68 */
void sub_05D68(void)

{
  if (ram_C011 == '\x01') {
    ram_C013 = ram_C013 - 1;
    if (ram_C013 < 0xd) {
      ram_C013 = 0x34;
    }
    else if (0x34 < ram_C013) {
      ram_C013 = 0xd;
    }
  }
  else if (ram_C011 == '\0') {
    ram_C012 = ram_C012 - 1;
    if ((char)ram_C012 < '\0') {
      ram_C012 = 0xc;
    }
    else if (0xc < ram_C012) {
      ram_C012 = 0;
    }
  }
  else {
    ram_C014 = ram_C014 - 1;
    if (ram_C014 < 0x35) {
      ram_C014 = 0x48;
    }
    else if (0x48 < ram_C014) {
      ram_C014 = 0x35;
    }
  }
  FUN_00005e48();
  return;
}

/* $05DD6 */
void sub_05DD6(void)

{
  byte bVar1;
  ushort uVar2;
  
  bVar1 = ram_C011 - 1;
  if ((char)bVar1 < '\0') {
    bVar1 = 2;
  }
  else if (2 < bVar1) {
    bVar1 = 0;
  }
  uVar2 = (ushort)ram_C011;
  ram_C011 = bVar1;
  *(undefined2 *)((int)&DAT_00110648 + (int)(short)(uVar2 << 8)) = 0;
  *(undefined2 *)((int)&DAT_00110648 + (int)(short)((ushort)bVar1 << 8)) = 0xa03e;
  return;
}

/* $05DFC */
void sub_05DFC(void)

{
  short in_D0w;
  short in_D1w;
  
  *(undefined2 *)((int)&DAT_00110648 + (int)(short)(in_D1w << 8)) = 0;
  *(undefined2 *)((int)&DAT_00110648 + (int)(short)(in_D0w << 8)) = 0xa03e;
  return;
}

/* $05E12 */
void sub_05E12(void)

{
  ushort uVar1;
  
  if (ram_C011 == '\x01') {
    uVar1 = (ushort)ram_C013;
  }
  else if (ram_C011 == '\0') {
    uVar1 = (ushort)ram_C012;
  }
  else {
    uVar1 = (ushort)ram_C014;
  }
  stop();
  stop();
  ram_ECFC = (&DAT_00006a0a)[(short)uVar1];
  return;
}

/* $05E76 */
void sub_05E76(void)

{
  ushort in_D0w;
  undefined2 unaff_D2w;
  undefined2 *in_A0;
  int in_A1;
  
  *in_A0 = CONCAT11((char)((ushort)unaff_D2w >> 8),*(undefined1 *)(in_A1 + (short)(in_D0w & 0xf)));
  sub_06470();
  return;
}

/* $05E8A */
uint sub_05E8A(void)

{
  byte bVar1;
  undefined4 uVar2;
  uint uVar3;
  ushort uVar4;
  
  sub_03962();
  stop();
  sub_06448();
  sub_06448();
  ram_C010 = 0;
  do {
    uVar4 = (ushort)ram_C010;
    bVar1 = ~ram_C010;
    ram_C010 = bVar1;
    *(undefined2 *)((int)&DAT_001103d0 + (int)(short)(uVar4 << 8)) = 0;
    *(undefined2 *)((int)&DAT_001103d0 + (int)(short)((ushort)bVar1 << 8)) = 0xa03e;
    do {
      uVar2 = sub_05B16();
      uVar3 = CONCAT31((int3)((uint)uVar2 >> 8),ram_C008 & ~objetos._0_1_) & 0xffffff04;
      if ((ram_C008 & ~objetos._0_1_ & 4) != 0) {
        if (ram_C010 == 0) {
          sub_06AF8();
          sub_0644A();
          uVar3 = 0xb4;
          do {
            stop();
            uVar4 = (short)uVar3 - 1;
            uVar3 = (uint)uVar4;
          } while (uVar4 != 0xffff);
        }
        ram_C010 = 6;
        return uVar3;
      }
    } while ((objetos._1_1_ & ~ram_C009 & 0x30) == 0);
    if ((objetos._1_1_ & ~ram_C009 & 0x10) == 0) {
      ram_C010 = 0;
    }
    else {
      ram_C010 = 0xff;
    }
  } while( true );
}

/* $05F46 */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_05F46(void)

{
  int iVar1;
  byte bVar2;
  short sVar3;
  undefined4 *puVar4;
  
  ram_EC1E = 0;
  sVar3 = 0xeff;
  puVar4 = &objetos;
  do {
    *puVar4 = 0;
    sVar3 = sVar3 + -1;
    puVar4 = puVar4 + 1;
  } while (sVar3 != -1);
  ram_FEFC = 0x486;
  sub_06AC0();
  ram_FEFC = 0x48c;
  sub_04D76();
  controle_de_video = 0x80;
  ram_EC94 = 0xff;
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  ram_EC1A = DAT_00c42003;
  ram_FEFC = 0x4b4;
  ram_EC08 = sub_01F0A();
  ram_FEFC = 0x4c0;
  ram_EC0C = sub_01F0A();
  ram_EC1B = DAT_00c42001;
  bVar2 = DAT_00c41001;
  if ((bVar2 & 0x30) != 0) {
    ram_EC1B = ram_EC1B | 0xc0;
  }
  bVar2 = ~ram_EC1B;
  DAT_00c43035 = 0x1f;
  DAT_00c43035 = 0x13;
  DAT_00c43035 = bVar2 >> 4;
  DAT_00c43035 = bVar2 & 0xf;
  ram_EC98 = 1;
  if ((bVar2 & 1) != 0) {
    ram_EC98 = 2;
  }
  ram_EC19 = (&DAT_00002c48)[(short)((bVar2 & 0xc) >> 2)];
  ram_EC9E = (&DAT_00002c4c)[(short)((bVar2 & 0x30) >> 4)];
  ram_ECE0 = 0;
  ram_ECE6 = 0;
  ram_ECF8 = 0xfff9;
  ram_ECFA = 0;
  ram_ECEC = &DAT_00110e80;
  ram_ECF0 = &DAT_00110e82;
  ram_FEFC = 0x56a;
  sub_03F48();
  ram_FEFC = 0x570;
  sub_039E4();
  ram_FEFC = 0x576;
  sub_03A0A();
  ram_E008 = 0x1100b4;
  ram_E088 = 0x1100ec;
  ram_ECC4 = 0x200000;
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  DAT_00c43035 = 0x1f;
  ram_FEFC = 0x5ae;
  sub_03962();
  ram_FEFC = 0x5b4;
  sub_0399E();
  ram_FEFC = 0x5ba;
  sub_039B2();
  ram_FEFC = 0x5c0;
  sub_03C64();
  ram_FEFC = 0x5c6;
  sub_03F48();
  if ((DAT_0000d341 & '\x01' << (ram0x0000d33a & 7)) == 0) {
    ram_EC31 = '\0';
    DAT_00c43035 = 0x1f;
    ram_EC26 = 1;
    banco_de_tiles = 1;
    controle_de_video = controle_de_video & 0xdf;
    ram_FEFC = 0x67a;
    espera_quadro();
    ram_EC3C = 0;
    ram_EC3E = 0xec40;
    ram_FEFC = 0x68a;
    sub_03962();
    ram_FEFC = 0x690;
    sub_0399E();
    ram_FEFC = 0x696;
    sub_039B2();
    ram_FEFC = 0x69c;
    sub_03C64();
    ram_FEFC = 0x6a2;
    sub_03F48();
    ram_FEFC = 0x6a6;
    sub_01C4C();
    ram_FEFC = 0x6ac;
    sub_039E4();
    ram_FEFC = 0x6b2;
    sub_03A0A();
    ram_EC22 = 0x947;
    ram_EC24 = 0xa51;
    ram_EC31 = ram_EC31 + 4;
    while( true ) {
      iVar1 = *(int *)((int)&PTR_DAT_00002aaa + (int)(short)(ram0x0000d33a * 4));
      if (-1 < *(short *)(iVar1 + (short)(ushort)ram_EC31)) break;
      ram_EC31 = 0;
    }
                    /* WARNING: Could not recover jumptable at 0x000006f2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)(iVar1 + (short)(ushort)ram_EC31))();
    return;
  }
  ram_FEFC = 0x5de;
  sub_00608();
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0x5ec;
  espera_quadro();
  ram_FEFC = 0x5f6;
  espera_quadro();
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x604;
  espera_quadro();
  laco_da_atracao();
  return;
}

/* $05F56 */
void sub_05F56(void)

{
  sub_03962();
  stop();
  sub_0643E();
  sub_06448();
  FUN_00006226();
  return;
}

/* $05F92 */
void sub_05F92(void)

{
  char cVar1;
  ushort in_D0w;
  ushort uVar2;
  short sVar3;
  short unaff_D5w;
  short unaff_D6w;
  ushort *in_A1;
  short *psVar4;
  
  if (((in_D0w != *in_A1) && (cVar1 = DAT_00c41001, cVar1 == -0x29)) &&
     (cVar1 = DAT_00c41003, cVar1 == -0x68)) {
    sVar3 = 3;
    psVar4 = (short *)(&DAT_001104e2 + (short)(unaff_D5w << 7));
    do {
      uVar2 = in_D0w >> 0xc;
      in_D0w = in_D0w << 4 | uVar2;
      if (9 < uVar2) {
        uVar2 = uVar2 + 7;
      }
      *psVar4 = uVar2 + 0x30;
      sVar3 = sVar3 + -1;
      psVar4 = psVar4 + 1;
    } while (sVar3 != -1);
  }
  if (unaff_D6w == 0) {
    FUN_00006254();
    return;
  }
  FUN_00006226();
  return;
}

/* $06264 */
void sub_06264(void)

{
  undefined2 *in_A0;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  undefined2 *extraout_A0_01;
  
  *in_A0 = 0xa247;
  sub_06470();
  *extraout_A0 = 0xa24f;
  sub_06470();
  *extraout_A0_00 = 0xa24f;
  sub_06470();
  *extraout_A0_01 = 0xa244;
  sub_0647E();
  return;
}

/* $062AE */
uint sub_062AE(void)

{
  undefined4 uVar1;
  
  sub_03962();
  stop();
  sub_0643E();
  do {
    sub_05B16();
    sub_06306();
    sub_06306();
    uVar1 = sub_06306();
  } while ((ram_C008 & ~objetos._0_1_ & 4) == 0);
  return CONCAT31((int3)((uint)uVar1 >> 8),ram_C008 & ~objetos._0_1_) & 0xffffff04;
}

/* $06306 */
void sub_06306(void)

{
  undefined4 in_D0;
  undefined2 *puVar1;
  byte bVar2;
  short extraout_D1w;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  undefined2 *extraout_A0_01;
  byte *unaff_A2;
  short *unaff_A3;
  
  puVar1 = (undefined2 *)CONCAT22((short)((uint)in_D0 >> 0x10),*unaff_A3 + (short)in_D0);
  bVar2 = *unaff_A2;
  do {
    if ((bVar2 & 1) == 0) {
      *puVar1 = 0xa200;
      sub_06470();
      *extraout_A0_00 = 0xa200;
    }
    else {
      *puVar1 = 0xa24f;
      sub_06470();
      *extraout_A0 = 0xa24e;
    }
    bVar2 = sub_0647E();
    puVar1 = extraout_A0_01;
  } while (extraout_D1w != 0);
  return;
}

/* $0633C */
void sub_0633C(void)

{
  sub_03962();
  stop();
  sub_06390();
  sub_06352();
  sub_05AE6();
  return;
}

/* $06352 */
void sub_06352(void)

{
  short sVar1;
  undefined2 *puVar2;
  
  sub_06384();
  sub_06384();
  sub_06374();
  puVar2 = (undefined2 *)&DAT_001000fc;
  sVar1 = 0x19;
  do {
    *puVar2 = 0x8220;
    puVar2 = puVar2 + 0x40;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $06374 */
void sub_06374(void)

{
  short sVar1;
  undefined2 unaff_D2w;
  undefined2 *in_A0;
  
  sVar1 = 0x19;
  do {
    *in_A0 = unaff_D2w;
    in_A0 = in_A0 + 0x40;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $06384 */
void sub_06384(void)

{
  short sVar1;
  undefined2 unaff_D2w;
  undefined2 *in_A0;
  
  sVar1 = 0x25;
  do {
    *in_A0 = unaff_D2w;
    sVar1 = sVar1 + -1;
    in_A0 = in_A0 + 1;
  } while (sVar1 != -1);
  return;
}

/* $06390 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_06390(void)

{
  short sVar1;
  
  sub_0643E();
  sub_06412();
  _DAT_00110e80 = 0x7777;
  _DAT_00110e82 = 0;
  sVar1 = 3;
  do {
    sub_063C6();
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $063C6 */
void sub_063C6(void)

{
  short sVar1;
  short unaff_D7w;
  short *in_A1;
  
  sVar1 = 9;
  do {
    *in_A1 = unaff_D7w;
    in_A1[0x40] = unaff_D7w;
    in_A1[0x80] = unaff_D7w;
    in_A1[0xc0] = unaff_D7w;
    in_A1[0x100] = unaff_D7w;
    in_A1[1] = unaff_D7w;
    in_A1[0x41] = unaff_D7w;
    in_A1[0x81] = unaff_D7w;
    in_A1[0xc1] = unaff_D7w;
    in_A1[0x101] = unaff_D7w;
    in_A1[2] = unaff_D7w;
    in_A1[0x42] = unaff_D7w;
    in_A1[0x82] = unaff_D7w;
    in_A1[0xc2] = unaff_D7w;
    in_A1[0x102] = unaff_D7w;
    in_A1 = in_A1 + 3;
    unaff_D7w = unaff_D7w + 0x40;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $06412 */
void sub_06412(void)

{
  short sVar1;
  
  sVar1 = 0x27;
  do {
    sub_06428();
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $06428 */
void sub_06428(void)

{
  undefined2 uVar1;
  short sVar2;
  undefined2 *in_A0;
  undefined2 *in_A1;
  
  sVar2 = 7;
  uVar1 = *in_A1;
  do {
    *in_A0 = uVar1;
    sVar2 = sVar2 + -1;
    in_A0 = in_A0 + 1;
  } while (sVar2 != -1);
  return;
}

/* $06434 */
void sub_06434(void)

{
  short in_D0w;
  undefined1 *in_A0;
  undefined1 *in_A1;
  
  do {
    *in_A1 = *in_A0;
    in_A1 = in_A1 + 2;
    in_D0w = in_D0w + -1;
    in_A0 = in_A0 + 1;
  } while (in_D0w != -1);
  return;
}

/* $0643E */
void sub_0643E(void)

{
  char cVar1;
  undefined2 *puVar2;
  undefined *puVar3;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  char *in_A1;
  char *extraout_A1;
  char *extraout_A1_00;
  undefined2 *unaff_A3;
  undefined2 *puVar4;
  
  do {
    puVar4 = unaff_A3 + 1;
    puVar2 = (undefined2 *)CONCAT22(0x11,*unaff_A3);
    puVar3 = &DAT_0000a000;
    while( true ) {
      while( true ) {
        cVar1 = *in_A1;
        if (cVar1 != '\0') break;
        puVar3 = (undefined *)sub_0647E();
        puVar2 = extraout_A0_00;
        in_A1 = extraout_A1_00;
      }
      in_A1 = in_A1 + 1;
      unaff_A3 = puVar4;
      if (cVar1 == -1) break;
      if (cVar1 == -2) {
        return;
      }
      *puVar2 = (short)CONCAT31((int3)((uint)puVar3 >> 8),cVar1);
      puVar3 = (undefined *)sub_06470();
      puVar2 = extraout_A0;
      in_A1 = extraout_A1;
    }
  } while( true );
}

/* $06448 */
void sub_06448(void)

{
  char cVar1;
  undefined *puVar2;
  undefined2 *in_A0;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  char *in_A1;
  char *extraout_A1;
  char *extraout_A1_00;
  undefined2 *unaff_A3;
  
  do {
    puVar2 = &DAT_0000a000;
    while( true ) {
      while( true ) {
        cVar1 = *in_A1;
        if (cVar1 != '\0') break;
        puVar2 = (undefined *)sub_0647E();
        in_A0 = extraout_A0_00;
        in_A1 = extraout_A1_00;
      }
      if (cVar1 == -1) break;
      if (cVar1 == -2) {
        return;
      }
      *in_A0 = (short)CONCAT31((int3)((uint)puVar2 >> 8),cVar1);
      puVar2 = (undefined *)sub_06470();
      in_A0 = extraout_A0;
      in_A1 = extraout_A1;
    }
    in_A0 = (undefined2 *)CONCAT22(0x11,*unaff_A3);
    in_A1 = in_A1 + 1;
    unaff_A3 = unaff_A3 + 1;
  } while( true );
}

/* $0644A */
void sub_0644A(void)

{
  char cVar1;
  uint uVar2;
  short in_D1w;
  undefined2 *in_A0;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  char *in_A1;
  char *extraout_A1;
  char *extraout_A1_00;
  undefined2 *unaff_A3;
  
  do {
    uVar2 = (uint)(ushort)(in_D1w + 0xa000);
    while( true ) {
      while( true ) {
        cVar1 = *in_A1;
        if (cVar1 != '\0') break;
        uVar2 = sub_0647E();
        in_A0 = extraout_A0_00;
        in_A1 = extraout_A1_00;
      }
      if (cVar1 == -1) break;
      if (cVar1 == -2) {
        return;
      }
      *in_A0 = (short)CONCAT31((int3)(uVar2 >> 8),cVar1);
      uVar2 = sub_06470();
      in_A0 = extraout_A0;
      in_A1 = extraout_A1;
    }
    in_A0 = (undefined2 *)CONCAT22(0x11,*unaff_A3);
    in_D1w = 0;
    in_A1 = in_A1 + 1;
    unaff_A3 = unaff_A3 + 1;
  } while( true );
}

/* $06470 */
void sub_06470(void)

{
  return;
}

/* $06474 */
void sub_06474(void)

{
  return;
}

/* $06478 */
void sub_06478(void)

{
  return;
}

/* $0647E */
void sub_0647E(void)

{
  return;
}
