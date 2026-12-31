/*
 * Golden Axe (Sega System 16B) - Magia de Ax Battler: explosoes, nuvens e pedras
 * Pseudo-C do Ghidra 12.1.3, ROM $07D32 a $082F7. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define NUMERO_DO_SLOT             0x08
#define DIRECAO_B7_COSTAS_B4       0x0C
#define Z                          0x14
#define Y                          0x18
#define PASSO_DO_SCRIPT            0x23
#define TEMPORIZADOR               0x26
#define TEMPERAMENTO               0x3D
#define SOM_DO_GOLPE               0x3E
#define VARIANTE                   0x3F
#define VEL_X                      0x40
#define ACEL_Z                     0x48
#define ALVO_VEL_Z                 0x4A
#define VEL_Y                      0x4C
#define COLISAO                    0x58

/* $07D32 */
void magia_ax_nivel_6(void)

{
  ram_ECA0 = 0x18;
  sub_07D6A();
  FUN_00007d82();
  return;
}

/* $07D42 */
void magia_ax_nivel_5(void)

{
  ram_ECA0 = 0x10;
  sub_07D6A();
  return;
}

/* $07D50 */
void magia_ax_niveis_3_e_4(void)

{
  ram_ECA0 = 8;
  sub_07D6A();
  return;
}

/* $07D5E */
void magia_ax_niveis_1_e_2(void)

{
  undefined2 *obj;
  
  ram_ECA0 = 4;
  *obj = 0x8000;
  *(code **)(obj + 1) = sub_07E6E;
  obj[TEMPERAMENTO] = 1;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $07D6A */
void sub_07D6A(void)

{
  undefined2 unaff_D7w;
  undefined2 *obj;
  
  *obj = 0x8000;
  *(code **)(obj + 1) = sub_07E6E;
  obj[TEMPERAMENTO] = unaff_D7w;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $07E3E */
void sub_07E3E(void)

{
  short unaff_D5w;
  int obj;
  
  sub_07C42();
  if (unaff_D5w != 0) {
    *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
    *(int *)(obj + VEL_X) = -*(int *)(obj + VEL_X);
  }
  return;
}

/* $07E4E */
void sub_07E4E(void)

{
  short unaff_D5w;
  int obj;
  
  if (unaff_D5w != 0) {
    *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
    *(int *)(obj + VEL_X) = -*(int *)(obj + VEL_X);
  }
  return;
}

/* $07E5E */
void sub_07E5E(void)

{
  undefined2 *obj;
  
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $07E6E */
void sub_07E6E(void)

{
  ushort uVar1;
  undefined2 uVar2;
  short extraout_D1w;
  short sVar3;
  short *psVar4;
  short *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if (0xd1 < (ushort)obj[VARIANTE]) {
    *obj = 0;
    magia_em_curso = 0;
    ram_ED48 = 0;
    return;
  }
  obj[0x3c] = ram_ED48;
  ram_ED48 = obj[TEMPERAMENTO];
  if (((byte)contador_de_quadros & 2) != 0) {
    ram_ED48 = -ram_ED48;
  }
  if ((obj[TEMPERAMENTO] == 4) || (((byte)contador_de_quadros & 1) != 0)) {
    return;
  }
  sVar3 = 0xe;
  while (psVar4 = obj + 0x40, *psVar4 < 0) {
    sVar3 = sVar3 + -1;
    obj = psVar4;
    if (sVar3 == -1) {
      return;
    }
  }
  sub_07C66();
  obj[ACEL_Z] = camera_x + 0xa0;
  uVar2 = aleatorio();
  obj[ACEL_Z] = (short)(char)uVar2 + obj[ACEL_Z];
  if ((psVar4 != &ram_D480) && (((short)(char)uVar2 & 3U) != 0)) {
    sub_0C0EE();
    uVar1 = obj[ALVO_VEL_Z];
    obj[ALVO_VEL_Z] = (short)(char)((ushort)uVar2 >> 8) + obj[ALVO_VEL_Z];
    while (sub_07AE8(), (byte)extraout_D1w < 0x21) {
      sVar3 = 8;
      if (uVar1 < (ushort)obj[ALVO_VEL_Z]) {
        sVar3 = -8;
      }
      obj[ALVO_VEL_Z] = sVar3 + obj[ALVO_VEL_Z];
    }
    sVar3 = extraout_D1w * 8 + 0xe00;
    obj[VEL_Y] = sVar3;
    obj[0x50] = sVar3;
    obj[0x5a] = sVar3;
    obj[COLISAO] = obj[ALVO_VEL_Z];
    obj[0x4f] = obj[ALVO_VEL_Z];
    return;
  }
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $07F7A  Manipulador de objeto. */
void magia_terra_explosao(void)

{
  undefined2 *obj;
  
  if (*(byte *)((int)obj + PASSO_DO_SCRIPT) < 0x14) {
    obj[3] = *(undefined2 *)
                   (*(int *)(obj + Z) +
                   (int)(short)((*(byte *)((int)obj + PASSO_DO_SCRIPT) & 0xfc) >> 1));
    *(char *)((int)obj + PASSO_DO_SCRIPT) = *(char *)((int)obj + PASSO_DO_SCRIPT) + '\x01';
    desenha_base_centro();
    return;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $07FA0  Manipulador de objeto. */
void magia_terra_nuvem_branca(void)

{
  byte *pbVar1;
  byte bVar2;
  short sVar3;
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0xd2) {
    restaura_posicao();
    sVar3 = 0xe0;
    if ((((*(byte *)((int)obj + 0xd) & 0x80) != 0) &&
        (sVar3 = 0x200, (ushort)obj[SOM_DO_GOLPE] < 0x2000)) &&
       (sVar3 = 0x80, (ushort)obj[SOM_DO_GOLPE] < 0x1000)) {
      if (obj == &ram_D480) {
        sub_080D6();
      }
      obj[TEMPORIZADOR] = 0xfff0;
      sVar3 = 0x40;
      if ((ushort)obj[SOM_DO_GOLPE] < 0x800) {
        obj[TEMPORIZADOR] = 0xffe8;
        sVar3 = 0x10;
      }
    }
    sVar3 = obj[SOM_DO_GOLPE] - sVar3;
    obj[SOM_DO_GOLPE] = sVar3;
    if (sVar3 < 0) {
      obj[SOM_DO_GOLPE] = 0;
    }
    if ((ushort)obj[SOM_DO_GOLPE] < 0x2000) {
      pbVar1 = (byte *)(obj + 0x3c);
      bVar2 = *pbVar1;
      *pbVar1 = *pbVar1 | 0x80;
      if (bVar2 == 0) {
        *(undefined4 *)(obj + Z) = *(undefined4 *)(obj + 0x1e);
        obj[0x20] = obj[0x21];
      }
    }
    *(undefined1 *)(obj + 7) = *(undefined1 *)(obj + SOM_DO_GOLPE);
    integra_y();
    script_simples_salvando();
    obj[NUMERO_DO_SLOT] = obj[0x20] + obj[NUMERO_DO_SLOT];
    obj[DIRECAO_B7_COSTAS_B4] =
         (short)*(char *)(*(int *)(obj + 0x1c) + (int)(short)(*(byte *)(obj + 7) & 0x3f))
         + obj[DIRECAO_B7_COSTAS_B4];
    obj[DIRECAO_B7_COSTAS_B4] = ram_D478 + obj[DIRECAO_B7_COSTAS_B4];
    desenha_lado();
    return;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $08060  Manipulador de objeto. */
void magia_terra_nuvem_amarela(void)

{
  byte *pbVar1;
  byte bVar2;
  short sVar3;
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0xd2) {
    restaura_posicao();
    sVar3 = 0x80;
    if (((ushort)obj[SOM_DO_GOLPE] < 0x2000) && (sVar3 = 0x30, (ushort)obj[SOM_DO_GOLPE] < 0x1000)) {
      sVar3 = 0x28;
    }
    sVar3 = obj[SOM_DO_GOLPE] - sVar3;
    obj[SOM_DO_GOLPE] = sVar3;
    if (sVar3 < 0) {
      obj[SOM_DO_GOLPE] = 0;
    }
    if ((ushort)obj[SOM_DO_GOLPE] < 0x2000) {
      pbVar1 = (byte *)(obj + 0x3c);
      bVar2 = *pbVar1;
      *pbVar1 = *pbVar1 | 0x80;
      if (bVar2 == 0) {
        *(undefined4 *)(obj + Z) = *(undefined4 *)(obj + 0x1e);
        obj[0x20] = obj[0x21];
      }
    }
    *(undefined1 *)(obj + 7) = *(undefined1 *)(obj + SOM_DO_GOLPE);
    script_simples_salvando();
    obj[NUMERO_DO_SLOT] = obj[0x20] + obj[NUMERO_DO_SLOT];
    obj[DIRECAO_B7_COSTAS_B4] = ram_D478 + obj[DIRECAO_B7_COSTAS_B4];
    desenha_lado();
    return;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $080D6 */
uint sub_080D6(void)

{
  uint in_D0;
  uint uVar1;
  short sVar2;
  byte *pbVar3;
  int obj;
  ulonglong uVar4;
  
  pbVar3 = (byte *)&ram_D780;
  sVar2 = 8;
  while (*(short *)pbVar3 < 0) {
    pbVar3 = pbVar3 + 0x80;
    sVar2 = sVar2 + -1;
    if (sVar2 == -1) {
      return in_D0;
    }
  }
  uVar4 = aleatorio();
  uVar1 = (uint)(uVar4 >> 0x20) & 0xffff0007;
  if ((uVar4 & 0x700000000) == 0) {
    if ((pbVar3 == (byte *)&ram_D780) || ((uVar4 & 1) == 0)) {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    pbVar3[0xe] = 0x1f;
    sVar2 = *(short *)(obj + Y);
    sub_07C42();
    uVar1 = ram_EC14;
    pbVar3[6] = 0;
    pbVar3[7] = 0xdb;
    if ((uVar1 & 0x1000) != 0) {
      pbVar3[6] = 0;
      pbVar3[7] = 0xdc;
    }
    if ((uVar1 & 0x2000) != 0) {
      *pbVar3 = *pbVar3 | 1;
    }
    uVar1 = sub_0799A();
    pbVar3[0x58] = 0;
    pbVar3[0x59] = 0;
    if ((short)(sVar2 + -0x40) < 0) {
      pbVar3[0x58] = 0;
      pbVar3[0x59] = 0x80;
      *(code **)(pbVar3 + 2) = magia_terra_pedra_b;
    }
    *(short *)(pbVar3 + 0x40) = (*(short *)(pbVar3 + 100) - *(short *)(pbVar3 + 0x2c)) * 8;
  }
  return uVar1;
}
