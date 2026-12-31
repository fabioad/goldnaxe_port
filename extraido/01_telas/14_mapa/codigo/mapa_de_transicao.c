/*
 * Golden Axe (Sega System 16B) - Mapa entre fases: pena, tracado e narracao letra a letra
 * Pseudo-C do Ghidra 12.1.3, ROM $0710A a $077B7. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define NUMERO_DO_SLOT             0x08
#define ORDEM_DE_DESENHO           0x09
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define SCRIPT                     0x28
#define X_BASE                     0x2C
#define Y_BASE                     0x34
#define REGISTRO_DE_IA             0x38
#define VEL_X                      0x40
#define COLISAO                    0x58
#define ESPERA                     0x64

/* $0710A  Mapa entre fases. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_mapa(void)

{
  controle_de_video = controle_de_video & 0xdf;
  espera_quadro();
  sub_0399E();
  sub_039B2();
  sub_03C64();
  sub_03F48();
  sub_039E4();
  sub_03A0A();
  sub_01C4C();
  _DAT_00140002 = 0xda9;
  DAT_00140012 = 0xda9;
  uRam00140052 = 0xda9;
  _DAT_00140004 = 0x7965;
  _DAT_00140014 = 0x7965;
  uRam00140054 = 0x7965;
  contador_de_quadros = 0;
  ram_ED48 = 0;
  camera_x = 0x1000;
  ram_ED36 = 0x1200;
  sub_03D3A();
  func_0x000073a0();
  objetos._0_2_ = 0x8000;
  ram0xffffc002 = pena_do_mapa;
  ram_C009 = 2;
  ram_C004._2_2_ = 0x412;
  ram_C00B = 0x80;
  ram_C010 = 0x110d;
  ram_C014 = 0x1000;
  ram_C018 = 0x11f8;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0726A  Objeto da pena; estados na tabela $7448. */
/* WARNING: Control flow encountered bad instruction data */

void pena_do_mapa(void)

{
  byte *pbVar1;
  undefined1 uVar3;
  short sVar2;
  byte bVar4;
  short sVar5;
  ushort uVar6;
  int unaff_D2;
  short unaff_D3w;
  short sVar7;
  short unaff_D6w;
  ushort uVar8;
  ushort unaff_D7w;
  short *extraout_A0;
  undefined1 *puVar9;
  uint extraout_A1;
  uint uVar10;
  int iVar11;
  byte *unaff_A2;
  byte *unaff_A3;
  char *unaff_A4;
  byte *a5;
  byte *obj;
  char cVar12;
  char cVar13;
  int in_stack_00000000;
  
  sVar7 = (ushort)obj[ESTADO] << 2;
  pbVar1 = *(byte **)((int)&switchD_0000727c::switchdataD_00007448 + (int)sVar7);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    obj[COLISAO] = 0;
    obj[0x59] = 0x80;
    goto LAB_000072aa;
  case 1:
  case 4:
    unaff_D3w = 0;
    cVar12 = *(short *)(obj + 0x6e) < 0;
    cVar13 = '\0';
    sub_0796C();
    if (cVar13 != cVar12) {
      obj[ESTADO] = obj[ESTADO] + 1;
      switchD_0000727c::caseD_5();
      return;
    }
    break;
  case 2:
    if (obj[PASSO_DO_SCRIPT] == 0) {
      pbVar1 = *(byte **)(obj + SCRIPT);
      if (*(short *)pbVar1 < 0) {
        obj[ESTADO] = obj[ESTADO] + 1;
        switchD_0000727c::caseD_5();
        return;
      }
      bVar4 = *pbVar1;
      *(ushort *)(obj + X_BASE) = (ushort)bVar4 * 8 + 0x1027;
      iVar11 = (int)&DAT_00100004 +
               (int)(short)((ushort)pbVar1[1] << 7) + (int)(short)((ushort)bVar4 * 2);
      *(ushort *)(obj + Y_BASE) = (ushort)pbVar1[1] * 8 + 0x1200;
      *(byte **)(obj + SCRIPT) = pbVar1 + 2;
      *(int *)(obj + REGISTRO_DE_IA) = iVar11;
      *(int *)(obj + 0x3c) = iVar11 + 0x1000;
      obj[PASSO_DO_SCRIPT] = 0xff;
    }
    uVar6 = aleatorio();
    *(ushort *)(obj + X) = *(short *)(obj + X_BASE) + (uVar6 & 3);
    *(ushort *)(obj + Y) = *(short *)(obj + Y_BASE) + (uVar6 >> 8 & 7);
    obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
    if (3 < obj[DURACAO_DO_PASSO]) {
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      **(undefined2 **)(obj + REGISTRO_DE_IA) = **(undefined2 **)(obj + 0x3c);
    }
    break;
  case 3:
    obj[COLISAO] = 0;
    obj[0x59] = 0;
LAB_000072aa:
    sub_0799A();
    *(short *)(obj + VEL_X) = (*(short *)(obj + ESPERA) - *(short *)(obj + X_BASE)) * 8;
    obj[ESTADO] = obj[ESTADO] + 1;
    switchD_0000727c::caseD_5();
    return;
  case 6:
    halt_baddata();
  case 7:
    *(short *)unaff_A2 = *(short *)unaff_A2 + -2;
    __m68k_trap(5);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 8:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 10:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xb:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xc:
    bVar4 = (byte)sVar7;
    *pbVar1 = bVar4;
    *unaff_A3 = bVar4;
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd:
    if (unaff_D2 < 0 || **(int **)(in_stack_00000000 + -4) < unaff_D2) {
      __m68k_trap(6);
    }
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xf:
    *a5 = *a5 ^ 0x15;
    *unaff_A2 = *unaff_A2 + 0x13;
    *unaff_A4 = *unaff_A4 + '\x15';
    *unaff_A4 = *unaff_A4 + -0x15;
    *obj = *obj - 0x16;
    *a5 = *a5 & 0x15;
    *unaff_A3 = *unaff_A3 - 0x13;
    *unaff_A2 = *unaff_A2 & 0x11;
    *pbVar1 = *pbVar1 & 0xf;
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x10:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x11:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x12:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x13:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x14:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar7 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar2 = sVar7 - unaff_D6w;
  if (sVar7 < 0) {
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
  sVar5 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar6 = sVar5 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar6) || ((ushort)(((short)unaff_D7w >> 1) + sVar5) < 0xb9)) goto oculta_sprite;
  bVar4 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar4 = bVar4 ^ 2;
  }
  uVar8 = 0;
  uVar10 = extraout_A1;
  if ((bVar4 & 1) != 0) {
    uVar10 = (int)unaff_D3w + (extraout_A1 - 2);
    uVar8 = 0x100;
  }
  if (0xdf < sVar2) goto oculta_sprite;
  sVar5 = sVar2;
  if ((sVar2 < 0) && (sVar5 = 0, (controle_de_video & 0x40) == 0)) {
    if ((bVar4 & 2) == 0) {
      uVar10 = (int)(short)(-sVar2 * unaff_D3w) + uVar10;
    }
    else {
      uVar10 = uVar10 - (int)(short)(-sVar2 * unaff_D3w);
    }
  }
  sVar2 = sVar7;
  if ((short)(sVar7 + -0xe0) < 0) {
LAB_00004398:
    uVar3 = (undefined1)sVar2;
    if ((bVar4 & 2) == 0) goto LAB_000043aa;
  }
  else {
    sVar2 = 0xe0;
    uVar3 = 0xe0;
    if ((controle_de_video & 0x40) == 0) goto LAB_00004398;
    sVar7 = (sVar7 + -0xe0) * unaff_D3w;
    if ((bVar4 & 2) == 0) {
      uVar10 = (int)sVar7 + uVar10;
      goto LAB_000043aa;
    }
    uVar10 = uVar10 - (int)sVar7;
    uVar3 = 0xe0;
  }
  uVar10 = (int)*extraout_A0 + uVar10;
  unaff_D3w = -unaff_D3w;
LAB_000043aa:
  *obj = *obj | 8;
  puVar9 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar9 = uVar3;
  puVar9[1] = (char)sVar5;
  *(ushort *)(puVar9 + 2) = uVar6;
  *(ushort *)(puVar9 + 4) = uVar8 | unaff_D3w >> 1 & 0xffU;
  *(short *)(puVar9 + 6) = (short)(uVar10 >> 1);
  puVar9[8] = (byte)((uVar10 >> 1) >> 0x10) | 0xf0;
  puVar9[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar6 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar6 = (uVar6 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar9 + 10) = uVar6;
  return;
}

/* $0727E */
void sub_0727E(void)

{
  int obj;
  
  *(undefined2 *)(obj + COLISAO) = 0;
  sub_0799A();
  *(short *)(obj + VEL_X) = (*(short *)(obj + ESPERA) - *(short *)(obj + X_BASE)) * 8;
  *(char *)(obj + ESTADO) = *(char *)(obj + ESTADO) + '\x01';
  switchD_0000727c::caseD_5();
  return;
}

/* $0728E */
void sub_0728E(void)

{
  int obj;
  
  *(undefined2 *)(obj + COLISAO) = 0x80;
  sub_0799A();
  *(short *)(obj + VEL_X) = (*(short *)(obj + ESPERA) - *(short *)(obj + X_BASE)) * 8;
  *(char *)(obj + ESTADO) = *(char *)(obj + ESTADO) + '\x01';
  switchD_0000727c::caseD_5();
  return;
}

/* $072D2 */
void sub_072D2(void)

{
  byte bVar1;
  short sVar2;
  undefined1 uVar4;
  short sVar3;
  short sVar5;
  ushort uVar6;
  short unaff_D6w;
  undefined2 uVar7;
  ushort unaff_D7w;
  short *extraout_A0;
  undefined1 *puVar8;
  uint extraout_A1;
  uint uVar9;
  byte *obj;
  char cVar10;
  char cVar11;
  
  cVar10 = *(short *)(obj + 0x6e) < 0;
  cVar11 = '\0';
  sub_0796C();
  if (cVar11 != cVar10) {
    obj[ESTADO] = obj[ESTADO] + 1;
    switchD_0000727c::caseD_5();
    return;
  }
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar3 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar5 = sVar3 - unaff_D6w;
  if (sVar3 < 0) {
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
  sVar2 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar6 = sVar2 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar6) || ((ushort)(((short)unaff_D7w >> 1) + sVar2) < 0xb9)) goto oculta_sprite;
  bVar1 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar1 = bVar1 ^ 2;
  }
  uVar7 = 0;
  uVar9 = extraout_A1;
  if ((bVar1 & 1) != 0) {
    uVar9 = extraout_A1 - 2;
    uVar7 = 0x100;
  }
  if (0xdf < sVar5) goto oculta_sprite;
  if (sVar5 < 0) {
    sVar5 = 0;
  }
  if (-1 < (short)(sVar3 + -0xe0)) {
    sVar3 = 0xe0;
    uVar4 = 0xe0;
    if ((controle_de_video & 0x40) != 0) goto joined_r0x0000439c;
  }
  uVar4 = (undefined1)sVar3;
joined_r0x0000439c:
  if ((bVar1 & 2) != 0) {
    uVar9 = (int)*extraout_A0 + uVar9;
  }
  *obj = *obj | 8;
  puVar8 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar8 = uVar4;
  puVar8[1] = (char)sVar5;
  *(ushort *)(puVar8 + 2) = uVar6;
  *(undefined2 *)(puVar8 + 4) = uVar7;
  *(short *)(puVar8 + 6) = (short)(uVar9 >> 1);
  puVar8[8] = (byte)((uVar9 >> 1) >> 0x10) | 0xf0;
  puVar8[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar6 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar6 = (uVar6 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar8 + 10) = uVar6;
  return;
}

/* $072E2 */
void sub_072E2(void)

{
  byte bVar1;
  short sVar2;
  undefined1 uVar4;
  short sVar3;
  short sVar5;
  ushort uVar6;
  short unaff_D6w;
  undefined2 uVar7;
  ushort unaff_D7w;
  short *extraout_A0;
  undefined1 *puVar8;
  uint extraout_A1;
  uint uVar9;
  byte *obj;
  char cVar10;
  char cVar11;
  
  cVar10 = *(short *)(obj + 0x6e) < 0;
  cVar11 = '\0';
  sub_0796C();
  if (cVar11 != cVar10) {
    obj[ESTADO] = obj[ESTADO] + 1;
    switchD_0000727c::caseD_5();
    return;
  }
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar3 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar5 = sVar3 - unaff_D6w;
  if (sVar3 < 0) {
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
  sVar2 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar6 = sVar2 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar6) || ((ushort)(((short)unaff_D7w >> 1) + sVar2) < 0xb9)) goto oculta_sprite;
  bVar1 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar1 = bVar1 ^ 2;
  }
  uVar7 = 0;
  uVar9 = extraout_A1;
  if ((bVar1 & 1) != 0) {
    uVar9 = extraout_A1 - 2;
    uVar7 = 0x100;
  }
  if (0xdf < sVar5) goto oculta_sprite;
  if (sVar5 < 0) {
    sVar5 = 0;
  }
  if (-1 < (short)(sVar3 + -0xe0)) {
    sVar3 = 0xe0;
    uVar4 = 0xe0;
    if ((controle_de_video & 0x40) != 0) goto joined_r0x0000439c;
  }
  uVar4 = (undefined1)sVar3;
joined_r0x0000439c:
  if ((bVar1 & 2) != 0) {
    uVar9 = (int)*extraout_A0 + uVar9;
  }
  *obj = *obj | 8;
  puVar8 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar8 = uVar4;
  puVar8[1] = (char)sVar5;
  *(ushort *)(puVar8 + 2) = uVar6;
  *(undefined2 *)(puVar8 + 4) = uVar7;
  *(short *)(puVar8 + 6) = (short)(uVar9 >> 1);
  puVar8[8] = (byte)((uVar9 >> 1) >> 0x10) | 0xf0;
  puVar8[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar6 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar6 = (uVar6 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar8 + 10) = uVar6;
  return;
}

/* $07304 */
void sub_07304(void)

{
  byte *pbVar1;
  byte bVar2;
  undefined1 uVar5;
  short sVar3;
  ushort uVar4;
  short sVar6;
  short unaff_D3w;
  short sVar7;
  short unaff_D6w;
  ushort uVar8;
  ushort unaff_D7w;
  short *extraout_A0;
  undefined1 *puVar9;
  uint extraout_A1;
  uint uVar10;
  int iVar11;
  byte *obj;
  
  if (obj[PASSO_DO_SCRIPT] == 0) {
    pbVar1 = *(byte **)(obj + SCRIPT);
    if (*(short *)pbVar1 < 0) {
      obj[ESTADO] = obj[ESTADO] + 1;
      switchD_0000727c::caseD_5();
      return;
    }
    bVar2 = *pbVar1;
    *(ushort *)(obj + X_BASE) = (ushort)bVar2 * 8 + 0x1027;
    iVar11 = (int)&DAT_00100004 +
             (int)(short)((ushort)pbVar1[1] << 7) + (int)(short)((ushort)bVar2 * 2);
    *(ushort *)(obj + Y_BASE) = (ushort)pbVar1[1] * 8 + 0x1200;
    *(byte **)(obj + SCRIPT) = pbVar1 + 2;
    *(int *)(obj + REGISTRO_DE_IA) = iVar11;
    *(int *)(obj + 0x3c) = iVar11 + 0x1000;
    obj[PASSO_DO_SCRIPT] = 0xff;
  }
  uVar4 = aleatorio();
  *(ushort *)(obj + X) = *(short *)(obj + X_BASE) + (uVar4 & 3);
  *(ushort *)(obj + Y) = *(short *)(obj + Y_BASE) + (uVar4 >> 8 & 7);
  obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
  if (3 < obj[DURACAO_DO_PASSO]) {
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    **(undefined2 **)(obj + REGISTRO_DE_IA) = **(undefined2 **)(obj + 0x3c);
  }
  dimensoes_do_quadro();
  quadro_para_sprite();
  sub_041B6();
  sVar7 = (ram_ECFA +
          *(short *)(obj + Y) +
          ((*(short *)(obj + Z) + -0x1000) -
          ((short)(*(short *)(obj + Z) + -0x1000) >> 2)) + -0x1000) - ram_ED28;
  sVar3 = sVar7 - unaff_D6w;
  if (sVar7 < 0) {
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
  sVar6 = ram_ED20 + ram_ECF8 + *(short *)(obj + X) + -0xf40;
  uVar4 = sVar6 - ((ushort)((unaff_D7w & 1) != 0) + ((short)unaff_D7w >> 1));
  if ((0x1ff < uVar4) || ((ushort)(((short)unaff_D7w >> 1) + sVar6) < 0xb9)) goto oculta_sprite;
  bVar2 = *obj;
  if ((controle_de_video & 0x40) != 0) {
    bVar2 = bVar2 ^ 2;
  }
  uVar8 = 0;
  uVar10 = extraout_A1;
  if ((bVar2 & 1) != 0) {
    uVar10 = (int)unaff_D3w + (extraout_A1 - 2);
    uVar8 = 0x100;
  }
  if (0xdf < sVar3) goto oculta_sprite;
  sVar6 = sVar3;
  if ((sVar3 < 0) && (sVar6 = 0, (controle_de_video & 0x40) == 0)) {
    if ((bVar2 & 2) == 0) {
      uVar10 = (int)(short)(-sVar3 * unaff_D3w) + uVar10;
    }
    else {
      uVar10 = uVar10 - (int)(short)(-sVar3 * unaff_D3w);
    }
  }
  sVar3 = sVar7;
  if ((short)(sVar7 + -0xe0) < 0) {
LAB_00004398:
    uVar5 = (undefined1)sVar3;
    if ((bVar2 & 2) == 0) goto LAB_000043aa;
  }
  else {
    sVar3 = 0xe0;
    uVar5 = 0xe0;
    if ((controle_de_video & 0x40) == 0) goto LAB_00004398;
    sVar7 = (sVar7 + -0xe0) * unaff_D3w;
    if ((bVar2 & 2) == 0) {
      uVar10 = (int)sVar7 + uVar10;
      goto LAB_000043aa;
    }
    uVar10 = uVar10 - (int)sVar7;
    uVar5 = 0xe0;
  }
  uVar10 = (int)*extraout_A0 + uVar10;
  unaff_D3w = -unaff_D3w;
LAB_000043aa:
  *obj = *obj | 8;
  puVar9 = (undefined1 *)(int)(short)((ushort)obj[NUMERO_DO_SLOT] * 0x10 + -0xc00);
  *puVar9 = uVar5;
  puVar9[1] = (char)sVar6;
  *(ushort *)(puVar9 + 2) = uVar4;
  *(ushort *)(puVar9 + 4) = uVar8 | unaff_D3w >> 1 & 0xffU;
  *(short *)(puVar9 + 6) = (short)(uVar10 >> 1);
  puVar9[8] = (byte)((uVar10 >> 1) >> 0x10) | 0xf0;
  puVar9[9] = obj[10] | obj[ORDEM_DE_DESENHO] << 6;
  uVar4 = (ushort)obj[0xe];
  if (obj[0xe] != 0) {
    uVar4 = (uVar4 & 0x1f) * 0x21;
  }
  *(ushort *)(puVar9 + 10) = uVar4;
  return;
}

/* $0739A */
void switchD_0000727c::caseD_5(void)

{
  byte bVar1;
  undefined1 uVar3;
  short sVar2;
  short sVar4;
  ushort uVar5;
  short unaff_D3w;
  short sVar6;
  short unaff_D6w;
  ushort uVar7;
  ushort unaff_D7w;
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

/* $073A0 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_073A0(void)

{
  short sVar1;
  short sVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  
  sub_073E4();
  sub_073E4();
  puVar5 = &DAT_00100004;
  puVar3 = (undefined4 *)
           ((int)&PTR_sub_0076c0_00007460 +
           (int)(short)((ushort)fase * 8) + (int)(short)((ushort)fase << 2));
  ram_C028 = *puVar3;
  ram_C030 = puVar3[1];
  puVar3 = (undefined4 *)puVar3[2];
  sVar2 = 0x1b;
  do {
    sVar1 = 8;
    puVar4 = puVar3;
    do {
      puVar6 = puVar5;
      puVar3 = puVar4 + 1;
      *puVar6 = *puVar4;
      sVar1 = sVar1 + -1;
      puVar4 = puVar3;
      puVar5 = puVar6 + 1;
    } while (sVar1 != -1);
    puVar5 = puVar6 + 0x18;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  return;
}

/* $073E4 */
void sub_073E4(void)

{
  short sVar1;
  short sVar2;
  undefined4 *in_A0;
  undefined4 *puVar3;
  undefined4 *in_A1;
  undefined4 *puVar4;
  
  sVar2 = 0x1b;
  do {
    sVar1 = 8;
    puVar3 = in_A0;
    do {
      puVar4 = in_A1;
      in_A0 = puVar3 + 1;
      *puVar4 = *puVar3;
      sVar1 = sVar1 + -1;
      puVar3 = in_A0;
      in_A1 = puVar4 + 1;
    } while (sVar1 != -1);
    in_A1 = puVar4 + 0x18;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  return;
}

/* $073F8 */
void sub_073F8(void)

{
  byte bVar1;
  undefined1 uVar2;
  
  if ((((ram_EC28 & 1) == 0) || (bVar1 = DAT_00c41003, (~bVar1 & 7) == 0)) &&
     ((ram_EC29 & 1) != 0)) {
    uVar2 = DAT_00c41007;
  }
  return;
}

/* $0749C */
/* WARNING: Control flow encountered bad instruction data */

void sub_0749C(void)

{
  short *unaff_A2;
  
  *unaff_A2 = *unaff_A2 + -2;
  __m68k_trap(5);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

/* $076C0 */
/* WARNING: Control flow encountered bad instruction data */

void sub_076C0(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}
