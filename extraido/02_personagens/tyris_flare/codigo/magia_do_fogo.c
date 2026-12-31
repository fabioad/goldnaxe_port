/*
 * Golden Axe (Sega System 16B) - Magia de Tyris Flare: chamas, colunas, meteoros e dragao
 * Pseudo-C do Ghidra 12.1.3, ROM $082F8 a $092EB. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define NUMERO_DO_SLOT             0x08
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
#define SOM_DO_GOLPE               0x3E
#define VARIANTE                   0x3F
#define VEL_X                      0x40
#define ACEL_X                     0x42
#define ALVO_VEL_X                 0x44
#define VEL_Z                      0x46
#define VEL_Y                      0x4C
#define ALTURA_DO_CHAO             0x54
#define COLISAO                    0x58
#define ESPERA                     0x64
#define ALTURA_DO_DEGRAU           0x66
#define CAIXA                      0x68

/* $082F8 */
void magia_tyris_niveis_1_a_4(void)

{
  ram_ECA0 = 4;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $08466 */
void magia_tyris_nivel_5(void)

{
  int obj;
  
  ram_ECA0 = 8;
  *(undefined1 *)(obj + 0x78) = 0xb2;
  FUN_00008388();
  return;
}

/* $08480 */
void magia_tyris_nivel_6(void)

{
  short sVar1;
  ushort uVar2;
  short sVar3;
  short sVar4;
  int obj;
  
  ram_ECA0 = 0x10;
  sVar3 = 1;
  do {
    sVar4 = 0;
    uVar2 = 4;
    do {
      if ((uVar2 != 3) && (3 < uVar2)) {
        *(undefined ***)(obj + REGISTRO_DE_IA) = &PTR_DAT_0000908a;
      }
      sub_07C66();
      *(undefined2 *)(obj + COLISAO) = 0x80;
      *(short *)(obj + COLISAO) = sVar4 * 8 + *(short *)(obj + COLISAO);
      sub_0799A();
      sVar1 = (*(short *)(obj + ESPERA) - *(short *)(obj + X_BASE)) * 8;
      *(short *)(obj + VEL_X) = sVar1;
      if (-1 < sVar1) {
        *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
      }
      if (-1 < *(short *)(obj + 0x56)) {
        *(short *)(obj + Z) = sVar4 + *(short *)(obj + Z);
      }
      if (sVar3 == 0) {
        *(byte *)(obj + ESTADO) = *(byte *)(obj + ESTADO) | 8;
      }
      obj = obj + 0x80;
      sVar4 = sVar4 + 1;
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0xffff);
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $08526 */
void magia_tyris_nivel_8(void)

{
  short sVar1;
  short sVar2;
  int obj;
  
  ram_ECA0 = 0x20;
  sVar2 = 1;
  do {
    sub_07C66();
    *(undefined2 *)(obj + VEL_X) = 1;
    *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) & 0x7f;
    *(undefined2 *)(obj + 0x7c) = 0x2000;
    sVar1 = camera_x + 0xa0;
    *(short *)(obj + 0x1c) = sVar1;
    *(short *)(obj + X) = sVar1;
    *(short *)(obj + X_BASE) = sVar1;
    sub_0C0EE();
    *(undefined2 *)(obj + 0xc0) = 1;
    sub_07C42();
    if (sVar2 != 0) {
      *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
      *(short *)(obj + VEL_X) = -*(short *)(obj + VEL_X);
      *(undefined1 *)(obj + 0x8c) = 0x80;
      *(short *)(obj + 0xc0) = -*(short *)(obj + 0xc0);
    }
    *(undefined2 *)(obj + 0xfc) = 0x2000;
    obj = obj + 0x100;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $085C6 */
void magia_tyris_nivel_7(void)

{
  undefined2 uVar1;
  short sVar2;
  byte bVar3;
  short sVar4;
  ushort uVar5;
  int extraout_A0;
  int obj;
  bool bVar6;
  
  ram_ECA0 = 0x18;
  uVar5 = 0;
  sVar4 = 5;
  do {
    bVar6 = false;
    sVar2 = sub_08E5E();
    if (bVar6) {
      sVar2 = 0x130;
      uVar5 = uVar5 | 8;
      *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
    }
    sVar2 = camera_x + sVar2;
    *(short *)(obj + X) = sVar2;
    *(short *)(obj + X_BASE) = sVar2;
    *(short *)(obj + 0x1c) = sVar2;
    sub_0C0DA();
    *(ushort *)(obj + Z) = uVar5;
    *(ushort *)(obj + Z_BASE) = uVar5;
    *(ushort *)(obj + 0x1e) = uVar5;
    colisao_cenario();
    *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
    *(undefined2 *)(obj + 0x1c) = *(undefined2 *)(obj + X);
    uVar1 = *(undefined2 *)(obj + ALTURA_DO_CHAO);
    *(undefined2 *)(obj + Y) = uVar1;
    *(undefined2 *)(obj + Y_BASE) = uVar1;
    *(undefined2 *)(obj + 0x20) = uVar1;
    sub_07A7E();
    sub_07AA4();
    bVar3 = (byte)uVar5 & 7;
    do {
      bVar6 = bVar3 != 0;
      bVar3 = bVar3 - 1;
    } while (bVar6);
    sub_07C66();
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = *(undefined1 *)(extraout_A0 + -6 + (int)(short)uVar5);
    *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 7;
    *(undefined2 *)(obj + 0x4e) = 0x40;
    *(undefined2 *)(obj + 0x50) = 0x800;
    *(undefined1 *)(obj + 0xe) = 0x1f;
    obj = obj + 0x80;
    uVar5 = uVar5 + 1;
    sVar4 = sVar4 + -1;
  } while (sVar4 != -1);
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $086A6 */
void magia_tyris_nivel_9(void)

{
  short sVar1;
  int obj;
  
  ram_ECA0 = 0x28;
  *(undefined2 *)(obj + VEL_X) = 0x800;
  *(undefined2 *)(obj + ACEL_X) = 0x28;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0xff60;
  *(undefined2 *)(obj + VEL_Y) = 0x700;
  *(undefined2 *)(obj + 0x4e) = 0x30;
  *(undefined2 *)(obj + 0x50) = 0;
  sVar1 = 6;
  do {
    sub_07C66();
    *(undefined1 *)(obj + 0xd) = 2;
    sub_079B4();
    obj = obj + 0x80;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $0871E  Manipulador de objeto. */
void magia_fogo_chama_a(void)

{
  undefined2 *puVar1;
  undefined1 *obj;
  char cVar2;
  bool bVar3;
  char cVar4;
  
  cVar2 = *(short *)(obj + CAIXA) < 0;
  bVar3 = *(short *)(obj + CAIXA) == 0;
  cVar4 = '\0';
  sub_0796C();
  if (!bVar3) {
    if (cVar4 == cVar2) goto LAB_00008718;
    *(undefined2 *)(obj + 0x56) = 0;
    *(undefined2 *)(obj + COLISAO) = 0;
    *(code **)(obj + MANIPULADOR) = magia_fogo_chama_b;
  }
  if (((byte)contador_de_quadros & 1) == 0) {
    puVar1 = (undefined2 *)
             ((int)(short)(((byte)(obj[ESTADO] + ((byte)contador_de_quadros >> 1)) & 0xf) * 4) +
             *(int *)(obj + SCRIPT));
    *(undefined2 *)(obj + QUADRO) = *puVar1;
    *obj = *(undefined1 *)(puVar1 + 1);
    desenha_centro();
    return;
  }
LAB_00008718:
  oculta_sprite();
  return;
}

/* $08750  Manipulador de objeto. */
void magia_fogo_chama_b(void)

{
  byte bVar1;
  ushort uVar2;
  char cVar3;
  undefined2 *puVar4;
  undefined2 *obj;
  
  if (ram_D782 == magia_fogo_chama_b) {
    *(code **)(obj + 1) = magia_fogo_chama_c;
    obj[0x31] = 0xffd0;
    if ((obj[0x2e] & 0xf) == 0) {
      obj[Y_BASE] = obj[Y_BASE] + 1;
      obj[0x29] = obj[0x29] + 1;
      if (0x5f < (ushort)obj[0x29]) {
        *(code **)(obj + 1) = magia_fogo_chama_d;
        restaura_posicao();
        obj[SOM_DO_GOLPE] = obj[SOM_DO_GOLPE] + 1;
        obj[VARIANTE] = obj[VARIANTE] + 1;
        if (0xd1 < (ushort)obj[VARIANTE]) {
          if (obj == &ram_D400) {
            magia_em_curso = 0;
          }
          *obj = 0;
          libera_paleta();
          goto LAB_00008718;
        }
        obj[Z_BASE] = (byte)(*(char *)(obj + 0x11) + *(byte *)(obj + SOM_DO_GOLPE)) & 3;
        uVar2 = (byte)(*(char *)(obj + 0x11) + (*(byte *)(obj + SOM_DO_GOLPE) >> 4)) & 0x1f;
        if (0xf < uVar2) {
          uVar2 = -(uVar2 - 0x1f);
        }
        obj[0x31] = uVar2;
      }
    }
    sub_07B2A();
    cVar3 = '\x1f';
    if ((ushort)obj[0x33] <= (ushort)obj[10]) {
      bVar1 = (byte)(obj[10] - obj[0x33]) >> 1;
      if (bVar1 < 0x1f) {
        cVar3 = '\x1f' - bVar1;
      }
      else {
        cVar3 = '\0';
      }
    }
    *(char *)(obj + 7) = cVar3;
  }
  else {
    if ((ushort)obj[0x29] < 0x18) {
      obj[0x29] = obj[0x29] + 1;
    }
    sub_07B2A();
  }
  if (((byte)contador_de_quadros & 1) == 0) {
    puVar4 = (undefined2 *)
             ((int)(short)(((byte)(*(char *)(obj + 0x11) + ((byte)contador_de_quadros >> 1)) & 0xf) *
                          4) + *(int *)(obj + Z));
    obj[3] = *puVar4;
    *(undefined1 *)obj = *(undefined1 *)(puVar4 + 1);
    desenha_centro();
    return;
  }
LAB_00008718:
  oculta_sprite();
  return;
}

/* $0877E  Manipulador de objeto. */
void magia_fogo_chama_c(void)

{
  ushort uVar1;
  undefined2 *puVar2;
  undefined2 *obj;
  
  if ((obj[0x2e] & 0xf) == 0) {
    obj[Y_BASE] = obj[Y_BASE] + 1;
    obj[0x29] = obj[0x29] + 1;
    if (0x5f < (ushort)obj[0x29]) {
      *(code **)(obj + 1) = magia_fogo_chama_d;
      restaura_posicao();
      obj[SOM_DO_GOLPE] = obj[SOM_DO_GOLPE] + 1;
      obj[VARIANTE] = obj[VARIANTE] + 1;
      if (0xd1 < (ushort)obj[VARIANTE]) {
        if (obj == &ram_D400) {
          magia_em_curso = 0;
        }
        *obj = 0;
        libera_paleta();
        goto LAB_00008718;
      }
      obj[Z_BASE] = (byte)(*(char *)(obj + 0x11) + *(byte *)(obj + SOM_DO_GOLPE)) & 3;
      uVar1 = (byte)(*(char *)(obj + 0x11) + (*(byte *)(obj + SOM_DO_GOLPE) >> 4)) & 0x1f;
      if (0xf < uVar1) {
        uVar1 = -(uVar1 - 0x1f);
      }
      obj[0x31] = uVar1;
    }
  }
  sub_07B2A();
  *(undefined1 *)(obj + 7) = 0;
  if (((byte)contador_de_quadros & 1) == 0) {
    puVar2 = (undefined2 *)
             ((int)(short)(((byte)(*(char *)(obj + 0x11) + ((byte)contador_de_quadros >> 1)) & 0xf) *
                          4) + *(int *)(obj + Z));
    obj[3] = *puVar2;
    *(undefined1 *)obj = *(undefined1 *)(puVar2 + 1);
    desenha_centro();
    return;
  }
LAB_00008718:
  oculta_sprite();
  return;
}

/* $087A2  Manipulador de objeto. */
void magia_fogo_chama_d(void)

{
  ushort uVar1;
  undefined2 *puVar2;
  undefined2 *obj;
  
  restaura_posicao();
  obj[SOM_DO_GOLPE] = obj[SOM_DO_GOLPE] + 1;
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0xd2) {
    obj[Z_BASE] = (byte)(*(char *)(obj + 0x11) + *(byte *)(obj + SOM_DO_GOLPE)) & 3;
    uVar1 = (byte)(*(char *)(obj + 0x11) + (*(byte *)(obj + SOM_DO_GOLPE) >> 4)) & 0x1f;
    if (0xf < uVar1) {
      uVar1 = -(uVar1 - 0x1f);
    }
    obj[0x31] = uVar1;
    sub_07B2A();
    *(undefined1 *)(obj + 7) = 0;
    if (((byte)contador_de_quadros & 1) == 0) {
      puVar2 = (undefined2 *)
               ((int)(short)(((byte)(*(char *)(obj + 0x11) + ((byte)contador_de_quadros >> 1)) & 0xf)
                            * 4) + *(int *)(obj + Z));
      obj[3] = *puVar2;
      *(undefined1 *)obj = *(undefined1 *)(puVar2 + 1);
      desenha_centro();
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

/* $08834  Manipulador de objeto. */
void magia_fogo_coluna(void)

{
  ushort uVar1;
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0x78) {
    if (ram_D47E == 0) goto LAB_00008718;
    if (ram_D47E == 1) {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    restaura_posicao();
    if ((short)(ram_D47E + -0x1f) < 0) {
      uVar1 = -(ram_D47E + -0x1f);
    }
    else {
      uVar1 = ram_D47E - 0x59;
      if ((short)uVar1 < 0) goto LAB_0000887e;
    }
    if ((uVar1 & 2) != 0) {
      *(char *)(obj + 7) = (char)uVar1;
LAB_0000887e:
      script_simples_salvando();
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
LAB_00008718:
  oculta_sprite();
  return;
}

/* $0888A  Manipulador de objeto. */
void magia_fogo_labareda(void)

{
  ushort uVar1;
  undefined2 *obj;
  
  if (ram_D47E != 0) {
    if (ram_D47E == 1) {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    restaura_posicao();
    if (0xd1 < ram_D47E) {
      if (obj == &ram_D400) {
        magia_em_curso = 0;
      }
      *obj = 0;
      libera_paleta();
      goto LAB_00008718;
    }
    if ((short)(ram_D47E - 0x1f) < 0) {
      uVar1 = -(ram_D47E - 0x1f);
    }
    else {
      uVar1 = ram_D47E - 0xb3;
      if ((short)uVar1 < 0) goto LAB_000088ce;
    }
    if ((uVar1 & 2) != 0) {
      *(char *)(obj + 7) = (char)uVar1;
LAB_000088ce:
      script_simples_salvando();
      desenha_base_centro();
      return;
    }
  }
LAB_00008718:
  oculta_sprite();
  return;
}

/* $088DA  Manipulador de objeto. */
void magia_fogo_fumaca_a(void)

{
  uint uVar1;
  byte bVar3;
  ushort uVar2;
  undefined **ppuVar4;
  int obj;
  char cVar5;
  bool bVar6;
  char cVar7;
  
  cVar5 = *(short *)(obj + CAIXA) < 0;
  bVar6 = *(short *)(obj + CAIXA) == 0;
  cVar7 = '\0';
  sub_0796C();
  if (bVar6 || cVar7 != cVar5) {
    if (!bVar6) {
      if ((*(byte *)(obj + ESTADO) & 8) != 0) {
        *(undefined2 *)(obj + 0x5c) = 0x100;
      }
      *(undefined2 *)(obj + COLISAO) = 0;
      *(undefined2 *)(obj + 0x56) = 0;
      *(short *)(obj + ESPERA) = camera_x + 0xa0;
      *(undefined2 *)(obj + 0x62) = 5;
      *(undefined2 *)(obj + COLISAO) = 0x18;
      *(code **)(obj + MANIPULADOR) = magia_fogo_fumaca_b;
    }
    if (-1 < *(char *)(obj + 0x7c)) {
      uVar2 = *(ushort *)(obj + Z) - *(ushort *)(obj + ALTURA_DO_DEGRAU);
      if (*(ushort *)(obj + Z) < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        uVar1 = (ushort)-uVar2 / 0x10;
        bVar3 = (char)uVar1 + 0x10;
        uVar2 = (ushort)CONCAT31((int3)(uVar1 >> 8),bVar3);
        if (0x1f < bVar3) {
          uVar2 = 0x1f;
        }
      }
      else {
        uVar1 = uVar2 / 8;
        bVar3 = (byte)uVar1;
        cVar5 = '\x10' - bVar3;
        if (0x10 < bVar3) {
          cVar5 = '\0';
        }
        uVar2 = (ushort)CONCAT31((int3)(uVar1 >> 8),cVar5);
      }
      *(char *)(obj + 0xe) = (char)uVar2;
      if ((*(byte *)(obj + ESTADO) & 7) == 0) {
        if (*(code **)(obj + MANIPULADOR) != magia_fogo_fumaca_a) {
          *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0;
          uVar2 = *(ushort *)(obj + 0x5c);
          if ((uVar2 & 0x100) != 0) {
            *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
          }
        }
        if ((*(short *)(obj + 0x56) < 0) ||
           ((ppuVar4 = &PTR_DAT_00009056, *(short *)(obj + 0x56) == 0 &&
            (ppuVar4 = &PTR_DAT_00009056, (uVar2 - 0x80 & 0x100) != 0)))) {
          ppuVar4 = &PTR_DAT_00009070;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar4;
      }
    }
    script_simples_salvando();
    desenha_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $08932  Manipulador de objeto. */
void magia_fogo_fumaca_b(void)

{
  uint uVar1;
  byte bVar3;
  ushort uVar2;
  char cVar4;
  undefined **ppuVar5;
  undefined2 *obj;
  
  if (0xa3 < (ushort)obj[0x29]) {
    if (obj[0x29] == 0xa4) {
      obj[0x31] = 1;
      if ((*(byte *)(obj + 0x11) & 8) == 0) goto LAB_0000897a;
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xff;
      if (*(int *)(obj + 0x1c) == 0) goto LAB_00008704;
      *(int *)(obj + Z) = *(int *)(obj + 0x1c);
      *(undefined1 *)(obj + 7) = 0x20;
      *(undefined1 *)((int)obj + 0xd) = 2;
    }
    if (((*(byte *)(obj + 0x11) & 8) != 0) &&
       (bVar3 = *(byte *)(obj + 7) - 1, *(byte *)(obj + 7) = bVar3,
       (short)((ushort)bVar3 << 8) < 0)) {
      *(undefined1 *)(obj + 7) = 0;
    }
  }
LAB_0000897a:
  obj[0x29] = obj[0x29] + 1;
  if ((*(byte *)((int)obj + 0x53) & 1) == 0) {
    obj[Y_BASE] = obj[Y_BASE] + -1;
  }
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0xdc) {
    sub_07B1A();
    if (-1 < *(char *)(obj + SOM_DO_GOLPE)) {
      uVar2 = obj[10] - obj[0x33];
      if ((ushort)obj[10] < (ushort)obj[0x33]) {
        uVar1 = (ushort)-uVar2 / 0x10;
        bVar3 = (char)uVar1 + 0x10;
        uVar2 = (ushort)CONCAT31((int3)(uVar1 >> 8),bVar3);
        if (0x1f < bVar3) {
          uVar2 = 0x1f;
        }
      }
      else {
        uVar1 = uVar2 / 8;
        bVar3 = (byte)uVar1;
        cVar4 = '\x10' - bVar3;
        if (0x10 < bVar3) {
          cVar4 = '\0';
        }
        uVar2 = (ushort)CONCAT31((int3)(uVar1 >> 8),cVar4);
      }
      *(char *)(obj + 7) = (char)uVar2;
      if ((*(byte *)(obj + 0x11) & 7) == 0) {
        if (*(code **)(obj + 1) != magia_fogo_fumaca_a) {
          *(undefined1 *)(obj + QUADRO) = 0;
          uVar2 = obj[0x2e];
          if ((uVar2 & 0x100) != 0) {
            *(undefined1 *)(obj + QUADRO) = 0x80;
          }
        }
        if (((short)obj[0x2b] < 0) ||
           ((ppuVar5 = &PTR_DAT_00009056, obj[0x2b] == 0 &&
            (ppuVar5 = &PTR_DAT_00009056, (uVar2 - 0x80 & 0x100) != 0)))) {
          ppuVar5 = &PTR_DAT_00009070;
        }
        *(undefined ***)(obj + Z) = ppuVar5;
      }
    }
    script_simples_salvando();
    desenha_centro();
    return;
  }
LAB_00008704:
  if (obj == &ram_D400) {
    magia_em_curso = 0;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $08A28  Manipulador de objeto. */
void magia_fogo_cupula_de_lava(void)

{
  ushort uVar1;
  short sVar2;
  ushort uVar3;
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0xd2) {
    restaura_posicao();
    sVar2 = 0x80;
    if ((ushort)obj[SOM_DO_GOLPE] < 0x1000) {
      sVar2 = 0x18;
    }
    sVar2 = obj[SOM_DO_GOLPE] - sVar2;
    obj[SOM_DO_GOLPE] = sVar2;
    if (sVar2 < 0) {
      obj[SOM_DO_GOLPE] = 0;
    }
    *(undefined1 *)(obj + 7) = *(undefined1 *)(obj + SOM_DO_GOLPE);
    if (obj == &ram_D400) {
      sub_08AFA();
    }
    uVar1 = obj[VARIANTE];
    do {
      uVar3 = uVar1;
      uVar1 = uVar3 - 0xe;
    } while (0xd < uVar3);
    *(char *)((int)obj + PALETA) = s__________01234_000090a4[(short)uVar3];
    libera_paleta();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  if (obj == &ram_D400) {
    magia_em_curso = 0;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $08AB2  Manipulador de objeto. */
void magia_fogo_fumaca_da_cupula(void)

{
  short sVar1;
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0xd2) {
    restaura_posicao();
    sVar1 = 0x80;
    if ((ushort)obj[SOM_DO_GOLPE] < 0x1000) {
      sVar1 = 0x18;
    }
    sVar1 = obj[SOM_DO_GOLPE] - sVar1;
    obj[SOM_DO_GOLPE] = sVar1;
    if (sVar1 < 0) {
      obj[SOM_DO_GOLPE] = 0;
    }
    *(undefined1 *)(obj + 7) = *(undefined1 *)(obj + SOM_DO_GOLPE);
    script_simples_salvando();
    obj[NUMERO_DO_SLOT] = obj[0x20] + obj[NUMERO_DO_SLOT];
    desenha_lado();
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

/* $08AFA */
ushort sub_08AFA(void)

{
  char cVar1;
  ushort in_D0w;
  ushort uVar2;
  short sVar3;
  uint uVar4;
  short sVar5;
  char *pcVar6;
  undefined **ppuVar7;
  short *psVar8;
  int obj;
  
  psVar8 = &ram_D600;
  uVar4 = 0;
  sVar3 = 3;
  while (((*psVar8 < 0 || (psVar8[0x40] < 0)) || (psVar8[0x80] < 0))) {
    uVar4 = (uint)(ushort)((short)uVar4 + 1);
    psVar8 = psVar8 + 0xc0;
    sVar3 = sVar3 + -1;
    if (sVar3 == -1) {
      return in_D0w;
    }
  }
  sVar3 = 2;
  ppuVar7 = &PTR_PTR_000090f6;
  do {
    if (sVar3 == 2) {
      uVar2 = aleatorio();
      if ((uVar2 & 7) != 0) {
        return uVar2 & 7;
      }
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    pcVar6 = (char *)((int)ppuVar7 + 5);
    ppuVar7 = (undefined **)((int)ppuVar7 + 6);
    cVar1 = *pcVar6;
    *(undefined1 *)(psVar8 + 0x3e) = 0x20;
    *(undefined1 *)(psVar8 + 7) = *(undefined1 *)(psVar8 + 0x3e);
    *(char *)(psVar8 + 0x3e) = cVar1 * '\x04' + *(char *)(psVar8 + 0x3e);
    *(undefined1 *)((int)psVar8 + 0x7d) = *(undefined1 *)(obj + 0xe);
    sVar5 = *(short *)(obj + Y);
    sub_07C42(*(short *)(obj + Z) + 2);
    sub_0799A();
    psVar8[0x2c] = 0;
    *(undefined1 *)(psVar8 + 6) = 0x20;
    if ((short)(sVar5 + -0x44) < 0) {
      psVar8[0x2c] = 0x80;
      *(code **)(psVar8 + 1) = magia_terra_pedra_b;
      *(undefined1 *)(psVar8 + 6) = 0;
    }
    sVar5 = (psVar8[0x32] - psVar8[0x16]) * 8;
    psVar8[0x20] = sVar5;
    if (-1 < sVar5) {
      *(byte *)(psVar8 + 6) = *(byte *)(psVar8 + 6) | 0x80;
    }
    sVar5 = (short)CONCAT31((int3)(uVar4 >> 8),cVar1);
    psVar8[0x2c] = sVar5 * 4 + psVar8[0x2c];
    psVar8[0x2c] = sVar5 * 8 + psVar8[0x2c];
    psVar8 = psVar8 + 0x40;
    uVar4 = (uint)(ushort)(sVar5 + 1);
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  return sVar5 * 8;
}

/* $08C04  Manipulador de objeto. */
void magia_terra_pedra_a(void)

{
  byte bVar1;
  byte *obj;
  char cVar2;
  bool bVar3;
  char cVar4;
  
  cVar2 = *(short *)(obj + 0x6e) < 0;
  bVar3 = *(short *)(obj + 0x6e) == 0;
  cVar4 = '\0';
  sub_0796C();
  if (cVar4 == cVar2) {
    if (!bVar3 && cVar4 == cVar2) goto LAB_00008718;
    *(short *)(obj + Z_BASE) = *(short *)(obj + Z_BASE) + 1;
    if (((*obj & 8) != 0) ||
       (bVar1 = obj[ESTADO], obj[ESTADO] = bVar1 | 0x80, (bVar1 & 0x80) == 0)) {
      if (obj[0xe] != 0) {
        if (obj[PALETA] == 0x41) {
          obj[0xe] = obj[0xe] - 2;
        }
        else {
          bVar1 = obj[0x7c];
          if ((char)obj[0x7d] < (char)bVar1) {
            bVar1 = bVar1 - 1;
            obj[0x7c] = bVar1;
            if (0x1f < bVar1) {
              bVar1 = 0x1f;
            }
          }
          obj[0xe] = bVar1;
          script_simples_salvando();
        }
        *(short *)(obj + Y) = ram_D478 + *(short *)(obj + Y);
        desenha_centro();
        return;
      }
      goto LAB_00008718;
    }
  }
  if (obj == (byte *)&ram_D400) {
    magia_em_curso = 0;
  }
  obj[FLAGS] = 0;
  obj[1] = 0;
  libera_paleta();
LAB_00008718:
  oculta_sprite();
  return;
}

/* $08C16  Manipulador de objeto. */
void magia_terra_pedra_b(void)

{
  byte bVar1;
  byte *obj;
  char cVar2;
  bool bVar3;
  char cVar4;
  
  cVar2 = *(short *)(obj + CAIXA) < 0;
  bVar3 = *(short *)(obj + CAIXA) == 0;
  cVar4 = '\0';
  sub_0796C();
  if (cVar4 == cVar2) {
    if (!bVar3 && cVar4 == cVar2) goto LAB_00008718;
    *(short *)(obj + Z_BASE) = *(short *)(obj + Z_BASE) + 1;
    if (((*obj & 8) != 0) ||
       (bVar1 = obj[ESTADO], obj[ESTADO] = bVar1 | 0x80, (bVar1 & 0x80) == 0)) {
      if (obj[0xe] != 0) {
        if (obj[PALETA] == 0x41) {
          obj[0xe] = obj[0xe] - 2;
        }
        else {
          bVar1 = obj[0x7c];
          if ((char)obj[0x7d] < (char)bVar1) {
            bVar1 = bVar1 - 1;
            obj[0x7c] = bVar1;
            if (0x1f < bVar1) {
              bVar1 = 0x1f;
            }
          }
          obj[0xe] = bVar1;
          script_simples_salvando();
        }
        *(short *)(obj + Y) = ram_D478 + *(short *)(obj + Y);
        desenha_centro();
        return;
      }
      goto LAB_00008718;
    }
  }
  if (obj == (byte *)&ram_D400) {
    magia_em_curso = 0;
  }
  obj[FLAGS] = 0;
  obj[1] = 0;
  libera_paleta();
LAB_00008718:
  oculta_sprite();
  return;
}

/* $08C90 */
void sub_08C90(void)

{
  byte bVar1;
  undefined2 *obj;
  
  *(byte *)(obj + 0x11) = *(byte *)(obj + 0x11) | 0x20;
  bVar1 = *(byte *)(obj + 0x11);
  *(byte *)(obj + 0x11) = bVar1 | 0x10;
  if ((bVar1 & 0x10) == 0) {
    *(undefined ***)(obj + Z) = &PTR_DAT_0000917e;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  }
  else if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x01')) {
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

/* $08CCE  Manipulador de objeto. */
void magia_fogo_parede_de_chamas(void)

{
  short sVar1;
  short sVar2;
  byte extraout_D1b;
  byte extraout_D1b_00;
  undefined2 uVar3;
  ushort uVar4;
  byte bVar5;
  byte *obj;
  undefined1 uVar6;
  bool bVar7;
  
  *(short *)(obj + 0x7e) = *(short *)(obj + 0x7e) + 1;
  uVar6 = *(ushort *)(obj + 0x7e) < 0x96;
  if ((bool)uVar6) {
    restaura_posicao();
    if ((obj[ESTADO] & 0x20) == 0) {
      if ((obj[ESTADO] & 0x80) == 0) {
        sub_08E56();
        if (!(bool)uVar6) {
          bVar5 = obj[COLISAO] & 0xcc;
          if ((bVar5 != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_00008d28;
          goto LAB_00008d5a;
        }
LAB_00008d88:
        bVar5 = obj[ESTADO];
        obj[ESTADO] = bVar5 | 0x40;
        if ((bVar5 & 0x40) == 0) {
          obj[VEL_X] = 1;
          obj[0x41] = 0x80;
          obj[ACEL_X] = 0;
          obj[0x43] = 0xc;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          uVar6 = 0;
          if ((obj[ESTADO] & 8) != 0) {
            *(short *)(obj + VEL_X) = -*(short *)(obj + VEL_X);
            sVar1 = -*(short *)(obj + ALVO_VEL_X);
            *(short *)(obj + ALVO_VEL_X) = sVar1;
            uVar6 = sVar1 != 0;
          }
        }
      }
      else {
        bVar5 = obj[COLISAO] & 0xdc;
        if (bVar5 == 0) {
          obj[ESTADO] = obj[ESTADO] & 0x7f;
          obj[0x4e] = 0;
          obj[0x4f] = 0x40;
          obj[VEL_Y] = 0;
          obj[0x4d] = 0;
        }
        else {
LAB_00008d28:
          if ((bVar5 & 0xc0) != 0) {
            if ((bVar5 & 0x40) == 0) {
              sub_07A6A();
              bVar5 = extraout_D1b_00;
            }
            else {
              sub_07A50();
              bVar5 = extraout_D1b;
            }
            if (10 < bVar5) goto sub_08C90;
          }
          obj[ESTADO] = obj[ESTADO] | 0x80;
          obj[0x4e] = 0;
          obj[0x4f] = 0;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
        }
LAB_00008d5a:
        sVar1 = sub_07A7E();
        sVar2 = sub_07AA4();
        uVar4 = sVar2 - sVar1;
        bVar5 = obj[ESTADO] & 7;
        while (bVar7 = bVar5 != 0, bVar5 = bVar5 - 1, bVar7) {
          sVar1 = uVar4 / 5 + sVar1;
        }
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        uVar3 = 0x300;
        uVar6 = (ushort)(sVar1 + 0x1000U) < *(ushort *)(obj + Z);
        uVar4 = (sVar1 + 0x1000U) - *(ushort *)(obj + Z);
        if (uVar4 == 0) goto LAB_00008d88;
        if ((bool)uVar6) {
          uVar3 = 0xfd00;
          uVar4 = -uVar4;
        }
        if (uVar4 < 2) {
          *(ushort *)(obj + Z) = *(short *)(obj + Z) + uVar4;
          uVar6 = 0;
          goto LAB_00008d88;
        }
        *(undefined2 *)(obj + VEL_Z) = uVar3;
        uVar6 = 0;
      }
      if (((obj[ESTADO] & 0x40) != 0) && (uVar6 = 0, *(short *)(obj + VEL_X) == 0)) {
        obj[VEL_X] = 1;
        obj[0x41] = 0;
        uVar6 = 0;
        if ((obj[ESTADO] & 8) != 0) {
          sVar1 = -*(short *)(obj + VEL_X);
          *(short *)(obj + VEL_X) = sVar1;
          uVar6 = sVar1 != 0;
        }
      }
      sub_045BE();
      integra_posicao();
      sub_08E56();
      if ((bool)uVar6) {
        obj[Y] = 0x13;
        obj[0x19] = 0x20;
        obj[Y_BASE] = 0x13;
        obj[0x35] = 0x20;
        obj[0x20] = 0x13;
        obj[0x21] = 0x20;
        obj[ALTURA_DO_CHAO] = 0x13;
        obj[0x55] = 0x20;
      }
      else {
        colisao_cenario();
      }
      script_simples_salvando();
      bVar7 = false;
      sub_07A20();
      if ((!bVar7) || ((*obj & 8) != 0)) {
        bVar5 = obj[0xe];
        obj[0xe] = bVar5 - 1;
        if (bVar5 == 0) {
          obj[0xe] = 0;
        }
        desenha_base_centro();
        return;
      }
      goto LAB_00008718;
    }
sub_08C90:
    obj[ESTADO] = obj[ESTADO] | 0x20;
    bVar5 = obj[ESTADO];
    obj[ESTADO] = bVar5 | 0x10;
    if ((bVar5 & 0x10) == 0) {
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000917e;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
LAB_00008cc2:
      script_simples_salvando();
      desenha_base_centro();
      return;
    }
    if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 1)) goto LAB_00008cc2;
  }
  if (obj == (byte *)&ram_D400) {
    magia_em_curso = 0;
  }
  obj[FLAGS] = 0;
  obj[1] = 0;
  libera_paleta();
LAB_00008718:
  oculta_sprite();
  return;
}

/* $08E56 */
void sub_08E56(void)

{
  ushort uVar1;
  int obj;
  
  uVar1 = ram_ED3C + (*(short *)(obj + X) - camera_x);
  if ((0x329f < uVar1) && (uVar1 < 0x3310)) {
    return;
  }
  return;
}

/* $08E5E */
void sub_08E5E(void)

{
  short in_D1w;
  
  if ((0x329f < (ushort)(ram_ED3C + in_D1w)) && ((ushort)(ram_ED3C + in_D1w) < 0x3310)) {
    return;
  }
  return;
}

/* $08E7A  Manipulador de objeto. */
void magia_dragao_mandibula(void)

{
  byte bVar1;
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if (0x149 < (ushort)obj[VARIANTE]) {
    if (obj == &ram_D400) {
      magia_em_curso = 0;
    }
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  restaura_posicao();
  if (obj[VARIANTE] == 0x122) {
    *(byte *)(obj + 0x11) = *(byte *)(obj + 0x11) | 0x20;
    obj[0x27] = 0x40;
    obj[SCRIPT] = 0xf800;
  }
  else {
    if (obj[TEMPORIZADOR] == 0) {
      bVar1 = *(byte *)(obj + 0x11);
      *(byte *)(obj + 0x11) = bVar1 | 0x80;
      if ((bVar1 & 0x80) != 0) goto LAB_00008ee0;
      obj[0x27] = 8;
      obj[SCRIPT] = 0xff60;
    }
    if (obj[TEMPORIZADOR] == -0xa0) {
      obj[SCRIPT] = 0;
      *(byte *)(obj + 0x11) = *(byte *)(obj + 0x11) | 0x40;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
  }
LAB_00008ee0:
  acelera_x();
  sub_045EC();
  integra_posicao();
  script_simples_salvando();
  desenha_base_centro();
  return;
}

/* $08EF6  Manipulador de objeto. */
void magia_dragao_cabeca(void)

{
  undefined2 *obj;
  
  obj[VARIANTE] = obj[VARIANTE] + 1;
  if ((ushort)obj[VARIANTE] < 0x14a) {
    obj[NUMERO_DO_SLOT] = ram_D42C;
    obj[10] = ram_D430;
    obj[DIRECAO_B7_COSTAS_B4] = ram_D434;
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

/* $08F1C  Manipulador de objeto. */
void magia_dragao_sopro(void)

{
  byte bVar1;
  undefined2 *obj;
  
  if ((ram_D422 & 0x40) == 0) {
    return;
  }
  obj[NUMERO_DO_SLOT] = ram_D42C;
  obj[10] = ram_D430;
  obj[DIRECAO_B7_COSTAS_B4] = ram_D434;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x01')) {
    if ((ram_D422 & 0x20) == 0) {
      obj[PASSO_DO_SCRIPT] = obj[PASSO_DO_SCRIPT] + 1;
      if (obj[PASSO_DO_SCRIPT] != 2) goto LAB_00008f7c;
    }
    else {
      bVar1 = *(byte *)(obj + PASSO_DO_SCRIPT);
      *(byte *)(obj + PASSO_DO_SCRIPT) = bVar1 | 0x80;
      if ((bVar1 & 0x80) != 0) {
        if (obj == &ram_D400) {
          magia_em_curso = 0;
        }
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
    }
    *(int *)(obj + Z) =
         (int)*(short *)(*(int *)(obj + Z) + -2) + *(int *)(obj + Z) + -2;
  }
LAB_00008f7c:
  script_simples_salvando();
  desenha_base_centro();
  return;
}
