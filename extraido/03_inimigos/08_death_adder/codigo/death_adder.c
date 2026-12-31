/*
 * Golden Axe (Sega System 16B) - Death Adder: IA propria, machado e magia
 * Pseudo-C do Ghidra 12.1.3, ROM $34C90 a $36305. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define NUMERO_DO_SLOT             0x08
#define ORDEM_DE_DESENHO           0x09
#define DIRECAO_B7_COSTAS_B4       0x0C
#define FASE_DE_DECISAO            0x0F
#define X                          0x10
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
#define TEMPERAMENTO               0x3D
#define SOM_DO_GOLPE               0x3E
#define VEL_X                      0x40
#define ACEL_X                     0x42
#define ALVO_VEL_X                 0x44
#define VEL_Z                      0x46
#define ACEL_Z                     0x48
#define ALVO_VEL_Z                 0x4A
#define VEL_Y                      0x4C
#define ALTURA_DO_CHAO             0x54
#define COLISAO                    0x58
#define ENERGIA                    0x70
#define PARAMETRO_DE_APARICAO      0x74
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B
#define OBJETO_ACOPLADO            0x80

/* $34C90 */
void sub_34C90(void)

{
  char cVar1;
  char cVar2;
  ushort uVar3;
  ushort extraout_D1w;
  ushort uVar4;
  ushort extraout_D1w_00;
  int obj;
  
  cVar1 = '\0';
  uVar3 = 0;
  if (0xef < *(ushort *)(obj + 0x5c)) {
    if ((ram_EC28 == '\x01') && (-1 < ram_C07B)) {
      cVar1 = sub_34CF4();
      uVar3 = extraout_D1w;
    }
    cVar2 = '\0';
    uVar4 = 0;
    if ((ram_EC29 == '\x01') && (-1 < ram_C27B)) {
      cVar2 = sub_34CF4();
      uVar4 = extraout_D1w_00;
    }
    if ((cVar2 == '\0') || ((cVar1 != '\0' && (uVar4 < uVar3)))) {
      cVar2 = cVar1;
    }
    if (cVar2 != '\0') {
      *(char *)(obj + DIRECAO_B7_COSTAS_B4) = cVar2;
    }
  }
  return;
}

/* $34CF4 */
undefined4 sub_34CF4(void)

{
  undefined4 uVar1;
  short extraout_D1w;
  ushort uVar2;
  int a5;
  int obj;
  
  sub_0375C();
  uVar1 = 0x40;
  uVar2 = extraout_D1w + 0x10U & 0x1ff;
  if ((0x20 < uVar2) && (uVar1 = 0xffffff80, 0x20 < (ushort)(uVar2 - 0x100))) {
    return 0;
  }
  uVar2 = *(short *)(a5 + 0x2c) - *(short *)(obj + X_BASE);
  if ((short)uVar2 < 0) {
    uVar2 = -uVar2;
  }
  if (uVar2 < 0x50) {
    uVar1 = 0;
  }
  return uVar1;
}

/* $34D40  Cria Death Adder no fim da fase 5. */
void cria_death_adder(void)

{
  sub_34D48();
  return;
}

/* $34D48 */
void sub_34D48(void)

{
  short sVar1;
  char *pcVar2;
  
  pcVar2 = &ram_C400;
  sVar1 = 0xf;
  do {
    if ((*pcVar2 == '\0') && (pcVar2[0x80] == '\0')) goto LAB_00034d7c;
    pcVar2 = pcVar2 + 0x100;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  pcVar2 = &ram_C400;
  sVar1 = 0xf;
  while (pcVar2[0x70] != '\0') {
    pcVar2 = pcVar2 + 0x100;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      return;
    }
  }
LAB_00034d7c:
  sub_34D94();
  pcVar2[0] = -0x80;
  pcVar2[1] = '\0';
  pcVar2[0x10] = '\x15';
  pcVar2[0x11] = 'a';
  pcVar2[0x14] = '\x10';
  pcVar2[0x15] = '\b';
  sub_34DD2();
  FUN_00034e02();
  return;
}

/* $34D94 */
void sub_34D94(void)

{
  undefined1 uVar1;
  undefined1 uVar2;
  short sVar3;
  undefined4 *puVar4;
  undefined4 *obj;
  
  sVar3 = 0x3f;
  uVar1 = *(undefined1 *)(obj + MANIPULADOR);
  uVar2 = *(undefined1 *)(obj + ESTADO);
  puVar4 = obj;
  do {
    *puVar4 = 0;
    sVar3 = sVar3 + -1;
    puVar4 = puVar4 + 1;
  } while (sVar3 != -1);
  *(undefined1 *)(obj + MANIPULADOR) = uVar1;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
  *(undefined1 *)((int)obj + 0xd) = 1;
  *(undefined1 *)(obj + 3) = 0x80;
  *(undefined1 *)(obj + ESTADO) = uVar2;
  *(undefined1 *)((int)obj + 0x89) = 2;
  *(undefined1 *)((int)obj + 0x8d) = 1;
  return;
}

/* $34DD2 */
void sub_34DD2(void)

{
  byte bVar1;
  ushort uVar2;
  byte *pbVar3;
  int obj;
  
  bVar1 = *(byte *)(obj + NUMERO_DO_SLOT);
  uVar2 = bVar1 - 8 & 0x1e;
  pbVar3 = (byte *)((int)&registros_de_ia + (int)(short)(uVar2 * 5));
  pbVar3[0] = 0;
  pbVar3[1] = 0;
  pbVar3[2] = 0;
  pbVar3[3] = 0;
  *pbVar3 = bVar1;
  *(short *)(obj + REGISTRO_DE_IA) = (short)pbVar3;
  *(byte *)(obj + FASE_DE_DECISAO) = (byte)(uVar2 >> 1) & 7;
  return;
}

/* $34E56  Manipulador de Death Adder. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000352dc) */

void death_adder(void)

{
  byte bVar1;
  char cVar3;
  short sVar2;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  short sVar7;
  ushort uVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined *puVar11;
  int iVar12;
  undefined4 *a5;
  undefined4 *puVar13;
  byte *obj;
  
  sVar6 = (short)unaff_D3;
  *(short *)(obj + 0x5c) = *(short *)(obj + 0x5c) + 1;
  if (magia_em_curso != '\0') {
    if ((obj[ESTADO] != 0xe) && (obj[ESTADO] != 0xf)) {
      sub_0A8A0();
      return;
    }
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    obj[PARAMETRO_DE_APARICAO] = 0;
    obj[0x75] = 0;
    (**(code **)((int)&PTR_sub_0356bc_00035bec + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_35878();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sVar6 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00035af4();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00035af4();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      death_adder_estado_04();
      if (-1 < sVar6) goto LAB_0003531e;
      cVar3 = sub_34C90();
      if (cVar3 != '\0') {
LAB_0003532c:
        *(short *)(obj + TEMPORIZADOR) = (short)a5;
        obj[ESTADO] = 0x16;
        ppuVar10 = &PTR_DAT_00035e9e;
        goto LAB_0003534c;
      }
      if (*(char *)(iVar12 + 1) == '\0') break;
      while( true ) {
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x40;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x40;
death_adder_estado_01:
        death_adder_estado_04();
        sVar6 = (short)unaff_D3;
        if (-1 < sVar6) goto LAB_0003531e;
        cVar3 = sub_34C90();
        if (cVar3 != '\0') goto LAB_0003532c;
        if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00035af4;
        if (*(char *)(iVar12 + 1) == '\0') break;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar6 = -0x30;
        puVar13 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_00035074:
          a5 = puVar13;
          uVar4 = (sVar6 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
          uVar8 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar8 < 0) {
            uVar8 = -uVar8;
          }
          unaff_D3 = (uint)uVar8;
          if ((uVar8 < 3) && (sVar6 != 0)) {
            if (sVar6 < 0) {
              unaff_D3 = (uint)uVar4;
              if (-1 < (short)uVar4) {
LAB_000350a4:
                if (0x4f < (ushort)unaff_D3) {
                  uVar8 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar8 << 0x10) < 0) {
                    uVar8 = -uVar8;
                  }
                  if (uVar8 < 0xa0) goto LAB_0003532c;
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar4;
              if ((short)uVar4 < 0) {
                unaff_D3 = (uint)(ushort)-uVar4;
                goto LAB_000350a4;
              }
            }
          }
        }
        else {
          sVar6 = -0x30;
          puVar13 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_00035074;
          sVar6 = 0;
          sVar2 = 2;
          sVar7 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          a5 = &objeto_jogador2;
          puVar13 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar7 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            a5 = (undefined4 *)0xffffc000;
            puVar13 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_00035074;
          uVar4 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00035b70 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar7);
          if ((*(uint *)(iVar12 + sVar7) <=
               (uint)*(ushort *)
                      (&DAT_00035b70 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0003515e();
            return;
          }
        }
        if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar4 < 0)))) {
          sVar2 = sub_350EC();
          if (-1 < sVar2) {
            FUN_0003515e();
            return;
          }
        }
        else {
          sVar2 = sub_350EC();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0003515e();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035dc0;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < -sVar6) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -0x20;
        }
        *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
death_adder_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0003526e;
        }
        else if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE))) {
LAB_0003526e:
          if ((obj[COLISAO] & 0xc0) != 0) {
            obj[ESTADO] = 1;
            FUN_00035af4();
            return;
          }
          goto code_r0x00035af4;
        }
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00035f08;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
death_adder_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) goto code_r0x00035af4;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
      }
code_r0x00034efe:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035c58;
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
    } while( true );
  case 1:
    goto death_adder_estado_01;
  case 2:
    goto death_adder_estado_02;
  case 3:
    goto death_adder_estado_03;
  case 4:
  case 5:
  case 0x18:
  case 0x19:
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) == ((byte)contador_de_quadros & 3)) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00034efe();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00035af4();
      return;
    }
  case 0xc:
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined **)(obj + SCRIPT) = &DAT_00036058;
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
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_00036028;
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
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00034efe();
      return;
    }
    break;
  case 0xe:
    break;
  case 0xf:
    obj[OBJETO_ACOPLADO] = 0x80;
    obj[0x81] = 0;
    *(code **)(obj + 0x82) = machado_lancado;
    obj[0x8b] = 0x50;
    obj[0x89] = 2;
    obj[0x8d] = 0x81;
    obj[0x8c] = obj[DIRECAO_B7_COSTAS_B4];
    *(undefined2 *)(obj + 0xac) = *(undefined2 *)(obj + X_BASE);
    *(undefined2 *)(obj + 0xb0) = *(undefined2 *)(obj + Z_BASE);
    *(short *)(obj + 0xb4) = *(short *)(obj + Y_BASE) + -0x40;
    obj[0xcc] = 0xfc;
    obj[0xcd] = 0;
    *(undefined **)(obj + 0xa8) = &DAT_00036080;
    obj[0xa3] = 0;
    obj[0xa4] = 1;
    libera_paleta();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  case 0x16:
  case 0x17:
    obj[0xd] = obj[0xd] | 0x80;
    if ((obj[PASSO_DO_SCRIPT] == 2) && (obj[DURACAO_DO_PASSO] == 1)) {
      sub_353B2();
    }
  case 0x10:
  case 0x11:
  case 0x12:
  case 0x13:
  case 0x14:
  case 0x15:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00034efe;
      death_adder_estado_04();
      if (sVar6 < 0) {
        FUN_00035af4();
        return;
      }
LAB_0003531e:
                    /* WARNING: Could not recover jumptable at 0x0003532a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_03533c_00035c34 + (int)(short)(sVar6 * 4)))();
      return;
    }
    break;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto death_adder_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_00035f20;
      goto LAB_00035710;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_00035f44;
LAB_00035710:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_00035f74;
    goto LAB_00035710;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_00035f74;
    goto LAB_00035710;
  case 0x1f:
  case 0x20:
death_adder_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    uVar5 = 0xfd00;
    if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
      uVar5 = 0x300;
    }
    obj[VEL_Y] = 0xfc;
    obj[0x4d] = 0;
    *(undefined2 *)(obj + VEL_X) = uVar5;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
    obj[COLISAO] = obj[COLISAO] & 0xef;
    desconta_energia();
    puVar11 = &DAT_00035f98;
    if (obj[ENERGIA] == 0) {
      ia_perde_registro();
      death_adder_estado_15();
      ram_ECCC = 1;
      sVar6 = *(short *)(obj + VEL_X);
      *(short *)(obj + VEL_X) = sVar6 >> 1;
      *(short *)(obj + ALVO_VEL_X) = sVar6 >> 1;
      *(short *)(obj + VEL_Y) = *(short *)(obj + VEL_Y) >> 1;
      obj[ESTADO] = 0xb;
      puVar11 = &DAT_00035fe0;
    }
    *(undefined **)(obj + SCRIPT) = puVar11;
                    /* WARNING: Subroutine does not return */
    toca_som();
  default:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    obj[SOM_DO_GOLPE] = 0x98;
    ppuVar10 = (undefined **)&switchD_00034efc::caseD_26;
LAB_0003534c:
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
    obj[DURACAO_DO_PASSO] = 1;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[VEL_X] = 0;
    obj[0x41] = 0;
    obj[ACEL_X] = 0;
    obj[0x43] = 0;
    obj[ALVO_VEL_X] = 0;
    obj[0x45] = 0;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ACEL_Z] = 0;
    obj[0x49] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    death_adder_estado_16();
    return;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00035af4:
  acelera_x();
  acelera_z();
  if (obj[ESTADO] == 0xb) {
    gravidade_leve();
  }
  else {
    gravidade();
  }
  integra_posicao();
  colisao_cenario();
  if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
    *(ushort *)(obj + X) = camera_x + 0x30U;
    obj[COLISAO] = obj[COLISAO] | 0x80;
  }
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $34F28 */
/* WARNING: Removing unreachable block (ram,0x000352dc) */

void death_adder_estado_00(void)

{
  char cVar2;
  short sVar1;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  short sVar5;
  ushort uVar6;
  char *pcVar7;
  int unaff_A4;
  undefined4 *a5;
  undefined4 *puVar8;
  int obj;
  
  while( true ) {
    sVar4 = (short)unaff_D3;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00035af4();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00035af4();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    death_adder_estado_04();
    if (-1 < sVar4) break;
    cVar2 = sub_34C90();
    if (cVar2 != '\0') {
LAB_0003532c:
      *(short *)(obj + TEMPORIZADOR) = (short)a5;
      *(undefined1 *)(obj + ESTADO) = 0x16;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035e9e;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      death_adder_estado_16();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00035af4:
      acelera_x();
      acelera_z();
      if (*(char *)(obj + ESTADO) == '\v') {
        gravidade_leve();
      }
      else {
        gravidade();
      }
      integra_posicao();
      colisao_cenario();
      if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
        *(ushort *)(obj + X) = camera_x + 0x30U;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
      }
      ia_distancias();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      sub_0ADB2();
      desenha_base_centro();
      return;
    }
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x40;
      *(undefined2 *)(obj + ACEL_Z) = 0x40;
      death_adder_estado_04();
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0003531e;
      cVar2 = sub_34C90();
      if (cVar2 != '\0') goto LAB_0003532c;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00035af4;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar8 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00035074:
        a5 = puVar8;
        uVar3 = (sVar4 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((uVar6 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_000350a4:
              if (0x4f < (ushort)unaff_D3) {
                uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar6 << 0x10) < 0) {
                  uVar6 = -uVar6;
                }
                if (uVar6 < 0xa0) goto LAB_0003532c;
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000350a4;
            }
          }
        }
      }
      else {
        sVar4 = -0x30;
        puVar8 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00035074;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        a5 = &objeto_jogador2;
        puVar8 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          a5 = (undefined4 *)0xffffc000;
          puVar8 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_00035074;
        uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00035b70 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00035b70 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0003515e();
          return;
        }
      }
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_350EC();
        if (-1 < sVar1) {
          FUN_0003515e();
          return;
        }
      }
      else {
        sVar1 = sub_350EC();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0003515e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035dc0;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x20;
      }
      *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_0003526e;
      }
      else if (-1 < sVar4) {
LAB_0003526e:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00035af4();
          return;
        }
        goto code_r0x00035af4;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00035f08;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00035af4;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035c58;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  }
LAB_0003531e:
                    /* WARNING: Could not recover jumptable at 0x0003532a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_03533c_00035c34 + (int)(short)(sVar4 * 4)))();
  return;
}

/* $34F8A */
/* WARNING: Removing unreachable block (ram,0x000352dc) */

void death_adder_estado_01(void)

{
  char cVar2;
  short sVar1;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  short sVar5;
  ushort uVar6;
  char *pcVar7;
  int unaff_A4;
  undefined4 *a5;
  undefined4 *puVar8;
  int obj;
  
  while( true ) {
    death_adder_estado_04();
    sVar4 = (short)unaff_D3;
    if (-1 < sVar4) break;
    cVar2 = sub_34C90();
    if (cVar2 != '\0') goto LAB_0003532c;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00035af4;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035c58;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00035af4();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00035af4();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      death_adder_estado_04();
      if (-1 < sVar4) break;
      cVar2 = sub_34C90();
      if (cVar2 != '\0') goto LAB_0003532c;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00035af4;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar8 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00035074:
        a5 = puVar8;
        uVar3 = (sVar4 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((uVar6 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_000350a4:
              if (0x4f < (ushort)unaff_D3) {
                uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar6 << 0x10) < 0) {
                  uVar6 = -uVar6;
                }
                if (uVar6 < 0xa0) {
LAB_0003532c:
                  *(short *)(obj + TEMPORIZADOR) = (short)a5;
                  *(undefined1 *)(obj + ESTADO) = 0x16;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035e9e;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  *(undefined2 *)(obj + VEL_Z) = 0;
                  *(undefined2 *)(obj + ACEL_Z) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                  death_adder_estado_16();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000350a4;
            }
          }
        }
      }
      else {
        sVar4 = -0x30;
        puVar8 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00035074;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        a5 = &objeto_jogador2;
        puVar8 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          a5 = (undefined4 *)0xffffc000;
          puVar8 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_00035074;
        uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00035b70 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00035b70 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0003515e();
          return;
        }
      }
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_350EC();
        if (-1 < sVar1) {
          FUN_0003515e();
          return;
        }
      }
      else {
        sVar1 = sub_350EC();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0003515e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035dc0;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x20;
      }
      *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_0003526e;
      }
      else if (-1 < sVar4) {
LAB_0003526e:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00035af4();
          return;
        }
        goto code_r0x00035af4;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00035f08;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00035af4:
            acelera_x();
            acelera_z();
            if (*(char *)(obj + ESTADO) == '\v') {
              gravidade_leve();
            }
            else {
              gravidade();
            }
            integra_posicao();
            colisao_cenario();
            if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
              *(ushort *)(obj + X) = camera_x + 0x30U;
              *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
            }
            ia_distancias();
            script_com_caixa_salvando();
            toca_som_do_golpe();
            sub_0ADB2();
            desenha_base_centro();
            return;
          }
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
    }
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x40;
    *(undefined2 *)(obj + ACEL_Z) = 0x40;
  }
                    /* WARNING: Could not recover jumptable at 0x0003532a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_03533c_00035c34 + (int)(short)(sVar4 << 2)))();
  return;
}

/* $350EC */
undefined4 sub_350EC(void)

{
  short sVar1;
  short sVar2;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  char unaff_D7b;
  int obj;
  
  if (in_D1w < 0) {
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto LAB_00035122;
      uVar4 = 2;
      goto LAB_00035126;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if (0xf < uVar3) {
      if ((unaff_D7b != '\0') && (0x7f < (ushort)-in_D1w)) {
        return 0xffffffff;
      }
      goto LAB_00035136;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
LAB_00035122:
    uVar4 = 1;
LAB_00035126:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_00035136;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00035136:
  sVar2 = (uVar4 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a6 + sVar2);
  *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000198a4 + sVar2) * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar1 * 2;
  return 0;
}

/* $35256 */
/* WARNING: Removing unreachable block (ram,0x000352dc) */

void death_adder_estado_02(void)

{
  char cVar2;
  short sVar1;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  int unaff_A4;
  undefined4 *puVar8;
  undefined4 *a5;
  int obj;
  
code_r0x00035256:
  sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar4 < 0) goto LAB_0003526e;
  }
  else if (-1 < sVar4) {
LAB_0003526e:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      *(undefined1 *)(obj + ESTADO) = 1;
      FUN_00035af4();
      return;
    }
    goto code_r0x00035af4;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00035f08;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00035af4:
        acelera_x();
        acelera_z();
        if (*(char *)(obj + ESTADO) == '\v') {
          gravidade_leve();
        }
        else {
          gravidade();
        }
        integra_posicao();
        colisao_cenario();
        if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
          *(ushort *)(obj + X) = camera_x + 0x30U;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
        }
        ia_distancias();
        script_com_caixa_salvando();
        toca_som_do_golpe();
        sub_0ADB2();
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x40;
    *(undefined2 *)(obj + ACEL_Z) = 0x40;
    death_adder_estado_04();
    sVar4 = (short)unaff_D3;
    if (-1 < sVar4) {
LAB_0003531e:
                    /* WARNING: Could not recover jumptable at 0x0003532a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_03533c_00035c34 + (int)(short)(sVar4 << 2)))();
      return;
    }
    cVar2 = sub_34C90();
    if (cVar2 != '\0') goto LAB_0003532c;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00035af4;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035c58;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00035af4();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00035af4();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    death_adder_estado_04();
    if (-1 < sVar4) goto LAB_0003531e;
    cVar2 = sub_34C90();
    if (cVar2 != '\0') goto LAB_0003532c;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00035af4;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar4 = -0x30;
  puVar8 = (undefined4 *)0xffffc000;
  if ((cVar2 != vaga_p1_esquerda) && (sVar4 = 0x30, cVar2 != vaga_p1_direita)) {
    sVar4 = -0x30;
    puVar8 = &objeto_jogador2;
    if ((cVar2 != vaga_p2_esquerda) && (sVar4 = 0x30, cVar2 != vaga_p2_direita)) {
      sVar4 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar7 = &vaga_p1_esquerda;
      a5 = &objeto_jogador2;
      puVar8 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar7 = &vaga_p2_esquerda;
        a5 = (undefined4 *)0xffffc000;
        puVar8 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar1) < 0) || ((*pcVar7 != '\0' && (pcVar7[1] != '\0')))) {
        uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00035b70 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00035b70 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0003515e();
          return;
        }
        goto LAB_000350c2;
      }
    }
  }
  a5 = puVar8;
  uVar3 = (sVar4 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
  uVar6 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
  if ((short)uVar6 < 0) {
    uVar6 = -uVar6;
  }
  unaff_D3 = (uint)uVar6;
  if ((uVar6 < 3) && (sVar4 != 0)) {
    if (sVar4 < 0) {
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_000350c2;
    }
    else {
      unaff_D3 = (uint)uVar3;
      if (-1 < (short)uVar3) goto LAB_000350c2;
      unaff_D3 = (uint)(ushort)-uVar3;
    }
    if (0x4f < (ushort)unaff_D3) {
      uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 0xa0) {
LAB_0003532c:
        *(short *)(obj + TEMPORIZADOR) = (short)a5;
        *(undefined1 *)(obj + ESTADO) = 0x16;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035e9e;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        death_adder_estado_16();
        return;
      }
    }
  }
LAB_000350c2:
  if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_350EC();
    if (-1 < sVar1) {
      FUN_0003515e();
      return;
    }
  }
  else {
    sVar1 = sub_350EC();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0003515e();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035dc0;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < -sVar4) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -0x20;
  }
  *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x00035256;
}

/* $352B6 */
/* WARNING: Removing unreachable block (ram,0x000352dc) */

void death_adder_estado_03(void)

{
  char cVar2;
  short sVar1;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  int unaff_A4;
  undefined4 *puVar8;
  undefined4 *a5;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00035af4:
        acelera_x();
        acelera_z();
        if (*(char *)(obj + ESTADO) == '\v') {
          gravidade_leve();
        }
        else {
          gravidade();
        }
        integra_posicao();
        colisao_cenario();
        if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
          *(ushort *)(obj + X) = camera_x + 0x30U;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
        }
        ia_distancias();
        script_com_caixa_salvando();
        toca_som_do_golpe();
        sub_0ADB2();
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_00034f70:
    do {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x40;
      *(undefined2 *)(obj + ACEL_Z) = 0x40;
      death_adder_estado_04();
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) {
LAB_0003531e:
                    /* WARNING: Could not recover jumptable at 0x0003532a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_03533c_00035c34 + (int)(short)(sVar4 << 2)))();
        return;
      }
      cVar2 = sub_34C90();
      if (cVar2 != '\0') goto LAB_0003532c;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00035af4;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035c58;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00035af4();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00035af4();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        death_adder_estado_04();
        if (-1 < sVar4) goto LAB_0003531e;
        cVar2 = sub_34C90();
        if (cVar2 != '\0') goto LAB_0003532c;
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00035af4;
        goto LAB_00034f70;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar8 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00035074:
        a5 = puVar8;
        uVar3 = (sVar4 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((uVar6 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_000350a4:
              if (0x4f < (ushort)unaff_D3) {
                uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar6 << 0x10) < 0) {
                  uVar6 = -uVar6;
                }
                if (uVar6 < 0xa0) {
LAB_0003532c:
                  *(short *)(obj + TEMPORIZADOR) = (short)a5;
                  *(undefined1 *)(obj + ESTADO) = 0x16;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035e9e;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  *(undefined2 *)(obj + VEL_Z) = 0;
                  *(undefined2 *)(obj + ACEL_Z) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                  death_adder_estado_16();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000350a4;
            }
          }
        }
      }
      else {
        sVar4 = -0x30;
        puVar8 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00035074;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        a5 = &objeto_jogador2;
        puVar8 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          a5 = (undefined4 *)0xffffc000;
          puVar8 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_00035074;
        uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00035b70 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00035b70 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0003515e();
          return;
        }
      }
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_350EC();
        if (-1 < sVar1) {
          FUN_0003515e();
          return;
        }
      }
      else {
        sVar1 = sub_350EC();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0003515e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035dc0;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x20;
      }
      *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_0003526e;
      }
      else if (-1 < sVar4) {
LAB_0003526e:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00035af4();
          return;
        }
        goto code_r0x00035af4;
      }
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00035f08;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $352FC */
void death_adder_estado_04(void)

{
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $3533C */
void death_adder_golpe_0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x15;
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
  *(undefined **)(obj + SCRIPT) = &switchD_00034efc::caseD_26;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  death_adder_estado_16();
  return;
}

/* $35376 */
/* WARNING: Removing unreachable block (ram,0x000352dc) */

void death_adder_estado_22(void)

{
  char cVar2;
  short sVar1;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  int unaff_A4;
  undefined4 *puVar8;
  undefined4 *a5;
  int obj;
  
  sVar4 = (short)unaff_D3;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x02') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    sub_353B2();
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      death_adder_estado_04();
      if (sVar4 < 0) {
        FUN_00035af4();
        return;
      }
LAB_0003531e:
                    /* WARNING: Could not recover jumptable at 0x0003532a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_03533c_00035c34 + (int)(short)(sVar4 * 4)))();
      return;
    }
    do {
      sVar4 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035c58;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00035af4();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00035af4();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      death_adder_estado_04();
      if (-1 < sVar4) goto LAB_0003531e;
      cVar2 = sub_34C90();
      if (cVar2 != '\0') {
LAB_0003532c:
        *(short *)(obj + TEMPORIZADOR) = (short)a5;
        *(undefined1 *)(obj + ESTADO) = 0x16;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035e9e;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        death_adder_estado_16();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x40;
        *(undefined2 *)(obj + ACEL_Z) = 0x40;
        death_adder_estado_04();
        sVar4 = (short)unaff_D3;
        if (-1 < sVar4) goto LAB_0003531e;
        cVar2 = sub_34C90();
        if (cVar2 != '\0') goto LAB_0003532c;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00035af4;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar4 = -0x30;
        puVar8 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00035074:
          a5 = puVar8;
          uVar3 = (sVar4 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
          uVar6 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((uVar6 < 3) && (sVar4 != 0)) {
            if (sVar4 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_000350a4:
                if (0x4f < (ushort)unaff_D3) {
                  uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar6 << 0x10) < 0) {
                    uVar6 = -uVar6;
                  }
                  if (uVar6 < 0xa0) goto LAB_0003532c;
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_000350a4;
              }
            }
          }
        }
        else {
          sVar4 = -0x30;
          puVar8 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00035074;
          sVar4 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar7 = &vaga_p1_esquerda;
          a5 = &objeto_jogador2;
          puVar8 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar7 = &vaga_p2_esquerda;
            a5 = (undefined4 *)0xffffc000;
            puVar8 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
          goto LAB_00035074;
          uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00035b70 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00035b70 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0003515e();
            return;
          }
        }
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_350EC();
          if (-1 < sVar1) {
            FUN_0003515e();
            return;
          }
        }
        else {
          sVar1 = sub_350EC();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0003515e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035dc0;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar4) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x20;
        }
        *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if (sVar4 < 0) goto LAB_0003526e;
        }
        else if (-1 < sVar4) {
LAB_0003526e:
          if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
            *(undefined1 *)(obj + ESTADO) = 1;
            FUN_00035af4();
            return;
          }
          goto code_r0x00035af4;
        }
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00035f08;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00035af4;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    } while( true );
  }
code_r0x00035af4:
  acelera_x();
  acelera_z();
  if (*(char *)(obj + ESTADO) == '\v') {
    gravidade_leve();
  }
  else {
    gravidade();
  }
  integra_posicao();
  colisao_cenario();
  if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
    *(ushort *)(obj + X) = camera_x + 0x30U;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
  }
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $3538E */
/* WARNING: Removing unreachable block (ram,0x000352dc) */

void death_adder_estado_16(void)

{
  char cVar2;
  short sVar1;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  int unaff_A4;
  undefined4 *puVar8;
  undefined4 *a5;
  int obj;
  
  sVar4 = (short)unaff_D3;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      death_adder_estado_04();
      if (sVar4 < 0) {
        FUN_00035af4();
        return;
      }
LAB_0003531e:
                    /* WARNING: Could not recover jumptable at 0x0003532a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_03533c_00035c34 + (int)(short)(sVar4 * 4)))();
      return;
    }
    do {
      sVar4 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035c58;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00035af4();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00035af4();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      death_adder_estado_04();
      if (-1 < sVar4) goto LAB_0003531e;
      cVar2 = sub_34C90();
      if (cVar2 != '\0') {
LAB_0003532c:
        *(short *)(obj + TEMPORIZADOR) = (short)a5;
        *(undefined1 *)(obj + ESTADO) = 0x16;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035e9e;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        death_adder_estado_16();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x40;
        *(undefined2 *)(obj + ACEL_Z) = 0x40;
        death_adder_estado_04();
        sVar4 = (short)unaff_D3;
        if (-1 < sVar4) goto LAB_0003531e;
        cVar2 = sub_34C90();
        if (cVar2 != '\0') goto LAB_0003532c;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00035af4;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar4 = -0x30;
        puVar8 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00035074:
          a5 = puVar8;
          uVar3 = (sVar4 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
          uVar6 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((uVar6 < 3) && (sVar4 != 0)) {
            if (sVar4 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_000350a4:
                if (0x4f < (ushort)unaff_D3) {
                  uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar6 << 0x10) < 0) {
                    uVar6 = -uVar6;
                  }
                  if (uVar6 < 0xa0) goto LAB_0003532c;
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_000350a4;
              }
            }
          }
        }
        else {
          sVar4 = -0x30;
          puVar8 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00035074;
          sVar4 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar7 = &vaga_p1_esquerda;
          a5 = &objeto_jogador2;
          puVar8 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar7 = &vaga_p2_esquerda;
            a5 = (undefined4 *)0xffffc000;
            puVar8 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
          goto LAB_00035074;
          uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00035b70 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00035b70 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0003515e();
            return;
          }
        }
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_350EC();
          if (-1 < sVar1) {
            FUN_0003515e();
            return;
          }
        }
        else {
          sVar1 = sub_350EC();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0003515e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035dc0;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar4) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x20;
        }
        *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if (sVar4 < 0) goto LAB_0003526e;
        }
        else if (-1 < sVar4) {
LAB_0003526e:
          if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
            *(undefined1 *)(obj + ESTADO) = 1;
            FUN_00035af4();
            return;
          }
          goto code_r0x00035af4;
        }
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00035f08;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00035af4;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    } while( true );
  }
code_r0x00035af4:
  acelera_x();
  acelera_z();
  if (*(char *)(obj + ESTADO) == '\v') {
    gravidade_leve();
  }
  else {
    gravidade();
  }
  integra_posicao();
  colisao_cenario();
  if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
    *(ushort *)(obj + X) = camera_x + 0x30U;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
  }
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $353B2 */
void sub_353B2(void)

{
  short sVar1;
  int obj;
  short *psVar2;
  
  psVar2 = &ram_D400;
  sVar1 = 0xf;
  do {
    if (*psVar2 == 0) {
      *psVar2 = -0x8000;
      *(code **)(psVar2 + 1) = death_adder_magia_a;
      *(undefined **)(psVar2 + 0x14) = &DAT_00036108;
      *(undefined1 *)((int)psVar2 + 0xb) = 0x61;
      psVar2[0x1c] = *(short *)(obj + TEMPORIZADOR);
      psVar2[0x16] = *(short *)(obj + X_BASE);
      psVar2[0x18] = *(short *)(obj + Z_BASE) + 1;
      psVar2[0x1a] = *(short *)(obj + Y_BASE);
      psVar2[6] = *(short *)(obj + DIRECAO_B7_COSTAS_B4);
      *(undefined1 *)((int)psVar2 + 0xd) = 1;
      *(undefined1 *)(psVar2 + 7) = 0;
      *(undefined1 *)((int)psVar2 + 0x23) = 0;
      *(undefined1 *)(psVar2 + 0x12) = 1;
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    psVar2 = psVar2 + 0x40;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $3542E  Manipulador de objeto. */
void death_adder_magia_a(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') {
    if (*(char *)(obj + 0x12) == '\x04') {
      sub_3546A();
    }
    else if (*(char *)(obj + 0x12) == '\x02') {
      *obj = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
  }
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $3546A */
void sub_3546A(void)

{
  short sVar1;
  int obj;
  short *psVar2;
  
  psVar2 = &ram_D400;
  sVar1 = 0xf;
  do {
    if (*psVar2 == 0) {
      *psVar2 = -0x8000;
      *(code **)(psVar2 + 1) = death_adder_magia_b;
      *(undefined ***)(psVar2 + 0x14) = &PTR_DAT_0003618e;
      *(undefined1 *)((int)psVar2 + 0xb) = 0x61;
      psVar2[6] = *(short *)(obj + DIRECAO_B7_COSTAS_B4);
      sVar1 = 0x38;
      if ((*(byte *)(psVar2 + 6) & 0x80) != 0) {
        sVar1 = -0x38;
      }
      psVar2[0x16] = *(short *)(obj + X_BASE) + sVar1;
      psVar2[0x1c] = *(short *)(obj + REGISTRO_DE_IA);
      psVar2[0x18] = *(short *)(obj + Z_BASE);
      psVar2[0x1a] = *(short *)(obj + Y_BASE);
      *(undefined1 *)((int)psVar2 + 0xd) = 1;
      *(undefined1 *)((int)psVar2 + 0x5b) = 0;
      *(undefined1 *)(psVar2 + 0x2c) = 0;
      *(undefined1 *)(psVar2 + 7) = 0;
      *(undefined1 *)((int)psVar2 + 0x23) = 0;
      *(undefined1 *)(psVar2 + 0x12) = 1;
      *(undefined1 *)((int)psVar2 + 0x25) = 0;
      psVar2[0x29] = -0x7f8;
      psVar2[0x21] = 0x1000;
      psVar2[0x24] = 0;
      psVar2[0x20] = 0;
      psVar2[0x23] = 0;
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    psVar2 = psVar2 + 0x40;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $35512  Manipulador de objeto. */
void death_adder_magia_b(void)

{
  short sVar1;
  undefined2 uVar2;
  char cVar3;
  int obj;
  
  if (((ushort)(camera_x + 8U) < *(ushort *)(obj + X_BASE)) &&
     ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
    restaura_posicao();
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(char *)(obj + 0x25) = *(char *)(obj + 0x25) + '\x01';
    if (3 < *(byte *)(obj + 0x25)) {
      *(undefined1 *)(obj + 0x25) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + ACEL_X);
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      }
      uVar2 = 0x2000;
      sVar1 = *(short *)(*(short *)(obj + REGISTRO_DE_IA) + 0x30);
      if (sVar1 != *(short *)(obj + Z_BASE)) {
        if ((short)(sVar1 - *(short *)(obj + Z_BASE)) < 0) {
          uVar2 = 0xe000;
        }
        *(undefined2 *)(obj + ALVO_VEL_Z) = uVar2;
        *(short *)(obj + ACEL_Z) = *(short *)(obj + ACEL_Z) + 0x100;
        if (0x2000 < *(ushort *)(obj + ACEL_Z)) {
          *(undefined2 *)(obj + ACEL_Z) = 0x2000;
        }
      }
      sub_35628();
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    script_com_caixa_salvando();
    *(undefined4 *)(obj + SCRIPT) =
         *(undefined4 *)(&DAT_00036176 + (short)((*(byte *)(obj + PASSO_DO_SCRIPT) & 3) * 4));
    cVar3 = sub_0ADB2();
    if (cVar3 != '\0') {
      *(undefined1 *)(obj + COLISAO) = 0xc0;
    }
    desenha_base_centro();
    return;
  }
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $35628 */
void sub_35628(void)

{
  short sVar1;
  int obj;
  short *psVar2;
  
  psVar2 = &ram_D400;
  sVar1 = 0xf;
  do {
    if (*psVar2 == 0) {
      *psVar2 = -0x8000;
      *(code **)(psVar2 + 1) = death_adder_magia_c;
      *(undefined ***)(psVar2 + 0x14) = &PTR_DAT_000362ac;
      *(undefined1 *)((int)psVar2 + 0xb) = 0x60;
      psVar2[6] = *(short *)(obj + DIRECAO_B7_COSTAS_B4);
      psVar2[0x16] = *(short *)(obj + X_BASE);
      psVar2[0x18] = *(short *)(obj + Z_BASE);
      psVar2[0x1a] = *(short *)(obj + Y_BASE);
      *(undefined1 *)((int)psVar2 + 0xd) = 1;
      *(undefined1 *)(psVar2 + 0x2c) = 0;
      *(undefined1 *)(psVar2 + 7) = 0;
      *(undefined1 *)((int)psVar2 + 0x23) = 0;
      *(undefined1 *)(psVar2 + 0x12) = 1;
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    psVar2 = psVar2 + 0x40;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $3569A  Manipulador de objeto. */
void death_adder_magia_c(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $356BC */
void death_adder_reacao_00(void)

{
  short sVar1;
  undefined2 uVar2;
  undefined **ppuVar3;
  undefined *puVar4;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar3 = (undefined **)&DAT_00035f20;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar3 = &PTR_DAT_00035f44;
    }
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar3;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar2 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar2 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar2;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
  puVar4 = &DAT_00035f98;
  if (*(char *)(obj + ENERGIA) == '\0') {
    ia_perde_registro();
    death_adder_estado_15();
    ram_ECCC = 1;
    sVar1 = *(short *)(obj + VEL_X) >> 1;
    *(short *)(obj + VEL_X) = sVar1;
    *(short *)(obj + ALVO_VEL_X) = sVar1;
    *(short *)(obj + VEL_Y) = *(short *)(obj + VEL_Y) >> 1;
    *(undefined1 *)(obj + ESTADO) = 0xb;
    puVar4 = &DAT_00035fe0;
  }
  *(undefined **)(obj + SCRIPT) = puVar4;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $356E2 */
void death_adder_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00035f44;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $356F6 */
void death_adder_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00035f74;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $35704 */
void death_adder_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00035f74;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $3574A */
void death_adder_estado_06(void)

{
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00034efe();
    return;
  }
  acelera_x();
  acelera_z();
  if (*(char *)(obj + ESTADO) == '\v') {
    gravidade_leve();
  }
  else {
    gravidade();
  }
  integra_posicao();
  colisao_cenario();
  if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
    *(ushort *)(obj + X) = camera_x + 0x30U;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
  }
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $35764 */
void death_adder_reacao_04(void)

{
  short sVar1;
  undefined2 uVar2;
  undefined *puVar3;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar2 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar2 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar2;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
  puVar3 = &DAT_00035f98;
  if (*(char *)(obj + ENERGIA) == '\0') {
    ia_perde_registro();
    death_adder_estado_15();
    ram_ECCC = 1;
    sVar1 = *(short *)(obj + VEL_X) >> 1;
    *(short *)(obj + VEL_X) = sVar1;
    *(short *)(obj + ALVO_VEL_X) = sVar1;
    *(short *)(obj + VEL_Y) = *(short *)(obj + VEL_Y) >> 1;
    *(undefined1 *)(obj + ESTADO) = 0xb;
    puVar3 = &DAT_00035fe0;
  }
  *(undefined **)(obj + SCRIPT) = puVar3;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $35806 */
void death_adder_estado_10(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00035af4();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_00036028;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined **)(obj + SCRIPT) = &DAT_00036058;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $35814 */
void death_adder_estado_12(void)

{
  int obj;
  
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_00036028;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined **)(obj + SCRIPT) = &DAT_00036058;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $3585E */
void death_adder_estado_13(void)

{
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00034efe();
    return;
  }
  acelera_x();
  acelera_z();
  if (*(char *)(obj + ESTADO) == '\v') {
    gravidade_leve();
  }
  else {
    gravidade();
  }
  integra_posicao();
  colisao_cenario();
  if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
    *(ushort *)(obj + X) = camera_x + 0x30U;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
  }
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $35878 */
void sub_35878(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined **)(obj + SCRIPT) = &DAT_00036058;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $358B4 */
void switchD_00034efc::caseD_e(void)

{
  int obj;
  
  acelera_x();
  acelera_z();
  if (*(char *)(obj + ESTADO) == '\v') {
    gravidade_leve();
  }
  else {
    gravidade();
  }
  integra_posicao();
  colisao_cenario();
  if (*(ushort *)(obj + X) <= (ushort)(camera_x + 0x30U)) {
    *(ushort *)(obj + X) = camera_x + 0x30U;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
  }
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $358B8 */
void death_adder_estado_15(void)

{
  int obj;
  
  *(undefined2 *)(obj + OBJETO_ACOPLADO) = 0x8000;
  *(code **)(obj + 0x82) = machado_lancado;
  *(undefined1 *)(obj + 0x8b) = 0x50;
  *(undefined1 *)(obj + 0x89) = 2;
  *(undefined1 *)(obj + 0x8d) = 0x81;
  *(undefined1 *)(obj + 0x8c) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
  *(undefined2 *)(obj + 0xac) = *(undefined2 *)(obj + X_BASE);
  *(undefined2 *)(obj + 0xb0) = *(undefined2 *)(obj + Z_BASE);
  *(short *)(obj + 0xb4) = *(short *)(obj + Y_BASE) + -0x40;
  *(undefined2 *)(obj + 0xcc) = 0xfc00;
  *(undefined **)(obj + 0xa8) = &DAT_00036080;
  *(undefined1 *)(obj + 0xa3) = 0;
  *(undefined1 *)(obj + 0xa4) = 1;
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $35924  Manipulador de objeto. */
void machado_lancado(void)

{
  int obj;
  
  restaura_posicao();
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined2 *)(obj + X) = *(undefined2 *)(obj + -0x54);
  if (*(ushort *)(obj + Y) <= *(ushort *)(obj + -0x4c)) {
    gravidade_leve();
    integra_y();
    script_com_caixa_salvando();
    desenha_base_centro();
    return;
  }
  *(undefined **)(obj + -0x58) = &DAT_00036070;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $35990 */
ushort sub_35990(void)

{
  short sVar1;
  ushort uVar2;
  undefined2 *obj;
  
  uVar2 = contador_de_quadros & 7;
  if ((contador_de_quadros & 7) != 0) {
    return uVar2;
  }
  sVar1 = obj[0x12];
  obj[0x12] = sVar1 + -1;
  if (sVar1 != 0) {
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *obj = 0;
  inimigos_vivos = 0;
  return uVar2;
}

/* $359BA */
void sub_359BA(void)

{
  short sVar1;
  int obj;
  short *psVar2;
  
  sub_0A802();
  ram_ECCC = 2;
  psVar2 = (short *)&ram_C400;
  sVar1 = 0xf;
  do {
    if (*psVar2 == 0) {
      *psVar2 = -0x8000;
      *(code **)(psVar2 + 1) = magia_no_chao;
      *(undefined1 *)((int)psVar2 + 0xb) = 0x5f;
      *(undefined1 *)((int)psVar2 + 9) = 2;
      *(undefined1 *)((int)psVar2 + 0xd) = 0x81;
      *(undefined1 *)(psVar2 + 6) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
      sVar1 = 0x10;
      if ((*(byte *)(psVar2 + 6) & 0x80) == 0) {
        sVar1 = -0x10;
      }
      psVar2[0x16] = *(short *)(obj + X_BASE) + sVar1;
      psVar2[0x18] = *(short *)(obj + Z_BASE);
      psVar2[0x1a] = *(short *)(obj + Y_BASE) + -6;
      *(undefined ***)(psVar2 + 0x14) = &PTR_DAT_000360e2;
      *(undefined1 *)((int)psVar2 + 0x23) = 0;
      *(undefined1 *)(psVar2 + 0x12) = 1;
      psVar2[0x13] = 0x78;
      *(undefined1 *)(psVar2 + 7) = 0;
      *(undefined1 *)(psVar2 + 0x1e) = 0;
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    psVar2 = psVar2 + 0x80;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $35AC0  Manipulador de objeto. */
void magia_no_chao(void)

{
  short sVar1;
  undefined2 *obj;
  
  restaura_posicao();
  sVar1 = obj[0x13];
  obj[0x13] = sVar1 + -1;
  if (sVar1 != 0) {
    script_com_caixa_salvando();
    desenha_base_centro();
    return;
  }
  if (*(char *)(obj + 0x1e) != '\0') {
    ram_ECCB = 0xff;
  }
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}
