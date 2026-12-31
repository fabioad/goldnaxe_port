/*
 * Golden Axe (Sega System 16B) - Gnomos ladroes, fogueira do acampamento, frascos e comida
 * Pseudo-C do Ghidra 12.1.3, ROM $17B88 a $18B27. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define PALETA                     0x0B
#define DIRECAO_B7_COSTAS_B4       0x0C
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define TEMPORIZADOR               0x26
#define SCRIPT                     0x28
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define Y_BASE                     0x34
#define REGISTRO_DE_IA             0x38
#define VARIANTE                   0x3F
#define VEL_X                      0x40
#define ACEL_X                     0x42
#define ALVO_VEL_X                 0x44
#define VEL_Z                      0x46
#define ACEL_Z                     0x48
#define ALVO_VEL_Z                 0x4A
#define VEL_Y                      0x4C
#define ALTURA_DO_CHAO             0x54
#define COLISAO                    0x58
#define ALTURA_DO_DEGRAU           0x66
#define ENERGIA                    0x70
#define GOLPES_QUE_DA              0x73
#define PARAMETRO_DE_APARICAO      0x74
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B

/* $17B88 */
void cria_objeto_17B88(void)

{
  undefined2 unaff_D6w;
  undefined2 *obj;
  
  inimigos_vivos = inimigos_vivos + -1;
  *(undefined1 *)((int)obj + PALETA) = 0x6c;
  *obj = 0x8000;
  *(code **)(obj + 1) = fogueira;
  *(undefined **)(obj + Z) = &DAT_00018aa6;
  obj[0x29] = 0xf808;
  obj[10] = obj[10] + -4;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + 0x71) = 0xff;
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)((int)obj + GOLPES_QUE_DA) = 0;
  *(undefined1 *)(obj + 0x39) = 0x20;
  sub_0C0DA();
  obj[10] = unaff_D6w;
  sub_0C174();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $17BE6  Manipulador de objeto. */
void fogueira(void)

{
  restaura_posicao();
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $17BF8 */
void sub_17BF8(void)

{
  undefined1 unaff_D6b;
  short unaff_D7w;
  int unaff_A4;
  undefined2 *a5;
  undefined2 unaff_A6w;
  
  sub_17E78();
  *(undefined1 *)(a5 + 0x11) = unaff_D6b;
  *a5 = 0x8000;
  *(code **)(a5 + 1) = frasco_no_bonus;
  *(undefined1 *)((int)a5 + 0xb) = 0x4a;
  *(undefined **)(a5 + 0x14) = &DAT_0001870a;
  a5[0x16] = *(undefined2 *)(unaff_A4 + 0x2c);
  a5[0x16] = unaff_D7w + a5[0x16];
  a5[0x18] = *(short *)(unaff_A4 + 0x30) + 4;
  a5[0x1a] = *(undefined2 *)(unaff_A4 + 0x34);
  a5[0x13] = 0;
  a5[0x1c] = unaff_A6w;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $17C50  Manipulador de objeto. */
void frasco_no_bonus(void)

{
  char cVar1;
  undefined2 *obj;
  
  restaura_posicao();
  cVar1 = -0x10;
  if (*(char *)(obj + 0x11) != '\0') {
    cVar1 = -1;
  }
  if (cVar1 != *(char *)((short)obj[0x1c] + 0x3f)) {
    script_com_caixa_salvando();
    desenha_base_centro();
    return;
  }
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $17C7C */
void cria_objeto_17C7C(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0x65) = 0;
  *(undefined1 *)(obj + PALETA) = 0x3d;
  sub_17D30();
  *(undefined1 *)(obj + VARIANTE) = 0;
  if (((ram_EC28 == '\x01') && (nivel_da_magia != 0)) && (sub_17BF8(), 1 < nivel_da_magia)) {
    sub_17BF8();
  }
  if (((ram_EC29 == '\x01') && (ram_E0B0 != 0)) && (sub_17BF8(), 1 < ram_E0B0)) {
    sub_17BF8();
  }
  return;
}

/* $17D00 */
void cria_objeto_17D00(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0x65) = 1;
  *(undefined1 *)(obj + PALETA) = 0x3c;
  sub_17D30();
  return;
}

/* $17D0E */
void cria_objeto_17D0E(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0x65) = 0;
  *(undefined1 *)(obj + PALETA) = 0x3d;
  sub_17D30();
  *(undefined1 *)(obj + 0x3c) = 1;
  return;
}

/* $17D24 */
void cria_objeto_17D24(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + 0x65) = 0;
  *(undefined1 *)((int)obj + PALETA) = 0x3d;
  *(undefined1 *)(obj + 0x1e) = 0;
  *obj = 0x8019;
  *(byte *)(obj + REGISTRO_DE_IA) = (byte)((ushort)obj[0x3a] >> 0xc);
  obj[0x13] = obj[0x3a] & 0xfff;
  *(undefined1 *)((int)obj + VARIANTE) = 0xff;
  *(code **)(obj + 1) = gnomo;
  *(undefined **)(obj + Z) = &DAT_0001873a;
  obj[0x29] = 0xf808;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + 0x71) = 0xff;
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 2;
  *(undefined1 *)((int)obj + GOLPES_QUE_DA) = 0;
  *(undefined1 *)(obj + 0x39) = 0x20;
  sub_0C174();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $17D30 */
void sub_17D30(void)

{
  undefined2 *obj;
  
  *(undefined1 *)(obj + 0x1e) = 0;
  *obj = 0x8019;
  *(byte *)(obj + REGISTRO_DE_IA) = (byte)((ushort)obj[0x3a] >> 0xc);
  obj[0x13] = obj[0x3a] & 0xfff;
  *(undefined1 *)((int)obj + VARIANTE) = 0xff;
  *(code **)(obj + 1) = gnomo;
  *(undefined **)(obj + Z) = &DAT_0001873a;
  obj[0x29] = 0xf808;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + 0x71) = 0xff;
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 2;
  *(undefined1 *)((int)obj + GOLPES_QUE_DA) = 0;
  *(undefined1 *)(obj + 0x39) = 0x20;
  sub_0C174();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $17DA0 */
void sub_17DA0(void)

{
  short sVar1;
  undefined2 uVar2;
  undefined *puVar3;
  byte *pbVar4;
  int obj;
  
  pbVar4 = &ram_DC00;
  sVar1 = 7;
  do {
    if (*pbVar4 == 0) {
      sub_17E78();
      pbVar4[0] = 0x80;
      pbVar4[1] = 0;
      *(code **)(pbVar4 + 2) = frasco_ou_comida;
      puVar3 = &DAT_0001870a;
      pbVar4[0xb] = 0x4a;
      pbVar4[0x65] = 0;
      if (*(char *)(obj + 0x65) != '\0') {
        puVar3 = (undefined *)0x18722;
        pbVar4[0xb] = 0x7f;
        pbVar4[0x65] = 1;
      }
      *(undefined **)(pbVar4 + 0x28) = puVar3;
      *(undefined2 *)(pbVar4 + 0x2c) = *(undefined2 *)(obj + X);
      *(undefined2 *)(pbVar4 + 0x30) = *(undefined2 *)(obj + Z);
      *(short *)(pbVar4 + 0x34) = *(short *)(obj + Y) + -0x30;
      pbVar4[0x26] = 0;
      pbVar4[0x27] = 0;
      pbVar4[0x52] = 0xfc;
      pbVar4[0x53] = 4;
      uVar2 = 0xff80;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar2 = 0x80;
      }
      *(undefined2 *)(pbVar4 + 0x40) = uVar2;
      *(undefined2 *)(pbVar4 + 0x44) = uVar2;
      pbVar4[0x46] = 0;
      pbVar4[0x47] = 0x40;
      pbVar4[0x4a] = 0;
      pbVar4[0x4b] = 0x20;
      pbVar4[0x42] = 0;
      pbVar4[0x43] = 0x80;
      pbVar4[0x48] = 0;
      pbVar4[0x49] = 0x80;
      pbVar4[0x4c] = 0xfa;
      pbVar4[0x4d] = 0;
      pbVar4[0x74] = 0xf8;
      pbVar4[0x75] = 0;
      *pbVar4 = *pbVar4 | 8;
      pbVar4[0x25] = 5;
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    pbVar4 = pbVar4 + 0x80;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $17E78 */
void sub_17E78(void)

{
  undefined1 uVar1;
  short sVar2;
  undefined4 *puVar3;
  undefined4 *a5;
  
  sVar2 = 0x1f;
  uVar1 = *(undefined1 *)(a5 + 2);
  puVar3 = a5;
  do {
    *puVar3 = 0;
    sVar2 = sVar2 + -1;
    puVar3 = puVar3 + 1;
  } while (sVar2 != -1);
  *(undefined1 *)(a5 + 2) = uVar1;
  *(undefined1 *)((int)a5 + 9) = 2;
  *(undefined1 *)((int)a5 + 0xd) = 1;
  return;
}

/* $17E9C  Manipulador de objeto. */
void frasco_ou_comida(void)

{
  byte bVar1;
  byte *obj;
  bool bVar2;
  
  restaura_posicao();
  if (-1 < *(short *)(obj + VEL_Y)) {
    obj[TEMPORIZADOR] = 0;
    obj[0x27] = 1;
  }
  obj[0xd] = obj[0xd] & 0x7f;
  if (((*obj & 8) == 0) && (*(ushort *)(obj + X) <= camera_x)) {
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  if (((obj[COLISAO] & 0x10) != 0) && (obj[0x25] != 0)) {
    *(short *)(obj + VEL_Y) = *(short *)(obj + PARAMETRO_DE_APARICAO) >> 1;
    *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) >> 1;
    obj[COLISAO] = obj[COLISAO] & 0xef;
    bVar1 = obj[0x25] - 1;
    obj[0x25] = bVar1;
    if (bVar1 == 0) {
      obj[VEL_X] = 0;
      obj[0x41] = 0;
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[VEL_Y] = 0;
      obj[0x4d] = 0;
    }
  }
  if (*(short *)(obj + TEMPORIZADOR) != 0) {
    if ((ram_EC28 & 1) != 0) {
      bVar2 = false;
      if (-1 < ram_C07B) {
        sub_17F8C();
        if (bVar2) {
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
    }
    if ((ram_EC29 & 1) != 0) {
      bVar2 = false;
      if (-1 < ram_C27B) {
        sub_17F8C();
        if (bVar2) {
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $17F8C */
void sub_17F8C(void)

{
  int in_A0;
  int iVar1;
  int obj;
  
  iVar1 = (int)*(short *)(in_A0 + 0x38);
  if (((((ushort)(*(short *)(in_A0 + 0x2c) - 0x10U) < *(ushort *)(obj + X_BASE)) &&
       (*(ushort *)(obj + X_BASE) <= (ushort)(*(short *)(in_A0 + 0x2c) + 0x10U))) &&
      ((ushort)(*(short *)(in_A0 + 0x30) - 6U) < *(ushort *)(obj + Z_BASE))) &&
     (((*(ushort *)(obj + Z_BASE) <= (ushort)(*(short *)(in_A0 + 0x30) + 6U) &&
       (*(ushort *)(obj + Y_BASE) <= *(ushort *)(in_A0 + 0x34))) &&
      ((ushort)(*(ushort *)(in_A0 + 0x34) - 0x40) < *(ushort *)(obj + Y_BASE))))) {
    if (*(char *)(obj + 0x65) == '\0') {
      if (*(byte *)(iVar1 + 0x30) < *(byte *)(iVar1 + 0x31)) {
        *(char *)(iVar1 + 0x30) = *(char *)(iVar1 + 0x30) + '\x01';
        *(undefined1 *)(iVar1 + 0x32) = 0xe;
      }
    }
    else {
      *(undefined1 *)(iVar1 + 0x33) = 0xe;
      *(char *)(in_A0 + 0x70) = *(char *)(in_A0 + 0x70) + '\x10';
      if (ram_EC9E < *(byte *)(in_A0 + 0x70)) {
        *(byte *)(in_A0 + 0x70) = ram_EC9E;
      }
    }
    return;
  }
  return;
}

/* $18014  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */

void gnomo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  ushort uVar4;
  byte extraout_D1b;
  byte bVar6;
  undefined2 uVar5;
  ushort uVar7;
  undefined *puVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int iVar11;
  byte *obj;
  
  if (ram_ECCC != '\0') {
    sub_0A83A();
    return;
  }
  if (magia_em_curso != '\0') {
    sub_0A8A0();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  if ((obj[GOLPE_RECEBIDO] != 0) && (obj[ENERGIA] != 0)) {
    gnomo_estado_06();
  }
  if (((*obj & 8) == 0) &&
     ((obj[ESTADO] == 0xd ||
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    inimigos_vivos = inimigos_vivos + -1;
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  sVar1 = *(short *)(obj + TEMPORIZADOR);
  *(short *)(obj + TEMPORIZADOR) = sVar1 + -1;
  if (sVar1 == 0) {
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
  }
  uVar3 = 0;
  uVar7 = 0;
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while (bVar6 = obj[0x25], obj[0x25] = bVar6 - 1, bVar6 == 0) {
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x80;
      sub_181EC();
gnomo_estado_01:
      bVar6 = obj[0x25];
      obj[0x25] = bVar6 - 1;
      uVar7 = uVar3;
      if (bVar6 == 0) goto code_r0x000180a6;
      if (((obj[COLISAO] & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU))) {
        if (obj[0x3c] != 0) {
          if (ram_EC28 == '\x01') {
            uVar3 = ram_C030 - *(ushort *)(obj + Z_BASE);
            if (ram_C030 < *(ushort *)(obj + Z_BASE)) {
              uVar3 = -uVar3;
            }
            if (uVar3 < 3) {
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
              gnomo_estado_14();
              return;
            }
          }
          if (ram_EC29 == '\x01') {
            uVar3 = ram_C230 - *(ushort *)(obj + Z_BASE);
            if (ram_C230 < *(ushort *)(obj + Z_BASE)) {
              uVar3 = -uVar3;
            }
            if (uVar3 < 3) {
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
            }
          }
          gnomo_estado_14();
          return;
        }
        break;
      }
      obj[ESTADO] = 4;
      while( true ) {
        puVar8 = &DAT_0001891a;
        if (obj[ENERGIA] == 0) {
          puVar8 = &DAT_00018962;
        }
        *(undefined **)(obj + SCRIPT) = puVar8;
        obj[DURACAO_DO_PASSO] = 7;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[VEL_X] = 0;
        obj[0x41] = 0;
        obj[ACEL_X] = 0;
        obj[0x43] = 0;
        obj[ALVO_VEL_X] = 0;
        obj[0x45] = 0;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x10;
        obj[COLISAO] = obj[COLISAO] & 0xef;
gnomo_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x0001860e;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x0001860e;
          obj[VEL_Y] = 0xfa;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar5 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar5 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
          gnomo_estado_14();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          puVar8 = &DAT_0001891a;
          if (obj[ENERGIA] == 0) {
            puVar8 = &DAT_00018962;
          }
          *(undefined **)(obj + SCRIPT) = puVar8;
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x0001860e;
        uVar7 = uVar3;
        if (obj[ESTADO] != 4) {
          FUN_00018520();
          return;
        }
code_r0x000180a6:
        if ((*(short *)(obj + TEMPORIZADOR) != 0) && (obj[ENERGIA] != 0)) break;
        obj[VULNERABILIDADE] = 0xff;
        obj[GOLPE_RECEBIDO] = 0;
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[0x3c] = 0;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 4;
        obj[0x49] = 0;
gnomo_estado_13:
        sub_0C0DA();
        uVar4 = 8;
        uVar3 = uVar7 - *(ushort *)(obj + Z);
        if (uVar7 < *(ushort *)(obj + Z)) {
          uVar3 = -uVar3;
          uVar4 = 4;
        }
        if (uVar3 < 8) {
          uVar4 = 0;
        }
        uVar7 = uVar4 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar7 = uVar4 | 1;
        }
        uVar3 = uVar7 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00018656 + (short)uVar3) * 2;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00018658 + (short)uVar3) * 2;
        puVar8 = &DAT_00018842;
        if (obj[ENERGIA] == 0) {
          puVar8 = &DAT_000188ae;
        }
        if ((uVar7 & 4) == 0) {
          puVar8 = &DAT_0001876a;
          if (obj[ENERGIA] == 0) {
            puVar8 = &DAT_000187d6;
          }
          if (((uVar7 & 8) == 0) && (puVar8 = &DAT_0001876a, obj[ENERGIA] == 0)) {
            puVar8 = &DAT_000187d6;
          }
        }
        *(undefined **)(obj + SCRIPT) = puVar8;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar7 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if (((obj[COLISAO] & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)))
        goto code_r0x0001860e;
gnomo_estado_02:
        obj[ESTADO] = 5;
      }
      obj[VULNERABILIDADE] = 2;
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001873a;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[VEL_X] = 0;
      obj[0x41] = 0;
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      uVar3 = uVar7;
      if (obj[VARIANTE] == 0xff) {
        sub_18322();
        bVar6 = (extraout_D1b & 0x7f) + 0x10;
        obj[0x25] = bVar6;
        if (0x7e < bVar6) {
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
      else {
        obj[0x25] = 0x3c;
        puVar10 = (undefined4 *)0xffffc000;
        bVar6 = 0xf0;
        if (obj[VARIANTE] != 0x80) {
          puVar10 = &objeto_jogador2;
          bVar6 = 0xff;
          bonus_dos_gnomos = 2;
        }
        obj[VARIANTE] = bVar6;
        iVar11 = (int)*(short *)(puVar10 + 0xe);
        if (*(char *)(iVar11 + 0x30) != '\0') {
          obj[ENERGIA] = obj[ENERGIA] + 1;
          cVar2 = *(char *)(iVar11 + 0x30) + -1;
          *(char *)(iVar11 + 0x30) = cVar2;
          if (cVar2 != '\0') {
            obj[ENERGIA] = obj[ENERGIA] + 1;
            *(char *)(iVar11 + 0x30) = *(char *)(iVar11 + 0x30) + -1;
          }
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
    }
    break;
  case 1:
    goto gnomo_estado_01;
  case 2:
  case 3:
  case 0x19:
  case 0x1a:
    goto gnomo_estado_02;
  case 4:
  case 5:
    goto gnomo_estado_04;
  default:
    ram_ECA5 = 1;
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    ppuVar9 = &PTR_DAT_000189aa;
    if (obj[ENERGIA] == 0) {
      ppuVar9 = &PTR_DAT_000189f2;
    }
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 10:
    if ((obj[COLISAO] & 0x10) != 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xb;
      ppuVar9 = &PTR_DAT_00018a3a;
      if (obj[ENERGIA] == 0) {
        ppuVar9 = (undefined **)&DAT_00018a8e;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[VEL_X] = 0;
      obj[0x41] = 0;
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    break;
  case 0xb:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_000180a6();
      return;
    }
    break;
  case 0xd:
    goto gnomo_estado_13;
  case 0xe:
  case 0xf:
    break;
  case 0x1b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x0001860e:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  desenha_base_centro();
  return;
}

/* $1815A */
void gnomo_estado_00(void)

{
  char cVar1;
  undefined1 uVar3;
  ushort uVar2;
  byte extraout_D1b;
  byte bVar5;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar6;
  undefined *puVar7;
  undefined4 *puVar8;
  int iVar9;
  int obj;
  
  do {
    cVar1 = *(char *)(obj + 0x25);
    *(char *)(obj + 0x25) = cVar1 + -1;
    if (cVar1 != '\0') {
code_r0x0001860e:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      desenha_base_centro();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_181EC();
    cVar1 = *(char *)(obj + 0x25);
    *(char *)(obj + 0x25) = cVar1 + -1;
    if (cVar1 == '\0') goto FUN_000180a6;
    if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU))) {
      if (*(char *)(obj + 0x3c) != '\0') {
        if (ram_EC28 == '\x01') {
          uVar6 = ram_C030 - *(ushort *)(obj + Z_BASE);
          if (ram_C030 < *(ushort *)(obj + Z_BASE)) {
            uVar6 = -uVar6;
          }
          if (uVar6 < 3) {
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            gnomo_estado_14();
            return;
          }
        }
        if (ram_EC29 == '\x01') {
          uVar6 = ram_C230 - *(ushort *)(obj + Z_BASE);
          if (ram_C230 < *(ushort *)(obj + Z_BASE)) {
            uVar6 = -uVar6;
          }
          if (uVar6 < 3) {
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          }
        }
        gnomo_estado_14();
        return;
      }
      goto code_r0x0001860e;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    while( true ) {
      puVar7 = &DAT_0001891a;
      if (*(char *)(obj + ENERGIA) == '\0') {
        puVar7 = &DAT_00018962;
      }
      *(undefined **)(obj + SCRIPT) = puVar7;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001860e;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        gnomo_estado_14();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        puVar7 = &DAT_0001891a;
        if (*(char *)(obj + ENERGIA) == '\0') {
          puVar7 = &DAT_00018962;
        }
        *(undefined **)(obj + SCRIPT) = puVar7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
      if (*(char *)(obj + ESTADO) != '\x04') {
        FUN_00018520();
        return;
      }
FUN_000180a6:
      if ((*(short *)(obj + TEMPORIZADOR) != 0) && (*(char *)(obj + ENERGIA) != '\0')) break;
      *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + 0x3c) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x400;
      sub_0C0DA();
      uVar2 = 8;
      uVar6 = unaff_D6w - *(ushort *)(obj + Z);
      if (unaff_D6w < *(ushort *)(obj + Z)) {
        uVar6 = -uVar6;
        uVar2 = 4;
      }
      if (uVar6 < 8) {
        uVar2 = 0;
      }
      uVar6 = uVar2 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar6 = uVar2 | 1;
      }
      unaff_D6w = uVar6 * 4;
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00018656 + (short)unaff_D6w) * 2;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00018658 + (short)unaff_D6w) * 2;
      puVar7 = &DAT_00018842;
      if (*(char *)(obj + ENERGIA) == '\0') {
        puVar7 = &DAT_000188ae;
      }
      if ((uVar6 & 4) == 0) {
        puVar7 = &DAT_0001876a;
        if (*(char *)(obj + ENERGIA) == '\0') {
          puVar7 = &DAT_000187d6;
        }
        if (((uVar6 & 8) == 0) && (puVar7 = &DAT_0001876a, *(char *)(obj + ENERGIA) == '\0')) {
          puVar7 = &DAT_000187d6;
        }
      }
      *(undefined **)(obj + SCRIPT) = puVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar6 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)))
      goto code_r0x0001860e;
      *(undefined1 *)(obj + ESTADO) = 5;
    }
    *(undefined1 *)(obj + VULNERABILIDADE) = 2;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001873a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(char *)(obj + VARIANTE) == -1) {
      sub_18322();
      bVar5 = (extraout_D1b & 0x7f) + 0x10;
      *(byte *)(obj + 0x25) = bVar5;
      if (0x7e < bVar5) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
    }
    else {
      *(undefined1 *)(obj + 0x25) = 0x3c;
      puVar8 = (undefined4 *)0xffffc000;
      uVar3 = 0xf0;
      if (*(char *)(obj + VARIANTE) != -0x80) {
        puVar8 = &objeto_jogador2;
        uVar3 = 0xff;
        bonus_dos_gnomos = 2;
      }
      *(undefined1 *)(obj + VARIANTE) = uVar3;
      iVar9 = (int)*(short *)(puVar8 + 0xe);
      if (*(char *)(iVar9 + 0x30) != '\0') {
        *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
        cVar1 = *(char *)(iVar9 + 0x30) + -1;
        *(char *)(iVar9 + 0x30) = cVar1;
        if (cVar1 != '\0') {
          *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
          *(char *)(iVar9 + 0x30) = *(char *)(iVar9 + 0x30) + -1;
        }
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
    }
  } while( true );
}

/* $18184 */
void gnomo_estado_01(void)

{
  char cVar1;
  undefined1 uVar3;
  ushort uVar2;
  byte extraout_D1b;
  byte bVar5;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar6;
  undefined *puVar7;
  undefined4 *puVar8;
  int iVar9;
  int obj;
  
  while( true ) {
    cVar1 = *(char *)(obj + 0x25);
    *(char *)(obj + 0x25) = cVar1 + -1;
    if (cVar1 == '\0') goto FUN_000180a6;
    if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU))) break;
    *(undefined1 *)(obj + ESTADO) = 4;
    while( true ) {
      puVar7 = &DAT_0001891a;
      if (*(char *)(obj + ENERGIA) == '\0') {
        puVar7 = &DAT_00018962;
      }
      *(undefined **)(obj + SCRIPT) = puVar7;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001860e;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        gnomo_estado_14();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        puVar7 = &DAT_0001891a;
        if (*(char *)(obj + ENERGIA) == '\0') {
          puVar7 = &DAT_00018962;
        }
        *(undefined **)(obj + SCRIPT) = puVar7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
      if (*(char *)(obj + ESTADO) != '\x04') {
        FUN_00018520();
        return;
      }
FUN_000180a6:
      if ((*(short *)(obj + TEMPORIZADOR) != 0) && (*(char *)(obj + ENERGIA) != '\0')) break;
      *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + 0x3c) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x400;
      sub_0C0DA();
      uVar2 = 8;
      uVar6 = unaff_D6w - *(ushort *)(obj + Z);
      if (unaff_D6w < *(ushort *)(obj + Z)) {
        uVar6 = -uVar6;
        uVar2 = 4;
      }
      if (uVar6 < 8) {
        uVar2 = 0;
      }
      uVar6 = uVar2 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar6 = uVar2 | 1;
      }
      unaff_D6w = uVar6 * 4;
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00018656 + (short)unaff_D6w) * 2;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00018658 + (short)unaff_D6w) * 2;
      puVar7 = &DAT_00018842;
      if (*(char *)(obj + ENERGIA) == '\0') {
        puVar7 = &DAT_000188ae;
      }
      if ((uVar6 & 4) == 0) {
        puVar7 = &DAT_0001876a;
        if (*(char *)(obj + ENERGIA) == '\0') {
          puVar7 = &DAT_000187d6;
        }
        if (((uVar6 & 8) == 0) && (puVar7 = &DAT_0001876a, *(char *)(obj + ENERGIA) == '\0')) {
          puVar7 = &DAT_000187d6;
        }
      }
      *(undefined **)(obj + SCRIPT) = puVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar6 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)))
      goto code_r0x0001860e;
      *(undefined1 *)(obj + ESTADO) = 5;
    }
    *(undefined1 *)(obj + VULNERABILIDADE) = 2;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001873a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(char *)(obj + VARIANTE) == -1) {
      sub_18322();
      bVar5 = (extraout_D1b & 0x7f) + 0x10;
      *(byte *)(obj + 0x25) = bVar5;
      if (0x7e < bVar5) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
    }
    else {
      *(undefined1 *)(obj + 0x25) = 0x3c;
      puVar8 = (undefined4 *)0xffffc000;
      uVar3 = 0xf0;
      if (*(char *)(obj + VARIANTE) != -0x80) {
        puVar8 = &objeto_jogador2;
        uVar3 = 0xff;
        bonus_dos_gnomos = 2;
      }
      *(undefined1 *)(obj + VARIANTE) = uVar3;
      iVar9 = (int)*(short *)(puVar8 + 0xe);
      if (*(char *)(iVar9 + 0x30) != '\0') {
        *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
        cVar1 = *(char *)(iVar9 + 0x30) + -1;
        *(char *)(iVar9 + 0x30) = cVar1;
        if (cVar1 != '\0') {
          *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
          *(char *)(iVar9 + 0x30) = *(char *)(iVar9 + 0x30) + -1;
        }
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
    }
    cVar1 = *(char *)(obj + 0x25);
    *(char *)(obj + 0x25) = cVar1 + -1;
    if (cVar1 != '\0') goto code_r0x0001860e;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_181EC();
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    if (ram_EC28 == '\x01') {
      uVar6 = ram_C030 - *(ushort *)(obj + Z_BASE);
      if (ram_C030 < *(ushort *)(obj + Z_BASE)) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 3) {
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        gnomo_estado_14();
        return;
      }
    }
    if (ram_EC29 == '\x01') {
      uVar6 = ram_C230 - *(ushort *)(obj + Z_BASE);
      if (ram_C230 < *(ushort *)(obj + Z_BASE)) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 3) {
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      }
    }
    gnomo_estado_14();
    return;
  }
code_r0x0001860e:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  desenha_base_centro();
  return;
}

/* $181EC */
void sub_181EC(void)

{
  short sVar1;
  short sVar2;
  short extraout_D1w;
  undefined2 *extraout_A0;
  undefined *puVar3;
  undefined4 *puVar4;
  int obj;
  
  if (*(char *)(obj + VARIANTE) == -1) {
LAB_0001829a:
    sub_0C0DA();
    sub_18322();
    *(byte *)(obj + 0x25) = ((byte)*extraout_A0 & 0xf) + 0x10;
    sVar1 = sub_03680();
    sVar1 = sVar1 * 4;
    sVar2 = extraout_D1w * 4;
  }
  else {
    *(undefined1 *)(obj + 0x25) = 0x3c;
    if (*(char *)(obj + VARIANTE) == '\0') {
      if (ram_EC28 != '\x01') {
        if (ram_EC29 == '\x01') {
          *(undefined1 *)(obj + VARIANTE) = 0xf8;
          *(undefined1 *)(obj + 0x25) = 0x40;
          sVar1 = (ram_C22C - *(short *)(obj + X_BASE)) * 4;
          sVar2 = ((ram_C230 + 2) - *(short *)(obj + Z_BASE)) * 4;
          goto LAB_000182e8;
        }
        *(undefined1 *)(obj + VARIANTE) = 0xff;
        bonus_dos_gnomos = 2;
        goto LAB_0001829a;
      }
      puVar4 = (undefined4 *)0xffffc000;
      *(undefined1 *)(obj + VARIANTE) = 0x80;
    }
    else {
      *(undefined1 *)(obj + VARIANTE) = 0xff;
      bonus_dos_gnomos = 2;
      if (ram_EC29 != '\x01') goto LAB_0001829a;
      puVar4 = &objeto_jogador2;
      *(undefined1 *)(obj + VARIANTE) = 0xf8;
      bonus_dos_gnomos = 1;
    }
    *(undefined1 *)(obj + 0x25) = 0x20;
    sVar1 = (*(short *)(puVar4 + 0xb) - *(short *)(obj + X_BASE)) * 8;
    sVar2 = ((*(short *)(puVar4 + 0xc) + 2) - *(short *)(obj + Z_BASE)) * 8;
  }
LAB_000182e8:
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
  *(short *)(obj + ALVO_VEL_X) = sVar1;
  if (-1 < sVar1) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  }
  puVar3 = &DAT_00018842;
  if (*(char *)(obj + ENERGIA) == '\0') {
    puVar3 = &DAT_000188ae;
  }
  *(short *)(obj + ALVO_VEL_Z) = sVar2;
  if ((-1 < sVar2) && (puVar3 = &DAT_0001876a, *(char *)(obj + ENERGIA) == '\0')) {
    puVar3 = &DAT_000187d6;
  }
  *(undefined **)(obj + SCRIPT) = puVar3;
  return;
}

/* $18322 */
void sub_18322(void)

{
  return;
}

/* $1833E */
void gnomo_estado_02(void)

{
  char cVar1;
  undefined1 uVar3;
  ushort uVar2;
  byte extraout_D1b;
  byte bVar5;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar6;
  undefined *puVar7;
  undefined4 *puVar8;
  int iVar9;
  int obj;
  
code_r0x0001833e:
  *(undefined1 *)(obj + ESTADO) = 5;
  while( true ) {
    puVar7 = &DAT_0001891a;
    if (*(char *)(obj + ENERGIA) == '\0') {
      puVar7 = &DAT_00018962;
    }
    *(undefined **)(obj + SCRIPT) = puVar7;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001860e;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      gnomo_estado_14();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      puVar7 = &DAT_0001891a;
      if (*(char *)(obj + ENERGIA) == '\0') {
        puVar7 = &DAT_00018962;
      }
      *(undefined **)(obj + SCRIPT) = puVar7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
    if (*(char *)(obj + ESTADO) != '\x04') {
      FUN_00018520();
      return;
    }
    do {
      if ((*(short *)(obj + TEMPORIZADOR) == 0) || (*(char *)(obj + ENERGIA) == '\0')) {
        *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
        *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
        *(undefined1 *)(obj + ESTADO) = 0xd;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + 0x3c) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(undefined2 *)(obj + ACEL_Z) = 0x400;
        sub_0C0DA();
        uVar2 = 8;
        uVar6 = unaff_D6w - *(ushort *)(obj + Z);
        if (unaff_D6w < *(ushort *)(obj + Z)) {
          uVar6 = -uVar6;
          uVar2 = 4;
        }
        if (uVar6 < 8) {
          uVar2 = 0;
        }
        uVar6 = uVar2 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar6 = uVar2 | 1;
        }
        unaff_D6w = uVar6 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00018656 + (short)unaff_D6w) * 2;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00018658 + (short)unaff_D6w) * 2;
        puVar7 = &DAT_00018842;
        if (*(char *)(obj + ENERGIA) == '\0') {
          puVar7 = &DAT_000188ae;
        }
        if ((uVar6 & 4) == 0) {
          puVar7 = &DAT_0001876a;
          if (*(char *)(obj + ENERGIA) == '\0') {
            puVar7 = &DAT_000187d6;
          }
          if (((uVar6 & 8) == 0) && (puVar7 = &DAT_0001876a, *(char *)(obj + ENERGIA) == '\0')) {
            puVar7 = &DAT_000187d6;
          }
        }
        *(undefined **)(obj + SCRIPT) = puVar7;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        if ((uVar6 & 2) == 0) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        }
        if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)))
        goto code_r0x0001860e;
        goto code_r0x0001833e;
      }
      *(undefined1 *)(obj + VULNERABILIDADE) = 2;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001873a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(char *)(obj + VARIANTE) == -1) {
        sub_18322();
        bVar5 = (extraout_D1b & 0x7f) + 0x10;
        *(byte *)(obj + 0x25) = bVar5;
        if (0x7e < bVar5) {
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
      else {
        *(undefined1 *)(obj + 0x25) = 0x3c;
        puVar8 = (undefined4 *)0xffffc000;
        uVar3 = 0xf0;
        if (*(char *)(obj + VARIANTE) != -0x80) {
          puVar8 = &objeto_jogador2;
          uVar3 = 0xff;
          bonus_dos_gnomos = 2;
        }
        *(undefined1 *)(obj + VARIANTE) = uVar3;
        iVar9 = (int)*(short *)(puVar8 + 0xe);
        if (*(char *)(iVar9 + 0x30) != '\0') {
          *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
          cVar1 = *(char *)(iVar9 + 0x30) + -1;
          *(char *)(iVar9 + 0x30) = cVar1;
          if (cVar1 != '\0') {
            *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
            *(char *)(iVar9 + 0x30) = *(char *)(iVar9 + 0x30) + -1;
          }
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
      cVar1 = *(char *)(obj + 0x25);
      *(char *)(obj + 0x25) = cVar1 + -1;
      if (cVar1 != '\0') goto code_r0x0001860e;
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      sub_181EC();
      cVar1 = *(char *)(obj + 0x25);
      *(char *)(obj + 0x25) = cVar1 + -1;
    } while (cVar1 == '\0');
    if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU))) break;
    *(undefined1 *)(obj + ESTADO) = 4;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    if (ram_EC28 == '\x01') {
      uVar6 = ram_C030 - *(ushort *)(obj + Z_BASE);
      if (ram_C030 < *(ushort *)(obj + Z_BASE)) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 3) {
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        gnomo_estado_14();
        return;
      }
    }
    if (ram_EC29 == '\x01') {
      uVar6 = ram_C230 - *(ushort *)(obj + Z_BASE);
      if (ram_C230 < *(ushort *)(obj + Z_BASE)) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 3) {
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      }
    }
    gnomo_estado_14();
    return;
  }
code_r0x0001860e:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  desenha_base_centro();
  return;
}

/* $1838A */
void gnomo_estado_04(void)

{
  char cVar1;
  undefined1 uVar3;
  ushort uVar2;
  byte extraout_D1b;
  byte bVar5;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar6;
  undefined *puVar7;
  undefined4 *puVar8;
  int iVar9;
  int obj;
  
  do {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x0001860e:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      desenha_base_centro();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      gnomo_estado_14();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      puVar7 = &DAT_0001891a;
      if (*(char *)(obj + ENERGIA) == '\0') {
        puVar7 = &DAT_00018962;
      }
      *(undefined **)(obj + SCRIPT) = puVar7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
    if (*(char *)(obj + ESTADO) != '\x04') {
      FUN_00018520();
      return;
    }
    do {
      if ((*(short *)(obj + TEMPORIZADOR) == 0) || (*(char *)(obj + ENERGIA) == '\0')) {
        *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
        *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
        *(undefined1 *)(obj + ESTADO) = 0xd;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + 0x3c) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(undefined2 *)(obj + ACEL_Z) = 0x400;
        sub_0C0DA();
        uVar2 = 8;
        uVar6 = unaff_D6w - *(ushort *)(obj + Z);
        if (unaff_D6w < *(ushort *)(obj + Z)) {
          uVar6 = -uVar6;
          uVar2 = 4;
        }
        if (uVar6 < 8) {
          uVar2 = 0;
        }
        uVar6 = uVar2 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar6 = uVar2 | 1;
        }
        unaff_D6w = uVar6 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00018656 + (short)unaff_D6w) * 2;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00018658 + (short)unaff_D6w) * 2;
        puVar7 = &DAT_00018842;
        if (*(char *)(obj + ENERGIA) == '\0') {
          puVar7 = &DAT_000188ae;
        }
        if ((uVar6 & 4) == 0) {
          puVar7 = &DAT_0001876a;
          if (*(char *)(obj + ENERGIA) == '\0') {
            puVar7 = &DAT_000187d6;
          }
          if (((uVar6 & 8) == 0) && (puVar7 = &DAT_0001876a, *(char *)(obj + ENERGIA) == '\0')) {
            puVar7 = &DAT_000187d6;
          }
        }
        *(undefined **)(obj + SCRIPT) = puVar7;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        if ((uVar6 & 2) == 0) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        }
        if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)))
        goto code_r0x0001860e;
        *(undefined1 *)(obj + ESTADO) = 5;
        goto LAB_0001834c;
      }
      *(undefined1 *)(obj + VULNERABILIDADE) = 2;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001873a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(char *)(obj + VARIANTE) == -1) {
        sub_18322();
        bVar5 = (extraout_D1b & 0x7f) + 0x10;
        *(byte *)(obj + 0x25) = bVar5;
        if (0x7e < bVar5) {
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
      else {
        *(undefined1 *)(obj + 0x25) = 0x3c;
        puVar8 = (undefined4 *)0xffffc000;
        uVar3 = 0xf0;
        if (*(char *)(obj + VARIANTE) != -0x80) {
          puVar8 = &objeto_jogador2;
          uVar3 = 0xff;
          bonus_dos_gnomos = 2;
        }
        *(undefined1 *)(obj + VARIANTE) = uVar3;
        iVar9 = (int)*(short *)(puVar8 + 0xe);
        if (*(char *)(iVar9 + 0x30) != '\0') {
          *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
          cVar1 = *(char *)(iVar9 + 0x30) + -1;
          *(char *)(iVar9 + 0x30) = cVar1;
          if (cVar1 != '\0') {
            *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
            *(char *)(iVar9 + 0x30) = *(char *)(iVar9 + 0x30) + -1;
          }
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
      }
      cVar1 = *(char *)(obj + 0x25);
      *(char *)(obj + 0x25) = cVar1 + -1;
      if (cVar1 != '\0') goto code_r0x0001860e;
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      sub_181EC();
      cVar1 = *(char *)(obj + 0x25);
      *(char *)(obj + 0x25) = cVar1 + -1;
    } while (cVar1 == '\0');
    if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU))) {
      if (*(char *)(obj + 0x3c) != '\0') {
        if (ram_EC28 == '\x01') {
          uVar6 = ram_C030 - *(ushort *)(obj + Z_BASE);
          if (ram_C030 < *(ushort *)(obj + Z_BASE)) {
            uVar6 = -uVar6;
          }
          if (uVar6 < 3) {
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            gnomo_estado_14();
            return;
          }
        }
        if (ram_EC29 == '\x01') {
          uVar6 = ram_C230 - *(ushort *)(obj + Z_BASE);
          if (ram_C230 < *(ushort *)(obj + Z_BASE)) {
            uVar6 = -uVar6;
          }
          if (uVar6 < 3) {
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          }
        }
        gnomo_estado_14();
        return;
      }
      goto code_r0x0001860e;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
LAB_0001834c:
    puVar7 = &DAT_0001891a;
    if (*(char *)(obj + ENERGIA) == '\0') {
      puVar7 = &DAT_00018962;
    }
    *(undefined **)(obj + SCRIPT) = puVar7;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  } while( true );
}

/* $18434 */
void gnomo_estado_06(void)

{
  undefined **ppuVar1;
  int obj;
  
  ram_ECA5 = 1;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  ppuVar1 = &PTR_DAT_000189aa;
  if (*(char *)(obj + ENERGIA) == '\0') {
    ppuVar1 = &PTR_DAT_000189f2;
  }
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = ppuVar1;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $184B6 */
void gnomo_estado_10(void)

{
  undefined **ppuVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xb;
    ppuVar1 = &PTR_DAT_00018a3a;
    if (*(char *)(obj + ENERGIA) == '\0') {
      ppuVar1 = (undefined **)&DAT_00018a8e;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  desenha_base_centro();
  return;
}

/* $18506 */
void gnomo_estado_11(void)

{
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_000180a6();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  desenha_base_centro();
  return;
}

/* $1854E */
void gnomo_estado_13(void)

{
  char cVar1;
  undefined1 uVar3;
  ushort uVar2;
  byte extraout_D1b;
  byte bVar5;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar6;
  undefined *puVar7;
  undefined4 *puVar8;
  int iVar9;
  int obj;
  
code_r0x0001854e:
  sub_0C0DA();
  uVar2 = 8;
  uVar6 = unaff_D6w - *(ushort *)(obj + Z);
  if (unaff_D6w < *(ushort *)(obj + Z)) {
    uVar6 = -uVar6;
    uVar2 = 4;
  }
  if (uVar6 < 8) {
    uVar2 = 0;
  }
  uVar6 = uVar2 | 2;
  if ((camera_x < 0x1200) ||
     ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))) {
    uVar6 = uVar2 | 1;
  }
  unaff_D6w = uVar6 * 4;
  *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00018656 + (short)unaff_D6w) * 2;
  *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00018658 + (short)unaff_D6w) * 2;
  puVar7 = &DAT_00018842;
  if (*(char *)(obj + ENERGIA) == '\0') {
    puVar7 = &DAT_000188ae;
  }
  if ((uVar6 & 4) == 0) {
    puVar7 = &DAT_0001876a;
    if (*(char *)(obj + ENERGIA) == '\0') {
      puVar7 = &DAT_000187d6;
    }
    if (((uVar6 & 8) == 0) && (puVar7 = &DAT_0001876a, *(char *)(obj + ENERGIA) == '\0')) {
      puVar7 = &DAT_000187d6;
    }
  }
  *(undefined **)(obj + SCRIPT) = puVar7;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
  if ((uVar6 & 2) == 0) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  }
  if (((*(byte *)(obj + COLISAO) & 0xc0) != 0) && (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41)) {
    *(undefined1 *)(obj + ESTADO) = 5;
    while( true ) {
      puVar7 = &DAT_0001891a;
      if (*(char *)(obj + ENERGIA) == '\0') {
        puVar7 = &DAT_00018962;
      }
      *(undefined **)(obj + SCRIPT) = puVar7;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001860e;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        gnomo_estado_14();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        puVar7 = &DAT_0001891a;
        if (*(char *)(obj + ENERGIA) == '\0') {
          puVar7 = &DAT_00018962;
        }
        *(undefined **)(obj + SCRIPT) = puVar7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0001860e;
      if (*(char *)(obj + ESTADO) != '\x04') {
        FUN_00018520();
        return;
      }
      do {
        if ((*(short *)(obj + TEMPORIZADOR) == 0) || (*(char *)(obj + ENERGIA) == '\0')) {
          *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
          *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
          *(undefined1 *)(obj + ESTADO) = 0xd;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined1 *)(obj + 0x3c) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x80;
          *(undefined2 *)(obj + ACEL_Z) = 0x400;
          goto code_r0x0001854e;
        }
        *(undefined1 *)(obj + VULNERABILIDADE) = 2;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0001873a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(char *)(obj + VARIANTE) == -1) {
          sub_18322();
          bVar5 = (extraout_D1b & 0x7f) + 0x10;
          *(byte *)(obj + 0x25) = bVar5;
          if (0x7e < bVar5) {
                    /* WARNING: Subroutine does not return */
            toca_som();
          }
        }
        else {
          *(undefined1 *)(obj + 0x25) = 0x3c;
          puVar8 = (undefined4 *)0xffffc000;
          uVar3 = 0xf0;
          if (*(char *)(obj + VARIANTE) != -0x80) {
            puVar8 = &objeto_jogador2;
            uVar3 = 0xff;
            bonus_dos_gnomos = 2;
          }
          *(undefined1 *)(obj + VARIANTE) = uVar3;
          iVar9 = (int)*(short *)(puVar8 + 0xe);
          if (*(char *)(iVar9 + 0x30) != '\0') {
            *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
            cVar1 = *(char *)(iVar9 + 0x30) + -1;
            *(char *)(iVar9 + 0x30) = cVar1;
            if (cVar1 != '\0') {
              *(char *)(obj + ENERGIA) = *(char *)(obj + ENERGIA) + '\x01';
              *(char *)(iVar9 + 0x30) = *(char *)(iVar9 + 0x30) + -1;
            }
                    /* WARNING: Subroutine does not return */
            toca_som();
          }
        }
        cVar1 = *(char *)(obj + 0x25);
        *(char *)(obj + 0x25) = cVar1 + -1;
        if (cVar1 != '\0') goto code_r0x0001860e;
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(undefined2 *)(obj + ACEL_Z) = 0x80;
        sub_181EC();
        cVar1 = *(char *)(obj + 0x25);
        *(char *)(obj + 0x25) = cVar1 + -1;
      } while (cVar1 == '\0');
      if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) || (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)))
      break;
      *(undefined1 *)(obj + ESTADO) = 4;
    }
    if (*(char *)(obj + 0x3c) != '\0') {
      if (ram_EC28 == '\x01') {
        uVar6 = ram_C030 - *(ushort *)(obj + Z_BASE);
        if (ram_C030 < *(ushort *)(obj + Z_BASE)) {
          uVar6 = -uVar6;
        }
        if (uVar6 < 3) {
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          gnomo_estado_14();
          return;
        }
      }
      if (ram_EC29 == '\x01') {
        uVar6 = ram_C230 - *(ushort *)(obj + Z_BASE);
        if (ram_C230 < *(ushort *)(obj + Z_BASE)) {
          uVar6 = -uVar6;
        }
        if (uVar6 < 3) {
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        }
      }
      gnomo_estado_14();
      return;
    }
  }
code_r0x0001860e:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  desenha_base_centro();
  return;
}

/* $1860E */
void gnomo_estado_14(void)

{
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  desenha_base_centro();
  return;
}

/* $18AD2 */
void sub_18AD2(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x1b;
  *(undefined1 *)(obj + VARIANTE) = 0;
  sub_18B72();
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $18AF0 */
void sub_18AF0(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x18;
  *(undefined1 *)(obj + VARIANTE) = 1;
  sub_18B72();
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $18B0C */
void sub_18B0C(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x1d;
  *(undefined1 *)(obj + VARIANTE) = 2;
  sub_18B72();
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}
