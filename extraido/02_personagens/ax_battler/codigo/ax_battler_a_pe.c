/*
 * Golden Axe (Sega System 16B) - Ax Battler a pe: estados, golpes e scripts
 * Pseudo-C do Ghidra 12.1.3, ROM $0D398 a $0E87F. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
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
#define REGISTRO_DE_IA             0x38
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
#define GOLPES_QUE_RECEBE          0x72
#define GOLPES_QUE_DA              0x73
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B

/* $0D398 */
void cria_ax_battler(void)

{
  undefined *puVar1;
  int a5;
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x13;
  *(code **)(obj + MANIPULADOR) = ax_battler;
  puVar1 = &DAT_0000dfea;
  if (bonus_dos_gnomos != '\0') {
    puVar1 = &DAT_0000e854;
    *(undefined1 *)(obj + ESTADO) = 0x20;
    if (*(char *)(obj + NUMERO_DO_SLOT) != '\0') {
      *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
    }
  }
  *(undefined **)(obj + SCRIPT) = puVar1;
  *(undefined1 *)(obj + 0x71) = 0;
  *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x7f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
  *(undefined1 *)(a5 + 0x31) = 6;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0D3FE  Manipulador: golpe recebido, queda, controle e estado. */
/* WARNING: Control flow encountered bad instruction data */

void ax_battler(void)

{
  undefined1 *puVar1;
  byte bVar2;
  ushort uVar3;
  short sVar4;
  char cVar5;
  undefined2 uVar6;
  short unaff_D3w;
  byte bVar7;
  byte bVar8;
  code *pcVar9;
  undefined **ppuVar10;
  int unaff_A2;
  int iVar11;
  byte *obj;
  bool bVar12;
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x01')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  bVar7 = *obj;
  *obj = bVar7 & 0xfb;
  if ((bVar7 & 4) != 0) {
    pcVar9 = sub_0E880;
    if ((obj[1] != 1) && (pcVar9 = sub_0F4CC, obj[1] != 2)) {
      pcVar9 = sub_1007A;
    }
    (*pcVar9)();
                    /* WARNING: Could not recover jumptable at 0x0000d44e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)(obj + MANIPULADOR))();
    return;
  }
  iVar11 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_00da80_0000df7a + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_0DDD6();
  }
  bVar7 = *(byte *)(iVar11 + 0x1e);
  bVar8 = bVar7 & ~*(byte *)(iVar11 + 0x20);
  bVar2 = obj[ESTADO];
  uVar3 = (ushort)bVar2 * 2;
  bVar12 = CARRY2(uVar3,uVar3);
  puVar1 = *(undefined1 **)
            ((int)&switchD_0000d4b2::switchdataD_0000def6 + (int)(short)((ushort)bVar2 << 2));
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(bVar2) {
  case 0:
    while (jogador_quer_magia(), bVar12) {
      if ((bVar8 & 2) != 0) goto LAB_0000d93c;
      if (((bVar8 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar2 = bVar7 & 0xf0;
        bVar7 = bVar7 & 0xf0;
        if (bVar2 == 0) {
          FUN_0000de4c();
          return;
        }
code_r0x0000d50e:
        while( true ) {
          obj[ESTADO] = 1;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 4;
          bVar12 = false;
ax_estado_01_andando:
          jogador_quer_magia();
          if (!bVar12) goto LAB_0000da56;
          if (*(char *)(iVar11 + 0x2d) == '\0') {
            if ((bVar8 & 2) != 0) goto LAB_0000d93c;
            if (((bVar8 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0000d74c;
            obj[ACEL_X] = 0;
            obj[0x43] = 0x80;
            obj[ACEL_Z] = 0;
            obj[0x49] = 0x80;
            if ((bVar7 & 0xf0) != 0) {
              obj[0x25] = 0x3c;
              if ((bVar7 & 0xc0) == 0) {
                obj[ALVO_VEL_X] = 0;
                obj[0x45] = 0;
                obj[ALVO_VEL_Z] = 1;
                obj[0x4b] = 0x80;
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                if ((bVar7 & 0x10) == 0) {
                  *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                }
              }
              else {
                if ((bVar7 & 0x30) == 0) {
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                  obj[ALVO_VEL_Z] = 0;
                  obj[0x4b] = 0;
                  obj[ALVO_VEL_X] = 0xfe;
                  obj[0x45] = 0x80;
                }
                else {
                  obj[ACEL_X] = 0;
                  obj[0x43] = 0x5a;
                  obj[ACEL_Z] = 0;
                  obj[0x49] = 0x5a;
                  obj[ALVO_VEL_X] = 0xfe;
                  obj[0x45] = 0xf0;
                  obj[ALVO_VEL_Z] = 1;
                  obj[0x4b] = 0x10;
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                  if ((bVar7 & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                  }
                }
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                if ((bVar7 & 0x80) == 0) {
                  *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                }
              }
              ppuVar10 = &PTR_DAT_0000e03e;
              if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                ppuVar10 = &PTR_DAT_0000e092;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar10;
              FUN_0000de4c();
              return;
            }
            if (((ram_EC26 & 0x40) == 0) &&
               (bVar7 = obj[0x25] - 1, obj[0x25] = bVar7, bVar7 == 0))
            goto code_r0x0000d4b4;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
              FUN_0000de4c();
              return;
            }
            goto code_r0x0000de4c;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e0e6;
          bVar12 = false;
ax_estado_02_correndo:
          jogador_quer_magia();
          if (!bVar12) goto LAB_0000da56;
          if ((bVar8 & 2) == 0) break;
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0000e580;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
ax_estado_03_ataque_correndo:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_0000de4c();
              return;
            }
            goto code_r0x0000de4c;
          }
          bVar7 = 0x80;
          bVar8 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_0000d50e();
            return;
          }
        }
        if (((bVar8 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
          uVar6 = 0x100;
          if (*(short *)(obj + VEL_X) < 0) {
            uVar6 = 0xff00;
          }
          *(undefined2 *)(obj + VEL_X) = uVar6;
          FUN_0000d744();
          return;
        }
        if ((obj[COLISAO] & 0xc0) == 0) {
          obj[ACEL_X] = 0;
          obj[0x43] = 0x80;
          if ((bVar7 & 0xf0) == 0x80) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            obj[ALVO_VEL_X] = 0xfc;
            obj[0x45] = 0;
            FUN_0000de4c();
            return;
          }
          if ((bVar7 & 0xf0) == 0x40) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
            obj[ALVO_VEL_X] = 4;
            obj[0x45] = 0;
            FUN_0000de4c();
            return;
          }
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e03e;
          FUN_0000d50e();
          return;
        }
      }
      else {
LAB_0000d74c:
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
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
        obj[ACEL_Z] = 0;
        obj[0x49] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
ax_estado_04_salto:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x0000de4c;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] == 1) {
            uVar6 = 64000;
            if (obj[ESTADO] != 4) {
              uVar6 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar6;
            if ((bVar7 & 0xc0) != 0) {
              uVar6 = 0xff00;
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
              if ((bVar7 & 0x80) == 0) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                uVar6 = 0x100;
              }
              *(undefined2 *)(obj + VEL_X) = uVar6;
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar6;
              FUN_0000de4c();
              return;
            }
          }
          goto code_r0x0000de4c;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          if ((bVar8 & 2) != 0) {
                    /* WARNING: Subroutine does not return */
            toca_som();
          }
          goto LAB_0000d802;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
LAB_0000d83c:
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_0000de4c();
          return;
        }
      }
code_r0x0000d4b4:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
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
      bVar7 = 0;
      bVar8 = 0;
      bVar12 = false;
    }
    goto LAB_0000da56;
  case 1:
    goto ax_estado_01_andando;
  case 2:
    goto ax_estado_02_correndo;
  case 3:
    goto ax_estado_03_ataque_correndo;
  case 4:
  case 5:
    goto ax_estado_04_salto;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0000d4b4();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0000de4c();
      return;
    }
LAB_0000dd54:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      sub_0A824();
      obj[ENERGIA] = 0;
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0x13;
      *(undefined **)(obj + SCRIPT) = &DAT_0000e83c;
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
    obj[ESTADO] = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e80c;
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
  case 0xc:
  case 0xd:
  case 0xe:
  case 0x10:
    if (obj[PASSO_DO_SCRIPT] == 4) {
      sVar4 = -0x40;
      uVar6 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar4 = 0x40;
        uVar6 = 0x300;
      }
      *(short *)(obj + X) = sVar4 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar6;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar6;
      FUN_0000de4c();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_0000dd54;
    }
    break;
  case 0xf:
    if (obj[PASSO_DO_SCRIPT] == 3) {
      sVar4 = -0x18;
      uVar6 = 0xff80;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar4 = 0x18;
        uVar6 = 0x80;
      }
      *(short *)(obj + X) = sVar4 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x68;
      obj[VEL_Y] = 0xfc;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar6;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar6;
      FUN_0000de4c();
      return;
    }
    if ((2 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      if (obj[ENERGIA] == 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_0000dd54;
    }
    break;
  case 0x11:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[ESTADO] = 10;
      *(undefined **)(obj + SCRIPT) = &DAT_0000e7dc;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[VEL_Y] = 0xff;
      obj[0x4d] = 0;
      obj[COLISAO] = obj[COLISAO] & 0xef;
      obj[0x1a] = 0;
      obj[0x1b] = 0;
      return;
    }
    break;
  case 0x12:
    goto ax_estado_18_levantando;
  case 0x13:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      libera_paleta();
      obj[VULNERABILIDADE] = 0;
      *(byte *)(int)*(short *)(iVar11 + 0x1c) = *(byte *)(int)*(short *)(iVar11 + 0x1c) | 0x20;
      oculta_sprite();
      obj[FLAGS] = 0;
      obj[1] = 0;
      return;
    }
    break;
  default:
    goto code_r0x0000da14;
  case 0x1b:
    obj[0xd] = obj[0xd] | 0x80;
code_r0x0000da14:
    if (obj[PASSO_DO_SCRIPT] == 0) {
      bVar12 = obj[DURACAO_DO_PASSO] < 2;
      if (!bVar12) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0000d4b4;
        jogador_quer_magia();
        if (bVar12) {
          if ((bVar8 & 2) == 0) {
            if (((bVar8 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0000d74c;
            bVar2 = bVar7 & 0xf0;
            bVar7 = bVar7 & 0xf0;
            if (bVar2 != 0) goto code_r0x0000d50e;
            FUN_0000de4c();
            return;
          }
LAB_0000d93c:
          if ((bVar8 & 6) != 6) {
            jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000d95e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_00d960_0000dfc6 + (int)(short)(unaff_D3w * 4)))();
            return;
          }
          obj[SOM_DO_GOLPE] = 0xbe;
          obj[ESTADO] = 0x1c;
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
          ppuVar10 = (undefined **)&DAT_0000e4d6;
        }
        else {
LAB_0000da56:
          magia_em_curso = '\x01';
          ram_ECA1 = ram_ED09;
          obj[ESTADO] = 0x1f;
          ppuVar10 = &PTR_DAT_0000e002;
        }
        goto LAB_0000d9e4;
      }
    }
    break;
  case 0x1d:
    if ((bVar7 & 2) == 0) {
      obj[0x25] = 1;
    }
    if ((obj[COLISAO] & 0x10) != 0) goto LAB_0000d83c;
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      if ((obj[0x25] != 0) ||
         ((ushort)(*(short *)(obj + ALTURA_DO_CHAO) - *(short *)(obj + Y)) < 0x50)) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
        FUN_0000d7da();
        return;
      }
      obj[ESTADO] = 0x1e;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e61a;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      goto ax_estado_30_ataque_descendente;
    }
    break;
  case 0x1e:
ax_estado_30_ataque_descendente:
    if ((obj[COLISAO] & 0x10) != 0) goto LAB_0000d83c;
LAB_0000d802:
    obj[ALVO_VEL_X] = 0;
    obj[0x45] = 0;
    obj[ACEL_X] = 0;
    obj[0x43] = 0x10;
    if ((bVar7 & 0xc0) != 0) {
      uVar6 = 0xff00;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
      if ((bVar7 & 0x80) == 0) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        uVar6 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar6;
      FUN_0000de4c();
      return;
    }
    break;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar11 + 0x30) = 0;
      FUN_0000d4b4();
      return;
    }
    break;
  case 0x20:
    if (bonus_dos_gnomos < 0x5a) {
      obj[PASSO_DO_SCRIPT] = 1;
      obj[DURACAO_DO_PASSO] = 2;
      FUN_0000de4c();
      return;
    }
    goto ax_estado_18_levantando;
  case 0x21:
    if ((obj[COLISAO] & 0x10) == 0) goto ax_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_0000e634;
      goto LAB_0000dae0;
    }
  case 0x22:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0000e664;
LAB_0000dae0:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x23:
    if ((obj[COLISAO] & 0x10) == 0) goto ax_reacao_04;
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0000e694;
    goto LAB_0000dae0;
  case 0x24:
    if ((obj[COLISAO] & 0x10) != 0) {
      obj[ESTADO] = 9;
      ppuVar10 = (undefined **)&DAT_0000e694;
      goto LAB_0000dae0;
    }
  case 0x25:
  case 0x26:
    goto ax_reacao_04;
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2b:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e700;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0xd;
    obj[VEL_X] = 0;
    obj[0x41] = 0;
    obj[ALVO_VEL_X] = 0;
    obj[0x45] = 0;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    return;
  case 0x2a:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xf;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e760;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 7;
    obj[VEL_X] = 0;
    obj[0x41] = 0;
    obj[ALVO_VEL_X] = 0;
    obj[0x45] = 0;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    return;
  case 0x2c:
    if ((obj[COLISAO] & 0x10) != 0) {
      obj[GOLPE_RECEBIDO] = 0xff;
      obj[ESTADO] = 0x11;
      ppuVar10 = (undefined **)&DAT_0000e7c0;
      goto LAB_0000dae0;
    }
    goto ax_reacao_04;
  case 0x2d:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2e:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2f:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x30:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x31:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x32:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x33:
    *puVar1 = *puVar1;
    *(byte *)(unaff_A2 + 8) = *(byte *)(unaff_A2 + 8) | 1;
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x34:
    obj[SOM_DO_GOLPE] = 0x90;
    if (obj[ESTADO] != 0x15) {
      obj[ESTADO] = 0x14;
      ppuVar10 = (undefined **)&switchD_0000d4b2::caseD_2d;
      goto LAB_0000d9e4;
    }
  case 0x35:
    obj[ESTADO] = 0x16;
    ppuVar10 = (undefined **)0xe25e;
    goto LAB_0000d9e4;
  case 0x36:
    obj[ESTADO] = 0x17;
    ppuVar10 = (undefined **)0xe2d8;
    goto LAB_0000d9e4;
  case 0x37:
    obj[ESTADO] = 0x18;
    ppuVar10 = (undefined **)0xe338;
    goto LAB_0000d9e4;
  case 0x38:
    obj[SOM_DO_GOLPE] = 0x90;
    obj[ESTADO] = 0x19;
    ppuVar10 = (undefined **)&switchD_0000d4b2::caseD_31;
    goto LAB_0000d9e4;
  case 0x39:
    obj[ESTADO] = 0x1a;
    ppuVar10 = (undefined **)&switchD_0000d4b2::caseD_32;
    goto LAB_0000d9e4;
  case 0x3a:
    obj[ESTADO] = 0x1b;
    obj[0xd] = obj[0xd] | 0x80;
    ppuVar10 = (undefined **)0xe482;
LAB_0000d9e4:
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
    ax_estado_20_golpe_1();
    return;
  case 0x3b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x0000de4c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[TEMPORIZADOR] != 0) {
    obj[TEMPORIZADOR] = obj[TEMPORIZADOR] - 1;
    obj[0x6c] = 0;
    obj[0x6d] = 0;
    obj[0x6e] = 0;
    obj[0x6f] = 0;
  }
  if (obj[ESTADO] != 0x1b) {
    cVar5 = aplica_golpe();
    if (cVar5 == '\0') goto LAB_0000dec2;
    if (obj[ESTADO] == 0x14) {
      obj[ESTADO] = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0000dec2:
  if ((obj[ESTADO] == 0x13) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
ax_estado_18_levantando:
  if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
    obj[TEMPORIZADOR] = 0x78;
    obj[VULNERABILIDADE] = 0;
    FUN_0000d4b4();
    return;
  }
  goto code_r0x0000de4c;
ax_reacao_04:
  obj[GOLPE_RECEBIDO] = 0xff;
  obj[ESTADO] = 10;
  obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
  obj[GOLPE_RECEBIDO] = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e6b8;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 1;
  obj[VEL_Z] = 0;
  obj[0x47] = 0;
  obj[ALVO_VEL_Z] = 0;
  obj[0x4b] = 0;
  uVar6 = 0xfe80;
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
    uVar6 = 0x180;
  }
  obj[VEL_Y] = 0xfc;
  obj[0x4d] = 0;
  *(undefined2 *)(obj + VEL_X) = uVar6;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar6;
  obj[COLISAO] = obj[COLISAO] & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0D4E2 */
void ax_estado_00_parado(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  byte unaff_D7b;
  undefined **ppuVar4;
  int a5;
  int obj;
  undefined1 in_CF;
  bool bVar5;
  
  do {
    jogador_quer_magia();
    if (!(bool)in_CF) {
LAB_0000da56:
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_0000e002;
LAB_0000d9e4:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      ax_estado_20_golpe_1();
      return;
    }
    if ((unaff_D7b & 2) != 0) {
LAB_0000d93c:
      if ((unaff_D7b & 6) != 6) {
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000d95e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_00d960_0000dfc6 + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
      *(undefined1 *)(obj + ESTADO) = 0x1c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
      ppuVar4 = (undefined **)&DAT_0000e4d6;
      goto LAB_0000d9e4;
    }
    if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0000d74c:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
            uVar3 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar3 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar3;
            if ((unaff_D6w & 0xc0) != 0) {
              uVar3 = 0xff00;
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              if ((unaff_D6w & 0x80) == 0) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                uVar3 = 0x100;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
              FUN_0000de4c();
              return;
            }
          }
        }
        else {
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_0000de4c();
              return;
            }
            goto FUN_0000d4b4;
          }
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          if ((unaff_D7b & 2) != 0) {
                    /* WARNING: Subroutine does not return */
            toca_som();
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          if ((unaff_D6w & 0xc0) != 0) {
            uVar3 = 0xff00;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
            if ((unaff_D6w & 0x80) == 0) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
              uVar3 = 0x100;
            }
            *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
            FUN_0000de4c();
            return;
          }
        }
      }
code_r0x0000de4c:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      if (*(char *)(obj + TEMPORIZADOR) != '\0') {
        *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
        *(undefined4 *)(obj + 0x6c) = 0;
      }
      if (*(char *)(obj + ESTADO) != '\x1b') {
        cVar2 = aplica_golpe();
        if (cVar2 == '\0') goto LAB_0000dec2;
        if (*(char *)(obj + ESTADO) == '\x14') {
          *(undefined1 *)(obj + ESTADO) = 0x15;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
          goto LAB_0000dec2;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_0000dec2:
      if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
        oculta_sprite();
        return;
      }
      desenha_base_centro();
      return;
    }
    uVar1 = unaff_D6w & 0xf0;
    unaff_D6w = unaff_D6w & 0xf0;
    if (uVar1 == 0) {
      FUN_0000de4c();
      return;
    }
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
      bVar5 = false;
      jogador_quer_magia();
      if (!bVar5) goto LAB_0000da56;
      if (*(char *)(a5 + 0x2d) == '\0') {
        if ((unaff_D7b & 2) != 0) goto LAB_0000d93c;
        if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_0000d74c;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(undefined2 *)(obj + ACEL_Z) = 0x80;
        if (unaff_D6w != 0) {
          *(undefined1 *)(obj + 0x25) = 0x3c;
          if ((unaff_D6w & 0xc0) == 0) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0x180;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
            if ((unaff_D6w & 0x10) == 0) {
              *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
            }
          }
          else {
            if ((unaff_D6w & 0x30) == 0) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
            }
            else {
              *(undefined2 *)(obj + ACEL_X) = 0x5a;
              *(undefined2 *)(obj + ACEL_Z) = 0x5a;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfef0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0x110;
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
              if ((unaff_D6w & 0x10) == 0) {
                *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
              }
            }
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
            if ((unaff_D6w & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            }
          }
          ppuVar4 = &PTR_DAT_0000e03e;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_0000e092;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_0000de4c();
          return;
        }
        if (((ram_EC26 & 0x40) == 0) &&
           (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
           cVar2 == '\0')) goto FUN_0000d4b4;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
          *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
          FUN_0000de4c();
          return;
        }
        goto code_r0x0000de4c;
      }
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e0e6;
      bVar5 = false;
      jogador_quer_magia();
      if (!bVar5) goto LAB_0000da56;
      if ((unaff_D7b & 2) == 0) break;
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined **)(obj + SCRIPT) = &DAT_0000e580;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          FUN_0000de4c();
          return;
        }
        goto code_r0x0000de4c;
      }
      unaff_D6w = 0x80;
      unaff_D7b = 0;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        FUN_0000d50e();
        return;
      }
    }
    if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_0000d744();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (unaff_D6w == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0000de4c();
        return;
      }
      if (unaff_D6w != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e03e;
        FUN_0000d50e();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_0000de4c();
      return;
    }
FUN_0000d4b4:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7b = 0;
    in_CF = 0;
  } while( true );
}

/* $0D51E */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */

void ax_estado_01_andando(void)

{
  char cVar1;
  undefined2 uVar2;
  short unaff_D3w;
  ushort unaff_D6w;
  byte unaff_D7b;
  undefined **ppuVar3;
  int a5;
  int obj;
  bool bVar4;
  undefined1 in_CF;
  
  do {
    jogador_quer_magia();
    if (!(bool)in_CF) {
LAB_0000da56:
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar3 = &PTR_DAT_0000e002;
LAB_0000d9e4:
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      ax_estado_20_golpe_1();
      return;
    }
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7b & 2) == 0) {
        if (((unaff_D7b & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
          *(undefined2 *)(obj + ACEL_X) = 0x80;
          *(undefined2 *)(obj + ACEL_Z) = 0x80;
          if ((unaff_D6w & 0xf0) != 0) {
            *(undefined1 *)(obj + 0x25) = 0x3c;
            if ((unaff_D6w & 0xc0) == 0) {
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0x180;
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
              if ((unaff_D6w & 0x10) == 0) {
                *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
              }
            }
            else {
              if ((unaff_D6w & 0x30) == 0) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
              }
              else {
                *(undefined2 *)(obj + ACEL_X) = 0x5a;
                *(undefined2 *)(obj + ACEL_Z) = 0x5a;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfef0;
                *(undefined2 *)(obj + ALVO_VEL_Z) = 0x110;
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                if ((unaff_D6w & 0x10) == 0) {
                  *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
                }
              }
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              if ((unaff_D6w & 0x80) == 0) {
                *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
              }
            }
            ppuVar3 = &PTR_DAT_0000e03e;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar3 = &PTR_DAT_0000e092;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar3;
            FUN_0000de4c();
            return;
          }
          if (((ram_EC26 & 0x40) == 0) &&
             (cVar1 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar1,
             cVar1 == '\0')) goto FUN_0000d4b4;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0000de4c();
            return;
          }
        }
        else {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
                uVar2 = 64000;
                if (*(char *)(obj + ESTADO) != '\x04') {
                  uVar2 = 0xf800;
                }
                *(undefined2 *)(obj + VEL_Y) = uVar2;
                if ((unaff_D6w & 0xc0) != 0) {
                  uVar2 = 0xff00;
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  if ((unaff_D6w & 0x80) == 0) {
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                    uVar2 = 0x100;
                  }
                  *(undefined2 *)(obj + VEL_X) = uVar2;
                  *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
                  FUN_0000de4c();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_0000de4c();
                  return;
                }
                goto FUN_0000d4b4;
              }
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
              }
              if ((unaff_D7b & 2) != 0) {
                    /* WARNING: Subroutine does not return */
                toca_som();
              }
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0x10;
              if ((unaff_D6w & 0xc0) != 0) {
                uVar2 = 0xff00;
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                if ((unaff_D6w & 0x80) == 0) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  uVar2 = 0x100;
                }
                *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
                FUN_0000de4c();
                return;
              }
            }
          }
        }
code_r0x0000de4c:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        sub_0AF7A();
        colisao_cenario();
        script_com_caixa_salvando();
        toca_som_do_golpe();
        if (*(char *)(obj + TEMPORIZADOR) != '\0') {
          *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
          *(undefined4 *)(obj + 0x6c) = 0;
        }
        if (*(char *)(obj + ESTADO) != '\x1b') {
          cVar1 = aplica_golpe();
          if (cVar1 == '\0') goto LAB_0000dec2;
          if (*(char *)(obj + ESTADO) == '\x14') {
            *(undefined1 *)(obj + ESTADO) = 0x15;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
            goto LAB_0000dec2;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_0000dec2:
        if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
          oculta_sprite();
          return;
        }
        desenha_base_centro();
        return;
      }
      if ((unaff_D7b & 6) != 6) {
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000d95e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_00d960_0000dfc6 + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
      *(undefined1 *)(obj + ESTADO) = 0x1c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
      ppuVar3 = (undefined **)&DAT_0000e4d6;
      goto LAB_0000d9e4;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e0e6;
    bVar4 = false;
    jogador_quer_magia();
    if (!bVar4) goto LAB_0000da56;
    if ((unaff_D7b & 2) == 0) {
      if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar2 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar2 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar2;
        FUN_0000d744();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0000de4c();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_0000de4c();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e03e;
        FUN_0000d50e();
        return;
      }
FUN_0000d4b4:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      jogador_quer_magia();
      if (bVar4) {
        FUN_0000de4c();
        return;
      }
      goto LAB_0000da56;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e580;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_0000de4c();
        return;
      }
      goto code_r0x0000de4c;
    }
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_0000d50e();
      return;
    }
    unaff_D6w = 0x80;
    unaff_D7b = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
    in_CF = 0;
  } while( true );
}

/* $0D652 */
/* WARNING: Removing unreachable block (ram,0x0000d93c) */
/* WARNING: Removing unreachable block (ram,0x0000d948) */
/* WARNING: Removing unreachable block (ram,0x0000d872) */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */
/* WARNING: Removing unreachable block (ram,0x0000d53c) */
/* WARNING: Removing unreachable block (ram,0x0000d74c) */
/* WARNING: Removing unreachable block (ram,0x0000d78e) */
/* WARNING: Removing unreachable block (ram,0x0000d790) */
/* WARNING: Removing unreachable block (ram,0x0000d79a) */
/* WARNING: Removing unreachable block (ram,0x0000d7a6) */
/* WARNING: Removing unreachable block (ram,0x0000d7aa) */
/* WARNING: Removing unreachable block (ram,0x0000d7b6) */
/* WARNING: Removing unreachable block (ram,0x0000d7c6) */
/* WARNING: Removing unreachable block (ram,0x0000d7ce) */
/* WARNING: Removing unreachable block (ram,0x0000d7da) */
/* WARNING: Removing unreachable block (ram,0x0000d7e2) */
/* WARNING: Removing unreachable block (ram,0x0000d7f4) */
/* WARNING: Removing unreachable block (ram,0x0000d7fa) */
/* WARNING: Removing unreachable block (ram,0x0000d802) */
/* WARNING: Removing unreachable block (ram,0x0000d814) */
/* WARNING: Removing unreachable block (ram,0x0000d824) */
/* WARNING: Removing unreachable block (ram,0x0000d82c) */
/* WARNING: Removing unreachable block (ram,0x0000d834) */
/* WARNING: Removing unreachable block (ram,0x0000d83c) */
/* WARNING: Removing unreachable block (ram,0x0000d864) */
/* WARNING: Removing unreachable block (ram,0x0000d86e) */
/* WARNING: Removing unreachable block (ram,0x0000d5a0) */
/* WARNING: Removing unreachable block (ram,0x0000d5c4) */
/* WARNING: Removing unreachable block (ram,0x0000d9ce) */
/* WARNING: Removing unreachable block (ram,0x0000d5d0) */
/* WARNING: Removing unreachable block (ram,0x0000d60e) */
/* WARNING: Removing unreachable block (ram,0x0000d558) */
/* WARNING: Removing unreachable block (ram,0x0000d560) */
/* WARNING: Removing unreachable block (ram,0x0000d568) */
/* WARNING: Removing unreachable block (ram,0x0000d57a) */
/* WARNING: Removing unreachable block (ram,0x0000d582) */

void ax_estado_02_correndo(void)

{
  undefined2 uVar1;
  char cVar2;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar3;
  int a5;
  int obj;
  bool bVar4;
  undefined1 in_CF;
  
  do {
    jogador_quer_magia();
    if (!(bool)in_CF) {
LAB_0000da56:
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e002;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      ax_estado_20_golpe_1();
      return;
    }
    if ((unaff_D7 & 2) == 0) {
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar1 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar1 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar1;
        FUN_0000d744();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0000de4c();
          return;
        }
        if ((unaff_D6w & 0xf0) != 0x40) {
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e03e;
          FUN_0000d50e();
          return;
        }
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0000de4c();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      jogador_quer_magia();
      if (bVar4) {
        FUN_0000de4c();
        return;
      }
      goto LAB_0000da56;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e580;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_0000de4c();
        return;
      }
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      if (*(char *)(obj + TEMPORIZADOR) != '\0') {
        *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
        *(undefined4 *)(obj + 0x6c) = 0;
      }
      if (*(char *)(obj + ESTADO) != '\x1b') {
        cVar2 = aplica_golpe();
        if (cVar2 == '\0') goto LAB_0000dec2;
        if (*(char *)(obj + ESTADO) == '\x14') {
          *(undefined1 *)(obj + ESTADO) = 0x15;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
          goto LAB_0000dec2;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_0000dec2:
      if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
        oculta_sprite();
        return;
      }
      desenha_base_centro();
      return;
    }
    unaff_D6w = 0x80;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_0000d50e();
      return;
    }
    unaff_D7 = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
    bVar4 = false;
    jogador_quer_magia();
    if (!bVar4) goto LAB_0000da56;
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar3 = &PTR_DAT_0000e03e;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_0000e092;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_0000de4c();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e0e6;
    in_CF = 0;
  } while( true );
}

/* $0D6FA */
/* WARNING: Removing unreachable block (ram,0x0000d93c) */
/* WARNING: Removing unreachable block (ram,0x0000d948) */
/* WARNING: Removing unreachable block (ram,0x0000d9ce) */
/* WARNING: Removing unreachable block (ram,0x0000d668) */
/* WARNING: Removing unreachable block (ram,0x0000d670) */
/* WARNING: Removing unreachable block (ram,0x0000d67a) */
/* WARNING: Removing unreachable block (ram,0x0000d67c) */
/* WARNING: Removing unreachable block (ram,0x0000d6d2) */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */
/* WARNING: Removing unreachable block (ram,0x0000d872) */
/* WARNING: Removing unreachable block (ram,0x0000d6a0) */
/* WARNING: Removing unreachable block (ram,0x0000d6a6) */
/* WARNING: Removing unreachable block (ram,0x0000d558) */
/* WARNING: Removing unreachable block (ram,0x0000d560) */
/* WARNING: Removing unreachable block (ram,0x0000d568) */
/* WARNING: Removing unreachable block (ram,0x0000d57a) */
/* WARNING: Removing unreachable block (ram,0x0000d582) */
/* WARNING: Removing unreachable block (ram,0x0000d60e) */
/* WARNING: Removing unreachable block (ram,0x0000d53c) */
/* WARNING: Removing unreachable block (ram,0x0000d74c) */
/* WARNING: Removing unreachable block (ram,0x0000d78e) */
/* WARNING: Removing unreachable block (ram,0x0000d790) */
/* WARNING: Removing unreachable block (ram,0x0000d79a) */
/* WARNING: Removing unreachable block (ram,0x0000d7a6) */
/* WARNING: Removing unreachable block (ram,0x0000d7aa) */
/* WARNING: Removing unreachable block (ram,0x0000d7b6) */
/* WARNING: Removing unreachable block (ram,0x0000d7da) */
/* WARNING: Removing unreachable block (ram,0x0000d834) */
/* WARNING: Removing unreachable block (ram,0x0000d83c) */
/* WARNING: Removing unreachable block (ram,0x0000d864) */
/* WARNING: Removing unreachable block (ram,0x0000d86e) */
/* WARNING: Removing unreachable block (ram,0x0000d7e2) */
/* WARNING: Removing unreachable block (ram,0x0000d7f4) */
/* WARNING: Removing unreachable block (ram,0x0000d7fa) */
/* WARNING: Removing unreachable block (ram,0x0000d814) */
/* WARNING: Removing unreachable block (ram,0x0000d824) */
/* WARNING: Removing unreachable block (ram,0x0000d82c) */
/* WARNING: Removing unreachable block (ram,0x0000d7c6) */
/* WARNING: Removing unreachable block (ram,0x0000d7ce) */
/* WARNING: Removing unreachable block (ram,0x0000d5d0) */
/* WARNING: Removing unreachable block (ram,0x0000d5e6) */
/* WARNING: Removing unreachable block (ram,0x0000d6b2) */
/* WARNING: Removing unreachable block (ram,0x0000d5a0) */

void ax_estado_03_ataque_correndo(void)

{
  char cVar1;
  undefined **ppuVar2;
  int a5;
  int obj;
  bool bVar3;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_0000d50e();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
    bVar3 = false;
    jogador_quer_magia();
    if (bVar3) {
      if (*(char *)(a5 + 0x2d) == '\0') {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(undefined2 *)(obj + ACEL_Z) = 0x80;
        *(undefined1 *)(obj + 0x25) = 0x3c;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        ppuVar2 = &PTR_DAT_0000e03e;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
          ppuVar2 = &PTR_DAT_0000e092;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar2;
        FUN_0000de4c();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e0e6;
      bVar3 = false;
      jogador_quer_magia();
      if (bVar3) {
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
          *(undefined2 *)(obj + ACEL_X) = 0x80;
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0000de4c();
          return;
        }
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar3 = false;
        jogador_quer_magia();
        if (bVar3) {
          FUN_0000de4c();
          return;
        }
      }
    }
    magia_em_curso = 1;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e002;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    ax_estado_20_golpe_1();
    return;
  }
  if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    FUN_0000de4c();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0D784 */
/* WARNING: Removing unreachable block (ram,0x0000d50e) */
/* WARNING: Removing unreachable block (ram,0x0000d526) */
/* WARNING: Removing unreachable block (ram,0x0000d52e) */
/* WARNING: Removing unreachable block (ram,0x0000d93c) */
/* WARNING: Removing unreachable block (ram,0x0000d948) */
/* WARNING: Removing unreachable block (ram,0x0000d9ce) */
/* WARNING: Removing unreachable block (ram,0x0000d536) */
/* WARNING: Removing unreachable block (ram,0x0000d53c) */
/* WARNING: Removing unreachable block (ram,0x0000d546) */
/* WARNING: Removing unreachable block (ram,0x0000d58a) */
/* WARNING: Removing unreachable block (ram,0x0000d5d0) */
/* WARNING: Removing unreachable block (ram,0x0000d5e6) */
/* WARNING: Removing unreachable block (ram,0x0000d598) */
/* WARNING: Removing unreachable block (ram,0x0000d5f2) */
/* WARNING: Removing unreachable block (ram,0x0000d5a0) */
/* WARNING: Removing unreachable block (ram,0x0000d5c4) */
/* WARNING: Removing unreachable block (ram,0x0000d602) */
/* WARNING: Removing unreachable block (ram,0x0000d60e) */
/* WARNING: Removing unreachable block (ram,0x0000d618) */
/* WARNING: Removing unreachable block (ram,0x0000d624) */
/* WARNING: Removing unreachable block (ram,0x0000d628) */
/* WARNING: Removing unreachable block (ram,0x0000d558) */
/* WARNING: Removing unreachable block (ram,0x0000d560) */
/* WARNING: Removing unreachable block (ram,0x0000d568) */
/* WARNING: Removing unreachable block (ram,0x0000d57a) */
/* WARNING: Removing unreachable block (ram,0x0000d582) */
/* WARNING: Removing unreachable block (ram,0x0000d630) */
/* WARNING: Removing unreachable block (ram,0x0000d65a) */
/* WARNING: Removing unreachable block (ram,0x0000d662) */
/* WARNING: Removing unreachable block (ram,0x0000d6d2) */
/* WARNING: Removing unreachable block (ram,0x0000d702) */
/* WARNING: Removing unreachable block (ram,0x0000d708) */
/* WARNING: Removing unreachable block (ram,0x0000d720) */
/* WARNING: Removing unreachable block (ram,0x0000d712) */
/* WARNING: Removing unreachable block (ram,0x0000d72c) */
/* WARNING: Removing unreachable block (ram,0x0000d73c) */
/* WARNING: Removing unreachable block (ram,0x0000d668) */
/* WARNING: Removing unreachable block (ram,0x0000d670) */
/* WARNING: Removing unreachable block (ram,0x0000d67a) */
/* WARNING: Removing unreachable block (ram,0x0000d67c) */
/* WARNING: Removing unreachable block (ram,0x0000d684) */
/* WARNING: Removing unreachable block (ram,0x0000d690) */
/* WARNING: Removing unreachable block (ram,0x0000d6c2) */
/* WARNING: Removing unreachable block (ram,0x0000d6a0) */
/* WARNING: Removing unreachable block (ram,0x0000d6a6) */
/* WARNING: Removing unreachable block (ram,0x0000d6b2) */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */
/* WARNING: Removing unreachable block (ram,0x0000d74c) */

void ax_estado_04_salto(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
  uint unaff_D7;
  int obj;
  bool bVar3;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        uVar2 = 64000;
        if (*(char *)(obj + ESTADO) != '\x04') {
          uVar2 = 0xf800;
        }
        *(undefined2 *)(obj + VEL_Y) = uVar2;
        if ((unaff_D6 & 0xc0) != 0) {
          uVar2 = 0xff00;
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          if ((unaff_D6 & 0x80) == 0) {
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + VEL_X) = uVar2;
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0000de4c();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          jogador_quer_magia();
          if (bVar3) {
            FUN_0000de4c();
            return;
          }
          magia_em_curso = 1;
          ram_ECA1 = ram_ED09;
          *(undefined1 *)(obj + ESTADO) = 0x1f;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e002;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          ax_estado_20_golpe_1();
          return;
        }
        FUN_0000de4c();
        return;
      }
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      if ((unaff_D7 & 2) != 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      if ((unaff_D6 & 0xc0) != 0) {
        uVar2 = 0xff00;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        if ((unaff_D6 & 0x80) == 0) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          uVar2 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
        FUN_0000de4c();
        return;
      }
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0D8A2 */
/* WARNING: Removing unreachable block (ram,0x0000d6d2) */
/* WARNING: Removing unreachable block (ram,0x0000d702) */
/* WARNING: Removing unreachable block (ram,0x0000d708) */
/* WARNING: Removing unreachable block (ram,0x0000d712) */
/* WARNING: Removing unreachable block (ram,0x0000d720) */
/* WARNING: Removing unreachable block (ram,0x0000d72c) */
/* WARNING: Removing unreachable block (ram,0x0000d73c) */
/* WARNING: Removing unreachable block (ram,0x0000d50e) */
/* WARNING: Removing unreachable block (ram,0x0000d526) */
/* WARNING: Removing unreachable block (ram,0x0000d52e) */
/* WARNING: Removing unreachable block (ram,0x0000d93c) */
/* WARNING: Removing unreachable block (ram,0x0000d948) */
/* WARNING: Removing unreachable block (ram,0x0000d9ce) */
/* WARNING: Removing unreachable block (ram,0x0000d536) */
/* WARNING: Removing unreachable block (ram,0x0000d53c) */
/* WARNING: Removing unreachable block (ram,0x0000d546) */
/* WARNING: Removing unreachable block (ram,0x0000d58a) */
/* WARNING: Removing unreachable block (ram,0x0000d5d0) */
/* WARNING: Removing unreachable block (ram,0x0000d5e6) */
/* WARNING: Removing unreachable block (ram,0x0000d598) */
/* WARNING: Removing unreachable block (ram,0x0000d5f2) */
/* WARNING: Removing unreachable block (ram,0x0000d5a0) */
/* WARNING: Removing unreachable block (ram,0x0000d5c4) */
/* WARNING: Removing unreachable block (ram,0x0000d602) */
/* WARNING: Removing unreachable block (ram,0x0000d60e) */
/* WARNING: Removing unreachable block (ram,0x0000d618) */
/* WARNING: Removing unreachable block (ram,0x0000d624) */
/* WARNING: Removing unreachable block (ram,0x0000d628) */
/* WARNING: Removing unreachable block (ram,0x0000d558) */
/* WARNING: Removing unreachable block (ram,0x0000d560) */
/* WARNING: Removing unreachable block (ram,0x0000d568) */
/* WARNING: Removing unreachable block (ram,0x0000d57a) */
/* WARNING: Removing unreachable block (ram,0x0000d582) */
/* WARNING: Removing unreachable block (ram,0x0000d630) */
/* WARNING: Removing unreachable block (ram,0x0000d65a) */
/* WARNING: Removing unreachable block (ram,0x0000d662) */
/* WARNING: Removing unreachable block (ram,0x0000d668) */
/* WARNING: Removing unreachable block (ram,0x0000d670) */
/* WARNING: Removing unreachable block (ram,0x0000d67a) */
/* WARNING: Removing unreachable block (ram,0x0000d67c) */
/* WARNING: Removing unreachable block (ram,0x0000d684) */
/* WARNING: Removing unreachable block (ram,0x0000d690) */
/* WARNING: Removing unreachable block (ram,0x0000d6c2) */
/* WARNING: Removing unreachable block (ram,0x0000d6a0) */
/* WARNING: Removing unreachable block (ram,0x0000d6a6) */
/* WARNING: Removing unreachable block (ram,0x0000d6b2) */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */
/* WARNING: Removing unreachable block (ram,0x0000d74c) */
/* WARNING: Removing unreachable block (ram,0x0000d78e) */
/* WARNING: Removing unreachable block (ram,0x0000d790) */
/* WARNING: Removing unreachable block (ram,0x0000d79a) */
/* WARNING: Removing unreachable block (ram,0x0000d7a6) */
/* WARNING: Removing unreachable block (ram,0x0000d7aa) */
/* WARNING: Removing unreachable block (ram,0x0000d7b6) */
/* WARNING: Removing unreachable block (ram,0x0000d7c6) */
/* WARNING: Removing unreachable block (ram,0x0000d7ce) */
/* WARNING: Removing unreachable block (ram,0x0000d7da) */
/* WARNING: Removing unreachable block (ram,0x0000d7e2) */
/* WARNING: Removing unreachable block (ram,0x0000d7f4) */
/* WARNING: Removing unreachable block (ram,0x0000d7fa) */
/* WARNING: Removing unreachable block (ram,0x0000d834) */
/* WARNING: Removing unreachable block (ram,0x0000d872) */

void ax_estado_29_ataque_no_salto(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
  int obj;
  bool bVar3;
  
  if ((unaff_D6 & 2) == 0) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
LAB_0000d83c:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0000de4c();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    bVar3 = false;
    jogador_quer_magia();
    if (bVar3) {
      FUN_0000de4c();
      return;
    }
    magia_em_curso = 1;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e002;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    ax_estado_20_golpe_1();
    return;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    if ((*(char *)(obj + 0x25) != '\0') ||
       ((ushort)(*(short *)(obj + ALTURA_DO_CHAO) - *(short *)(obj + Y)) < 0x50)) {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
      FUN_0000d7da();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x1e;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e61a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    if ((*(byte *)(obj + COLISAO) & 0x10) != 0) goto LAB_0000d83c;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    if ((unaff_D6 & 0xc0) != 0) {
      uVar2 = 0xff00;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((unaff_D6 & 0x80) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        uVar2 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
      FUN_0000de4c();
      return;
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0D908 */
/* WARNING: Removing unreachable block (ram,0x0000d6d2) */
/* WARNING: Removing unreachable block (ram,0x0000d702) */
/* WARNING: Removing unreachable block (ram,0x0000d708) */
/* WARNING: Removing unreachable block (ram,0x0000d712) */
/* WARNING: Removing unreachable block (ram,0x0000d720) */
/* WARNING: Removing unreachable block (ram,0x0000d72c) */
/* WARNING: Removing unreachable block (ram,0x0000d73c) */
/* WARNING: Removing unreachable block (ram,0x0000d50e) */
/* WARNING: Removing unreachable block (ram,0x0000d526) */
/* WARNING: Removing unreachable block (ram,0x0000d52e) */
/* WARNING: Removing unreachable block (ram,0x0000d93c) */
/* WARNING: Removing unreachable block (ram,0x0000d948) */
/* WARNING: Removing unreachable block (ram,0x0000d9ce) */
/* WARNING: Removing unreachable block (ram,0x0000d536) */
/* WARNING: Removing unreachable block (ram,0x0000d53c) */
/* WARNING: Removing unreachable block (ram,0x0000d546) */
/* WARNING: Removing unreachable block (ram,0x0000d58a) */
/* WARNING: Removing unreachable block (ram,0x0000d5d0) */
/* WARNING: Removing unreachable block (ram,0x0000d5e6) */
/* WARNING: Removing unreachable block (ram,0x0000d598) */
/* WARNING: Removing unreachable block (ram,0x0000d5f2) */
/* WARNING: Removing unreachable block (ram,0x0000d5a0) */
/* WARNING: Removing unreachable block (ram,0x0000d5c4) */
/* WARNING: Removing unreachable block (ram,0x0000d602) */
/* WARNING: Removing unreachable block (ram,0x0000d60e) */
/* WARNING: Removing unreachable block (ram,0x0000d618) */
/* WARNING: Removing unreachable block (ram,0x0000d624) */
/* WARNING: Removing unreachable block (ram,0x0000d628) */
/* WARNING: Removing unreachable block (ram,0x0000d558) */
/* WARNING: Removing unreachable block (ram,0x0000d560) */
/* WARNING: Removing unreachable block (ram,0x0000d568) */
/* WARNING: Removing unreachable block (ram,0x0000d57a) */
/* WARNING: Removing unreachable block (ram,0x0000d582) */
/* WARNING: Removing unreachable block (ram,0x0000d630) */
/* WARNING: Removing unreachable block (ram,0x0000d65a) */
/* WARNING: Removing unreachable block (ram,0x0000d662) */
/* WARNING: Removing unreachable block (ram,0x0000d668) */
/* WARNING: Removing unreachable block (ram,0x0000d670) */
/* WARNING: Removing unreachable block (ram,0x0000d67a) */
/* WARNING: Removing unreachable block (ram,0x0000d67c) */
/* WARNING: Removing unreachable block (ram,0x0000d684) */
/* WARNING: Removing unreachable block (ram,0x0000d690) */
/* WARNING: Removing unreachable block (ram,0x0000d6c2) */
/* WARNING: Removing unreachable block (ram,0x0000d6a0) */
/* WARNING: Removing unreachable block (ram,0x0000d6a6) */
/* WARNING: Removing unreachable block (ram,0x0000d6b2) */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */
/* WARNING: Removing unreachable block (ram,0x0000d74c) */
/* WARNING: Removing unreachable block (ram,0x0000d78e) */
/* WARNING: Removing unreachable block (ram,0x0000d790) */
/* WARNING: Removing unreachable block (ram,0x0000d79a) */
/* WARNING: Removing unreachable block (ram,0x0000d7a6) */
/* WARNING: Removing unreachable block (ram,0x0000d7aa) */
/* WARNING: Removing unreachable block (ram,0x0000d7b6) */
/* WARNING: Removing unreachable block (ram,0x0000d7c6) */
/* WARNING: Removing unreachable block (ram,0x0000d7ce) */
/* WARNING: Removing unreachable block (ram,0x0000d7da) */
/* WARNING: Removing unreachable block (ram,0x0000d7e2) */
/* WARNING: Removing unreachable block (ram,0x0000d7f4) */
/* WARNING: Removing unreachable block (ram,0x0000d7fa) */
/* WARNING: Removing unreachable block (ram,0x0000d834) */
/* WARNING: Removing unreachable block (ram,0x0000d872) */

void ax_estado_30_ataque_descendente(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
  int obj;
  bool bVar3;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0000de4c();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    bVar3 = false;
    jogador_quer_magia();
    if (bVar3) {
      FUN_0000de4c();
      return;
    }
    magia_em_curso = 1;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e002;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    ax_estado_20_golpe_1();
    return;
  }
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0x10;
  if ((unaff_D6 & 0xc0) != 0) {
    uVar2 = 0xff00;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((unaff_D6 & 0x80) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      uVar2 = 0x100;
    }
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
    FUN_0000de4c();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0D916  Botao de magia com frascos disponiveis. */
void jogador_quer_magia(void)

{
  uint unaff_D7;
  int a5;
  int obj;
  
  if (((((unaff_D7 & 1) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) &&
      (*(char *)(a5 + 0x30) != '\0')) && (magia_em_curso == '\0')) {
    magia_ax();
    return;
  }
  return;
}

/* $0D960 */
void ax_golpe_0(void)

{
  undefined *puVar1;
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x90;
  if (*(char *)(obj + ESTADO) == '\x15') {
    *(undefined1 *)(obj + ESTADO) = 0x16;
    puVar1 = (undefined *)0xe25e;
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 0x14;
    puVar1 = &switchD_0000d4b2::caseD_2d;
  }
  *(undefined **)(obj + SCRIPT) = puVar1;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  ax_estado_20_golpe_1();
  return;
}

/* $0D97A */
void ax_golpe_1(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  *(undefined4 *)(obj + SCRIPT) = 0xe25e;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  ax_estado_20_golpe_1();
  return;
}

/* $0D986 */
void ax_golpe_2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x17;
  *(undefined4 *)(obj + SCRIPT) = 0xe2d8;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  ax_estado_20_golpe_1();
  return;
}

/* $0D992 */
void ax_golpe_3(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x18;
  *(undefined4 *)(obj + SCRIPT) = 0xe338;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  ax_estado_20_golpe_1();
  return;
}

/* $0D99E */
void ax_golpe_4(void)

{
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x90;
  *(undefined1 *)(obj + ESTADO) = 0x19;
  *(undefined **)(obj + SCRIPT) = &switchD_0000d4b2::caseD_31;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  ax_estado_20_golpe_1();
  return;
}

/* $0D9B0 */
void ax_golpe_5(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x1a;
  *(undefined **)(obj + SCRIPT) = &switchD_0000d4b2::caseD_32;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  ax_estado_20_golpe_1();
  return;
}

/* $0D9BC */
void ax_golpe_6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x1b;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  *(undefined4 *)(obj + SCRIPT) = 0xe482;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  ax_estado_20_golpe_1();
  return;
}

/* $0DA0E */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */

void ax_estado_27_arremesso(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  byte unaff_D7b;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
    if (!bVar5) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_0000d4b4:
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar5 = false;
        jogador_quer_magia();
        if (bVar5) {
          FUN_0000de4c();
          return;
        }
      }
      else {
        jogador_quer_magia();
        if (bVar5) {
          if ((unaff_D7b & 2) != 0) {
LAB_0000d93c:
            if ((unaff_D7b & 6) != 6) {
              jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000d95e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
              (**(code **)((int)&PTR_sub_00d960_0000dfc6 + (int)(short)(unaff_D3w * 4)))();
              return;
            }
            *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
            *(undefined1 *)(obj + ESTADO) = 0x1c;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
            ppuVar4 = (undefined **)&DAT_0000e4d6;
            goto LAB_0000d9e4;
          }
          if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0000d74c:
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
              if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
                if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
                  uVar3 = 64000;
                  if (*(char *)(obj + ESTADO) != '\x04') {
                    uVar3 = 0xf800;
                  }
                  *(undefined2 *)(obj + VEL_Y) = uVar3;
                  if ((unaff_D6w & 0xc0) != 0) {
                    uVar3 = 0xff00;
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                    if ((unaff_D6w & 0x80) == 0) {
                      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                      uVar3 = 0x100;
                    }
                    *(undefined2 *)(obj + VEL_X) = uVar3;
                    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
                    FUN_0000de4c();
                    return;
                  }
                }
              }
              else {
                if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                    *(undefined1 *)(obj + ESTADO) = 4;
                    *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
                    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                    *(undefined2 *)(obj + VEL_X) = 0;
                    *(undefined2 *)(obj + ACEL_X) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  }
                  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                    FUN_0000de4c();
                    return;
                  }
                  goto FUN_0000d4b4;
                }
                *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
                if (-1 < *(char *)(obj + VEL_Y)) {
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
                }
                if ((unaff_D7b & 2) != 0) {
                    /* WARNING: Subroutine does not return */
                  toca_som();
                }
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                *(undefined2 *)(obj + ACEL_X) = 0x10;
                if ((unaff_D6w & 0xc0) != 0) {
                  uVar3 = 0xff00;
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  if ((unaff_D6w & 0x80) == 0) {
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                    uVar3 = 0x100;
                  }
                  *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
                  FUN_0000de4c();
                  return;
                }
              }
            }
            goto code_r0x0000de4c;
          }
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_0000de4c();
            return;
          }
          while( true ) {
            *(undefined1 *)(obj + ESTADO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
            bVar5 = false;
            jogador_quer_magia();
            if (!bVar5) break;
            if (*(char *)(a5 + 0x2d) == '\0') {
              if ((unaff_D7b & 2) != 0) goto LAB_0000d93c;
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
              goto LAB_0000d74c;
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              *(undefined2 *)(obj + ACEL_Z) = 0x80;
              if (unaff_D6w != 0) {
                *(undefined1 *)(obj + 0x25) = 0x3c;
                if ((unaff_D6w & 0xc0) == 0) {
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_Z) = 0x180;
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                  if ((unaff_D6w & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
                  }
                }
                else {
                  if ((unaff_D6w & 0x30) == 0) {
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
                  }
                  else {
                    *(undefined2 *)(obj + ACEL_X) = 0x5a;
                    *(undefined2 *)(obj + ACEL_Z) = 0x5a;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0xfef0;
                    *(undefined2 *)(obj + ALVO_VEL_Z) = 0x110;
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                    if ((unaff_D6w & 0x10) == 0) {
                      *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
                    }
                  }
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  if ((unaff_D6w & 0x80) == 0) {
                    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  }
                }
                ppuVar4 = &PTR_DAT_0000e03e;
                if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                  ppuVar4 = &PTR_DAT_0000e092;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar4;
                FUN_0000de4c();
                return;
              }
              if (((ram_EC26 & 0x40) == 0) &&
                 (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
                 cVar2 == '\0')) goto FUN_0000d4b4;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
                FUN_0000de4c();
                return;
              }
              goto code_r0x0000de4c;
            }
            *(undefined1 *)(obj + ESTADO) = 2;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e0e6;
            bVar5 = false;
            jogador_quer_magia();
            if (!bVar5) break;
            if ((unaff_D7b & 2) == 0) {
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
                uVar3 = 0x100;
                if (*(short *)(obj + VEL_X) < 0) {
                  uVar3 = 0xff00;
                }
                *(undefined2 *)(obj + VEL_X) = uVar3;
                FUN_0000d744();
                return;
              }
              if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
                *(undefined2 *)(obj + ACEL_X) = 0x80;
                if (unaff_D6w == 0x80) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                  FUN_0000de4c();
                  return;
                }
                if (unaff_D6w == 0x40) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                  FUN_0000de4c();
                  return;
                }
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e03e;
                FUN_0000d50e();
                return;
              }
              goto FUN_0000d4b4;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0000e580;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)
                 ) {
                *(undefined2 *)(obj + VEL_X) = 0;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                FUN_0000de4c();
                return;
              }
              goto code_r0x0000de4c;
            }
            unaff_D6w = 0x80;
            unaff_D7b = 0;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              FUN_0000d50e();
              return;
            }
          }
        }
      }
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_0000e002;
LAB_0000d9e4:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      ax_estado_20_golpe_1();
      return;
    }
  }
code_r0x0000de4c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar2 = aplica_golpe();
    if (cVar2 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DA14 */
/* WARNING: Removing unreachable block (ram,0x0000d4f8) */

void ax_estado_20_golpe_1(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  byte unaff_D7b;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
    if (!bVar5) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_0000d4b4:
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0000dfea;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar5 = false;
        jogador_quer_magia();
        if (bVar5) {
          FUN_0000de4c();
          return;
        }
      }
      else {
        jogador_quer_magia();
        if (bVar5) {
          if ((unaff_D7b & 2) != 0) {
LAB_0000d93c:
            if ((unaff_D7b & 6) != 6) {
              jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000d95e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
              (**(code **)((int)&PTR_sub_00d960_0000dfc6 + (int)(short)(unaff_D3w * 4)))();
              return;
            }
            *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
            *(undefined1 *)(obj + ESTADO) = 0x1c;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
            ppuVar4 = (undefined **)&DAT_0000e4d6;
            goto LAB_0000d9e4;
          }
          if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0000d74c:
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
              if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
                if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
                  uVar3 = 64000;
                  if (*(char *)(obj + ESTADO) != '\x04') {
                    uVar3 = 0xf800;
                  }
                  *(undefined2 *)(obj + VEL_Y) = uVar3;
                  if ((unaff_D6w & 0xc0) != 0) {
                    uVar3 = 0xff00;
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                    if ((unaff_D6w & 0x80) == 0) {
                      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                      uVar3 = 0x100;
                    }
                    *(undefined2 *)(obj + VEL_X) = uVar3;
                    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
                    FUN_0000de4c();
                    return;
                  }
                }
              }
              else {
                if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                    *(undefined1 *)(obj + ESTADO) = 4;
                    *(undefined **)(obj + SCRIPT) = &DAT_0000e598;
                    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                    *(undefined2 *)(obj + VEL_X) = 0;
                    *(undefined2 *)(obj + ACEL_X) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  }
                  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                    FUN_0000de4c();
                    return;
                  }
                  goto FUN_0000d4b4;
                }
                *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
                if (-1 < *(char *)(obj + VEL_Y)) {
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
                }
                if ((unaff_D7b & 2) != 0) {
                    /* WARNING: Subroutine does not return */
                  toca_som();
                }
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                *(undefined2 *)(obj + ACEL_X) = 0x10;
                if ((unaff_D6w & 0xc0) != 0) {
                  uVar3 = 0xff00;
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  if ((unaff_D6w & 0x80) == 0) {
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                    uVar3 = 0x100;
                  }
                  *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
                  FUN_0000de4c();
                  return;
                }
              }
            }
            goto code_r0x0000de4c;
          }
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_0000de4c();
            return;
          }
          while( true ) {
            *(undefined1 *)(obj + ESTADO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
            bVar5 = false;
            jogador_quer_magia();
            if (!bVar5) break;
            if (*(char *)(a5 + 0x2d) == '\0') {
              if ((unaff_D7b & 2) != 0) goto LAB_0000d93c;
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
              goto LAB_0000d74c;
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              *(undefined2 *)(obj + ACEL_Z) = 0x80;
              if (unaff_D6w != 0) {
                *(undefined1 *)(obj + 0x25) = 0x3c;
                if ((unaff_D6w & 0xc0) == 0) {
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_Z) = 0x180;
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                  if ((unaff_D6w & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
                  }
                }
                else {
                  if ((unaff_D6w & 0x30) == 0) {
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
                  }
                  else {
                    *(undefined2 *)(obj + ACEL_X) = 0x5a;
                    *(undefined2 *)(obj + ACEL_Z) = 0x5a;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0xfef0;
                    *(undefined2 *)(obj + ALVO_VEL_Z) = 0x110;
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
                    if ((unaff_D6w & 0x10) == 0) {
                      *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
                    }
                  }
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  if ((unaff_D6w & 0x80) == 0) {
                    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  }
                }
                ppuVar4 = &PTR_DAT_0000e03e;
                if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                  ppuVar4 = &PTR_DAT_0000e092;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar4;
                FUN_0000de4c();
                return;
              }
              if (((ram_EC26 & 0x40) == 0) &&
                 (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
                 cVar2 == '\0')) goto FUN_0000d4b4;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
                FUN_0000de4c();
                return;
              }
              goto code_r0x0000de4c;
            }
            *(undefined1 *)(obj + ESTADO) = 2;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e0e6;
            bVar5 = false;
            jogador_quer_magia();
            if (!bVar5) break;
            if ((unaff_D7b & 2) == 0) {
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
                uVar3 = 0x100;
                if (*(short *)(obj + VEL_X) < 0) {
                  uVar3 = 0xff00;
                }
                *(undefined2 *)(obj + VEL_X) = uVar3;
                FUN_0000d744();
                return;
              }
              if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
                *(undefined2 *)(obj + ACEL_X) = 0x80;
                if (unaff_D6w == 0x80) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                  FUN_0000de4c();
                  return;
                }
                if (unaff_D6w == 0x40) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                  FUN_0000de4c();
                  return;
                }
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e03e;
                FUN_0000d50e();
                return;
              }
              goto FUN_0000d4b4;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0000e580;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)
                 ) {
                *(undefined2 *)(obj + VEL_X) = 0;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                FUN_0000de4c();
                return;
              }
              goto code_r0x0000de4c;
            }
            unaff_D6w = 0x80;
            unaff_D7b = 0;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              FUN_0000d50e();
              return;
            }
          }
        }
      }
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_0000e002;
LAB_0000d9e4:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      ax_estado_20_golpe_1();
      return;
    }
  }
code_r0x0000de4c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar2 = aplica_golpe();
    if (cVar2 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DA70 */
void ax_estado_31_lancando_magia(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_0000d4b4();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DA80 */
void ax_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_0000e634;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0000e664;
    }
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar2;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e6b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfe80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x180;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DA9E */
void ax_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e664;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DAB2 */
void ax_reacao_02(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + ESTADO) = 8;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e694;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e6b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfe80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x180;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DACA */
void ax_reacao_03(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + ESTADO) = 9;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e694;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e6b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfe80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x180;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DB1A */
void ax_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0000d4b4();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DB34 */
void ax_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e6b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfe80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x180;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DB46 */
void sub_0DB46(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e6b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfe80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x180;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DBB4 */
void ax_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0000de4c();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e80c;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_0000e83c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DBC2 */
void ax_reacao_11(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
    *(undefined1 *)(obj + ESTADO) = 0x11;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e7c0;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e6b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfe80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x180;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DBE2 */
void ax_estado_17_atingido_por_magia(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + ESTADO) = 10;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e7dc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_Y) = 0xff00;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined2 *)(obj + 0x1a) = 0;
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DC1E */
void ax_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e700;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $0DC54 */
void ax_estado_12_agarrado_e_arremessado(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 4) {
    sVar1 = -0x40;
    uVar3 = 0xfd00;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x40;
      uVar3 = 0x300;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
    *(undefined2 *)(obj + VEL_Y) = 0xfe00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_0000de4c();
    return;
  }
  if ((3 < *(byte *)(obj + PASSO_DO_SCRIPT)) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
    desconta_energia();
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
    if (*(char *)(obj + ENERGIA) == '\0') {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    ram_ECA5 = 1;
    if (*(char *)(obj + ENERGIA) != '\0') {
      *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
      *(undefined1 *)(obj + ESTADO) = 0x12;
      *(undefined **)(obj + SCRIPT) = &DAT_0000e80c;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    sub_0A824();
    *(undefined1 *)(obj + ENERGIA) = 0;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x13;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e83c;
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
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar2 = aplica_golpe();
    if (cVar2 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DCBC */
void ax_reacao_09(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e760;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $0DCF2 */
void ax_estado_15_arremessado_pelo_gigante(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 3) {
    sVar1 = -0x18;
    uVar3 = 0xff80;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x18;
      uVar3 = 0x80;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x68;
    *(undefined2 *)(obj + VEL_Y) = 0xfc00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_0000de4c();
    return;
  }
  if ((2 < *(byte *)(obj + PASSO_DO_SCRIPT)) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
    desconta_energia();
    if (*(char *)(obj + ENERGIA) == '\0') {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    ram_ECA5 = 1;
    if (*(char *)(obj + ENERGIA) != '\0') {
      *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
      *(undefined1 *)(obj + ESTADO) = 0x12;
      *(undefined **)(obj + SCRIPT) = &DAT_0000e80c;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    sub_0A824();
    *(undefined1 *)(obj + ENERGIA) = 0;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x13;
    *(undefined **)(obj + SCRIPT) = &DAT_0000e83c;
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
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar2 = aplica_golpe();
    if (cVar2 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DD9E */
void ax_estado_18_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0000d4b4();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DDBE */
void ax_estado_32_dormindo_no_bonus(void)

{
  char cVar1;
  int obj;
  
  if (bonus_dos_gnomos < 0x5a) {
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 1;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 2;
    FUN_0000de4c();
    return;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0000d4b4();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + TEMPORIZADOR) != '\0') {
    *(char *)(obj + TEMPORIZADOR) = *(char *)(obj + TEMPORIZADOR) + -1;
    *(undefined4 *)(obj + 0x6c) = 0;
  }
  if (*(char *)(obj + ESTADO) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $0DDD6 */
void sub_0DDD6(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_0000e83c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0DE1C */
void ax_estado_19_morrendo(void)

{
  char cVar1;
  int a5;
  undefined2 *obj;
  
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
    libera_paleta();
    *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
    *(byte *)(int)*(short *)(a5 + 0x1c) = *(byte *)(int)*(short *)(a5 + 0x1c) | 0x20;
    oculta_sprite();
    *obj = 0;
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x13) != '\0') {
    *(char *)(obj + 0x13) = *(char *)(obj + 0x13) + -1;
    *(undefined4 *)(obj + 0x36) = 0;
  }
  if (*(char *)(obj + 0x11) != '\x1b') {
    cVar1 = aplica_golpe();
    if (cVar1 == '\0') goto LAB_0000dec2;
    if (*(char *)(obj + 0x11) == '\x14') {
      *(undefined1 *)(obj + 0x11) = 0x15;
      *(undefined ***)(obj + Z) = &PTR_DAT_0000e1e4;
      goto LAB_0000dec2;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0000dec2:
  if ((*(char *)(obj + 0x11) == '\x13') && ((*(byte *)(obj + 0x12) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}
