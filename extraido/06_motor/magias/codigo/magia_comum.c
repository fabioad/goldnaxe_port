/*
 * Golden Axe (Sega System 16B) - Magia: despacho por personagem e nivel, frascos e particulas
 * Pseudo-C do Ghidra 12.1.3, ROM $077B8 a $07D31. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define NUMERO_DO_SLOT             0x08
#define PALETA                     0x0B
#define DIRECAO_B7_COSTAS_B4       0x0C
#define FASE_DE_DECISAO            0x0F
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define Y_BASE                     0x34
#define REGISTRO_DE_IA             0x38
#define ALTURA_DO_CHAO             0x54
#define COLISAO                    0x58
#define ESPERA                     0x64
#define ALTURA_DO_DEGRAU           0x66
#define CAIXA                      0x68

/* $077B8  Comeca a magia de Ax Battler. */
void magia_ax(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  undefined4 extraout_A1;
  undefined2 *unaff_A2;
  int obj;
  
  if (magia_em_curso == '\0') {
    sub_0793E();
    *unaff_A2 = 0x8000;
    *(code **)(unaff_A2 + 1) = dispara_magia;
    *(undefined4 *)(unaff_A2 + 0x14) = extraout_A1;
    unaff_A2[0x1c] = (short)obj;
    *(undefined1 *)(unaff_A2 + 0x11) = *(undefined1 *)(*(short *)(obj + REGISTRO_DE_IA) + 0x30);
    sVar2 = *(byte *)(unaff_A2 + 0x11) - 1;
    unaff_A2[0x40] = 0x8000;
    *(code **)(unaff_A2 + 0x41) = frasco_da_magia;
    *(undefined1 *)((int)unaff_A2 + 0x8b) = 0x4a;
    *(undefined ***)(unaff_A2 + 0x54) = &PTR_DAT_00007cc0;
    *(undefined1 *)((int)unaff_A2 + 0xa3) = 0;
    *(undefined1 *)(unaff_A2 + 0x52) = 1;
    *(char *)(unaff_A2 + 0x51) = (char)sVar2;
    sVar3 = (ushort)*(byte *)(*(short *)(obj + REGISTRO_DE_IA) + 0x37) << 2;
    sVar1 = *(short *)(&DAT_00007cb4 + sVar3);
    sVar3 = *(short *)(&DAT_00007cb6 + sVar3);
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = -sVar1;
    }
    unaff_A2[0x56] = *(undefined2 *)(obj + X_BASE);
    unaff_A2[0x58] = *(undefined2 *)(obj + Z_BASE);
    unaff_A2[0x5a] = *(undefined2 *)(obj + Y_BASE);
    unaff_A2[0x56] = sVar1 + unaff_A2[0x56];
    unaff_A2[0x56] = unaff_A2[0x56] + 1;
    unaff_A2[0x5a] = sVar3 + unaff_A2[0x5a];
    sVar3 = 0;
    do {
      sVar3 = (short)(0x400 / (ushort)(*(byte *)(unaff_A2 + 0x11) + 1)) + sVar3;
      sVar2 = sVar2 + -1;
    } while (sVar2 != -1);
    unaff_A2[0x60] = sVar3 + -0x200;
    unaff_A2[0x66] = 0xfb80;
    unaff_A2[0x67] = 0x20;
    unaff_A2[0x68] = 0x600;
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  return;
}

/* $077BE  Comeca a magia de Tyris Flare. */
void magia_tyris(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  undefined4 extraout_A1;
  undefined2 *unaff_A2;
  int obj;
  
  if (magia_em_curso == '\0') {
    sub_0793E();
    *unaff_A2 = 0x8000;
    *(code **)(unaff_A2 + 1) = dispara_magia;
    *(undefined4 *)(unaff_A2 + 0x14) = extraout_A1;
    unaff_A2[0x1c] = (short)obj;
    *(undefined1 *)(unaff_A2 + 0x11) = *(undefined1 *)(*(short *)(obj + REGISTRO_DE_IA) + 0x30);
    sVar2 = *(byte *)(unaff_A2 + 0x11) - 1;
    unaff_A2[0x40] = 0x8000;
    *(code **)(unaff_A2 + 0x41) = frasco_da_magia;
    *(undefined1 *)((int)unaff_A2 + 0x8b) = 0x4a;
    *(undefined ***)(unaff_A2 + 0x54) = &PTR_DAT_00007cc0;
    *(undefined1 *)((int)unaff_A2 + 0xa3) = 0;
    *(undefined1 *)(unaff_A2 + 0x52) = 1;
    *(char *)(unaff_A2 + 0x51) = (char)sVar2;
    sVar3 = (ushort)*(byte *)(*(short *)(obj + REGISTRO_DE_IA) + 0x37) << 2;
    sVar1 = *(short *)(&DAT_00007cb4 + sVar3);
    sVar3 = *(short *)(&DAT_00007cb6 + sVar3);
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = -sVar1;
    }
    unaff_A2[0x56] = *(undefined2 *)(obj + X_BASE);
    unaff_A2[0x58] = *(undefined2 *)(obj + Z_BASE);
    unaff_A2[0x5a] = *(undefined2 *)(obj + Y_BASE);
    unaff_A2[0x56] = sVar1 + unaff_A2[0x56];
    unaff_A2[0x56] = unaff_A2[0x56] + 1;
    unaff_A2[0x5a] = sVar3 + unaff_A2[0x5a];
    sVar3 = 0;
    do {
      sVar3 = (short)(0x400 / (ushort)(*(byte *)(unaff_A2 + 0x11) + 1)) + sVar3;
      sVar2 = sVar2 + -1;
    } while (sVar2 != -1);
    unaff_A2[0x60] = sVar3 + -0x200;
    unaff_A2[0x66] = 0xfb80;
    unaff_A2[0x67] = 0x20;
    unaff_A2[0x68] = 0x600;
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  return;
}

/* $077C4  Comeca a magia de Gilius Thunderhead. */
void magia_gilius(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  undefined4 extraout_A1;
  undefined2 *unaff_A2;
  int obj;
  
  if (magia_em_curso == '\0') {
    sub_0793E();
    *unaff_A2 = 0x8000;
    *(code **)(unaff_A2 + 1) = dispara_magia;
    *(undefined4 *)(unaff_A2 + 0x14) = extraout_A1;
    unaff_A2[0x1c] = (short)obj;
    *(undefined1 *)(unaff_A2 + 0x11) = *(undefined1 *)(*(short *)(obj + REGISTRO_DE_IA) + 0x30);
    sVar2 = *(byte *)(unaff_A2 + 0x11) - 1;
    unaff_A2[0x40] = 0x8000;
    *(code **)(unaff_A2 + 0x41) = frasco_da_magia;
    *(undefined1 *)((int)unaff_A2 + 0x8b) = 0x4a;
    *(undefined ***)(unaff_A2 + 0x54) = &PTR_DAT_00007cc0;
    *(undefined1 *)((int)unaff_A2 + 0xa3) = 0;
    *(undefined1 *)(unaff_A2 + 0x52) = 1;
    *(char *)(unaff_A2 + 0x51) = (char)sVar2;
    sVar3 = (ushort)*(byte *)(*(short *)(obj + REGISTRO_DE_IA) + 0x37) << 2;
    sVar1 = *(short *)(&DAT_00007cb4 + sVar3);
    sVar3 = *(short *)(&DAT_00007cb6 + sVar3);
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = -sVar1;
    }
    unaff_A2[0x56] = *(undefined2 *)(obj + X_BASE);
    unaff_A2[0x58] = *(undefined2 *)(obj + Z_BASE);
    unaff_A2[0x5a] = *(undefined2 *)(obj + Y_BASE);
    unaff_A2[0x56] = sVar1 + unaff_A2[0x56];
    unaff_A2[0x56] = unaff_A2[0x56] + 1;
    unaff_A2[0x5a] = sVar3 + unaff_A2[0x5a];
    sVar3 = 0;
    do {
      sVar3 = (short)(0x400 / (ushort)(*(byte *)(unaff_A2 + 0x11) + 1)) + sVar3;
      sVar2 = sVar2 + -1;
    } while (sVar2 != -1);
    unaff_A2[0x60] = sVar3 + -0x200;
    unaff_A2[0x66] = 0xfb80;
    unaff_A2[0x67] = 0x20;
    unaff_A2[0x68] = 0x600;
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  return;
}

/* $078C2  Frascos que sobem antes da magia. */
void frasco_da_magia(void)

{
  int obj;
  
  restaura_posicao();
  if (*(char *)(obj + DURACAO_DO_PASSO) == '\x02') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
      ram_D400._1_1_ = 1;
    }
    else if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      *(undefined2 *)(obj + 0x50) = 0;
      *(undefined2 *)(obj + 0x4e) = 0;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
  }
  sub_045EC();
  integra_x();
  integra_y();
  script_simples_salvando();
  desenha_base_centro();
  return;
}

/* $07912  Escolhe a rotina de magia pelo nivel. */
void dispara_magia(void)

{
  code *extraout_A1;
  int obj;
  
  if (*(char *)(obj + 1) == '\0') {
    return;
  }
  sub_0793E();
  (*extraout_A1)();
                    /* WARNING: Could not recover jumptable at 0x0000793c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((short)obj + MANIPULADOR))();
  return;
}

/* $0793E */
void sub_0793E(void)

{
  undefined1 uVar1;
  short sVar2;
  short sVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  
  puVar4 = (undefined4 *)&ram_D400;
  sVar3 = 0xf;
  do {
    sVar2 = 0x1f;
    uVar1 = *(undefined1 *)(puVar4 + 2);
    do {
      puVar5 = puVar4;
      puVar4 = puVar5 + 1;
      *puVar5 = 0;
      sVar2 = sVar2 + -1;
    } while (sVar2 != -1);
    *(undefined1 *)(puVar5 + -0x1d) = uVar1;
    *(undefined1 *)((int)puVar5 + -0x6f) = 0x81;
    *(undefined1 *)((int)puVar5 + -0x73) = 2;
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  return;
}

/* $0796C */
void sub_0796C(void)

{
  short sVar1;
  short in_D0w;
  short extraout_D1w;
  short unaff_D2w;
  short unaff_D3w;
  short unaff_D4w;
  int obj;
  
  sVar1 = *(short *)(obj + COLISAO);
  *(short *)(obj + COLISAO) = *(short *)(obj + COLISAO) - in_D0w;
  if ((unaff_D2w <= sVar1) && (sVar1 <= unaff_D3w)) {
    seno_cosseno();
    *(short *)(obj + Y) =
         unaff_D4w + (short)((uint)((int)extraout_D1w * (int)*(short *)(obj + 0x56)) >> 8);
    integra_x();
  }
  return;
}

/* $0799A */
void sub_0799A(void)

{
  short sVar1;
  short in_D1w;
  undefined2 unaff_D3w;
  short unaff_D4w;
  int obj;
  
  *(short *)(obj + ESPERA) = camera_x + in_D1w;
  *(undefined2 *)(obj + ALTURA_DO_DEGRAU) = unaff_D3w;
  sVar1 = sub_079D6();
  *(short *)(obj + 0x56) = unaff_D4w - sVar1;
  *(short *)(obj + CAIXA) = sVar1;
  return;
}

/* $079B4 */
void sub_079B4(void)

{
  undefined2 uVar1;
  int obj;
  
  uVar1 = sub_079E6();
  *(undefined2 *)(obj + 0x20) = uVar1;
  *(undefined2 *)(obj + Y) = uVar1;
  *(undefined2 *)(obj + 0x6e) = uVar1;
  *(undefined2 *)(obj + Y_BASE) = uVar1;
  return;
}

/* $079D6 */
short sub_079D6(void)

{
  short in_D0w;
  undefined2 unaff_D2w;
  short unaff_D3w;
  undefined2 unaff_D4w;
  int obj;
  
  *(undefined2 *)(obj + 0x20) = unaff_D4w;
  *(undefined2 *)(obj + Y) = unaff_D4w;
  *(undefined2 *)(obj + 0x6e) = unaff_D4w;
  *(undefined2 *)(obj + Y_BASE) = unaff_D4w;
  *(undefined2 *)(obj + 0x1c) = unaff_D2w;
  *(undefined2 *)(obj + X) = unaff_D2w;
  *(undefined2 *)(obj + 0x6a) = unaff_D2w;
  *(undefined2 *)(obj + X_BASE) = unaff_D2w;
  *(short *)(obj + 0x1e) = unaff_D3w;
  *(short *)(obj + Z) = unaff_D3w;
  *(short *)(obj + 0x6c) = unaff_D3w;
  *(short *)(obj + Z_BASE) = unaff_D3w;
  return (((ram_ED28 + in_D0w) - ram_ECFA) -
         ((unaff_D3w + -0x1000) - ((short)(unaff_D3w + -0x1000) >> 2))) + 0x1000;
}

/* $079E6 */
short sub_079E6(void)

{
  short in_D0w;
  undefined2 unaff_D2w;
  short unaff_D3w;
  int obj;
  
  *(undefined2 *)(obj + 0x1c) = unaff_D2w;
  *(undefined2 *)(obj + X) = unaff_D2w;
  *(undefined2 *)(obj + 0x6a) = unaff_D2w;
  *(undefined2 *)(obj + X_BASE) = unaff_D2w;
  *(short *)(obj + 0x1e) = unaff_D3w;
  *(short *)(obj + Z) = unaff_D3w;
  *(short *)(obj + 0x6c) = unaff_D3w;
  *(short *)(obj + Z_BASE) = unaff_D3w;
  return (((ram_ED28 + in_D0w) - ram_ECFA) -
         ((unaff_D3w + -0x1000) - ((short)(unaff_D3w + -0x1000) >> 2))) + 0x1000;
}

/* $07A20 */
void sub_07A20(void)

{
  ushort uVar1;
  short sVar2;
  ushort unaff_D2w;
  int obj;
  
  if ((*(byte *)(obj + ESTADO) & 7) == 0) {
    return;
  }
  sVar2 = (*(byte *)(obj + ESTADO) & 7) - 1;
  do {
    if ((*(byte *)(obj + -0x80) & 8) != 0) {
      uVar1 = *(ushort *)(obj + -0x6c) - *(ushort *)(obj + Z);
      if (*(ushort *)(obj + -0x6c) < *(ushort *)(obj + Z)) {
        uVar1 = -uVar1;
      }
      if (unaff_D2w <= uVar1) {
        return;
      }
    }
    sVar2 = sVar2 + -1;
    if (sVar2 == -1) {
      return;
    }
  } while( true );
}

/* $07A50 */
void sub_07A50(void)

{
  byte extraout_D1b;
  byte bVar1;
  byte extraout_D1b_00;
  byte unaff_D2b;
  
  sub_07ADE();
  bVar1 = extraout_D1b;
  while (unaff_D2b < bVar1) {
    sub_07B0E();
    bVar1 = extraout_D1b_00;
  }
  return;
}

/* $07A6A */
void sub_07A6A(void)

{
  byte extraout_D1b;
  byte bVar1;
  byte extraout_D1b_00;
  byte unaff_D2b;
  
  sub_07ADE();
  bVar1 = extraout_D1b;
  while (unaff_D2b < bVar1) {
    sub_07B0E();
    bVar1 = extraout_D1b_00;
  }
  return;
}

/* $07A7E */
short sub_07A7E(void)

{
  short sVar1;
  byte extraout_D1b;
  byte bVar2;
  byte bVar3;
  byte extraout_D1b_00;
  byte unaff_D2b;
  
  sVar1 = sub_07AD2();
  bVar2 = extraout_D1b;
  while( true ) {
    bVar3 = bVar2 - unaff_D2b;
    if (bVar2 < unaff_D2b) {
      bVar3 = -bVar3;
    }
    if (10 < bVar3) break;
    sVar1 = sub_07B0E();
    bVar2 = extraout_D1b_00;
  }
  return sVar1 + -0xff8;
}

/* $07AA4 */
short sub_07AA4(void)

{
  short sVar1;
  byte extraout_D1b;
  byte bVar2;
  byte bVar3;
  byte extraout_D1b_00;
  byte unaff_D2b;
  
  sVar1 = sub_07AD2();
  bVar2 = extraout_D1b;
  while( true ) {
    bVar3 = bVar2 - unaff_D2b;
    if (bVar2 < unaff_D2b) {
      bVar3 = -bVar3;
    }
    if ((10 < bVar3) || (0xdf < (byte)(unaff_D2b + bVar3))) break;
    sVar1 = sub_07B0E();
    bVar2 = extraout_D1b_00;
  }
  return sVar1 + -0x1009;
}

/* $07AD2 */
void sub_07AD2(void)

{
  return;
}

/* $07ADE */
void sub_07ADE(void)

{
  return;
}

/* $07AE8 */
void sub_07AE8(void)

{
  return;
}

/* $07B0E */
void sub_07B0E(void)

{
  return;
}

/* $07B1A */
void sub_07B1A(void)

{
  sub_07B3A();
  sub_07C06();
  sub_07BC8();
  sub_07B8A();
  FUN_00007b4c();
  return;
}

/* $07B2A */
void sub_07B2A(void)

{
  sub_07B3A();
  sub_07B8A();
  sub_07BC8();
  sub_07C06();
  FUN_00007b4c();
  return;
}

/* $07B3A */
void sub_07B3A(void)

{
  return;
}

/* $07B8A */
void sub_07B8A(void)

{
  short sVar1;
  short sVar2;
  short extraout_D1w;
  int obj;
  
  *(short *)(obj + COLISAO) = *(short *)(obj + COLISAO) + *(short *)(obj + 0x5e);
  sVar2 = seno_cosseno();
  sVar1 = *(short *)(obj + ALTURA_DO_CHAO);
  *(short *)(obj + ALTURA_DO_CHAO) =
       (short)((uint)((int)sVar2 * (int)sVar1 - (int)extraout_D1w * (int)*(short *)(obj + 0x56)
                     ) >> 8);
  *(short *)(obj + 0x56) =
       -(short)((uint)((int)extraout_D1w * (int)sVar1 +
                      (int)sVar2 * (int)*(short *)(obj + 0x56)) >> 8);
  return;
}

/* $07BC8 */
void sub_07BC8(void)

{
  short sVar1;
  short sVar2;
  short extraout_D1w;
  int obj;
  
  *(short *)(obj + 0x5a) = *(short *)(obj + 0x5a) + *(short *)(obj + 0x60);
  sVar2 = seno_cosseno();
  sVar1 = *(short *)(obj + 0x52);
  *(short *)(obj + 0x52) =
       (short)((uint)((int)extraout_D1w * (int)*(short *)(obj + 0x56) + (int)sVar2 * (int)sVar1
                     ) >> 8);
  *(short *)(obj + 0x56) =
       -(short)((uint)((int)sVar2 * (int)*(short *)(obj + 0x56) -
                      (int)extraout_D1w * (int)sVar1) >> 8);
  return;
}

/* $07C06 */
void sub_07C06(void)

{
  short sVar1;
  short sVar2;
  short extraout_D1w;
  int obj;
  
  *(short *)(obj + 0x5c) = *(short *)(obj + 0x5c) + *(short *)(obj + 0x62);
  sVar2 = seno_cosseno();
  sVar1 = *(short *)(obj + 0x52);
  *(short *)(obj + 0x52) =
       (short)((uint)((int)sVar2 * (int)sVar1 - (int)extraout_D1w * (int)*(short *)(obj + ALTURA_DO_CHAO)
                     ) >> 8);
  *(short *)(obj + ALTURA_DO_CHAO) =
       (short)((uint)((int)extraout_D1w * (int)sVar1 + (int)sVar2 * (int)*(short *)(obj + ALTURA_DO_CHAO)
                     ) >> 8);
  return;
}

/* $07C42 */
void sub_07C42(void)

{
  undefined2 in_D0w;
  undefined2 in_D1w;
  undefined2 unaff_D2w;
  undefined1 unaff_D6b;
  undefined1 unaff_D7b;
  undefined4 in_A0;
  undefined4 in_A1;
  undefined2 *obj;
  
  obj[0xe] = in_D0w;
  obj[NUMERO_DO_SLOT] = in_D0w;
  obj[0x16] = in_D0w;
  obj[FASE_DE_DECISAO] = in_D1w;
  obj[10] = in_D1w;
  obj[Y] = in_D1w;
  obj[X] = unaff_D2w;
  obj[DIRECAO_B7_COSTAS_B4] = unaff_D2w;
  obj[0x1a] = unaff_D2w;
  *obj = 0x8000;
  *(undefined4 *)(obj + 1) = in_A1;
  *(undefined4 *)(obj + Z) = in_A0;
  *(undefined1 *)(obj + 0x11) = unaff_D6b;
  *(undefined1 *)((int)obj + PALETA) = unaff_D7b;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $07C66 */
void sub_07C66(void)

{
  undefined1 unaff_D6b;
  undefined1 unaff_D7b;
  undefined4 in_A0;
  undefined4 in_A1;
  undefined2 *obj;
  
  *obj = 0x8000;
  *(undefined4 *)(obj + 1) = in_A1;
  *(undefined4 *)(obj + Z) = in_A0;
  *(undefined1 *)(obj + 0x11) = unaff_D6b;
  *(undefined1 *)((int)obj + PALETA) = unaff_D7b;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}
