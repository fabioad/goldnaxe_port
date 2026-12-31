/*
 * Golden Axe (Sega System 16B) - Decoracao animada: olhos, penas, nuvens e mar
 * Pseudo-C do Ghidra 12.1.3, ROM $0B098 a $0B64F. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define QUADRO                     0x06
#define NUMERO_DO_SLOT             0x08
#define ORDEM_DE_DESENHO           0x09
#define PALETA                     0x0B
#define DIRECAO_B7_COSTAS_B4       0x0C
#define FASE_DE_DECISAO            0x0F
#define Z                          0x14
#define Y                          0x18
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define REGISTRO_DE_IA             0x38

/* $0B098  Manipulador de objeto. */
void olho_ou_pedra_do_cenario(void)

{
  ushort uVar1;
  int obj;
  
  if ((0x125f < camera_x) && (fase == '\x03')) {
    sub_0B0E2();
  }
  restaura_posicao();
  if (((fase == '\x04') && (*(char *)(obj + PASSO_DO_SCRIPT) == '\0')) &&
     (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    uVar1 = aleatorio();
    if ((uVar1 & 0x3f) != 0) {
      *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
    }
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B0E2 */
void sub_0B0E2(void)

{
  ushort uVar1;
  int obj;
  
  if ((0x12ff < camera_x) &&
     (*(short *)(obj + 0x3a) = *(short *)(obj + 0x3a) + 1,
     0x77 < *(ushort *)(obj + 0x3a))) {
    if (0x30b < *(ushort *)(obj + 0x3a)) {
      *(short *)(obj + 0x3a) = *(short *)(obj + 0x3a) + -1;
      if ((0x13bf < camera_x) &&
         (*(short *)(obj + REGISTRO_DE_IA) = *(short *)(obj + REGISTRO_DE_IA) + 1,
         0x59 < *(ushort *)(obj + REGISTRO_DE_IA))) {
        if (*(ushort *)(obj + REGISTRO_DE_IA) < 0x5dc) {
          uVar1 = aleatorio();
          if ((uVar1 & 0xf) == 0) {
            sub_0B1D2();
            return;
          }
        }
        else {
          *(short *)(obj + REGISTRO_DE_IA) = *(short *)(obj + REGISTRO_DE_IA) + -1;
        }
      }
      return;
    }
    if ((*(ushort *)(obj + 0x3a) & 7) == 0) {
      sub_0B156();
    }
  }
  return;
}

/* $0B156 */
void sub_0B156(void)

{
  ushort uVar1;
  short sVar2;
  short *obj;
  
  sVar2 = 0xf;
  do {
    if (-1 < *obj) {
      *obj = -0x8000;
      *(code **)(obj + 1) = pena_caindo;
      *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
      *(undefined1 *)((int)obj + 0xd) = 3;
      *(undefined **)(obj + Z) = &DAT_0000cc60;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PALETA) = 0x6e;
      obj[0x16] = camera_x + 0x180;
      obj[Y] = 0x10a0;
      uVar1 = aleatorio();
      obj[0x1a] = (uVar1 & 0xff) + 0x11c0;
      if ((*(byte *)(obj + 4) & 1) != 0) {
        *(undefined1 *)(obj + QUADRO) = 0x20;
      }
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    obj = obj + 0x20;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  return;
}

/* $0B1D2 */
void sub_0B1D2(void)

{
  ushort uVar1;
  byte extraout_D1b;
  short sVar2;
  undefined *puVar3;
  short *obj;
  
  sVar2 = 7;
  do {
    if (-1 < *obj) {
      *obj = -0x8000;
      *(code **)(obj + 1) = nuvem_rosa;
      *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
      *(undefined1 *)((int)obj + 0xd) = 3;
      puVar3 = &DAT_0000cc6a;
      if ((*(byte *)(obj + 4) & 1) != 0) {
        puVar3 = &DAT_0000cc74;
      }
      *(undefined **)(obj + Z) = puVar3;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PALETA) = 0x76;
      obj[0x16] = camera_x + 0x180;
      obj[Y] = 0x10a0;
      uVar1 = aleatorio();
      obj[0x1a] = (uVar1 & 0xff) + 0x1180;
      *(byte *)(obj + 7) = extraout_D1b & 0x1f;
      *(undefined1 *)(obj + QUADRO) = 0;
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    obj = obj + 0x20;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  return;
}

/* $0B258  Manipulador de objeto. */
void pena_caindo(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if ((ushort)obj[NUMERO_DO_SLOT] <= (ushort)(camera_x - 0x20U)) {
    *obj = 0;
    libera_paleta();
    return;
  }
  *(int *)(obj + NUMERO_DO_SLOT) = *(int *)(obj + NUMERO_DO_SLOT) + -0xc0000;
  *(int *)(obj + DIRECAO_B7_COSTAS_B4) = *(int *)(obj + DIRECAO_B7_COSTAS_B4) + 0x30000;
  script_simples_salvando();
  if (ram_ED48 != 0) {
    obj[DIRECAO_B7_COSTAS_B4] = ram_D478 + obj[DIRECAO_B7_COSTAS_B4];
  }
  desenha_no_fundo();
  return;
}

/* $0B284  Manipulador de objeto. */
void nuvem_rosa(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if ((ushort)obj[NUMERO_DO_SLOT] <= (ushort)(camera_x - 0x30U)) {
    *obj = 0;
    libera_paleta();
    return;
  }
  *(int *)(obj + NUMERO_DO_SLOT) = *(int *)(obj + NUMERO_DO_SLOT) + -0x90000;
  *(int *)(obj + DIRECAO_B7_COSTAS_B4) = *(int *)(obj + DIRECAO_B7_COSTAS_B4) + 0x22000;
  script_simples_salvando();
  if (ram_ED48 != 0) {
    obj[DIRECAO_B7_COSTAS_B4] = ram_D478 + obj[DIRECAO_B7_COSTAS_B4];
  }
  desenha_no_fundo();
  return;
}

/* $0B2D0 */
void sub_0B2D0(void)

{
  objetos_pequenos = 0x8000;
  ram_E102 = mar;
  ram_E109 = 2;
  ram_E10B = 0x21;
  ram_E122 = 0;
  ram_E130 = 0x1100;
  ram_E134 = 0x13d0;
  ram_E128 = &DAT_0000ce4e;
  ram_E123 = 0;
  ram_E124 = 1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta(0xf);
}

/* $0B32E  Manipulador de objeto. */
void mar(void)

{
  ushort uVar1;
  undefined2 *obj;
  
  uVar1 = restaura_posicao();
  if (0x25df < ram_ED3C) {
    ram_ED48 = 0;
    *obj = 0;
    libera_paleta();
    return;
  }
  if (0x134f < camera_x) {
    if (ram_ED09 == '\0') {
      *(char *)((int)obj + FASE_DE_DECISAO) = *(char *)((int)obj + FASE_DE_DECISAO) + '\x01';
      uVar1 = (*(byte *)((int)obj + FASE_DE_DECISAO) & 0x7f) >> 3;
      if ((uVar1 & 8) != 0) {
        uVar1 = 0x10 - uVar1;
      }
      if (magia_em_curso == '\0') {
        ram_ED48 = uVar1;
      }
    }
    *(undefined ***)(obj + Z) = &PTR_PTR_0000ce58;
    obj[NUMERO_DO_SLOT] = (ushort)*(byte *)(obj + 0x11) * 0x38 + 0x1358;
    uVar1 = *(byte *)(obj + 0x1c) + 2;
    if (0x37 < uVar1) {
      uVar1 = *(byte *)(obj + 0x1c) - 0x36;
    }
    *(char *)(obj + 0x1c) = (char)uVar1;
    obj[NUMERO_DO_SLOT] = obj[NUMERO_DO_SLOT] - uVar1;
    uVar1 = obj[DIRECAO_B7_COSTAS_B4];
    if (uVar1 < 0x13a1) {
      uVar1 = 0x13a0;
    }
    else if ((contador_de_quadros & 7) == 0) {
      uVar1 = uVar1 - 1;
    }
  }
  obj[DIRECAO_B7_COSTAS_B4] = uVar1;
  script_simples_salvando();
  obj[DIRECAO_B7_COSTAS_B4] = ram_ED48 * 2 + obj[DIRECAO_B7_COSTAS_B4];
  desenha_no_fundo();
  return;
}
