/*
 * Golden Axe (Sega System 16B) - Final: fliperama, desfile de personagens e creditos
 * Pseudo-C do Ghidra 12.1.3, ROM $3652E a $37021. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define DIRECAO_B7_COSTAS_B4       0x0C
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define SCRIPT                     0x28
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define Y_BASE                     0x34
#define REGISTRO_DE_IA             0x38
#define VEL_X                      0x40
#define ACEL_X                     0x42
#define ALVO_VEL_X                 0x44
#define VEL_Z                      0x46
#define ALVO_VEL_Z                 0x4A

/* $3652E  Final do jogo. */
void tela_final(void)

{
  controle_de_video = controle_de_video & 0xdf;
  espera_quadro();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $366F4 */
uint sub_366F4(void)

{
  uint uVar1;
  short extraout_D1w;
  
  do {
    contador_de_quadros = contador_de_quadros + 1;
    uVar1 = espera_quadro();
  } while (extraout_D1w != 0);
  if ((ram_EC1A == '\0') || (ram_EC00 != '\0')) {
    uVar1 = CONCAT31((int3)(uVar1 >> 8),~ram_EC96) & 0xffffff30;
  }
  return uVar1;
}

/* $3671C */
void sub_3671C(void)

{
  char cVar1;
  byte bVar2;
  ushort uVar3;
  short sVar4;
  char *pcVar5;
  
  bVar2 = ram_F160;
  ram_C180 = 0x8000;
  ram_C182 = fumaca_do_final;
  ram_C18D = 1;
  ram_C189 = 2;
  ram_C1AC = 0x109c;
  ram_C1B0 = 0xc84;
  ram_C1B4 = 0x12f8;
  ram_C1A8 = 0x36b9c;
  ram_C1A3 = 0;
  ram_C1A4 = 1;
  ram_C18B = 0x60;
  uVar3 = (ushort)ram_F160;
  if (0x3e < uVar3) {
    if (ram_F000 < 0x3f) {
      ram_F000 = ram_F000 + 1;
      sub_03FAC();
      FUN_0000402c();
      return;
    }
    if ((char)ram_F001 < '\0') {
      ram_C18A = 0;
      return;
    }
    sub_03FAC();
    FUN_0000402c();
    return;
  }
  sVar4 = *(short *)((short)(uVar3 << 1) + -0xf80);
  ram_C18A = ram_F160;
  if ((-1 < sVar4) && (sVar4 != 0x60)) {
    *(undefined1 *)(sVar4 + -0xf00) = 0xff;
  }
  *(undefined2 *)((short)(uVar3 << 1) + -0xf80) = 0x60;
  *(char *)((short)uVar3 + -0xfc0) = *(char *)((short)uVar3 + -0xfc0) + '\x01';
  if (bVar2 != ram_F001) {
    return;
  }
  sVar4 = 0x3e;
  pcVar5 = (char *)((short)uVar3 + -0xfbf);
  while ((uVar3 != 0x3e && (sVar4 = sVar4 + -1, sVar4 != -1))) {
LAB_00003fec:
    uVar3 = uVar3 + 1;
    cVar1 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    if (cVar1 == '\0') {
LAB_00004008:
      ram_F001 = (char)uVar3;
      return;
    }
  }
  if (uVar3 == 0x3e) {
    pcVar5 = &ram_F040;
    uVar3 = 0xffff;
    sVar4 = sVar4 + -1;
    if (sVar4 != -1) goto LAB_00003fec;
  }
  uVar3 = 0xffff;
  goto LAB_00004008;
}

/* $3676A  Manipulador de objeto. */
void fumaca_do_final(void)

{
  if (contador_de_quadros < 0x73) {
    oculta_sprite();
    return;
  }
  restaura_posicao();
  script_simples_salvando();
  desenha_base_centro();
  return;
}

/* $3678A */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_3678A(void)

{
  objetos._0_2_ = 0x8000;
  ram0xffffc002 = criancas_do_final;
  ram_C00D = 1;
  ram_C009 = 2;
  ram_C02C = uRam00036bbc;
  ram_C030 = uRam00036bbe;
  ram_C034 = uRam00036bc0;
  ram_C028 = uRam00036bc2;
  ram_C038 = uRam00036bc6;
  ram_C042 = uRam00036bca;
  ram_C044 = uRam00036bcc;
  ram_C00B = uRam00036bce;
  ram_C022 = uRam00036bcf;
  ram_C023 = 0;
  ram_C024 = 1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $367EC  Manipulador de objeto. */
void criancas_do_final(void)

{
  byte bVar1;
  int obj;
  
  restaura_posicao();
  if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) &&
     (bVar1 = *(byte *)(obj + ESTADO), *(byte *)(obj + ESTADO) = bVar1 | 0x80,
     (bVar1 & 0x80) == 0)) {
    *(undefined4 *)(obj + SCRIPT) = *(undefined4 *)(obj + REGISTRO_DE_IA);
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = *(undefined2 *)(obj + ACEL_X);
  }
  else if ((0x17df < *(ushort *)(obj + X)) &&
          (bVar1 = *(byte *)(obj + ESTADO), *(byte *)(obj + ESTADO) = bVar1 | 0x40,
          (bVar1 & 0x40) == 0)) {
    *(undefined2 *)(obj + VEL_X) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined2 *)(obj + X) = 0x1000;
    *(undefined2 *)(obj + Z) = 0x1112;
    *(undefined2 *)(obj + Y) = 0x1300;
    *(undefined1 *)(obj + 0xe) = 0x1f;
  }
  integra_x();
  script_simples_salvando();
  desenha_base_centro();
  return;
}

/* $3685C */
void sub_3685C(void)

{
  ushort uVar1;
  char cVar2;
  byte bVar3;
  ushort uVar4;
  ushort uVar5;
  ushort extraout_D1w;
  short sVar6;
  char *pcVar7;
  short *psVar8;
  short *psVar9;
  
  psVar9 = (short *)&objeto_jogador2;
  if (((*ram_ED56 != -1) && (0x8b < contador_de_quadros)) && ((contador_de_quadros & 0x3f) == 0)) {
    sVar6 = 0xe;
    do {
      if (-1 < *psVar9) {
        *psVar9 = -0x8000;
        *(code **)(psVar9 + 1) = desfile_final_a;
        *(undefined1 *)((int)psVar9 + 9) = 2;
        *(undefined1 *)((int)psVar9 + 0xd) = 1;
        *(undefined1 *)((int)psVar9 + 0xb) = *(undefined1 *)ram_ED56;
        sVar6 = *ram_ED56;
        if (0x9f < (byte)sVar6) {
          *(undefined1 *)(psVar9 + 0x11) = 0x80;
        }
        psVar9[0x22] = (byte)sVar6 + 0xb4;
        psVar8 = ram_ED56 + 3;
        *(undefined4 *)(psVar9 + 0x14) = *(undefined4 *)(ram_ED56 + 1);
        ram_ED56 = ram_ED56 + 5;
        *(undefined4 *)(psVar9 + 0x1c) = *(undefined4 *)psVar8;
        *(undefined1 *)((int)psVar9 + 0x23) = 0;
        *(undefined1 *)(psVar9 + 0x12) = 1;
        *(undefined1 *)(psVar9 + 7) = 0x1f;
        psVar9[0x16] = 0x10a0;
        psVar9[0x18] = 0xc90;
        psVar9[0x1a] = 0x12e8;
        aleatorio();
        uVar5 = (extraout_D1w >> 4 & 0x3ff) - 0x200;
        psVar9[0x20] = uVar5;
        psVar9[0x23] = 0x40;
        if ((short)uVar5 < 0) {
          uVar5 = -uVar5;
        }
        psVar9[0x23] = psVar9[0x23] - (uVar5 >> 2);
        psVar9[0x26] = -0x200;
        psVar9[0x27] = 0x20;
        psVar9[0x28] = 0x600;
        if (psVar9[0x20] < 0) {
          *(undefined1 *)(psVar9 + 6) = 0x80;
        }
        uVar4 = (ushort)*(byte *)((int)psVar9 + 0xb);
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
            *(undefined1 *)(psVar9 + 5) = 0;
            return;
          }
          sub_03FAC();
          FUN_0000402c();
          return;
        }
        *(byte *)(psVar9 + 5) = bVar3;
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
        goto LAB_00003ff2;
      }
      psVar9 = psVar9 + 0x40;
      sVar6 = sVar6 + -1;
    } while (sVar6 != -1);
  }
  return;
LAB_00003ff2:
  if ((uVar5 == 0x3e) || (sVar6 = sVar6 + -1, sVar6 == -1)) {
    if (uVar5 == 0x3e) {
      pcVar7 = &ram_F040;
      uVar5 = 0xffff;
      sVar6 = sVar6 + -1;
      if (sVar6 != -1) goto LAB_00003fec;
    }
    uVar5 = 0xffff;
    goto LAB_00004008;
  }
LAB_00003fec:
  uVar5 = uVar5 + 1;
  cVar2 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  if (cVar2 == '\0') {
LAB_00004008:
    ram_F001 = (char)uVar5;
    return;
  }
  goto LAB_00003ff2;
}

/* $3693A  Manipulador de objeto. */
void desfile_final_a(void)

{
  byte bVar1;
  short sVar2;
  int obj;
  
  if ((*(char *)(obj + ESTADO) < '\0') && (*(short *)(obj + ALVO_VEL_X) != 0)) {
    *(short *)(obj + ALVO_VEL_X) = *(short *)(obj + ALVO_VEL_X) + -1;
    return;
  }
  restaura_posicao();
  bVar1 = *(byte *)(obj + 0xe) - 1;
  *(byte *)(obj + 0xe) = bVar1;
  if ((short)((ushort)bVar1 << 8) < 0) {
    *(undefined1 *)(obj + 0xe) = 0;
  }
  sub_045EC();
  integra_posicao();
  if (0x1317 < *(ushort *)(obj + Y)) {
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + Y) = 0x1318;
    if (*(char *)(obj + ESTADO) < '\0') {
      *(char *)(obj + ALVO_VEL_Z) = *(char *)(obj + ALVO_VEL_Z) + '\x01';
      if (*(char *)(obj + ALVO_VEL_Z) == '\x1e') {
LAB_000369b8:
        *(code **)(obj + MANIPULADOR) = desfile_final_b;
        *(undefined4 *)(obj + SCRIPT) = *(undefined4 *)(obj + REGISTRO_DE_IA);
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0x180;
        *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0;
        integra_x();
        script_simples_do_final();
        desenha_base_centro();
        return;
      }
    }
    else {
      sVar2 = *(short *)(obj + ALVO_VEL_X) + -1;
      *(short *)(obj + ALVO_VEL_X) = sVar2;
      if (sVar2 == 0) goto LAB_000369b8;
    }
  }
  script_simples_do_final();
  if ((*(ushort *)(obj + Y_BASE) < 0x1318) && (((byte)contador_de_quadros & 1) == 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $369DC  Manipulador de objeto. */
void desfile_final_b(void)

{
  ushort uVar1;
  byte bVar2;
  int obj;
  
  restaura_posicao();
  if (*(char *)(obj + ESTADO) < '\0') {
    uVar1 = *(ushort *)(obj + X);
  }
  else {
    uVar1 = *(ushort *)(obj + X);
  }
  if ((0x17ff < uVar1) &&
     (bVar2 = *(byte *)(obj + ESTADO), *(byte *)(obj + ESTADO) = bVar2 | 0x40,
     (bVar2 & 0x40) == 0)) {
    *(undefined2 *)(obj + VEL_X) = 0x80;
    *(undefined2 *)(obj + X) = 0x1000;
    *(undefined2 *)(obj + Z) = 0x1112;
    *(undefined2 *)(obj + Y) = 0x1300;
    *(undefined1 *)(obj + 0xe) = 0x1f;
  }
  integra_x();
  script_simples_do_final();
  desenha_base_centro();
  return;
}

/* $36A30  Copia do interpretador curto com deslocamento reduzido na segunda cena. */
void script_simples_do_final(void)

{
  byte bVar1;
  short sVar2;
  short sVar3;
  byte *extraout_A0;
  byte *extraout_A0_00;
  byte *pbVar4;
  byte *obj;
  
  *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
  *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
  *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
  bVar1 = obj[DURACAO_DO_PASSO] - 1;
  obj[DURACAO_DO_PASSO] = bVar1;
  if (bVar1 == 0) {
    sub_36ACA();
    pbVar4 = extraout_A0_00 + 1;
    obj[DURACAO_DO_PASSO] = *extraout_A0_00;
  }
  else {
    sub_36ACA();
    pbVar4 = extraout_A0;
  }
  *obj = *obj & 0xfe;
  *obj = *obj & 0xfd;
  *obj = *pbVar4 | *obj;
  sVar2 = *(short *)(pbVar4 + 1);
  sVar3 = *(short *)(pbVar4 + 3);
  if (ram_ED36 == 0x1300) {
    sVar2 = sVar2 >> 1;
    sVar3 = sVar3 >> 1;
  }
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
    *obj = *obj ^ 1;
    sVar2 = -sVar2;
  }
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x20) != 0) {
    *obj = *obj ^ 2;
    sVar3 = -sVar3;
  }
  *(short *)(obj + 0x2e) = sVar2;
  *(short *)(obj + X) = *(short *)(obj + X) + sVar2;
  *(short *)(obj + 0x36) = sVar3;
  *(short *)(obj + Y) = *(short *)(obj + Y) + sVar3;
  *(undefined2 *)(obj + QUADRO) = *(undefined2 *)(pbVar4 + 5);
  return;
}

/* $36ACA */
short sub_36ACA(void)

{
  short in_D0w;
  int obj;
  
  *(char *)(obj + PASSO_DO_SCRIPT) = (char)in_D0w;
  return in_D0w * 8;
}

/* $36AD8 */
void sub_36AD8(void)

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
