/*
 * Golden Axe (Sega System 16B) - Titulo: letras que voam, espada e sangue
 * Pseudo-C do Ghidra 12.1.3, ROM $053D8 a $05977. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define ORDEM_DE_DESENHO           0x09
#define PALETA                     0x0B
#define Y                          0x18
#define ESTADO                     0x22
#define X_BASE                     0x2C
#define VEL_X                      0x40
#define ACEL_Z                     0x48
#define ALVO_VEL_Z                 0x4A
#define COLISAO                    0x58
#define ESPERA                     0x64
#define CAIXA                      0x68

/* $053D8  Cria os objetos do titulo. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void prepara_titulo(void)

{
  short sVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  
  ram_EC22 = 0x747;
  ram_EC24 = 0xbcf;
  contador_de_quadros = 0;
  ram_EC2C = 0;
  banco_de_tiles = 3;
  ram_ECF4 = 0x1100;
  ram_ECF6 = 0x2222;
  camera_x = 0x1000;
  ram_ED36 = 0x1000;
  ram_ECE8 = 400;
  ram_ECEA = 0;
  ram_ED28 = 0;
  ram_ED2C = 0;
  ram_ED20 = 0;
  ram_ED24 = 0;
  ram_ECE2 = 0xc0;
  ram_ECE4 = 0xc0;
  sVar1 = 0x17;
  puVar2 = &DAT_000058f8;
  puVar3 = &DAT_00140010;
  do {
    *puVar3 = *puVar2;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  sVar1 = 7;
  puVar2 = &DAT_000058e8;
  puVar3 = &DAT_00140720;
  do {
    puVar3[8] = *puVar2;
    *puVar3 = *puVar2;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  sub_0586A();
  sub_0586A();
  sub_0586A();
  sub_0586A();
  objetos._0_2_ = 0x8000;
  ram0xffffc002 = letra_do_titulo_a;
  ram_C004._2_2_ = DAT_000058c4;
  ram_C00B = 0x81;
  ram_C00D = 0x81;
  ram_C009 = 2;
  ram_C022 = 0;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $05580  Laco do titulo. */
void laco_do_titulo(void)

{
  byte bVar1;
  ushort uVar2;
  ushort uVar3;
  short sVar4;
  ushort *puVar5;
  ushort *puVar6;
  
  if (((ram_C42A != 0) && (ram_C42A < 0x19)) &&
     (bVar1 = ram_C4C0 & 1, ram_C4C0 = ram_C4C0 ^ 1, bVar1 != 0)) {
    sVar4 = 7;
    puVar5 = &ram_C4F0;
    puVar6 = ram_C4B8;
    do {
      uVar3 = *puVar5 ^ 0x4000;
      if ((*puVar5 & 0x4000) != 0) {
        uVar3 = uVar3 - 0x100;
      }
      uVar2 = uVar3 ^ 0x2000;
      if ((uVar3 & 0x2000) != 0) {
        uVar2 = uVar2 - 0x10;
      }
      uVar3 = uVar2 ^ 0x1000;
      if ((uVar2 & 0x1000) != 0) {
        uVar3 = uVar3 - 1;
      }
      *puVar5 = uVar3;
      puVar6[8] = uVar3;
      *puVar6 = uVar3;
      sVar4 = sVar4 + -1;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
    } while (sVar4 != -1);
  }
  return;
}

/* $055D2 */
void sub_055D2(void)

{
  ushort uVar1;
  char cVar2;
  byte bVar3;
  ushort uVar4;
  undefined2 in_D0w;
  ushort uVar5;
  short sVar6;
  undefined1 in_D1b;
  undefined1 unaff_D6b;
  char *pcVar7;
  undefined4 in_A0;
  undefined2 *obj;
  
  *obj = 0x8000;
  *(undefined4 *)(obj + 1) = in_A0;
  obj[3] = in_D0w;
  *(undefined1 *)((int)obj + PALETA) = in_D1b;
  *(undefined1 *)((int)obj + 0xd) = 0x81;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
  *(undefined1 *)(obj + 0x11) = unaff_D6b;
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

/* $055FA  Manipulador de objeto. */
void letra_do_titulo_a(void)

{
  byte bVar1;
  ushort uVar2;
  uint uVar3;
  int obj;
  char cVar4;
  bool bVar5;
  char cVar6;
  
  cVar4 = *(short *)(obj + CAIXA) < 0;
  bVar5 = *(short *)(obj + CAIXA) == 0;
  cVar6 = '\0';
  sub_0796C();
  if (!bVar5 && cVar6 == cVar4) {
    return;
  }
  if (cVar6 == cVar4) {
    *(byte *)(obj + 0xe) = (byte)~((char)*(undefined2 *)(obj + COLISAO) + 8U) >> 2;
    desenha_centro();
    return;
  }
  *(undefined2 *)(obj + 0x5e) = 0;
  *(undefined2 *)(obj + 0x56) = 0;
  *(undefined2 *)(obj + ESPERA) = 0x10a0;
  *(undefined2 *)(obj + COLISAO) = 0x18;
  *(undefined2 *)(obj + 0x5c) = 0x100;
  *(undefined2 *)(obj + 0x62) = 8;
  *(undefined2 *)(obj + 0x52) = 0xa0;
  *(code **)(obj + MANIPULADOR) = letra_do_titulo_b;
  if (*(short *)(obj + 0x52) != 0x88) {
    *(short *)(obj + 0x52) = *(short *)(obj + 0x52) + -1;
  }
  if (*(short *)(obj + 0x5c) != 0x400) {
    sub_07B1A();
    *(undefined1 *)(obj + ORDEM_DE_DESENHO) = 2;
    if ((*(ushort *)(obj + 0x5c) & 0x100) != 0) {
      *(undefined1 *)(obj + ORDEM_DE_DESENHO) = 1;
    }
    uVar2 = *(ushort *)(obj + 0x5c) - 0x80;
    uVar3 = (uint)uVar2;
    if ((uVar2 & 0x100) != 0) {
      uVar3 = (uint)(byte)~(byte)uVar2;
    }
    *(byte *)(obj + 0xe) = (byte)(uVar3 >> 3) & 0x1f;
    desenha_centro();
    return;
  }
  sub_0799A();
  *(short *)(obj + VEL_X) = (*(short *)(obj + ESPERA) - *(short *)(obj + X_BASE)) * 0x10;
  *(undefined2 *)(obj + COLISAO) = 0;
  *(code **)(obj + MANIPULADOR) = letra_do_titulo_c;
  bVar1 = *(byte *)(obj + ACEL_Z);
  *(byte *)(obj + ACEL_Z) = bVar1 ^ 1;
  if (((bVar1 & 1) == 0) &&
     (*(char *)(obj + 0xe) = *(char *)(obj + 0xe) + '\x01',
     0x16 < *(byte *)(obj + 0xe))) {
    *(undefined1 *)(obj + 0xe) = 0x17;
  }
  cVar4 = *(short *)(obj + 0x6e) < 0;
  cVar6 = '\0';
  sub_0796C();
  if (cVar6 == cVar4) {
    desenha_centro();
    return;
  }
  *(undefined1 *)(obj + PALETA) = 0x12;
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $05658  Manipulador de objeto. */
void letra_do_titulo_b(void)

{
  byte bVar1;
  ushort uVar2;
  uint uVar3;
  int obj;
  char cVar4;
  char cVar5;
  
  if (*(short *)(obj + 0x52) != 0x88) {
    *(short *)(obj + 0x52) = *(short *)(obj + 0x52) + -1;
  }
  if (*(short *)(obj + 0x5c) != 0x400) {
    sub_07B1A();
    *(undefined1 *)(obj + ORDEM_DE_DESENHO) = 2;
    if ((*(ushort *)(obj + 0x5c) & 0x100) != 0) {
      *(undefined1 *)(obj + ORDEM_DE_DESENHO) = 1;
    }
    uVar2 = *(ushort *)(obj + 0x5c) - 0x80;
    uVar3 = (uint)uVar2;
    if ((uVar2 & 0x100) != 0) {
      uVar3 = (uint)(byte)~(byte)uVar2;
    }
    *(byte *)(obj + 0xe) = (byte)(uVar3 >> 3) & 0x1f;
    desenha_centro();
    return;
  }
  sub_0799A();
  *(short *)(obj + VEL_X) = (*(short *)(obj + ESPERA) - *(short *)(obj + X_BASE)) * 0x10;
  *(undefined2 *)(obj + COLISAO) = 0;
  *(code **)(obj + MANIPULADOR) = letra_do_titulo_c;
  bVar1 = *(byte *)(obj + ACEL_Z);
  *(byte *)(obj + ACEL_Z) = bVar1 ^ 1;
  if (((bVar1 & 1) == 0) &&
     (*(char *)(obj + 0xe) = *(char *)(obj + 0xe) + '\x01',
     0x16 < *(byte *)(obj + 0xe))) {
    *(undefined1 *)(obj + 0xe) = 0x17;
  }
  cVar4 = *(short *)(obj + 0x6e) < 0;
  cVar5 = '\0';
  sub_0796C();
  if (cVar5 == cVar4) {
    desenha_centro();
    return;
  }
  *(undefined1 *)(obj + PALETA) = 0x12;
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $056D4  Manipulador de objeto. */
void letra_do_titulo_c(void)

{
  byte bVar1;
  int obj;
  char cVar2;
  char cVar3;
  
  bVar1 = *(byte *)(obj + ACEL_Z);
  *(byte *)(obj + ACEL_Z) = bVar1 ^ 1;
  if (((bVar1 & 1) == 0) &&
     (*(char *)(obj + 0xe) = *(char *)(obj + 0xe) + '\x01',
     0x16 < *(byte *)(obj + 0xe))) {
    *(undefined1 *)(obj + 0xe) = 0x17;
  }
  cVar2 = *(short *)(obj + 0x6e) < 0;
  cVar3 = '\0';
  sub_0796C();
  if (cVar3 == cVar2) {
    desenha_centro();
    return;
  }
  *(undefined1 *)(obj + PALETA) = 0x12;
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $05728  Manipulador de objeto. */
void letra_do_titulo_d(void)

{
  ushort uVar1;
  int obj;
  
  *(short *)(obj + 0x2a) = *(short *)(obj + 0x2a) + 1;
  if (*(short *)(obj + 0x2a) == 2) {
    *(undefined1 *)(obj + PALETA) = 0x81;
    libera_paleta();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  uVar1 = ram_C42A;
  if (*(char *)(obj + ESTADO) == '\b') {
    uVar1 = ram_C42A - 1;
  }
  if (0x22 < uVar1) {
    oculta_sprite();
    return;
  }
  if (0x15 < (short)uVar1) {
    if (uVar1 == 0x16) {
      *(undefined1 *)(obj + 0xe) = 0;
    }
    else {
      *(char *)(obj + 0xe) = *(char *)(obj + 0xe) + '\x02';
      if (0x17 < *(byte *)(obj + 0xe)) {
        *(undefined1 *)(obj + 0xe) = 0x17;
      }
    }
  }
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $05794  Manipulador de objeto. */
void sombra_do_titulo(void)

{
  undefined2 uVar1;
  byte bVar2;
  int unaff_A2;
  int obj;
  
  if (*(ushort *)(obj + -0x56) == 0x24) {
    *(undefined2 *)(obj + QUADRO) = 0x467;
  }
  else if ((*(ushort *)(obj + -0x56) < 0x25) && (ram_ECE8 != 0x200)) {
    ram_ECE8 = ram_ECE8 + 1;
    goto LAB_000057c0;
  }
  if (*(short *)(obj + -0x56) != 0) {
    sub_045EC();
  }
LAB_000057c0:
  uVar1 = *(undefined2 *)(obj + Y);
  *(undefined2 *)(obj + Y) = ram_ECEA;
  integra_y();
  ram_ECEA = *(undefined2 *)(obj + Y);
  *(undefined2 *)(obj + Y) = uVar1;
  if (0x23 < *(ushort *)(unaff_A2 + -0x56)) {
    bVar2 = *(byte *)(obj + ALVO_VEL_Z);
    *(char *)(obj + ALVO_VEL_Z) = *(char *)(obj + ALVO_VEL_Z) + '\x01';
    *(undefined *)(obj + PALETA) = (&DAT_000058b4)[(short)(bVar2 & 0xf)];
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  desenha_centro();
  return;
}

/* $0580C  Manipulador de objeto. */
void sangue_do_titulo(void)

{
  short sVar1;
  short sVar2;
  short *psVar3;
  short *psVar4;
  short *psVar5;
  short *psVar6;
  int obj;
  
  if (*(ushort *)(obj + -0xd6) < 0x1e) {
    return;
  }
  if (299 < *(ushort *)(obj + -0xd6)) {
    ram_EC2C = 0xff;
  }
  if (*(char *)(obj + 0xe) == '\0') {
    sVar1 = -0x7d05;
    sVar2 = 8;
    psVar5 = &DAT_00110d34;
    do {
      *psVar5 = sVar1;
      sVar1 = sVar1 + 1;
      sVar2 = sVar2 + -1;
      psVar5 = psVar5 + 1;
    } while (sVar2 != -1);
    psVar3 = &DAT_00005918;
    psVar5 = &DAT_00110c68;
    sVar1 = 3;
    do {
      sVar2 = 9;
      psVar4 = psVar3;
      do {
        psVar6 = psVar5;
        psVar3 = psVar4 + 1;
        *psVar6 = *psVar4 + -0x7b34;
        sVar2 = sVar2 + -1;
        psVar4 = psVar3;
        psVar5 = psVar6 + 1;
      } while (sVar2 != -1);
      psVar5 = psVar6 + 0x37;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
  }
  else {
    *(char *)(obj + 0xe) = *(char *)(obj + 0xe) + -8;
  }
  desenha_base_centro();
  return;
}

/* $0586A */
void sub_0586A(void)

{
  uint uVar1;
  uint uVar2;
  short sVar3;
  short sVar4;
  short *in_A0;
  short *psVar5;
  short *psVar6;
  short *psVar7;
  short *psVar8;
  
  psVar7 = (short *)(*in_A0 + 0x100000);
  psVar5 = in_A0 + 3;
  uVar1 = *(uint *)(in_A0 + 1);
  uVar2 = uVar1 << 0x10 | uVar1 >> 0x10;
  do {
    uVar2 = uVar2 << 0x10 | uVar2 >> 0x10;
    psVar6 = psVar5;
    psVar8 = psVar7;
    do {
      psVar5 = psVar6 + 1;
      *psVar8 = *psVar6;
      sVar4 = (short)(uVar2 >> 0x10);
      sVar3 = (short)uVar2 + -1;
      uVar2 = CONCAT22(sVar4,sVar3);
      psVar6 = psVar5;
      psVar8 = psVar8 + 1;
    } while (sVar3 != -1);
    psVar7 = psVar7 + 0x40;
    sVar4 = sVar4 + -1;
    uVar2 = CONCAT22((short)uVar1,sVar4);
  } while (sVar4 != -1);
  return;
}
