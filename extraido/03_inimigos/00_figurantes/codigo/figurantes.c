/*
 * Golden Axe (Sega System 16B) - Figurantes: aldeoes em fuga, guerreiro moribundo e soldados da abertura da fase 1
 * Pseudo-C do Ghidra 12.1.3, ROM $099C0 a $0A667. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define QUADRO                     0x06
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
#define ACEL_X                     0x42
#define ALVO_VEL_X                 0x44
#define ACEL_Z                     0x48
#define ALVO_VEL_Z                 0x4A
#define ALTURA_DO_CHAO             0x54
#define ENERGIA                    0x70
#define PARAMETRO_DE_APARICAO      0x74
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B
#define OBJETO_ACOPLADO            0x80

/* $099C0 */
void cria_objeto_099C0(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $099C8 */
void cria_objeto_099C8(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x4d;
  *(undefined **)(obj + SCRIPT) = &DAT_00009fe8;
  *(code **)(obj + MANIPULADOR) = aldeao_correndo;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(short *)(obj + TEMPORIZADOR) = (short)*(char *)(obj + PARAMETRO_DE_APARICAO);
  *(ushort *)(obj + ACEL_X) = (ushort)*(byte *)(obj + 0x75) << 4;
  *(undefined2 *)(obj + ACEL_Z) = 0x80;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $099DA */
void cria_objeto_099DA(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x4e;
  *(undefined **)(obj + SCRIPT) = &DAT_0000a04a;
  *(code **)(obj + MANIPULADOR) = aldeao_correndo;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(short *)(obj + TEMPORIZADOR) = (short)*(char *)(obj + PARAMETRO_DE_APARICAO);
  *(ushort *)(obj + ACEL_X) = (ushort)*(byte *)(obj + 0x75) << 4;
  *(undefined2 *)(obj + ACEL_Z) = 0x80;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $099EC */
void cria_objeto_099EC(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x4b;
  *(undefined **)(obj + SCRIPT) = &DAT_0000a0ac;
  *(code **)(obj + MANIPULADOR) = aldeao_correndo;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(short *)(obj + TEMPORIZADOR) = (short)*(char *)(obj + PARAMETRO_DE_APARICAO);
  *(ushort *)(obj + ACEL_X) = (ushort)*(byte *)(obj + 0x75) << 4;
  *(undefined2 *)(obj + ACEL_Z) = 0x80;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $099FE */
void cria_objeto_099FE(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x4c;
  *(undefined **)(obj + SCRIPT) = &DAT_0000a10e;
  *(code **)(obj + MANIPULADOR) = aldeao_correndo;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(short *)(obj + TEMPORIZADOR) = (short)*(char *)(obj + PARAMETRO_DE_APARICAO);
  *(ushort *)(obj + ACEL_X) = (ushort)*(byte *)(obj + 0x75) << 4;
  *(undefined2 *)(obj + ACEL_Z) = 0x80;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $09A5A */
void cria_objeto_09A5A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x4b;
  *(undefined **)(obj + SCRIPT) = &DAT_0000a342;
  *(code **)(obj + MANIPULADOR) = aldeao_sentado;
  *(undefined1 *)(obj + ESTADO) = 0;
  *(short *)(obj + Z) = *(short *)(obj + Z) + -1;
  (&ram_ECA8)[(short)(*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 7)] = 0xff;
  *(undefined1 *)(obj + 0x25) = 0x52;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(short *)(obj + TEMPORIZADOR) = (short)*(char *)(obj + PARAMETRO_DE_APARICAO);
  *(ushort *)(obj + ACEL_X) = (ushort)*(byte *)(obj + 0x75) << 4;
  *(undefined2 *)(obj + ACEL_Z) = 0x80;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $09A9A */
void cria_objeto_09A9A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x4c;
  *(undefined **)(obj + SCRIPT) = &DAT_0000a35c;
  *(code **)(obj + MANIPULADOR) = aldeao_sentado;
  *(undefined1 *)(obj + ESTADO) = 1;
  *(short *)(obj + Z) = *(short *)(obj + Z) + 1;
  (&ram_ECA8)[(short)(*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 7)] = 0xff;
  *(undefined1 *)(obj + 0x25) = 0x50;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(short *)(obj + TEMPORIZADOR) = (short)*(char *)(obj + PARAMETRO_DE_APARICAO);
  *(ushort *)(obj + ACEL_X) = (ushort)*(byte *)(obj + 0x75) << 4;
  *(undefined2 *)(obj + ACEL_Z) = 0x80;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $09ADC  Manipulador de objeto. */
void aldeao_sentado(void)

{
  undefined2 uVar1;
  short unaff_D6w;
  ushort uVar2;
  undefined *puVar3;
  byte *obj;
  
  restaura_posicao();
  if ((obj[0x25] != 0) && (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x120))) {
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  obj[GOLPE_RECEBIDO] = 0xff;
  if ((obj[PASSO_DO_SCRIPT] == 0) && ((&ram_ECA8)[(short)(*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 7)] == '\0'))
  {
    obj[GOLPE_RECEBIDO] = 0;
    *(code **)(obj + MANIPULADOR) = aldeao_correndo;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    puVar3 = &DAT_0000a0ac;
    if (obj[ESTADO] != 0) {
      puVar3 = &DAT_0000a10e;
    }
    *(undefined **)(obj + SCRIPT) = puVar3;
    if (magia_em_curso != '\0') {
      desenha_base_centro();
      return;
    }
    restaura_posicao();
    obj[0xd] = obj[0xd] & 0x7f;
    if (((*obj & 8) == 0) &&
       ((*(ushort *)(obj + X_BASE) <= camera_x ||
        ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
      inimigos_vivos = inimigos_vivos + -1;
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
    sub_0C0DA();
    uVar1 = 0x100;
    uVar2 = (*(short *)(obj + TEMPORIZADOR) + unaff_D6w) - *(ushort *)(obj + Z);
    if ((ushort)(*(short *)(obj + TEMPORIZADOR) + unaff_D6w) < *(ushort *)(obj + Z)) {
      uVar2 = -uVar2;
      uVar1 = 0xff00;
    }
    if (uVar2 < 2) {
      uVar1 = 0;
    }
    *(undefined2 *)(obj + ALVO_VEL_Z) = uVar1;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ACEL_X);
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

/* $09B58  Manipulador de objeto. */
void aldeao_correndo(void)

{
  undefined2 uVar1;
  short unaff_D6w;
  ushort uVar2;
  byte *obj;
  
  if (magia_em_curso != '\0') {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  if (((*obj & 8) == 0) &&
     ((*(ushort *)(obj + X_BASE) <= camera_x ||
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    inimigos_vivos = inimigos_vivos + -1;
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
  sub_0C0DA();
  uVar1 = 0x100;
  uVar2 = (*(short *)(obj + TEMPORIZADOR) + unaff_D6w) - *(ushort *)(obj + Z);
  if ((ushort)(*(short *)(obj + TEMPORIZADOR) + unaff_D6w) < *(ushort *)(obj + Z)) {
    uVar2 = -uVar2;
    uVar1 = 0xff00;
  }
  if (uVar2 < 2) {
    uVar1 = 0;
  }
  *(undefined2 *)(obj + ALVO_VEL_Z) = uVar1;
  *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ACEL_X);
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $09C08 */
void cria_objeto_09C08(void)

{
  undefined2 *obj;
  
  if ((ram_EC26 & 1) != 0) {
    *obj = 0;
    inimigos_vivos = inimigos_vivos + -1;
    return;
  }
  *(undefined1 *)((int)obj + PALETA) = 0x42;
  *(undefined ***)(obj + Z) = &PTR_DAT_0000a170;
  *(code **)(obj + 1) = guerreiro_moribundo_a;
  obj[0x29] = 0xf808;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + 0x71) = 0xff;
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0xff;
  obj[0x13] = 0x78;
  *(undefined1 *)(obj + QUADRO) = 0x80;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $09C60  Manipulador de objeto. */
void guerreiro_moribundo_a(void)

{
  short sVar1;
  byte bVar2;
  int obj;
  
  sub_09D4E();
  sVar1 = *(short *)(obj + TEMPORIZADOR) + -1;
  *(short *)(obj + TEMPORIZADOR) = sVar1;
  if (sVar1 == 0) {
    *(code **)(obj + MANIPULADOR) = guerreiro_moribundo_b;
    *(undefined **)(obj + SCRIPT) = &DAT_0000a1ae;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sub_09D4E();
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x02') {
        inimigos_vivos = inimigos_vivos + -1;
        ram_EC26 = ram_EC26 & 0xbf;
        *(code **)(obj + MANIPULADOR) = guerreiro_moribundo_c;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xfb;
        sub_09D4E();
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
      }
    }
    else if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x05') {
      sub_09D82();
    }
    else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x06') || (*(char *)(obj + PASSO_DO_SCRIPT) == '\a')) {
      bVar2 = DAT_00c41003;
      if (((~bVar2 & 6) != 0) || (bVar2 = DAT_00c41007, (~bVar2 & 6) != 0)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 7;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + 0xa4) = 1;
        *(undefined1 *)(obj + 0xa3) = 5;
        ram_EC26 = ram_EC26 & 0xbf;
      }
    }
    else if (*(char *)(obj + PASSO_DO_SCRIPT) == '\t') {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x04') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    *(short *)(obj + X) = *(short *)(obj + X) + -0x25;
  }
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $09CA2  Manipulador de objeto. */
void guerreiro_moribundo_b(void)

{
  byte bVar1;
  int obj;
  
  sub_09D4E();
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x02') {
      inimigos_vivos = inimigos_vivos + -1;
      ram_EC26 = ram_EC26 & 0xbf;
      *(code **)(obj + MANIPULADOR) = guerreiro_moribundo_c;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xfb;
      sub_09D4E();
      *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
    }
  }
  else if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x05') {
    sub_09D82();
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x06') || (*(char *)(obj + PASSO_DO_SCRIPT) == '\a')) {
    bVar1 = DAT_00c41003;
    if (((~bVar1 & 6) != 0) || (bVar1 = DAT_00c41007, (~bVar1 & 6) != 0)) {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 7;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + 0xa4) = 1;
      *(undefined1 *)(obj + 0xa3) = 5;
      ram_EC26 = ram_EC26 & 0xbf;
    }
  }
  else if (*(char *)(obj + PASSO_DO_SCRIPT) == '\t') {
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $09D3A  Manipulador de objeto. */
void guerreiro_moribundo_c(void)

{
  int obj;
  
  sub_09D4E();
  *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $09D4E */
void sub_09D4E(void)

{
  byte *obj;
  
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  if (((*obj & 8) == 0) && (*(ushort *)(obj + X_BASE) <= camera_x)) {
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  return;
}

/* $09D82 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_09D82(void)

{
  undefined *puVar1;
  undefined *puVar2;
  int obj;
  
  _DAT_00140072 = 0x7fff;
  _DAT_00140074 = 0;
  _DAT_00140076 = 0x7fff;
  _DAT_00140078 = 0x7fff;
  _DAT_0014007a = 0;
  _DAT_0014007c = 0;
  *(undefined2 *)(obj + OBJETO_ACOPLADO) = 0x8000;
  *(code **)(obj + 0x82) = sub_09E08;
  *(undefined1 *)(obj + 0xa3) = 0;
  *(undefined1 *)(obj + 0xa4) = 0;
  *(undefined1 *)(obj + 0xa5) = 0;
  *(undefined **)(obj + 0xa8) = &DAT_0000a438;
  puVar1 = &DAT_0000a3a0;
  puVar2 = (undefined *)0xffffe000;
  if ((ram_EC28 & 1) == 0) {
    puVar2 = &jogador2;
  }
  if (puVar2[0x37] == '\x01') {
    puVar1 = &DAT_0000a376;
    *(undefined1 *)(obj + 0xa5) = 0xff;
  }
  *(undefined **)(obj + 0xd2) = puVar1;
  return;
}

/* $09E08 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_09E08(void)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 extraout_A0;
  undefined4 extraout_A0_00;
  undefined2 *obj;
  
  cVar1 = *(char *)(obj + 0x12);
  *(char *)(obj + 0x12) = cVar1 + -1;
  if (cVar1 != '\0') {
    return;
  }
  sub_09E24();
  *(char *)((int)obj + PASSO_DO_SCRIPT) = *(char *)((int)obj + PASSO_DO_SCRIPT) + '\x01';
  if (4 < *(byte *)((int)obj + PASSO_DO_SCRIPT)) {
    *obj = 0;
    return;
  }
  uVar2 = *(undefined1 *)((int)obj + 0x25);
  *(undefined1 *)((int)obj + 0x25) = 0;
  sub_09E78();
  *(undefined4 *)(obj + Z) = extraout_A0;
  if ((DAT_0000d343 & '\x01' << (ram0x0000d33a & 7)) == 0) {
    return;
  }
  *(undefined1 *)((int)obj + 0x25) = uVar2;
  sub_09E78();
  *(undefined4 *)(obj + 0x29) = extraout_A0_00;
  return;
}

/* $09E24 */
void sub_09E24(void)

{
  short sVar1;
  short sVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  puVar3 = &DAT_00110232;
  sVar1 = 0x17;
  do {
    sVar2 = 0x27;
    puVar4 = puVar3;
    do {
      *puVar4 = 0;
      sVar2 = sVar2 + -1;
      puVar4 = puVar4 + 1;
    } while (sVar2 != -1);
    puVar3 = puVar3 + 0x20;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $09E78 */
void sub_09E78(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  undefined2 *in_A0;
  short *psVar4;
  short *psVar6;
  short *psVar7;
  int obj;
  short *psVar5;
  
  *(char *)(obj + DURACAO_DO_PASSO) = (char)*in_A0;
  psVar6 = (short *)((int)&DAT_00110000 + (int)(short)in_A0[1]);
  sVar2 = in_A0[2];
  sVar1 = in_A0[3];
  sVar3 = sVar1;
  psVar4 = in_A0 + 4;
  psVar7 = psVar6;
  do {
    do {
      psVar5 = psVar4 + 1;
      *psVar6 = *psVar4 + 0xe00;
      sVar3 = sVar3 + -1;
      psVar4 = psVar5;
      psVar6 = psVar6 + 1;
    } while (sVar3 != -1);
    psVar6 = psVar7 + 0x40;
    sVar2 = sVar2 + -1;
    sVar3 = sVar1;
    psVar7 = psVar6;
  } while (sVar2 != -1);
  if (*(char *)(obj + 0x25) != '\0') {
    *(undefined1 *)(obj + 0x25) = 0;
  }
  return;
}

/* $09EB6 */
void cria_objeto_09EB6(void)

{
  undefined2 *obj;
  
  if ((ram_EC26 & 1) != 0) {
    *obj = 0;
    inimigos_vivos = inimigos_vivos + -1;
    return;
  }
  *(undefined1 *)((int)obj + PALETA) = 0x18;
  *(undefined ***)(obj + Z) = &PTR_DAT_0000a228;
  *(code **)(obj + 1) = soldado_agressor_a;
  obj[0x29] = 0xf808;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + 0x71) = 0xff;
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0xff;
  obj[0x13] = 0x6c;
  *(undefined1 *)(obj + QUADRO) = 0x80;
  obj[0x20] = 0xfc00;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $09F1C  Manipulador de objeto. */
void soldado_agressor_a(void)

{
  short sVar1;
  undefined2 *obj;
  
  restaura_posicao();
  sVar1 = obj[0x13] + -1;
  obj[0x13] = sVar1;
  if (sVar1 != 0) {
LAB_00009f28:
    integra_x();
    script_com_caixa_salvando();
    desenha_base_centro();
    return;
  }
  *(code **)(obj + 1) = soldado_agressor_b;
  *(undefined **)(obj + Z) = &DAT_0000a280;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  restaura_posicao();
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + 0x12)) {
      *(code **)(obj + 1) = soldado_agressor_c;
      *(undefined ***)(obj + Z) = &PTR_DAT_0000a228;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x13] = 0x78;
      obj[0x20] = -obj[0x20];
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
      restaura_posicao();
      sVar1 = obj[0x13] + -1;
      obj[0x13] = sVar1;
      if (sVar1 == 0) {
        inimigos_vivos = inimigos_vivos + -1;
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
      goto LAB_00009f28;
    }
  }
  else if ((*(char *)(obj + 0x12) == '\x01') &&
          ((&DAT_0000a274)[(short)(ushort)*(byte *)((int)obj + PASSO_DO_SCRIPT)] != '\0')) {
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $09F54  Manipulador de objeto. */
void soldado_agressor_b(void)

{
  short sVar1;
  undefined2 *obj;
  
  restaura_posicao();
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + 0x12)) {
      *(code **)(obj + 1) = soldado_agressor_c;
      *(undefined ***)(obj + Z) = &PTR_DAT_0000a228;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x13] = 0x78;
      obj[0x20] = -obj[0x20];
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
      restaura_posicao();
      sVar1 = obj[0x13] + -1;
      obj[0x13] = sVar1;
      if (sVar1 == 0) {
        inimigos_vivos = inimigos_vivos + -1;
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
      integra_x();
      script_com_caixa_salvando();
      desenha_base_centro();
      return;
    }
  }
  else if ((*(char *)(obj + 0x12) == '\x01') &&
          ((&DAT_0000a274)[(short)(ushort)*(byte *)((int)obj + PASSO_DO_SCRIPT)] != '\0')) {
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $09FBA  Manipulador de objeto. */
void soldado_agressor_c(void)

{
  short sVar1;
  undefined2 *obj;
  
  restaura_posicao();
  sVar1 = obj[0x13] + -1;
  obj[0x13] = sVar1;
  if (sVar1 == 0) {
    inimigos_vivos = inimigos_vivos + -1;
    *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  integra_x();
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}
