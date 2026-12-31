/*
 * Golden Axe (Sega System 16B) - Tyris Flare a pe: estados, golpes e scripts
 * Pseudo-C do Ghidra 12.1.3, ROM $10C7E a $12133. Serve para leitura: nao compila.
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

/* $10C7E */
void cria_tyris_flare(void)

{
  undefined *puVar1;
  int a5;
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x14;
  *(code **)(obj + MANIPULADOR) = tyris_flare;
  puVar1 = &DAT_0001192a;
  if (bonus_dos_gnomos != '\0') {
    puVar1 = &DAT_00012112;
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
  *(undefined1 *)(a5 + 0x31) = 9;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $10CE4 */
/* WARNING: Control flow encountered bad instruction data */

void tyris_flare(void)

{
  byte bVar1;
  ushort uVar2;
  short sVar3;
  char cVar4;
  undefined2 uVar5;
  short unaff_D3w;
  byte bVar6;
  byte bVar7;
  code *pcVar8;
  undefined **ppuVar9;
  int iVar10;
  byte *obj;
  bool bVar11;
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x02')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  bVar6 = *obj;
  *obj = bVar6 & 0xfb;
  if ((bVar6 & 4) != 0) {
    pcVar8 = sub_1213E;
    if ((obj[1] != 1) && (pcVar8 = sub_12D8A, obj[1] != 2)) {
      pcVar8 = sub_138C6;
    }
    (*pcVar8)();
                    /* WARNING: Could not recover jumptable at 0x00010d34. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)(obj + MANIPULADOR))();
    return;
  }
  iVar10 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_011366_0001187e + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_116DA();
  }
  bVar6 = *(byte *)(iVar10 + 0x1e);
  bVar7 = bVar6 & ~*(byte *)(iVar10 + 0x20);
  uVar2 = (ushort)obj[ESTADO] * 2;
  bVar11 = CARRY2(uVar2,uVar2);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while (sub_111FC(), bVar11) {
      if ((bVar7 & 2) != 0) goto LAB_00011222;
      if (((bVar7 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar6 & 0xf0;
        bVar6 = bVar6 & 0xf0;
        if (bVar1 == 0) {
          FUN_00011750();
          return;
        }
code_r0x00010df4:
        while( true ) {
          obj[ESTADO] = 1;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 4;
          bVar11 = false;
tyris_estado_01_andando:
          sub_111FC();
          if (!bVar11) goto LAB_0001133c;
          if (*(char *)(iVar10 + 0x2d) == '\0') {
            if ((bVar7 & 2) != 0) goto LAB_00011222;
            if (((bVar7 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_00011032;
            obj[ACEL_X] = 0;
            obj[0x43] = 0x80;
            obj[ACEL_Z] = 0;
            obj[0x49] = 0x80;
            if ((bVar6 & 0xf0) != 0) {
              obj[0x25] = 0x3c;
              if ((bVar6 & 0xc0) == 0) {
                obj[ALVO_VEL_X] = 0;
                obj[0x45] = 0;
                obj[ALVO_VEL_Z] = 1;
                obj[0x4b] = 0x80;
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                if ((bVar6 & 0x10) == 0) {
                  *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                }
              }
              else {
                if ((bVar6 & 0x30) == 0) {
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
                  if ((bVar6 & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                  }
                }
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                if ((bVar6 & 0x80) == 0) {
                  *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                }
              }
              ppuVar9 = &PTR_DAT_00011942;
              if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                ppuVar9 = &PTR_DAT_00011996;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar9;
              FUN_00011750();
              return;
            }
            if (((ram_EC26 & 0x40) == 0) &&
               (bVar6 = obj[0x25] - 1, obj[0x25] = bVar6, bVar6 == 0))
            goto code_r0x00010d9a;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
              FUN_00011750();
              return;
            }
            goto code_r0x00011750;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000119ea;
          bVar11 = false;
tyris_estado_02_correndo:
          sub_111FC();
          if (!bVar11) goto LAB_0001133c;
          if ((bVar7 & 2) == 0) break;
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00011e4a;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
tyris_estado_03_ataque_correndo:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_00011750();
              return;
            }
            goto code_r0x00011750;
          }
          bVar6 = 0x80;
          bVar7 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_00010df4();
            return;
          }
        }
        if (((bVar7 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
          uVar5 = 0x100;
          if (*(short *)(obj + VEL_X) < 0) {
            uVar5 = 0xff00;
          }
          *(undefined2 *)(obj + VEL_X) = uVar5;
          FUN_0001102a();
          return;
        }
        if ((obj[COLISAO] & 0xc0) == 0) {
          obj[ACEL_X] = 0;
          obj[0x43] = 0x80;
          if ((bVar6 & 0xf0) == 0x80) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            obj[ALVO_VEL_X] = 0xfc;
            obj[0x45] = 0;
            FUN_00011750();
            return;
          }
          if ((bVar6 & 0xf0) == 0x40) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
            obj[ALVO_VEL_X] = 4;
            obj[0x45] = 0;
            FUN_00011750();
            return;
          }
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011942;
          FUN_00010df4();
          return;
        }
      }
      else {
LAB_00011032:
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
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
tyris_estado_04_salto:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x00011750;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] == 1) {
            uVar5 = 64000;
            if (obj[ESTADO] != 4) {
              uVar5 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar5;
            if ((bVar6 & 0xc0) != 0) {
              uVar5 = 0xff00;
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
              if ((bVar6 & 0x80) == 0) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                uVar5 = 0x100;
              }
              *(undefined2 *)(obj + VEL_X) = uVar5;
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
              FUN_00011750();
              return;
            }
          }
          goto code_r0x00011750;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          if ((bVar7 & 2) != 0) {
                    /* WARNING: Subroutine does not return */
            toca_som();
          }
          goto LAB_000110e8;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
LAB_00011122:
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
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
          FUN_00011750();
          return;
        }
      }
code_r0x00010d9a:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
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
      bVar6 = 0;
      bVar7 = 0;
      bVar11 = false;
    }
    goto LAB_0001133c;
  case 1:
    goto tyris_estado_01_andando;
  case 2:
    goto tyris_estado_02_correndo;
  case 3:
    goto tyris_estado_03_ataque_correndo;
  case 4:
  case 5:
    goto tyris_estado_04_salto;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00010d9a();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00011750();
      return;
    }
LAB_00011658:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      sub_0A824();
      obj[ENERGIA] = 0;
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0x13;
      *(undefined **)(obj + SCRIPT) = &DAT_000120fa;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000120ca;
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
      sVar3 = -0x40;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar3 = 0x40;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar3 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00011750();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00011658;
    }
    break;
  case 0xf:
    if (obj[PASSO_DO_SCRIPT] == 3) {
      sVar3 = -0x18;
      uVar5 = 0xff80;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar3 = 0x18;
        uVar5 = 0x80;
      }
      *(short *)(obj + X) = sVar3 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x68;
      obj[VEL_Y] = 0xfc;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00011750();
      return;
    }
    if ((2 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      if (obj[ENERGIA] == 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00011658;
    }
    break;
  case 0x11:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[ESTADO] = 10;
      *(undefined **)(obj + SCRIPT) = &DAT_0001209a;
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
    goto tyris_estado_18_levantando;
  case 0x13:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      libera_paleta();
      obj[VULNERABILIDADE] = 0;
      *(byte *)(int)*(short *)(iVar10 + 0x1c) = *(byte *)(int)*(short *)(iVar10 + 0x1c) | 0x20;
      oculta_sprite();
      obj[FLAGS] = 0;
      obj[1] = 0;
      return;
    }
    break;
  default:
    goto code_r0x000112fa;
  case 0x1b:
    obj[0xd] = obj[0xd] | 0x80;
code_r0x000112fa:
    if (obj[PASSO_DO_SCRIPT] == 0) {
      bVar11 = obj[DURACAO_DO_PASSO] < 2;
      if (!bVar11) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00010d9a;
        sub_111FC();
        if (bVar11) {
          if ((bVar7 & 2) == 0) {
            if (((bVar7 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_00011032;
            bVar1 = bVar6 & 0xf0;
            bVar6 = bVar6 & 0xf0;
            if (bVar1 != 0) goto code_r0x00010df4;
            FUN_00011750();
            return;
          }
LAB_00011222:
          if ((bVar7 & 6) != 6) {
            jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00011244. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_011246_000118ca + (int)(short)(unaff_D3w * 4)))();
            return;
          }
          obj[SOM_DO_GOLPE] = 0xbe;
          obj[ESTADO] = 0x1c;
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
          ppuVar9 = (undefined **)&DAT_00011da0;
        }
        else {
LAB_0001133c:
          magia_em_curso = '\x02';
          ram_ECA1 = ram_ED09;
          obj[ESTADO] = 0x1f;
          ppuVar9 = &PTR_DAT_000118ee;
        }
        goto LAB_000112ca;
      }
    }
    break;
  case 0x1d:
    if ((bVar6 & 2) == 0) {
      obj[0x25] = 1;
    }
    if ((obj[COLISAO] & 0x10) != 0) goto LAB_00011122;
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      if ((obj[0x25] != 0) ||
         ((ushort)(*(short *)(obj + ALTURA_DO_CHAO) - *(short *)(obj + Y)) < 0x50)) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
        FUN_000110c0();
        return;
      }
      obj[ESTADO] = 0x1e;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ee4;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      goto tyris_estado_30_ataque_descendente;
    }
    break;
  case 0x1e:
tyris_estado_30_ataque_descendente:
    if ((obj[COLISAO] & 0x10) != 0) goto LAB_00011122;
LAB_000110e8:
    obj[ALVO_VEL_X] = 0;
    obj[0x45] = 0;
    obj[ACEL_X] = 0;
    obj[0x43] = 0x10;
    if ((bVar6 & 0xc0) != 0) {
      uVar5 = 0xff00;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
      if ((bVar6 & 0x80) == 0) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        uVar5 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00011750();
      return;
    }
    break;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar10 + 0x30) = 0;
      FUN_00010d9a();
      return;
    }
    break;
  case 0x20:
    if (bonus_dos_gnomos < 0x5a) {
      obj[PASSO_DO_SCRIPT] = 1;
      obj[DURACAO_DO_PASSO] = 2;
      FUN_00011750();
      return;
    }
    goto tyris_estado_18_levantando;
  case 0x21:
    if ((obj[COLISAO] & 0x10) == 0) goto tyris_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar9 = (undefined **)&DAT_00011efe;
      goto LAB_000113c6;
    }
  case 0x22:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar9 = &PTR_DAT_00011f22;
LAB_000113c6:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x23:
    if ((obj[COLISAO] & 0x10) == 0) goto tyris_reacao_04;
    obj[ESTADO] = 8;
    ppuVar9 = (undefined **)&DAT_00011f52;
    goto LAB_000113c6;
  case 0x24:
    if ((obj[COLISAO] & 0x10) != 0) {
      obj[ESTADO] = 9;
      ppuVar9 = (undefined **)&DAT_00011f52;
      goto LAB_000113c6;
    }
  case 0x25:
  case 0x26:
    goto tyris_reacao_04;
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2b:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011fbe;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001201e;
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
      ppuVar9 = (undefined **)&DAT_0001207e;
      goto LAB_000113c6;
    }
    goto tyris_reacao_04;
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
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x34:
    obj[SOM_DO_GOLPE] = 0x90;
    if (obj[ESTADO] != 0x15) {
      obj[ESTADO] = 0x14;
      ppuVar9 = (undefined **)&switchD_00010d98::caseD_2d;
      goto LAB_000112ca;
    }
  case 0x35:
    obj[ESTADO] = 0x16;
    ppuVar9 = (undefined **)0x11b62;
    goto LAB_000112ca;
  case 0x36:
    obj[ESTADO] = 0x17;
    ppuVar9 = (undefined **)0x11bcc;
    goto LAB_000112ca;
  case 0x37:
    obj[ESTADO] = 0x18;
    ppuVar9 = (undefined **)0x11c2c;
    goto LAB_000112ca;
  case 0x38:
    obj[SOM_DO_GOLPE] = 0x90;
    obj[ESTADO] = 0x19;
    ppuVar9 = (undefined **)0x11c80;
    goto LAB_000112ca;
  case 0x39:
    obj[ESTADO] = 0x1a;
    ppuVar9 = (undefined **)&switchD_00010d98::caseD_32;
    goto LAB_000112ca;
  case 0x3a:
    obj[ESTADO] = 0x1b;
    obj[0xd] = obj[0xd] | 0x80;
    ppuVar9 = (undefined **)0x11d4c;
LAB_000112ca:
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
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
    tyris_estado_20_golpe_1();
    return;
  case 0x3b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00011750:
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
    cVar4 = aplica_golpe();
    if (cVar4 == '\0') goto LAB_000117c6;
    if (obj[ESTADO] == 0x14) {
      obj[ESTADO] = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_000117c6:
  if ((obj[ESTADO] == 0x13) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
tyris_estado_18_levantando:
  if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
    obj[TEMPORIZADOR] = 0x78;
    obj[VULNERABILIDADE] = 0;
    FUN_00010d9a();
    return;
  }
  goto code_r0x00011750;
tyris_reacao_04:
  obj[GOLPE_RECEBIDO] = 0xff;
  obj[ESTADO] = 10;
  obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
  obj[GOLPE_RECEBIDO] = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f76;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 1;
  obj[VEL_Z] = 0;
  obj[0x47] = 0;
  obj[ALVO_VEL_Z] = 0;
  obj[0x4b] = 0;
  uVar5 = 0xfe80;
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
    uVar5 = 0x180;
  }
  obj[VEL_Y] = 0xfc;
  obj[0x4d] = 0;
  *(undefined2 *)(obj + VEL_X) = uVar5;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
  obj[COLISAO] = obj[COLISAO] & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $10DC8 */
void tyris_estado_00_parado(void)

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
    sub_111FC();
    if (!(bool)in_CF) {
LAB_0001133c:
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_000118ee;
LAB_000112ca:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      tyris_estado_20_golpe_1();
      return;
    }
    if ((unaff_D7b & 2) != 0) {
LAB_00011222:
      if ((unaff_D7b & 6) != 6) {
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00011244. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_011246_000118ca + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
      *(undefined1 *)(obj + ESTADO) = 0x1c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
      ppuVar4 = (undefined **)&DAT_00011da0;
      goto LAB_000112ca;
    }
    if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_00011032:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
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
              FUN_00011750();
              return;
            }
          }
        }
        else {
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00011750();
              return;
            }
            goto FUN_00010d9a;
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
            FUN_00011750();
            return;
          }
        }
      }
code_r0x00011750:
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
        if (cVar2 == '\0') goto LAB_000117c6;
        if (*(char *)(obj + ESTADO) == '\x14') {
          *(undefined1 *)(obj + ESTADO) = 0x15;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
          goto LAB_000117c6;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_000117c6:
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
      FUN_00011750();
      return;
    }
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
      bVar5 = false;
      sub_111FC();
      if (!bVar5) goto LAB_0001133c;
      if (*(char *)(a5 + 0x2d) == '\0') {
        if ((unaff_D7b & 2) != 0) goto LAB_00011222;
        if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_00011032;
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
          ppuVar4 = &PTR_DAT_00011942;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_00011996;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_00011750();
          return;
        }
        if (((ram_EC26 & 0x40) == 0) &&
           (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
           cVar2 == '\0')) goto FUN_00010d9a;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
          *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
          FUN_00011750();
          return;
        }
        goto code_r0x00011750;
      }
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000119ea;
      bVar5 = false;
      sub_111FC();
      if (!bVar5) goto LAB_0001133c;
      if ((unaff_D7b & 2) == 0) break;
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined **)(obj + SCRIPT) = &DAT_00011e4a;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          FUN_00011750();
          return;
        }
        goto code_r0x00011750;
      }
      unaff_D6w = 0x80;
      unaff_D7b = 0;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        FUN_00010df4();
        return;
      }
    }
    if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_0001102a();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (unaff_D6w == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00011750();
        return;
      }
      if (unaff_D6w != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011942;
        FUN_00010df4();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_00011750();
      return;
    }
FUN_00010d9a:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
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

/* $10E04 */
/* WARNING: Removing unreachable block (ram,0x00010dde) */

void tyris_estado_01_andando(void)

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
    sub_111FC();
    if (!(bool)in_CF) {
LAB_0001133c:
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar3 = &PTR_DAT_000118ee;
LAB_000112ca:
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      tyris_estado_20_golpe_1();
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
            ppuVar3 = &PTR_DAT_00011942;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar3 = &PTR_DAT_00011996;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar3;
            FUN_00011750();
            return;
          }
          if (((ram_EC26 & 0x40) == 0) &&
             (cVar1 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar1,
             cVar1 == '\0')) goto FUN_00010d9a;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_00011750();
            return;
          }
        }
        else {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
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
                  FUN_00011750();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00011750();
                  return;
                }
                goto FUN_00010d9a;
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
                FUN_00011750();
                return;
              }
            }
          }
        }
code_r0x00011750:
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
          if (cVar1 == '\0') goto LAB_000117c6;
          if (*(char *)(obj + ESTADO) == '\x14') {
            *(undefined1 *)(obj + ESTADO) = 0x15;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
            goto LAB_000117c6;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_000117c6:
        if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
          oculta_sprite();
          return;
        }
        desenha_base_centro();
        return;
      }
      if ((unaff_D7b & 6) != 6) {
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00011244. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_011246_000118ca + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
      *(undefined1 *)(obj + ESTADO) = 0x1c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
      ppuVar3 = (undefined **)&DAT_00011da0;
      goto LAB_000112ca;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000119ea;
    bVar4 = false;
    sub_111FC();
    if (!bVar4) goto LAB_0001133c;
    if ((unaff_D7b & 2) == 0) {
      if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar2 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar2 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar2;
        FUN_0001102a();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_00011750();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_00011750();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011942;
        FUN_00010df4();
        return;
      }
FUN_00010d9a:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_111FC();
      if (bVar4) {
        FUN_00011750();
        return;
      }
      goto LAB_0001133c;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00011e4a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00011750();
        return;
      }
      goto code_r0x00011750;
    }
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_00010df4();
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

/* $10F38 */
/* WARNING: Removing unreachable block (ram,0x00011222) */
/* WARNING: Removing unreachable block (ram,0x0001122e) */
/* WARNING: Removing unreachable block (ram,0x00011158) */
/* WARNING: Removing unreachable block (ram,0x00010dde) */
/* WARNING: Removing unreachable block (ram,0x00010e22) */
/* WARNING: Removing unreachable block (ram,0x00011032) */
/* WARNING: Removing unreachable block (ram,0x00011074) */
/* WARNING: Removing unreachable block (ram,0x00011076) */
/* WARNING: Removing unreachable block (ram,0x00011080) */
/* WARNING: Removing unreachable block (ram,0x0001108c) */
/* WARNING: Removing unreachable block (ram,0x00011090) */
/* WARNING: Removing unreachable block (ram,0x0001109c) */
/* WARNING: Removing unreachable block (ram,0x000110ac) */
/* WARNING: Removing unreachable block (ram,0x000110b4) */
/* WARNING: Removing unreachable block (ram,0x000110c0) */
/* WARNING: Removing unreachable block (ram,0x000110c8) */
/* WARNING: Removing unreachable block (ram,0x000110da) */
/* WARNING: Removing unreachable block (ram,0x000110e0) */
/* WARNING: Removing unreachable block (ram,0x000110e8) */
/* WARNING: Removing unreachable block (ram,0x000110fa) */
/* WARNING: Removing unreachable block (ram,0x0001110a) */
/* WARNING: Removing unreachable block (ram,0x00011112) */
/* WARNING: Removing unreachable block (ram,0x0001111a) */
/* WARNING: Removing unreachable block (ram,0x00011122) */
/* WARNING: Removing unreachable block (ram,0x0001114a) */
/* WARNING: Removing unreachable block (ram,0x00011154) */
/* WARNING: Removing unreachable block (ram,0x00010e86) */
/* WARNING: Removing unreachable block (ram,0x00010eaa) */
/* WARNING: Removing unreachable block (ram,0x000112b4) */
/* WARNING: Removing unreachable block (ram,0x00010eb6) */
/* WARNING: Removing unreachable block (ram,0x00010ef4) */
/* WARNING: Removing unreachable block (ram,0x00010e3e) */
/* WARNING: Removing unreachable block (ram,0x00010e46) */
/* WARNING: Removing unreachable block (ram,0x00010e4e) */
/* WARNING: Removing unreachable block (ram,0x00010e60) */
/* WARNING: Removing unreachable block (ram,0x00010e68) */

void tyris_estado_02_correndo(void)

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
    sub_111FC();
    if (!(bool)in_CF) {
LAB_0001133c:
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000118ee;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      tyris_estado_20_golpe_1();
      return;
    }
    if ((unaff_D7 & 2) == 0) {
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar1 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar1 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar1;
        FUN_0001102a();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_00011750();
          return;
        }
        if ((unaff_D6w & 0xf0) != 0x40) {
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011942;
          FUN_00010df4();
          return;
        }
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00011750();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_111FC();
      if (bVar4) {
        FUN_00011750();
        return;
      }
      goto LAB_0001133c;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00011e4a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00011750();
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
        if (cVar2 == '\0') goto LAB_000117c6;
        if (*(char *)(obj + ESTADO) == '\x14') {
          *(undefined1 *)(obj + ESTADO) = 0x15;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
          goto LAB_000117c6;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_000117c6:
      if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
        oculta_sprite();
        return;
      }
      desenha_base_centro();
      return;
    }
    unaff_D6w = 0x80;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_00010df4();
      return;
    }
    unaff_D7 = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
    bVar4 = false;
    sub_111FC();
    if (!bVar4) goto LAB_0001133c;
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar3 = &PTR_DAT_00011942;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_00011996;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_00011750();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000119ea;
    in_CF = 0;
  } while( true );
}

/* $10FE0 */
/* WARNING: Removing unreachable block (ram,0x00011222) */
/* WARNING: Removing unreachable block (ram,0x0001122e) */
/* WARNING: Removing unreachable block (ram,0x000112b4) */
/* WARNING: Removing unreachable block (ram,0x00010f4e) */
/* WARNING: Removing unreachable block (ram,0x00010f56) */
/* WARNING: Removing unreachable block (ram,0x00010f60) */
/* WARNING: Removing unreachable block (ram,0x00010f62) */
/* WARNING: Removing unreachable block (ram,0x00010fb8) */
/* WARNING: Removing unreachable block (ram,0x00010dde) */
/* WARNING: Removing unreachable block (ram,0x00011158) */
/* WARNING: Removing unreachable block (ram,0x00010f86) */
/* WARNING: Removing unreachable block (ram,0x00010f8c) */
/* WARNING: Removing unreachable block (ram,0x00010e3e) */
/* WARNING: Removing unreachable block (ram,0x00010e46) */
/* WARNING: Removing unreachable block (ram,0x00010e4e) */
/* WARNING: Removing unreachable block (ram,0x00010e60) */
/* WARNING: Removing unreachable block (ram,0x00010e68) */
/* WARNING: Removing unreachable block (ram,0x00010ef4) */
/* WARNING: Removing unreachable block (ram,0x00010e22) */
/* WARNING: Removing unreachable block (ram,0x00011032) */
/* WARNING: Removing unreachable block (ram,0x00011074) */
/* WARNING: Removing unreachable block (ram,0x00011076) */
/* WARNING: Removing unreachable block (ram,0x00011080) */
/* WARNING: Removing unreachable block (ram,0x0001108c) */
/* WARNING: Removing unreachable block (ram,0x00011090) */
/* WARNING: Removing unreachable block (ram,0x0001109c) */
/* WARNING: Removing unreachable block (ram,0x000110c0) */
/* WARNING: Removing unreachable block (ram,0x0001111a) */
/* WARNING: Removing unreachable block (ram,0x00011122) */
/* WARNING: Removing unreachable block (ram,0x0001114a) */
/* WARNING: Removing unreachable block (ram,0x00011154) */
/* WARNING: Removing unreachable block (ram,0x000110c8) */
/* WARNING: Removing unreachable block (ram,0x000110da) */
/* WARNING: Removing unreachable block (ram,0x000110e0) */
/* WARNING: Removing unreachable block (ram,0x000110fa) */
/* WARNING: Removing unreachable block (ram,0x0001110a) */
/* WARNING: Removing unreachable block (ram,0x00011112) */
/* WARNING: Removing unreachable block (ram,0x000110ac) */
/* WARNING: Removing unreachable block (ram,0x000110b4) */
/* WARNING: Removing unreachable block (ram,0x00010eb6) */
/* WARNING: Removing unreachable block (ram,0x00010ecc) */
/* WARNING: Removing unreachable block (ram,0x00010f98) */
/* WARNING: Removing unreachable block (ram,0x00010e86) */

void tyris_estado_03_ataque_correndo(void)

{
  char cVar1;
  undefined **ppuVar2;
  int a5;
  int obj;
  bool bVar3;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_00010df4();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
    bVar3 = false;
    sub_111FC();
    if (bVar3) {
      if (*(char *)(a5 + 0x2d) == '\0') {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(undefined2 *)(obj + ACEL_Z) = 0x80;
        *(undefined1 *)(obj + 0x25) = 0x3c;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        ppuVar2 = &PTR_DAT_00011942;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
          ppuVar2 = &PTR_DAT_00011996;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar2;
        FUN_00011750();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000119ea;
      bVar3 = false;
      sub_111FC();
      if (bVar3) {
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
          *(undefined2 *)(obj + ACEL_X) = 0x80;
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_00011750();
          return;
        }
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar3 = false;
        sub_111FC();
        if (bVar3) {
          FUN_00011750();
          return;
        }
      }
    }
    magia_em_curso = 2;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000118ee;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    tyris_estado_20_golpe_1();
    return;
  }
  if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    FUN_00011750();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1106A */
/* WARNING: Removing unreachable block (ram,0x00010df4) */
/* WARNING: Removing unreachable block (ram,0x00010e0c) */
/* WARNING: Removing unreachable block (ram,0x00010e14) */
/* WARNING: Removing unreachable block (ram,0x00011222) */
/* WARNING: Removing unreachable block (ram,0x0001122e) */
/* WARNING: Removing unreachable block (ram,0x000112b4) */
/* WARNING: Removing unreachable block (ram,0x00010e1c) */
/* WARNING: Removing unreachable block (ram,0x00010e22) */
/* WARNING: Removing unreachable block (ram,0x00010e2c) */
/* WARNING: Removing unreachable block (ram,0x00010e70) */
/* WARNING: Removing unreachable block (ram,0x00010eb6) */
/* WARNING: Removing unreachable block (ram,0x00010ecc) */
/* WARNING: Removing unreachable block (ram,0x00010e7e) */
/* WARNING: Removing unreachable block (ram,0x00010ed8) */
/* WARNING: Removing unreachable block (ram,0x00010e86) */
/* WARNING: Removing unreachable block (ram,0x00010eaa) */
/* WARNING: Removing unreachable block (ram,0x00010ee8) */
/* WARNING: Removing unreachable block (ram,0x00010ef4) */
/* WARNING: Removing unreachable block (ram,0x00010efe) */
/* WARNING: Removing unreachable block (ram,0x00010f0a) */
/* WARNING: Removing unreachable block (ram,0x00010f0e) */
/* WARNING: Removing unreachable block (ram,0x00010e3e) */
/* WARNING: Removing unreachable block (ram,0x00010e46) */
/* WARNING: Removing unreachable block (ram,0x00010e4e) */
/* WARNING: Removing unreachable block (ram,0x00010e60) */
/* WARNING: Removing unreachable block (ram,0x00010e68) */
/* WARNING: Removing unreachable block (ram,0x00010f16) */
/* WARNING: Removing unreachable block (ram,0x00010f40) */
/* WARNING: Removing unreachable block (ram,0x00010f48) */
/* WARNING: Removing unreachable block (ram,0x00010fb8) */
/* WARNING: Removing unreachable block (ram,0x00010fe8) */
/* WARNING: Removing unreachable block (ram,0x00010fee) */
/* WARNING: Removing unreachable block (ram,0x00011006) */
/* WARNING: Removing unreachable block (ram,0x00010ff8) */
/* WARNING: Removing unreachable block (ram,0x00011012) */
/* WARNING: Removing unreachable block (ram,0x00011022) */
/* WARNING: Removing unreachable block (ram,0x00010f4e) */
/* WARNING: Removing unreachable block (ram,0x00010f56) */
/* WARNING: Removing unreachable block (ram,0x00010f60) */
/* WARNING: Removing unreachable block (ram,0x00010f62) */
/* WARNING: Removing unreachable block (ram,0x00010f6a) */
/* WARNING: Removing unreachable block (ram,0x00010f76) */
/* WARNING: Removing unreachable block (ram,0x00010fa8) */
/* WARNING: Removing unreachable block (ram,0x00010f86) */
/* WARNING: Removing unreachable block (ram,0x00010f8c) */
/* WARNING: Removing unreachable block (ram,0x00010f98) */
/* WARNING: Removing unreachable block (ram,0x00010dde) */
/* WARNING: Removing unreachable block (ram,0x00011032) */

void tyris_estado_04_salto(void)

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
          FUN_00011750();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_111FC();
          if (bVar3) {
            FUN_00011750();
            return;
          }
          magia_em_curso = 2;
          ram_ECA1 = ram_ED09;
          *(undefined1 *)(obj + ESTADO) = 0x1f;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000118ee;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          tyris_estado_20_golpe_1();
          return;
        }
        FUN_00011750();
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
        FUN_00011750();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $11188 */
/* WARNING: Removing unreachable block (ram,0x00010fb8) */
/* WARNING: Removing unreachable block (ram,0x00010fe8) */
/* WARNING: Removing unreachable block (ram,0x00010fee) */
/* WARNING: Removing unreachable block (ram,0x00010ff8) */
/* WARNING: Removing unreachable block (ram,0x00011006) */
/* WARNING: Removing unreachable block (ram,0x00011012) */
/* WARNING: Removing unreachable block (ram,0x00011022) */
/* WARNING: Removing unreachable block (ram,0x00010df4) */
/* WARNING: Removing unreachable block (ram,0x00010e0c) */
/* WARNING: Removing unreachable block (ram,0x00010e14) */
/* WARNING: Removing unreachable block (ram,0x00011222) */
/* WARNING: Removing unreachable block (ram,0x0001122e) */
/* WARNING: Removing unreachable block (ram,0x000112b4) */
/* WARNING: Removing unreachable block (ram,0x00010e1c) */
/* WARNING: Removing unreachable block (ram,0x00010e22) */
/* WARNING: Removing unreachable block (ram,0x00010e2c) */
/* WARNING: Removing unreachable block (ram,0x00010e70) */
/* WARNING: Removing unreachable block (ram,0x00010eb6) */
/* WARNING: Removing unreachable block (ram,0x00010ecc) */
/* WARNING: Removing unreachable block (ram,0x00010e7e) */
/* WARNING: Removing unreachable block (ram,0x00010ed8) */
/* WARNING: Removing unreachable block (ram,0x00010e86) */
/* WARNING: Removing unreachable block (ram,0x00010eaa) */
/* WARNING: Removing unreachable block (ram,0x00010ee8) */
/* WARNING: Removing unreachable block (ram,0x00010ef4) */
/* WARNING: Removing unreachable block (ram,0x00010efe) */
/* WARNING: Removing unreachable block (ram,0x00010f0a) */
/* WARNING: Removing unreachable block (ram,0x00010f0e) */
/* WARNING: Removing unreachable block (ram,0x00010e3e) */
/* WARNING: Removing unreachable block (ram,0x00010e46) */
/* WARNING: Removing unreachable block (ram,0x00010e4e) */
/* WARNING: Removing unreachable block (ram,0x00010e60) */
/* WARNING: Removing unreachable block (ram,0x00010e68) */
/* WARNING: Removing unreachable block (ram,0x00010f16) */
/* WARNING: Removing unreachable block (ram,0x00010f40) */
/* WARNING: Removing unreachable block (ram,0x00010f48) */
/* WARNING: Removing unreachable block (ram,0x00010f4e) */
/* WARNING: Removing unreachable block (ram,0x00010f56) */
/* WARNING: Removing unreachable block (ram,0x00010f60) */
/* WARNING: Removing unreachable block (ram,0x00010f62) */
/* WARNING: Removing unreachable block (ram,0x00010f6a) */
/* WARNING: Removing unreachable block (ram,0x00010f76) */
/* WARNING: Removing unreachable block (ram,0x00010fa8) */
/* WARNING: Removing unreachable block (ram,0x00010f86) */
/* WARNING: Removing unreachable block (ram,0x00010f8c) */
/* WARNING: Removing unreachable block (ram,0x00010f98) */
/* WARNING: Removing unreachable block (ram,0x00010dde) */
/* WARNING: Removing unreachable block (ram,0x00011032) */
/* WARNING: Removing unreachable block (ram,0x00011074) */
/* WARNING: Removing unreachable block (ram,0x00011076) */
/* WARNING: Removing unreachable block (ram,0x00011080) */
/* WARNING: Removing unreachable block (ram,0x0001108c) */
/* WARNING: Removing unreachable block (ram,0x00011090) */
/* WARNING: Removing unreachable block (ram,0x0001109c) */
/* WARNING: Removing unreachable block (ram,0x000110ac) */
/* WARNING: Removing unreachable block (ram,0x000110b4) */
/* WARNING: Removing unreachable block (ram,0x000110c0) */
/* WARNING: Removing unreachable block (ram,0x000110c8) */
/* WARNING: Removing unreachable block (ram,0x000110da) */
/* WARNING: Removing unreachable block (ram,0x000110e0) */
/* WARNING: Removing unreachable block (ram,0x0001111a) */
/* WARNING: Removing unreachable block (ram,0x00011158) */

void tyris_estado_29_ataque_no_salto(void)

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
LAB_00011122:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00011750();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    bVar3 = false;
    sub_111FC();
    if (bVar3) {
      FUN_00011750();
      return;
    }
    magia_em_curso = 2;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000118ee;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    tyris_estado_20_golpe_1();
    return;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    if ((*(char *)(obj + 0x25) != '\0') ||
       ((ushort)(*(short *)(obj + ALTURA_DO_CHAO) - *(short *)(obj + Y)) < 0x50)) {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
      FUN_000110c0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x1e;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ee4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    if ((*(byte *)(obj + COLISAO) & 0x10) != 0) goto LAB_00011122;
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
      FUN_00011750();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $111EE */
/* WARNING: Removing unreachable block (ram,0x00010fb8) */
/* WARNING: Removing unreachable block (ram,0x00010fe8) */
/* WARNING: Removing unreachable block (ram,0x00010fee) */
/* WARNING: Removing unreachable block (ram,0x00010ff8) */
/* WARNING: Removing unreachable block (ram,0x00011006) */
/* WARNING: Removing unreachable block (ram,0x00011012) */
/* WARNING: Removing unreachable block (ram,0x00011022) */
/* WARNING: Removing unreachable block (ram,0x00010df4) */
/* WARNING: Removing unreachable block (ram,0x00010e0c) */
/* WARNING: Removing unreachable block (ram,0x00010e14) */
/* WARNING: Removing unreachable block (ram,0x00011222) */
/* WARNING: Removing unreachable block (ram,0x0001122e) */
/* WARNING: Removing unreachable block (ram,0x000112b4) */
/* WARNING: Removing unreachable block (ram,0x00010e1c) */
/* WARNING: Removing unreachable block (ram,0x00010e22) */
/* WARNING: Removing unreachable block (ram,0x00010e2c) */
/* WARNING: Removing unreachable block (ram,0x00010e70) */
/* WARNING: Removing unreachable block (ram,0x00010eb6) */
/* WARNING: Removing unreachable block (ram,0x00010ecc) */
/* WARNING: Removing unreachable block (ram,0x00010e7e) */
/* WARNING: Removing unreachable block (ram,0x00010ed8) */
/* WARNING: Removing unreachable block (ram,0x00010e86) */
/* WARNING: Removing unreachable block (ram,0x00010eaa) */
/* WARNING: Removing unreachable block (ram,0x00010ee8) */
/* WARNING: Removing unreachable block (ram,0x00010ef4) */
/* WARNING: Removing unreachable block (ram,0x00010efe) */
/* WARNING: Removing unreachable block (ram,0x00010f0a) */
/* WARNING: Removing unreachable block (ram,0x00010f0e) */
/* WARNING: Removing unreachable block (ram,0x00010e3e) */
/* WARNING: Removing unreachable block (ram,0x00010e46) */
/* WARNING: Removing unreachable block (ram,0x00010e4e) */
/* WARNING: Removing unreachable block (ram,0x00010e60) */
/* WARNING: Removing unreachable block (ram,0x00010e68) */
/* WARNING: Removing unreachable block (ram,0x00010f16) */
/* WARNING: Removing unreachable block (ram,0x00010f40) */
/* WARNING: Removing unreachable block (ram,0x00010f48) */
/* WARNING: Removing unreachable block (ram,0x00010f4e) */
/* WARNING: Removing unreachable block (ram,0x00010f56) */
/* WARNING: Removing unreachable block (ram,0x00010f60) */
/* WARNING: Removing unreachable block (ram,0x00010f62) */
/* WARNING: Removing unreachable block (ram,0x00010f6a) */
/* WARNING: Removing unreachable block (ram,0x00010f76) */
/* WARNING: Removing unreachable block (ram,0x00010fa8) */
/* WARNING: Removing unreachable block (ram,0x00010f86) */
/* WARNING: Removing unreachable block (ram,0x00010f8c) */
/* WARNING: Removing unreachable block (ram,0x00010f98) */
/* WARNING: Removing unreachable block (ram,0x00010dde) */
/* WARNING: Removing unreachable block (ram,0x00011032) */
/* WARNING: Removing unreachable block (ram,0x00011074) */
/* WARNING: Removing unreachable block (ram,0x00011076) */
/* WARNING: Removing unreachable block (ram,0x00011080) */
/* WARNING: Removing unreachable block (ram,0x0001108c) */
/* WARNING: Removing unreachable block (ram,0x00011090) */
/* WARNING: Removing unreachable block (ram,0x0001109c) */
/* WARNING: Removing unreachable block (ram,0x000110ac) */
/* WARNING: Removing unreachable block (ram,0x000110b4) */
/* WARNING: Removing unreachable block (ram,0x000110c0) */
/* WARNING: Removing unreachable block (ram,0x000110c8) */
/* WARNING: Removing unreachable block (ram,0x000110da) */
/* WARNING: Removing unreachable block (ram,0x000110e0) */
/* WARNING: Removing unreachable block (ram,0x0001111a) */
/* WARNING: Removing unreachable block (ram,0x00011158) */

void tyris_estado_30_ataque_descendente(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
  int obj;
  bool bVar3;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00011750();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    bVar3 = false;
    sub_111FC();
    if (bVar3) {
      FUN_00011750();
      return;
    }
    magia_em_curso = 2;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000118ee;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    tyris_estado_20_golpe_1();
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
    FUN_00011750();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $111FC */
void sub_111FC(void)

{
  uint unaff_D7;
  int a5;
  int obj;
  
  if (((((unaff_D7 & 1) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) &&
      (*(char *)(a5 + 0x30) != '\0')) && (magia_em_curso == '\0')) {
    magia_tyris();
    return;
  }
  return;
}

/* $11246 */
void tyris_golpe_0(void)

{
  undefined *puVar1;
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x90;
  if (*(char *)(obj + ESTADO) == '\x15') {
    *(undefined1 *)(obj + ESTADO) = 0x16;
    puVar1 = (undefined *)0x11b62;
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 0x14;
    puVar1 = &switchD_00010d98::caseD_2d;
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
  tyris_estado_20_golpe_1();
  return;
}

/* $11260 */
void tyris_golpe_1(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  *(undefined4 *)(obj + SCRIPT) = 0x11b62;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  tyris_estado_20_golpe_1();
  return;
}

/* $1126C */
void tyris_golpe_2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x17;
  *(undefined4 *)(obj + SCRIPT) = 0x11bcc;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  tyris_estado_20_golpe_1();
  return;
}

/* $11278 */
void tyris_golpe_3(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x18;
  *(undefined4 *)(obj + SCRIPT) = 0x11c2c;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  tyris_estado_20_golpe_1();
  return;
}

/* $11284 */
void tyris_golpe_4(void)

{
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x90;
  *(undefined1 *)(obj + ESTADO) = 0x19;
  *(undefined4 *)(obj + SCRIPT) = 0x11c80;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  tyris_estado_20_golpe_1();
  return;
}

/* $11296 */
void tyris_golpe_5(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x1a;
  *(undefined **)(obj + SCRIPT) = &switchD_00010d98::caseD_32;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  tyris_estado_20_golpe_1();
  return;
}

/* $112A2 */
void tyris_golpe_6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x1b;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  *(undefined4 *)(obj + SCRIPT) = 0x11d4c;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  tyris_estado_20_golpe_1();
  return;
}

/* $112F4 */
/* WARNING: Removing unreachable block (ram,0x00010dde) */

void tyris_estado_27_arremesso(void)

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
FUN_00010d9a:
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar5 = false;
        sub_111FC();
        if (bVar5) {
          FUN_00011750();
          return;
        }
      }
      else {
        sub_111FC();
        if (bVar5) {
          if ((unaff_D7b & 2) != 0) {
LAB_00011222:
            if ((unaff_D7b & 6) != 6) {
              jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00011244. Too many branches */
                    /* WARNING: Treating indirect jump as call */
              (**(code **)((int)&PTR_sub_011246_000118ca + (int)(short)(unaff_D3w * 4)))();
              return;
            }
            *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
            *(undefined1 *)(obj + ESTADO) = 0x1c;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
            ppuVar4 = (undefined **)&DAT_00011da0;
            goto LAB_000112ca;
          }
          if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_00011032:
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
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
                    FUN_00011750();
                    return;
                  }
                }
              }
              else {
                if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                    *(undefined1 *)(obj + ESTADO) = 4;
                    *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
                    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                    *(undefined2 *)(obj + VEL_X) = 0;
                    *(undefined2 *)(obj + ACEL_X) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  }
                  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                    FUN_00011750();
                    return;
                  }
                  goto FUN_00010d9a;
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
                  FUN_00011750();
                  return;
                }
              }
            }
            goto code_r0x00011750;
          }
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00011750();
            return;
          }
          while( true ) {
            *(undefined1 *)(obj + ESTADO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
            bVar5 = false;
            sub_111FC();
            if (!bVar5) break;
            if (*(char *)(a5 + 0x2d) == '\0') {
              if ((unaff_D7b & 2) != 0) goto LAB_00011222;
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
              goto LAB_00011032;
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
                ppuVar4 = &PTR_DAT_00011942;
                if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                  ppuVar4 = &PTR_DAT_00011996;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar4;
                FUN_00011750();
                return;
              }
              if (((ram_EC26 & 0x40) == 0) &&
                 (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
                 cVar2 == '\0')) goto FUN_00010d9a;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
                FUN_00011750();
                return;
              }
              goto code_r0x00011750;
            }
            *(undefined1 *)(obj + ESTADO) = 2;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000119ea;
            bVar5 = false;
            sub_111FC();
            if (!bVar5) break;
            if ((unaff_D7b & 2) == 0) {
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
                uVar3 = 0x100;
                if (*(short *)(obj + VEL_X) < 0) {
                  uVar3 = 0xff00;
                }
                *(undefined2 *)(obj + VEL_X) = uVar3;
                FUN_0001102a();
                return;
              }
              if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
                *(undefined2 *)(obj + ACEL_X) = 0x80;
                if (unaff_D6w == 0x80) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                  FUN_00011750();
                  return;
                }
                if (unaff_D6w == 0x40) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                  FUN_00011750();
                  return;
                }
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011942;
                FUN_00010df4();
                return;
              }
              goto FUN_00010d9a;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00011e4a;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)
                 ) {
                *(undefined2 *)(obj + VEL_X) = 0;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                FUN_00011750();
                return;
              }
              goto code_r0x00011750;
            }
            unaff_D6w = 0x80;
            unaff_D7b = 0;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              FUN_00010df4();
              return;
            }
          }
        }
      }
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_000118ee;
LAB_000112ca:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      tyris_estado_20_golpe_1();
      return;
    }
  }
code_r0x00011750:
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
    if (cVar2 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $112FA */
/* WARNING: Removing unreachable block (ram,0x00010dde) */

void tyris_estado_20_golpe_1(void)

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
FUN_00010d9a:
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0001192a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar5 = false;
        sub_111FC();
        if (bVar5) {
          FUN_00011750();
          return;
        }
      }
      else {
        sub_111FC();
        if (bVar5) {
          if ((unaff_D7b & 2) != 0) {
LAB_00011222:
            if ((unaff_D7b & 6) != 6) {
              jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00011244. Too many branches */
                    /* WARNING: Treating indirect jump as call */
              (**(code **)((int)&PTR_sub_011246_000118ca + (int)(short)(unaff_D3w * 4)))();
              return;
            }
            *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
            *(undefined1 *)(obj + ESTADO) = 0x1c;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
            ppuVar4 = (undefined **)&DAT_00011da0;
            goto LAB_000112ca;
          }
          if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_00011032:
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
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
                    FUN_00011750();
                    return;
                  }
                }
              }
              else {
                if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                    *(undefined1 *)(obj + ESTADO) = 4;
                    *(undefined **)(obj + SCRIPT) = &DAT_00011e62;
                    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                    *(undefined2 *)(obj + VEL_X) = 0;
                    *(undefined2 *)(obj + ACEL_X) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  }
                  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                    FUN_00011750();
                    return;
                  }
                  goto FUN_00010d9a;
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
                  FUN_00011750();
                  return;
                }
              }
            }
            goto code_r0x00011750;
          }
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00011750();
            return;
          }
          while( true ) {
            *(undefined1 *)(obj + ESTADO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
            bVar5 = false;
            sub_111FC();
            if (!bVar5) break;
            if (*(char *)(a5 + 0x2d) == '\0') {
              if ((unaff_D7b & 2) != 0) goto LAB_00011222;
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
              goto LAB_00011032;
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
                ppuVar4 = &PTR_DAT_00011942;
                if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                  ppuVar4 = &PTR_DAT_00011996;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar4;
                FUN_00011750();
                return;
              }
              if (((ram_EC26 & 0x40) == 0) &&
                 (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
                 cVar2 == '\0')) goto FUN_00010d9a;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
                FUN_00011750();
                return;
              }
              goto code_r0x00011750;
            }
            *(undefined1 *)(obj + ESTADO) = 2;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000119ea;
            bVar5 = false;
            sub_111FC();
            if (!bVar5) break;
            if ((unaff_D7b & 2) == 0) {
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
                uVar3 = 0x100;
                if (*(short *)(obj + VEL_X) < 0) {
                  uVar3 = 0xff00;
                }
                *(undefined2 *)(obj + VEL_X) = uVar3;
                FUN_0001102a();
                return;
              }
              if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
                *(undefined2 *)(obj + ACEL_X) = 0x80;
                if (unaff_D6w == 0x80) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                  FUN_00011750();
                  return;
                }
                if (unaff_D6w == 0x40) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                  FUN_00011750();
                  return;
                }
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011942;
                FUN_00010df4();
                return;
              }
              goto FUN_00010d9a;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00011e4a;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)
                 ) {
                *(undefined2 *)(obj + VEL_X) = 0;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                FUN_00011750();
                return;
              }
              goto code_r0x00011750;
            }
            unaff_D6w = 0x80;
            unaff_D7b = 0;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              FUN_00010df4();
              return;
            }
          }
        }
      }
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_000118ee;
LAB_000112ca:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      tyris_estado_20_golpe_1();
      return;
    }
  }
code_r0x00011750:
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
    if (cVar2 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $11356 */
void tyris_estado_31_lancando_magia(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_00010d9a();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $11366 */
void tyris_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
    *(undefined1 *)(obj + ESTADO) = 10;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f76;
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
  if (*(char *)(obj + VULNERABILIDADE) == '\0') {
    *(undefined1 *)(obj + ESTADO) = 6;
    ppuVar2 = (undefined **)&DAT_00011efe;
  }
  else {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
    *(undefined1 *)(obj + ESTADO) = 7;
    ppuVar2 = &PTR_DAT_00011f22;
  }
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = ppuVar2;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $11384 */
void tyris_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f22;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $11398 */
void tyris_reacao_02(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
    *(undefined1 *)(obj + ESTADO) = 10;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f76;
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
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00011f52;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $113B0 */
void tyris_reacao_03(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
    *(undefined1 *)(obj + ESTADO) = 10;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f76;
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
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00011f52;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $11400 */
void tyris_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00010d9a();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1141A */
void tyris_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f76;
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

/* $1142C */
void sub_1142C(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f76;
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

/* $114A4 */
void tyris_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00011750();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_000120ca;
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
  *(undefined **)(obj + SCRIPT) = &DAT_000120fa;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $114B2 */
void tyris_reacao_11(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
    *(undefined1 *)(obj + ESTADO) = 10;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011f76;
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
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0x11;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001207e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $114D2 */
void tyris_estado_17_atingido_por_magia(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + ESTADO) = 10;
    *(undefined **)(obj + SCRIPT) = &DAT_0001209a;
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1150E */
void tyris_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011fbe;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $11544 */
void tyris_estado_12_agarrado_e_arremessado(void)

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
    FUN_00011750();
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
      *(undefined **)(obj + SCRIPT) = &DAT_000120ca;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000120fa;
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
    if (cVar2 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $115B6 */
void tyris_reacao_09(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001201e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $115EC */
void tyris_estado_15_arremessado_pelo_gigante(void)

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
    FUN_00011750();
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
      *(undefined **)(obj + SCRIPT) = &DAT_000120ca;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000120fa;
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
    if (cVar2 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $116A2 */
void tyris_estado_18_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00010d9a();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $116C2 */
void tyris_estado_32_dormindo_no_bonus(void)

{
  char cVar1;
  int obj;
  
  if (bonus_dos_gnomos < 0x5a) {
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 1;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 2;
    FUN_00011750();
    return;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00010d9a();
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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $116DA */
void sub_116DA(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_000120fa;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $11720 */
void tyris_estado_19_morrendo(void)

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
    if (cVar1 == '\0') goto LAB_000117c6;
    if (*(char *)(obj + 0x11) == '\x14') {
      *(undefined1 *)(obj + 0x11) = 0x15;
      *(undefined ***)(obj + Z) = &PTR_DAT_00011ae8;
      goto LAB_000117c6;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000117c6:
  if ((*(char *)(obj + 0x11) == '\x13') && ((*(byte *)(obj + 0x12) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}
