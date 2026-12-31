/*
 * Golden Axe (Sega System 16B) - Fase 5: rei e rainha presos e entrada de Death Adder
 * Pseudo-C do Ghidra 12.1.3, ROM $0B650 a $0BD2D. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define NUMERO_DO_SLOT             0x08
#define ORDEM_DE_DESENHO           0x09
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
#define REGISTRO_DE_IA             0x38

/* $0B650  Manipulador de objeto. */
void rainha_presa(void)

{
  int obj;
  
  if (ram_ECCA != 0x12) {
    restaura_posicao();
    if ((0x14bf < camera_x) && (((byte)contador_de_quadros & 4) != 0)) {
      *(short *)(obj + Y) = *(short *)(obj + Y) + 1;
      if (ram_ECCA < 0x10) {
        if (0x12a3 < *(ushort *)(obj + Y)) {
          *(undefined2 *)(obj + Y) = 0x12a4;
        }
      }
      else if ((0x12df < *(ushort *)(obj + Y)) &&
              (*(undefined2 *)(obj + Y) = 0x12e0, ram_ED09 == '\0')) {
        ram_ECCA = ram_ECCA + 1;
      }
    }
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *(code **)(obj + MANIPULADOR) = rainha_solta_a;
  *(undefined **)(obj + SCRIPT) = &DAT_0000d070;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  restaura_posicao();
  *(short *)(obj + Y) = *(short *)(obj + Y) + 2;
  if (0x12ff < *(ushort *)(obj + Y)) {
    *(undefined2 *)(obj + Y) = 0x1300;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(code **)(obj + MANIPULADOR) = rainha_solta_b;
    *(undefined **)(obj + SCRIPT) = &DAT_0000d092;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    restaura_posicao();
    if (((byte)contador_de_quadros & 1) != 0) {
      *(short *)(obj + X) = *(short *)(obj + X) + -1;
    }
    if (0x153f < *(ushort *)(obj + X)) {
      script_simples_salvando();
      desenha_no_fundo();
      return;
    }
    *(undefined2 *)(obj + X_BASE) = 0x1540;
    *(code **)(obj + MANIPULADOR) = rainha_solta_c;
    *(undefined ***)(obj + SCRIPT) = &PTR_PTR_0000d0ac;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    restaura_posicao();
    if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
      *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
      ram_ECCA = 0;
    }
    if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x02') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
      *(undefined1 *)(obj + PALETA) = 0x5b;
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B65A  Manipulador de objeto. */
void rei_preso(void)

{
  int obj;
  
  if (ram_ECCA != 0x12) {
    restaura_posicao();
    if ((0x14bf < camera_x) && (((byte)contador_de_quadros & 4) != 0)) {
      *(short *)(obj + Y) = *(short *)(obj + Y) + 1;
      if (ram_ECCA < 0x10) {
        if (0x12a3 < *(ushort *)(obj + Y)) {
          *(undefined2 *)(obj + Y) = 0x12a4;
        }
      }
      else if ((0x12df < *(ushort *)(obj + Y)) &&
              (*(undefined2 *)(obj + Y) = 0x12e0, ram_ED09 == '\0')) {
        ram_ECCA = ram_ECCA + 1;
      }
    }
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *(code **)(obj + MANIPULADOR) = rei_solto;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000d0d0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  restaura_posicao();
  *(short *)(obj + Y) = *(short *)(obj + Y) + 2;
  if (0x12ff < *(ushort *)(obj + Y)) {
    *(undefined2 *)(obj + Y) = 0x1300;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B6D4  Manipulador de objeto. */
void rainha_solta_a(void)

{
  int obj;
  
  restaura_posicao();
  *(short *)(obj + Y) = *(short *)(obj + Y) + 2;
  if (0x12ff < *(ushort *)(obj + Y)) {
    *(undefined2 *)(obj + Y) = 0x1300;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) != '\0') || (*(char *)(obj + DURACAO_DO_PASSO) != '\x02')) {
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *(code **)(obj + MANIPULADOR) = rainha_solta_b;
  *(undefined **)(obj + SCRIPT) = &DAT_0000d092;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  restaura_posicao();
  if (((byte)contador_de_quadros & 1) != 0) {
    *(short *)(obj + X) = *(short *)(obj + X) + -1;
  }
  if (0x153f < *(ushort *)(obj + X)) {
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *(undefined2 *)(obj + X_BASE) = 0x1540;
  *(code **)(obj + MANIPULADOR) = rainha_solta_c;
  *(undefined ***)(obj + SCRIPT) = &PTR_PTR_0000d0ac;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  restaura_posicao();
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
    ram_ECCA = 0;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x02') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    *(undefined1 *)(obj + PALETA) = 0x5b;
    libera_paleta();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B720  Manipulador de objeto. */
void rainha_solta_b(void)

{
  int obj;
  
  restaura_posicao();
  if (((byte)contador_de_quadros & 1) != 0) {
    *(short *)(obj + X) = *(short *)(obj + X) + -1;
  }
  if (0x153f < *(ushort *)(obj + X)) {
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *(undefined2 *)(obj + X_BASE) = 0x1540;
  *(code **)(obj + MANIPULADOR) = rainha_solta_c;
  *(undefined ***)(obj + SCRIPT) = &PTR_PTR_0000d0ac;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  restaura_posicao();
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
    ram_ECCA = 0;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x02') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    *(undefined1 *)(obj + PALETA) = 0x5b;
    libera_paleta();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B766  Manipulador de objeto. */
void rainha_solta_c(void)

{
  int obj;
  
  restaura_posicao();
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
    ram_ECCA = 0;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x02') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    *(undefined1 *)(obj + PALETA) = 0x5b;
    libera_paleta();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B7CA  Manipulador de objeto. */
void rei_solto(void)

{
  int obj;
  
  restaura_posicao();
  *(short *)(obj + Y) = *(short *)(obj + Y) + 2;
  if (0x12ff < *(ushort *)(obj + Y)) {
    *(undefined2 *)(obj + Y) = 0x1300;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B800  Manipulador de objeto. */
void corrente_a(void)

{
  int obj;
  
  if (ram_ECCA != '\x12') {
    restaura_posicao();
    *(undefined2 *)(obj + X) = *(undefined2 *)(obj + -0x14);
    *(undefined2 *)(obj + Z) = *(undefined2 *)(obj + -0x10);
    *(undefined2 *)(obj + Y) = *(undefined2 *)(obj + -0xc);
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *(undefined **)(obj + SCRIPT) = &DAT_0000d180;
  *(code **)(obj + MANIPULADOR) = corrente_c;
  restaura_posicao();
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B830  Manipulador de objeto. */
void corrente_b(void)

{
  int obj;
  
  if (ram_ECCA != '\x12') {
    restaura_posicao();
    *(undefined2 *)(obj + X) = *(undefined2 *)(obj + -0x14);
    *(undefined2 *)(obj + Z) = *(undefined2 *)(obj + -0x10);
    *(undefined2 *)(obj + Y) = *(undefined2 *)(obj + -0xc);
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *(undefined **)(obj + SCRIPT) = &DAT_0000d18a;
  *(code **)(obj + MANIPULADOR) = corrente_c;
  restaura_posicao();
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B87A  Manipulador de objeto. */
void corrente_c(void)

{
  restaura_posicao();
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B88C */
void sub_0B88C(void)

{
  sub_0B8AA();
  sub_0B8AA();
  return;
}

/* $0B8AA */
void sub_0B8AA(void)

{
  undefined4 unaff_A4;
  undefined2 unaff_A5w;
  undefined2 *obj;
  
  obj[0x1c] = unaff_A5w;
  *(undefined1 *)(obj + 0x11) = 5;
  *obj = 0x8000;
  *(code **)(obj + 1) = corrente_d;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
  *(undefined1 *)((int)obj + 0xd) = 0;
  *(undefined1 *)((int)obj + PALETA) = 0x8d;
  *(undefined4 *)(obj + Z) = unaff_A4;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)(obj + QUADRO) = 0;
  *(undefined1 *)(obj + 7) = 0;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0B8FE  Manipulador de objeto. */
void corrente_d(void)

{
  int iVar1;
  int obj;
  
  restaura_posicao();
  iVar1 = (int)*(short *)(obj + REGISTRO_DE_IA);
  *(undefined2 *)(obj + X) = *(undefined2 *)(iVar1 + 0x2c);
  *(undefined2 *)(obj + Z) = *(undefined2 *)(iVar1 + 0x30);
  *(undefined2 *)(obj + Y) = *(undefined2 *)(iVar1 + 0x34);
  *(short *)(obj + Y) =
       *(short *)(obj + Y) + (ushort)*(byte *)(obj + ESTADO) * -10;
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0B934 */
void sub_0B934(void)

{
  short sVar1;
  undefined2 *obj;
  
  if (-1 < ram_ECCA) {
    *obj = 0x8000;
    *(code **)(obj + 1) = serpente;
    *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
    *(undefined1 *)((int)obj + 0xd) = 0;
    *(undefined1 *)((int)obj + PALETA) = 0x90;
    obj[0x1a] = 0x12f8;
    sVar1 = (*(byte *)(obj + 4) & 7) << 3;
    obj[0x16] = *(undefined2 *)(&DAT_0000d21c + sVar1);
    obj[Y] = *(undefined2 *)(&DAT_0000d21e + sVar1);
    *(undefined ***)(obj + Z) = &PTR_DAT_0000d1d4;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)(obj + 4) & 3;
    *(undefined1 *)(obj + 0x12) = 1;
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  return;
}

/* $0B9AE  Manipulador de objeto. */
void serpente(void)

{
  short sVar2;
  int iVar1;
  int iVar3;
  undefined2 *obj;
  
  restaura_posicao();
  if (0x100e < (ushort)obj[10]) {
    sVar2 = (*(byte *)(obj + 4) & 7) << 3;
    iVar1 = (int)*(short *)(&DAT_0000d218 + sVar2) << 8;
    iVar3 = (int)*(short *)(&DAT_0000d21a + sVar2) << 8;
    if (ram_ECCA == '\x02') {
      iVar1 = (int)*(short *)(&DAT_0000d218 + sVar2) << 0xb;
      iVar3 = (int)*(short *)(&DAT_0000d21a + sVar2) << 0xb;
      *(undefined ***)(obj + Z) = &PTR_DAT_0000d1f6;
    }
    *(int *)(obj + NUMERO_DO_SLOT) = iVar1 + *(int *)(obj + NUMERO_DO_SLOT);
    *(int *)(obj + 10) = iVar3 + *(int *)(obj + 10);
    *(undefined1 *)(obj + QUADRO) = 0;
    if (iVar1 < 0) {
      *(undefined1 *)(obj + QUADRO) = 0x80;
    }
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
  *obj = 0;
  libera_paleta();
  sub_0443C();
  return;
}

/* $0BA10  Manipulador de objeto. */
void pilha_de_corpos_a(void)

{
  restaura_posicao();
  if (ram_ECCA != '\x04') {
    script_simples_salvando();
    desenha_no_fundo();
    return;
  }
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0BAB2  Manipulador de objeto. */
void pilha_de_corpos_b(void)

{
  undefined2 *obj;
  
  *obj = 0;
  libera_paleta();
  sub_0443C();
  return;
}

/* $0BAC2  Manipulador de objeto. */
void pilha_de_corpos_serpentes(void)

{
  restaura_posicao();
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0BAD4  Manipulador de objeto. */
void pilha_de_corpos_pedacos(void)

{
  short sVar1;
  undefined2 uVar2;
  byte bVar3;
  short sVar4;
  undefined2 *obj;
  
  obj[0x13] = obj[0x13] + 1;
  if ((ushort)obj[0x13] < 0x78) {
    sVar4 = (*(byte *)(obj + 4) & 7) << 3;
    obj[3] = *(undefined2 *)(&DAT_0000d268 + sVar4);
    sVar1 = *(short *)(&DAT_0000d26c + sVar4);
    uVar2 = *(undefined2 *)(&DAT_0000d26e + sVar4);
    *(int *)(obj + NUMERO_DO_SLOT) = *(short *)(&DAT_0000d26a + sVar4) * 0x100 + *(int *)(obj + NUMERO_DO_SLOT);
    *(int *)(obj + DIRECAO_B7_COSTAS_B4) = sVar1 * 0x100 + *(int *)(obj + DIRECAO_B7_COSTAS_B4);
    bVar3 = *(byte *)(obj + 7);
    *(byte *)(obj + 7) = bVar3 - (byte)uVar2;
    if (bVar3 < (byte)uVar2) {
      *(undefined1 *)(obj + 7) = 0;
    }
    *(uint *)(obj + DIRECAO_B7_COSTAS_B4) = (uint)(ushort)obj[0x13] * 0x1000 + *(int *)(obj + DIRECAO_B7_COSTAS_B4);
    desenha_no_fundo();
    return;
  }
  *obj = 0;
  libera_paleta();
  sub_0443C();
  return;
}

/* $0BB28  Manipulador de objeto. */
void death_adder_surgindo_a(void)

{
  char cVar1;
  short sVar2;
  int obj;
  
  if ((ram_ECCA < '\0') && (0x1324 < camera_x)) {
    ram_ECCA = '\x01';
    inimigos_vivos = inimigos_vivos + 1;
  }
  restaura_posicao();
  if ((0x14bf < camera_x) &&
     (sVar2 = *(short *)(obj + TEMPORIZADOR) + -1, *(short *)(obj + TEMPORIZADOR) = sVar2, sVar2 == 0)) {
    ram_ECCA = 2;
    *(code **)(obj + MANIPULADOR) = death_adder_surgindo_b;
    *(undefined **)(obj + SCRIPT) = &DAT_0000d106;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + 0x25) = 0;
    *(undefined1 *)(obj + TEMPORIZADOR) = 0x48;
    *(undefined1 *)(obj + 0x27) = 0x3c;
    restaura_posicao();
    script_simples_salvando();
    if (*(char *)(obj + 0x27) == '\0') {
      if (((contador_de_quadros & 1) == 0) &&
         (*(char *)(obj + 0x25) = *(char *)(obj + 0x25) + '\x01',
         0x27 < *(byte *)(obj + 0x25))) {
        *(undefined1 *)(obj + 0x25) = 0x28;
        cVar1 = *(char *)(obj + TEMPORIZADOR) + -1;
        *(char *)(obj + TEMPORIZADOR) = cVar1;
        if (cVar1 == '\0') {
          *(code **)(obj + MANIPULADOR) = death_adder_surgindo_c;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000d120;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          restaura_posicao();
          if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
            *(undefined **)(obj + SCRIPT) = &DAT_0000d15a;
            ram_ECCA = 4;
            *(code **)(obj + MANIPULADOR) = death_adder_surgindo_d;
            *(undefined2 *)(obj + TEMPORIZADOR) = 0x78;
            *(undefined1 *)(obj + REGISTRO_DE_IA) = *(undefined1 *)(obj + 10);
            *(undefined1 *)(obj + 0x3a) = *(undefined1 *)(obj + 10);
            *(undefined1 *)(obj + PALETA) = 0xe;
                    /* WARNING: Subroutine does not return */
            aloca_paleta();
          }
          script_simples_salvando();
          desenha_no_fundo();
          return;
        }
      }
    }
    else {
      *(char *)(obj + 0x27) = *(char *)(obj + 0x27) + -1;
    }
    *(short *)(obj + Y) = *(short *)(obj + Y) - (*(byte *)(obj + 0x25) & 7);
    *(short *)(obj + QUADRO) = *(short *)(obj + QUADRO) - ((*(byte *)(obj + 0x25) & 0x38) >> 3)
    ;
    desenha_no_fundo();
    return;
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0BB90  Manipulador de objeto. */
void death_adder_surgindo_b(void)

{
  char cVar1;
  int obj;
  
  restaura_posicao();
  script_simples_salvando();
  if (*(char *)(obj + 0x27) == '\0') {
    if (((contador_de_quadros & 1) == 0) &&
       (*(char *)(obj + 0x25) = *(char *)(obj + 0x25) + '\x01',
       0x27 < *(byte *)(obj + 0x25))) {
      *(undefined1 *)(obj + 0x25) = 0x28;
      cVar1 = *(char *)(obj + TEMPORIZADOR) + -1;
      *(char *)(obj + TEMPORIZADOR) = cVar1;
      if (cVar1 == '\0') {
        *(code **)(obj + MANIPULADOR) = death_adder_surgindo_c;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000d120;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        restaura_posicao();
        if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
          *(undefined **)(obj + SCRIPT) = &DAT_0000d15a;
          ram_ECCA = 4;
          *(code **)(obj + MANIPULADOR) = death_adder_surgindo_d;
          *(undefined2 *)(obj + TEMPORIZADOR) = 0x78;
          *(undefined1 *)(obj + REGISTRO_DE_IA) = *(undefined1 *)(obj + 10);
          *(undefined1 *)(obj + 0x3a) = *(undefined1 *)(obj + 10);
          *(undefined1 *)(obj + PALETA) = 0xe;
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
        script_simples_salvando();
        desenha_no_fundo();
        return;
      }
    }
  }
  else {
    *(char *)(obj + 0x27) = *(char *)(obj + 0x27) + -1;
  }
  *(short *)(obj + Y) = *(short *)(obj + Y) - (*(byte *)(obj + 0x25) & 7);
  *(short *)(obj + QUADRO) = *(short *)(obj + QUADRO) - ((*(byte *)(obj + 0x25) & 0x38) >> 3);
  desenha_no_fundo();
  return;
}

/* $0BC02  Manipulador de objeto. */
void death_adder_surgindo_c(void)

{
  int obj;
  
  restaura_posicao();
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined **)(obj + SCRIPT) = &DAT_0000d15a;
    ram_ECCA = 4;
    *(code **)(obj + MANIPULADOR) = death_adder_surgindo_d;
    *(undefined2 *)(obj + TEMPORIZADOR) = 0x78;
    *(undefined1 *)(obj + REGISTRO_DE_IA) = *(undefined1 *)(obj + 10);
    *(undefined1 *)(obj + 0x3a) = *(undefined1 *)(obj + 10);
    *(undefined1 *)(obj + PALETA) = 0xe;
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0BC6E  Manipulador de objeto. */
void death_adder_surgindo_d(void)

{
  short sVar1;
  int obj;
  
  restaura_posicao();
  sVar1 = *(short *)(obj + TEMPORIZADOR);
  *(short *)(obj + TEMPORIZADOR) = sVar1 + -1;
  if (sVar1 == 0) {
    ram_ECCA = 6;
    pilha_de_corpos_b();
    sub_0B88C();
    cria_death_adder();
    return;
  }
  *(undefined1 *)(obj + 10) =
       *(undefined1 *)(obj + 0x38 + (int)(short)(*(ushort *)(obj + TEMPORIZADOR) >> 1 & 3));
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    *(undefined1 *)(obj + PALETA) = 0x50;
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $0BCCA  Manipulador de objeto. */
void machado_de_death_adder(void)

{
  undefined2 *obj;
  
  *(undefined1 *)(obj + 5) = *(undefined1 *)((int)obj + 0x25);
  restaura_posicao();
  if ((ram_ECCA != '\x03') && (*(char *)((int)obj + 1) != '\x01')) {
    if ((ram_ECCA == '\x04') && ((*(byte *)((int)obj + -0x19) & 2) != 0)) {
      *(undefined1 *)(obj + 5) = *(undefined1 *)(obj + -0x1b);
    }
    if (ram_ECCA != '\x06') {
      script_simples_salvando();
      desenha_no_fundo();
      return;
    }
  }
  *obj = 0;
  libera_paleta();
  sub_0443C();
  return;
}
