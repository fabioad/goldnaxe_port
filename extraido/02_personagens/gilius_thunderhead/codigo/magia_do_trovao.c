/*
 * Golden Axe (Sega System 16B) - Magia de Gilius Thunderhead: raios
 * Pseudo-C do Ghidra 12.1.3, ROM $092EC a $099BF. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define QUADRO                     0x06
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
#define SOM_DO_GOLPE               0x3E
#define VARIANTE                   0x3F
#define VEL_X                      0x40
#define VEL_Z                      0x46
#define ACEL_Z                     0x48
#define ALTURA_DO_CHAO             0x54

/* $092EC */
void magia_gilius_nivel_1(void)

{
  short sVar1;
  ushort uVar2;
  int extraout_A0;
  int obj;
  
  ram_ECA0 = 4;
  sub_0934C();
  sub_0934C();
  uVar2 = 0;
  sVar1 = 0xb;
  do {
    sub_07C42();
    *(undefined1 *)(obj + 0xa4) = *(undefined1 *)(extraout_A0 + -0xc + (int)(short)uVar2);
    if (5 < uVar2) {
      *(undefined1 *)(obj + 0x8c) = 0x80;
      *(char *)(obj + 0xa2) = *(char *)(obj + 0xa2) + '\x02';
    }
    uVar2 = uVar2 + 1;
    sVar1 = sVar1 + -1;
    obj = obj + 0x80;
  } while (sVar1 != -1);
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0934C */
void sub_0934C(void)

{
  sub_07C42();
  return;
}

/* $0936E */
void magia_gilius_nivel_4(void)

{
  ram_ECA0 = 0x10;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $093E8 */
void sub_093E8(void)

{
  byte bVar1;
  short sVar2;
  short unaff_D4w;
  short unaff_D5w;
  ushort unaff_D6w;
  undefined2 extraout_A1w;
  int unaff_A2;
  byte *obj;
  ushort uVar3;
  
  sVar2 = 0;
  do {
    sVar2 = unaff_D4w + sVar2;
    unaff_D5w = unaff_D5w + -1;
  } while (unaff_D5w != -1);
  uVar3 = ram_ED3C + sVar2;
  if ((uVar3 < 0x32a0) || (0x330f < uVar3)) {
    sVar2 = camera_x + (uVar3 - ram_ED3C);
    *(short *)(obj + 0x1c) = sVar2;
    *(short *)(obj + X) = sVar2;
    *(short *)(obj + X_BASE) = sVar2;
    sub_07C66();
    obj[ESTADO] = obj[ESTADO] | 0x80;
    obj[DIRECAO_B7_COSTAS_B4] = *(byte *)(unaff_A2 + 0xc);
    uVar3 = unaff_D6w;
    sub_0C0DA();
    sVar2 = -0x18;
    if ((uVar3 & 1) != 0) {
      sVar2 = -8;
    }
    sVar2 = sVar2 + unaff_D6w;
    *(short *)(obj + Z) = sVar2;
    *(short *)(obj + Z_BASE) = sVar2;
    *(short *)(obj + 0x1e) = sVar2;
    colisao_cenario(extraout_A1w);
    *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
    *(undefined2 *)(obj + Y) = *(undefined2 *)(obj + ALTURA_DO_CHAO);
    *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + ALTURA_DO_CHAO);
    obj[0x7c] = 0x13;
    if (uVar3 == 0) {
      obj[QUADRO] = 0;
      obj[7] = 0;
      desenha_base_centro();
      bVar1 = *obj;
      *obj = bVar1 & 0xf7;
      if ((bVar1 & 8) == 0) {
        obj[FLAGS] = 0;
        obj[1] = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
    }
    *(short *)(obj + Y_BASE) = *(short *)(obj + Y_BASE) + -0x90;
  }
  return;
}

/* $094B8 */
void sub_094B8(void)

{
  int unaff_A2;
  int obj;
  
  *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = *(undefined1 *)(unaff_A2 + 0xc);
  *(undefined1 *)(obj + 0x7c) = 0x13;
  sub_07C42();
  return;
}

/* $094E2 */
void magia_gilius_niveis_2_e_3(void)

{
  short sVar1;
  
  ram_ECA0 = 8;
  sVar1 = 1;
  do {
    sub_09508();
    sub_09508();
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $09508 */
void sub_09508(void)

{
  short sVar1;
  short unaff_D5w;
  int obj;
  
  sub_07C66();
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) & 0x7f;
  sVar1 = 8;
  *(undefined2 *)(obj + VEL_X) = 0x400;
  if (unaff_D5w == 0) {
    sVar1 = 0x138;
    *(short *)(obj + VEL_X) = -*(short *)(obj + VEL_X);
    *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
  }
  sVar1 = camera_x + sVar1;
  *(short *)(obj + 0x1c) = sVar1;
  *(short *)(obj + X) = sVar1;
  *(short *)(obj + X_BASE) = sVar1;
  sub_0C0EE();
  return;
}

/* $09556 */
void sub_09556(void)

{
  undefined2 *obj;
  
  if (obj == &ram_D400) {
    magia_em_curso = 0;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $09570  Manipulador de objeto. */
void magia_trovao_faisca(void)

{
  ushort uVar1;
  short sVar2;
  short sVar3;
  byte bVar5;
  undefined2 uVar4;
  byte *obj;
  bool bVar6;
  
  *(short *)(obj + 0x7e) = *(short *)(obj + 0x7e) + 1;
  if (*(ushort *)(obj + 0x7e) < 0x96) {
    restaura_posicao();
    if ((obj[ESTADO] & 0x80) != 0) {
      sVar2 = sub_07A7E();
      sVar3 = sub_07AA4();
      uVar1 = sVar3 - sVar2;
      bVar5 = obj[ESTADO] & 7;
      while (bVar6 = bVar5 != 0, bVar5 = bVar5 - 1, bVar6) {
        sVar2 = uVar1 / 5 + sVar2;
      }
      uVar4 = 0x100;
      sVar2 = (sVar2 + 0x1000) - *(short *)(obj + Z);
      if (sVar2 != *(short *)(obj + VEL_Z) >> 8) {
        if ((short)(sVar2 - (*(short *)(obj + VEL_Z) >> 8)) < 0) {
          uVar4 = 0xff00;
        }
        *(undefined2 *)(obj + ACEL_Z) = uVar4;
      }
      *(short *)(obj + VEL_Z) = *(short *)(obj + ACEL_Z) + *(short *)(obj + VEL_Z);
      obj[ACEL_Z] = 0;
      obj[0x49] = 0;
    }
    if (((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 1)) &&
       (bVar5 = obj[ESTADO], obj[ESTADO] = bVar5 | 0x80, (bVar5 & 0x80) != 0)) {
      sVar2 = 0x40;
      if ((obj[ESTADO] & 8) != 0) {
        sVar2 = -0x40;
      }
      *(short *)(obj + X) = sVar2 + *(short *)(obj + X);
    }
    integra_z();
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[Y] = 0;
    obj[0x19] = 0;
    obj[0x1a] = 0;
    obj[0x1b] = 0;
    obj[Y_BASE] = 0;
    obj[0x35] = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ALTURA_DO_CHAO] = 0;
    obj[0x55] = 0;
    colisao_cenario();
    if (0xf00 < *(ushort *)(obj + ALTURA_DO_CHAO)) {
      *(undefined2 *)(obj + Y) = *(undefined2 *)(obj + ALTURA_DO_CHAO);
      script_simples_salvando();
      bVar6 = false;
      sub_07A20();
      if ((!bVar6) || ((*obj & 8) != 0)) {
        desenha_base_centro();
        return;
      }
    }
  }
  else {
    if (obj == (byte *)&ram_D400) {
      magia_em_curso = 0;
    }
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
  }
  oculta_sprite();
  return;
}

/* $09656  Manipulador de objeto. */
void magia_trovao_raio(void)

{
  char cVar1;
  undefined1 uVar2;
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if (0x95 < (ushort)obj[VARIANTE]) {
    if (obj == &ram_D400) {
      magia_em_curso = 0;
    }
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  if ((*(char *)(obj + SOM_DO_GOLPE) != '\0') &&
     (cVar1 = *(char *)(obj + SOM_DO_GOLPE) + -1, *(char *)(obj + SOM_DO_GOLPE) = cVar1, cVar1 != '\0')) {
    return;
  }
  restaura_posicao();
  if (*(char *)(obj + 0x12) == '\x01') {
    if (*(char *)(obj + 0x20) < '\n') {
      if (*(char *)(obj + 0x20) < '\t') {
        *(char *)(obj + 0x20) = *(char *)(obj + 0x20) + '\x01';
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] + 0x10;
      }
      else {
        *(char *)(obj + 0x20) = *(char *)(obj + 0x20) + '\x01';
        if ((*(byte *)(obj + 0x11) & 1) == 0) {
          sub_096D2();
        }
      }
    }
    uVar2 = 0x5d;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x01') {
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
        uVar2 = 0x5e;
      }
      *(undefined1 *)((int)obj + PALETA) = uVar2;
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
  }
  script_simples_salvando();
  desenha_base_centro();
  return;
}

/* $096D2 */
void sub_096D2(void)

{
  int obj;
  
  if ((*(byte *)(obj + ESTADO) & 0x80) != 0) {
    *(byte *)(obj + 0x10d) = *(byte *)(obj + 0x10d) & 0x7f;
  }
  sub_07C42();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $09712  Manipulador de objeto. */
void magia_trovao_descarga(void)

{
  undefined2 *obj;
  
  if (obj[-0x80] != 0) {
    restaura_posicao();
    script_simples_salvando();
    desenha_base_centro();
    return;
  }
  if (obj == &ram_D400) {
    magia_em_curso = 0;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $0972C  Manipulador de objeto. */
void magia_trovao_raio_longo(void)

{
  short sVar1;
  ushort uVar2;
  undefined2 unaff_D6w;
  undefined2 *obj;
  bool bVar3;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0x69) {
    restaura_posicao();
    sub_0C0DA();
    obj[10] = unaff_D6w;
    obj[Y] = unaff_D6w;
    obj[FASE_DE_DECISAO] = unaff_D6w;
    integra_x();
    *(undefined4 *)(obj + DIRECAO_B7_COSTAS_B4) = 0;
    obj[0x1a] = 0;
    obj[X] = 0;
    obj[0x2a] = 0;
    colisao_cenario();
    sVar1 = 0xc;
    if ((*(byte *)(obj + 0x11) & 2) == 0) {
      sVar1 = -0xc;
    }
    obj[10] = sVar1 + obj[10];
    obj[DIRECAO_B7_COSTAS_B4] = obj[0x2a];
    if ((*(byte *)(obj + 0x11) & 1) == 0) {
      uVar2 = obj[VARIANTE];
      do {
        bVar3 = uVar2 < 8;
        uVar2 = uVar2 - 8;
        if (bVar3) goto LAB_0000979c;
      } while (uVar2 != 0);
      sub_097B2();
    }
LAB_0000979c:
    script_simples_salvando();
    if ((ushort)obj[0x1a] < 0x1500) {
      desenha_base_centro();
      return;
    }
  }
  else {
    if (obj == &ram_D400) {
      magia_em_curso = 0;
    }
    *obj = 0;
    libera_paleta();
  }
  oculta_sprite();
  return;
}

/* $097B2 */
void sub_097B2(void)

{
  short sVar1;
  short *psVar2;
  int obj;
  
  psVar2 = &ram_D600;
  sVar1 = 0xb;
  do {
    if (-1 < *psVar2) {
      sub_07C42();
      *(undefined1 *)(psVar2 + 6) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
      return;
    }
    psVar2 = psVar2 + 0x40;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $097F6  Manipulador de objeto. */
void magia_trovao_poeira(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
    if (obj == &ram_D400) {
      magia_em_curso = 0;
    }
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  script_simples_salvando();
  desenha_base_centro();
  return;
}
