/*
 * Golden Axe (Sega System 16B) - Gilius Thunderhead a pe: estados, golpes e scripts
 * Pseudo-C do Ghidra 12.1.3, ROM $1445A a $1592F. Serve para leitura: nao compila.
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

/* $1445A */
void cria_gilius_thunderhead(void)

{
  undefined *puVar1;
  int a5;
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x15;
  *(code **)(obj + MANIPULADOR) = gilius_thunderhead;
  puVar1 = &DAT_000150ac;
  if (bonus_dos_gnomos != '\0') {
    puVar1 = &DAT_0001590e;
    *(undefined1 *)(obj + ESTADO) = 0x20;
    if (*(char *)(obj + NUMERO_DO_SLOT) != '\0') {
      *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
    }
  }
  *(undefined **)(obj + SCRIPT) = puVar1;
  *(undefined1 *)(obj + 0x71) = 1;
  *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x7f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
  *(undefined1 *)(a5 + 0x31) = 4;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $144C0 */
/* WARNING: Control flow encountered bad instruction data */

void gilius_thunderhead(void)

{
  byte *pbVar1;
  byte bVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  char cVar6;
  uint extraout_D1;
  uint extraout_D1_00;
  uint extraout_D1_01;
  uint uVar7;
  short unaff_D3w;
  byte bVar8;
  byte bVar9;
  code *pcVar10;
  undefined **ppuVar11;
  int iVar12;
  byte *obj;
  bool bVar13;
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x03')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  bVar8 = *obj;
  *obj = bVar8 & 0xfb;
  if ((bVar8 & 4) != 0) {
    pcVar10 = sub_1593A;
    if ((obj[1] != 1) && (pcVar10 = sub_16526, obj[1] != 2)) {
      pcVar10 = sub_17052;
    }
    (*pcVar10)();
                    /* WARNING: Could not recover jumptable at 0x00014510. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)(obj + MANIPULADOR))();
    return;
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
  uVar7 = extraout_D1;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_014b42_0001503c + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
    uVar7 = extraout_D1_00;
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_14E98();
    uVar7 = extraout_D1_01;
  }
  bVar8 = *(byte *)(iVar12 + 0x1e);
  bVar9 = bVar8 & ~*(byte *)(iVar12 + 0x20);
  bVar2 = obj[ESTADO];
  uVar3 = (ushort)bVar2 * 2;
  bVar13 = CARRY2(uVar3,uVar3);
  pbVar1 = *(byte **)((int)&switchD_00014574::switchdataD_00014fb8 +
                     (int)(short)((ushort)bVar2 << 2));
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(bVar2) {
  case 0:
    while (sub_149D8(), bVar13) {
      if ((bVar9 & 2) != 0) goto LAB_000149fe;
      if (((bVar9 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar2 = bVar8 & 0xf0;
        bVar8 = bVar8 & 0xf0;
        if (bVar2 == 0) {
          FUN_00014f0e();
          return;
        }
code_r0x000145d0:
        while( true ) {
          obj[ESTADO] = 1;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 4;
          bVar13 = false;
gilius_estado_01_andando:
          sub_149D8();
          if (!bVar13) goto LAB_00014b18;
          if (*(char *)(iVar12 + 0x2d) == '\0') {
            if ((bVar9 & 2) != 0) goto LAB_000149fe;
            if (((bVar9 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0001480e;
            obj[ACEL_X] = 0;
            obj[0x43] = 0x80;
            obj[ACEL_Z] = 0;
            obj[0x49] = 0x80;
            if ((bVar8 & 0xf0) != 0) {
              obj[0x25] = 0x3c;
              if ((bVar8 & 0xc0) == 0) {
                obj[ALVO_VEL_X] = 0;
                obj[0x45] = 0;
                obj[ALVO_VEL_Z] = 1;
                obj[0x4b] = 0x80;
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                if ((bVar8 & 0x10) == 0) {
                  *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                }
              }
              else {
                if ((bVar8 & 0x30) == 0) {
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
                  if ((bVar8 & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                  }
                }
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                if ((bVar8 & 0x80) == 0) {
                  *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                }
              }
              ppuVar11 = &PTR_DAT_00015100;
              if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                ppuVar11 = &PTR_DAT_00015154;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar11;
              FUN_00014f0e();
              return;
            }
            if (((ram_EC26 & 0x40) == 0) &&
               (bVar8 = obj[0x25] - 1, obj[0x25] = bVar8, bVar8 == 0))
            goto code_r0x00014576;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
              FUN_00014f0e();
              return;
            }
            goto code_r0x00014f0e;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000151a8;
          bVar13 = false;
gilius_estado_02_correndo:
          sub_149D8();
          if (!bVar13) goto LAB_00014b18;
          if ((bVar9 & 2) == 0) break;
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0001562c;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
gilius_estado_03_ataque_correndo:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_00014f0e();
              return;
            }
            goto code_r0x00014f0e;
          }
          bVar8 = 0x80;
          bVar9 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_000145d0();
            return;
          }
        }
        if (((bVar9 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
          uVar4 = 0x100;
          if (*(short *)(obj + VEL_X) < 0) {
            uVar4 = 0xff00;
          }
          *(undefined2 *)(obj + VEL_X) = uVar4;
          FUN_00014806();
          return;
        }
        if ((obj[COLISAO] & 0xc0) == 0) {
          obj[ACEL_X] = 0;
          obj[0x43] = 0x80;
          if ((bVar8 & 0xf0) == 0x80) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            obj[ALVO_VEL_X] = 0xfc;
            obj[0x45] = 0;
            FUN_00014f0e();
            return;
          }
          if ((bVar8 & 0xf0) == 0x40) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
            obj[ALVO_VEL_X] = 4;
            obj[0x45] = 0;
            FUN_00014f0e();
            return;
          }
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015100;
          FUN_000145d0();
          return;
        }
      }
      else {
LAB_0001480e:
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00015644;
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
gilius_estado_04_salto:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x00014f0e;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] == 1) {
            uVar4 = 64000;
            if (obj[ESTADO] != 4) {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            if ((bVar8 & 0xc0) != 0) {
              uVar4 = 0xff00;
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
              if ((bVar8 & 0x80) == 0) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                uVar4 = 0x100;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
              FUN_00014f0e();
              return;
            }
          }
          goto code_r0x00014f0e;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          if ((bVar9 & 2) != 0) {
                    /* WARNING: Subroutine does not return */
            toca_som();
          }
          goto LAB_000148c4;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
LAB_000148fe:
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00015644;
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
          FUN_00014f0e();
          return;
        }
      }
code_r0x00014576:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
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
      bVar8 = 0;
      bVar9 = 0;
      bVar13 = false;
    }
    goto LAB_00014b18;
  case 1:
    goto gilius_estado_01_andando;
  case 2:
    goto gilius_estado_02_correndo;
  case 3:
    goto gilius_estado_03_ataque_correndo;
  case 4:
  case 5:
    goto gilius_estado_04_salto;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00014576();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00014f0e();
      return;
    }
LAB_00014e16:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      sub_0A824();
      obj[ENERGIA] = 0;
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0x13;
      *(undefined **)(obj + SCRIPT) = &DAT_000158f6;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000158c6;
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
      sVar5 = -0x3a;
      uVar4 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar5 = 0x3a;
        uVar4 = 0x300;
      }
      *(short *)(obj + X) = sVar5 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x2c;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar4;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00014f0e();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00014e16;
    }
    break;
  case 0xf:
    if (obj[PASSO_DO_SCRIPT] == 3) {
      sVar5 = -0x18;
      uVar4 = 0xff80;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar5 = 0x18;
        uVar4 = 0x80;
      }
      *(short *)(obj + X) = sVar5 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x68;
      obj[VEL_Y] = 0xfc;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar4;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00014f0e();
      return;
    }
    if ((2 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      if (obj[ENERGIA] == 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00014e16;
    }
    break;
  case 0x11:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[ESTADO] = 10;
      *(undefined **)(obj + SCRIPT) = &DAT_00015896;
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
    goto gilius_estado_18_levantando;
  case 0x13:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      libera_paleta();
      obj[VULNERABILIDADE] = 0;
      *(byte *)(int)*(short *)(iVar12 + 0x1c) = *(byte *)(int)*(short *)(iVar12 + 0x1c) | 0x20;
      oculta_sprite();
      obj[FLAGS] = 0;
      obj[1] = 0;
      return;
    }
    break;
  default:
    goto code_r0x00014ad6;
  case 0x1b:
    obj[0xd] = obj[0xd] | 0x80;
code_r0x00014ad6:
    if (obj[PASSO_DO_SCRIPT] == 0) {
      bVar13 = obj[DURACAO_DO_PASSO] < 2;
      if (!bVar13) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00014576;
        sub_149D8();
        if (bVar13) {
          if ((bVar9 & 2) == 0) {
            if (((bVar9 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0001480e;
            bVar2 = bVar8 & 0xf0;
            bVar8 = bVar8 & 0xf0;
            if (bVar2 != 0) goto code_r0x000145d0;
            FUN_00014f0e();
            return;
          }
LAB_000149fe:
          if ((bVar9 & 6) != 6) {
            jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00014a20. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_014a22_00015088 + (int)(short)(unaff_D3w * 4)))();
            return;
          }
          obj[SOM_DO_GOLPE] = 0xbe;
          obj[ESTADO] = 0x1c;
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
          ppuVar11 = (undefined **)&DAT_00015578;
        }
        else {
LAB_00014b18:
          magia_em_curso = '\x03';
          ram_ECA1 = ram_ED09;
          obj[ESTADO] = 0x1f;
          ppuVar11 = &PTR_DAT_000150c4;
        }
        goto LAB_00014aa6;
      }
    }
    break;
  case 0x1d:
    if ((bVar8 & 2) == 0) {
      obj[0x25] = 1;
    }
    if ((obj[COLISAO] & 0x10) != 0) goto LAB_000148fe;
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      if ((obj[0x25] != 0) ||
         ((ushort)(*(short *)(obj + ALTURA_DO_CHAO) - *(short *)(obj + Y)) < 0x50)) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00015644;
        FUN_0001489c();
        return;
      }
      obj[ESTADO] = 0x1e;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000156d6;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      goto gilius_estado_30_ataque_descendente;
    }
    break;
  case 0x1e:
gilius_estado_30_ataque_descendente:
    if ((obj[COLISAO] & 0x10) != 0) goto LAB_000148fe;
LAB_000148c4:
    obj[ALVO_VEL_X] = 0;
    obj[0x45] = 0;
    obj[ACEL_X] = 0;
    obj[0x43] = 0x10;
    if ((bVar8 & 0xc0) != 0) {
      uVar4 = 0xff00;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
      if ((bVar8 & 0x80) == 0) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00014f0e();
      return;
    }
    break;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar12 + 0x30) = 0;
      FUN_00014576();
      return;
    }
    break;
  case 0x20:
    if (bonus_dos_gnomos < 0x5a) {
      obj[PASSO_DO_SCRIPT] = 1;
      obj[DURACAO_DO_PASSO] = 2;
      FUN_00014f0e();
      return;
    }
    goto gilius_estado_18_levantando;
  case 0x21:
    if ((obj[COLISAO] & 0x10) == 0) goto gilius_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar11 = &PTR_DAT_000156ee;
      goto LAB_00014ba2;
    }
  case 0x22:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar11 = &PTR_DAT_0001571e;
LAB_00014ba2:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar11;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x23:
    if ((obj[COLISAO] & 0x10) == 0) goto gilius_reacao_04;
    obj[ESTADO] = 8;
    ppuVar11 = (undefined **)&DAT_0001574e;
    goto LAB_00014ba2;
  case 0x24:
    if ((obj[COLISAO] & 0x10) != 0) {
      obj[ESTADO] = 9;
      ppuVar11 = (undefined **)&DAT_0001574e;
      goto LAB_00014ba2;
    }
  case 0x25:
  case 0x26:
    goto gilius_reacao_04;
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2b:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000157ba;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001581a;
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
      ppuVar11 = (undefined **)&DAT_0001587a;
      goto LAB_00014ba2;
    }
    goto gilius_reacao_04;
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
    *obj = *obj;
    *pbVar1 = *pbVar1 & ~('\x01' << (uVar7 & 7));
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x34:
    obj[SOM_DO_GOLPE] = 0x90;
    if (obj[ESTADO] != 0x15) {
      obj[ESTADO] = 0x14;
      ppuVar11 = (undefined **)&switchD_00014574::caseD_2d;
      goto LAB_00014aa6;
    }
  case 0x35:
    obj[ESTADO] = 0x16;
    ppuVar11 = (undefined **)0x15300;
    goto LAB_00014aa6;
  case 0x36:
    obj[ESTADO] = 0x17;
    ppuVar11 = (undefined **)0x1537a;
    goto LAB_00014aa6;
  case 0x37:
    obj[ESTADO] = 0x18;
    ppuVar11 = (undefined **)0x153da;
    goto LAB_00014aa6;
  case 0x38:
    obj[SOM_DO_GOLPE] = 0x90;
    obj[ESTADO] = 0x19;
    ppuVar11 = (undefined **)&switchD_00014574::caseD_31;
    goto LAB_00014aa6;
  case 0x39:
    obj[ESTADO] = 0x1a;
    ppuVar11 = (undefined **)&switchD_00014574::caseD_32;
    goto LAB_00014aa6;
  case 0x3a:
    obj[ESTADO] = 0x1b;
    obj[0xd] = obj[0xd] | 0x80;
    ppuVar11 = (undefined **)0x15524;
LAB_00014aa6:
    *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
    gilius_estado_20_golpe_1();
    return;
  case 0x3b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00014f0e:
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
    cVar6 = aplica_golpe();
    if (cVar6 == '\0') goto LAB_00014f84;
    if (obj[ESTADO] == 0x14) {
      obj[ESTADO] = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00014f84:
  if ((obj[ESTADO] == 0x13) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
gilius_estado_18_levantando:
  if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
    obj[TEMPORIZADOR] = 0x78;
    obj[VULNERABILIDADE] = 0;
    FUN_00014576();
    return;
  }
  goto code_r0x00014f0e;
gilius_reacao_04:
  obj[GOLPE_RECEBIDO] = 0xff;
  obj[ESTADO] = 10;
  obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
  obj[GOLPE_RECEBIDO] = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015772;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 1;
  obj[VEL_Z] = 0;
  obj[0x47] = 0;
  obj[ALVO_VEL_Z] = 0;
  obj[0x4b] = 0;
  uVar4 = 0xfe80;
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
    uVar4 = 0x180;
  }
  obj[VEL_Y] = 0xfc;
  obj[0x4d] = 0;
  *(undefined2 *)(obj + VEL_X) = uVar4;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
  obj[COLISAO] = obj[COLISAO] & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $145A4 */
void gilius_estado_00_parado(void)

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
    sub_149D8();
    if (!(bool)in_CF) {
LAB_00014b18:
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_000150c4;
LAB_00014aa6:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      gilius_estado_20_golpe_1();
      return;
    }
    if ((unaff_D7b & 2) != 0) {
LAB_000149fe:
      if ((unaff_D7b & 6) != 6) {
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00014a20. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_014a22_00015088 + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
      *(undefined1 *)(obj + ESTADO) = 0x1c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
      ppuVar4 = (undefined **)&DAT_00015578;
      goto LAB_00014aa6;
    }
    if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0001480e:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00015644;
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
              FUN_00014f0e();
              return;
            }
          }
        }
        else {
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined **)(obj + SCRIPT) = &DAT_00015644;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00014f0e();
              return;
            }
            goto FUN_00014576;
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
            FUN_00014f0e();
            return;
          }
        }
      }
code_r0x00014f0e:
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
        if (cVar2 == '\0') goto LAB_00014f84;
        if (*(char *)(obj + ESTADO) == '\x14') {
          *(undefined1 *)(obj + ESTADO) = 0x15;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
          goto LAB_00014f84;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_00014f84:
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
      FUN_00014f0e();
      return;
    }
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
      bVar5 = false;
      sub_149D8();
      if (!bVar5) goto LAB_00014b18;
      if (*(char *)(a5 + 0x2d) == '\0') {
        if ((unaff_D7b & 2) != 0) goto LAB_000149fe;
        if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_0001480e;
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
          ppuVar4 = &PTR_DAT_00015100;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_00015154;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_00014f0e();
          return;
        }
        if (((ram_EC26 & 0x40) == 0) &&
           (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
           cVar2 == '\0')) goto FUN_00014576;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
          *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
          FUN_00014f0e();
          return;
        }
        goto code_r0x00014f0e;
      }
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000151a8;
      bVar5 = false;
      sub_149D8();
      if (!bVar5) goto LAB_00014b18;
      if ((unaff_D7b & 2) == 0) break;
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined **)(obj + SCRIPT) = &DAT_0001562c;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          FUN_00014f0e();
          return;
        }
        goto code_r0x00014f0e;
      }
      unaff_D6w = 0x80;
      unaff_D7b = 0;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        FUN_000145d0();
        return;
      }
    }
    if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_00014806();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (unaff_D6w == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00014f0e();
        return;
      }
      if (unaff_D6w != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015100;
        FUN_000145d0();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_00014f0e();
      return;
    }
FUN_00014576:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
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

/* $145E0 */
/* WARNING: Removing unreachable block (ram,0x000145ba) */

void gilius_estado_01_andando(void)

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
    sub_149D8();
    if (!(bool)in_CF) {
LAB_00014b18:
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar3 = &PTR_DAT_000150c4;
LAB_00014aa6:
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      gilius_estado_20_golpe_1();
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
            ppuVar3 = &PTR_DAT_00015100;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar3 = &PTR_DAT_00015154;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar3;
            FUN_00014f0e();
            return;
          }
          if (((ram_EC26 & 0x40) == 0) &&
             (cVar1 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar1,
             cVar1 == '\0')) goto FUN_00014576;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_00014f0e();
            return;
          }
        }
        else {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00015644;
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
                  FUN_00014f0e();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined **)(obj + SCRIPT) = &DAT_00015644;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00014f0e();
                  return;
                }
                goto FUN_00014576;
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
                FUN_00014f0e();
                return;
              }
            }
          }
        }
code_r0x00014f0e:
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
          if (cVar1 == '\0') goto LAB_00014f84;
          if (*(char *)(obj + ESTADO) == '\x14') {
            *(undefined1 *)(obj + ESTADO) = 0x15;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
            goto LAB_00014f84;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_00014f84:
        if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
          oculta_sprite();
          return;
        }
        desenha_base_centro();
        return;
      }
      if ((unaff_D7b & 6) != 6) {
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00014a20. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_014a22_00015088 + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
      *(undefined1 *)(obj + ESTADO) = 0x1c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
      ppuVar3 = (undefined **)&DAT_00015578;
      goto LAB_00014aa6;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000151a8;
    bVar4 = false;
    sub_149D8();
    if (!bVar4) goto LAB_00014b18;
    if ((unaff_D7b & 2) == 0) {
      if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar2 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar2 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar2;
        FUN_00014806();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_00014f0e();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_00014f0e();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015100;
        FUN_000145d0();
        return;
      }
FUN_00014576:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_149D8();
      if (bVar4) {
        FUN_00014f0e();
        return;
      }
      goto LAB_00014b18;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0001562c;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00014f0e();
        return;
      }
      goto code_r0x00014f0e;
    }
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_000145d0();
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

/* $14714 */
/* WARNING: Removing unreachable block (ram,0x000149fe) */
/* WARNING: Removing unreachable block (ram,0x00014a0a) */
/* WARNING: Removing unreachable block (ram,0x00014934) */
/* WARNING: Removing unreachable block (ram,0x000145ba) */
/* WARNING: Removing unreachable block (ram,0x000145fe) */
/* WARNING: Removing unreachable block (ram,0x0001480e) */
/* WARNING: Removing unreachable block (ram,0x00014850) */
/* WARNING: Removing unreachable block (ram,0x00014852) */
/* WARNING: Removing unreachable block (ram,0x0001485c) */
/* WARNING: Removing unreachable block (ram,0x00014868) */
/* WARNING: Removing unreachable block (ram,0x0001486c) */
/* WARNING: Removing unreachable block (ram,0x00014878) */
/* WARNING: Removing unreachable block (ram,0x00014888) */
/* WARNING: Removing unreachable block (ram,0x00014890) */
/* WARNING: Removing unreachable block (ram,0x0001489c) */
/* WARNING: Removing unreachable block (ram,0x000148a4) */
/* WARNING: Removing unreachable block (ram,0x000148b6) */
/* WARNING: Removing unreachable block (ram,0x000148bc) */
/* WARNING: Removing unreachable block (ram,0x000148c4) */
/* WARNING: Removing unreachable block (ram,0x000148d6) */
/* WARNING: Removing unreachable block (ram,0x000148e6) */
/* WARNING: Removing unreachable block (ram,0x000148ee) */
/* WARNING: Removing unreachable block (ram,0x000148f6) */
/* WARNING: Removing unreachable block (ram,0x000148fe) */
/* WARNING: Removing unreachable block (ram,0x00014926) */
/* WARNING: Removing unreachable block (ram,0x00014930) */
/* WARNING: Removing unreachable block (ram,0x00014662) */
/* WARNING: Removing unreachable block (ram,0x00014686) */
/* WARNING: Removing unreachable block (ram,0x00014a90) */
/* WARNING: Removing unreachable block (ram,0x00014692) */
/* WARNING: Removing unreachable block (ram,0x000146d0) */
/* WARNING: Removing unreachable block (ram,0x0001461a) */
/* WARNING: Removing unreachable block (ram,0x00014622) */
/* WARNING: Removing unreachable block (ram,0x0001462a) */
/* WARNING: Removing unreachable block (ram,0x0001463c) */
/* WARNING: Removing unreachable block (ram,0x00014644) */

void gilius_estado_02_correndo(void)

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
    sub_149D8();
    if (!(bool)in_CF) {
LAB_00014b18:
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000150c4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      gilius_estado_20_golpe_1();
      return;
    }
    if ((unaff_D7 & 2) == 0) {
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar1 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar1 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar1;
        FUN_00014806();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_00014f0e();
          return;
        }
        if ((unaff_D6w & 0xf0) != 0x40) {
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015100;
          FUN_000145d0();
          return;
        }
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00014f0e();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_149D8();
      if (bVar4) {
        FUN_00014f0e();
        return;
      }
      goto LAB_00014b18;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0001562c;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00014f0e();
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
        if (cVar2 == '\0') goto LAB_00014f84;
        if (*(char *)(obj + ESTADO) == '\x14') {
          *(undefined1 *)(obj + ESTADO) = 0x15;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
          goto LAB_00014f84;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_00014f84:
      if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
        oculta_sprite();
        return;
      }
      desenha_base_centro();
      return;
    }
    unaff_D6w = 0x80;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_000145d0();
      return;
    }
    unaff_D7 = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
    bVar4 = false;
    sub_149D8();
    if (!bVar4) goto LAB_00014b18;
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar3 = &PTR_DAT_00015100;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_00015154;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_00014f0e();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000151a8;
    in_CF = 0;
  } while( true );
}

/* $147BC */
/* WARNING: Removing unreachable block (ram,0x000149fe) */
/* WARNING: Removing unreachable block (ram,0x00014a0a) */
/* WARNING: Removing unreachable block (ram,0x00014a90) */
/* WARNING: Removing unreachable block (ram,0x0001472a) */
/* WARNING: Removing unreachable block (ram,0x00014732) */
/* WARNING: Removing unreachable block (ram,0x0001473c) */
/* WARNING: Removing unreachable block (ram,0x0001473e) */
/* WARNING: Removing unreachable block (ram,0x00014794) */
/* WARNING: Removing unreachable block (ram,0x000145ba) */
/* WARNING: Removing unreachable block (ram,0x00014934) */
/* WARNING: Removing unreachable block (ram,0x00014762) */
/* WARNING: Removing unreachable block (ram,0x00014768) */
/* WARNING: Removing unreachable block (ram,0x0001461a) */
/* WARNING: Removing unreachable block (ram,0x00014622) */
/* WARNING: Removing unreachable block (ram,0x0001462a) */
/* WARNING: Removing unreachable block (ram,0x0001463c) */
/* WARNING: Removing unreachable block (ram,0x00014644) */
/* WARNING: Removing unreachable block (ram,0x000146d0) */
/* WARNING: Removing unreachable block (ram,0x000145fe) */
/* WARNING: Removing unreachable block (ram,0x0001480e) */
/* WARNING: Removing unreachable block (ram,0x00014850) */
/* WARNING: Removing unreachable block (ram,0x00014852) */
/* WARNING: Removing unreachable block (ram,0x0001485c) */
/* WARNING: Removing unreachable block (ram,0x00014868) */
/* WARNING: Removing unreachable block (ram,0x0001486c) */
/* WARNING: Removing unreachable block (ram,0x00014878) */
/* WARNING: Removing unreachable block (ram,0x0001489c) */
/* WARNING: Removing unreachable block (ram,0x000148f6) */
/* WARNING: Removing unreachable block (ram,0x000148fe) */
/* WARNING: Removing unreachable block (ram,0x00014926) */
/* WARNING: Removing unreachable block (ram,0x00014930) */
/* WARNING: Removing unreachable block (ram,0x000148a4) */
/* WARNING: Removing unreachable block (ram,0x000148b6) */
/* WARNING: Removing unreachable block (ram,0x000148bc) */
/* WARNING: Removing unreachable block (ram,0x000148d6) */
/* WARNING: Removing unreachable block (ram,0x000148e6) */
/* WARNING: Removing unreachable block (ram,0x000148ee) */
/* WARNING: Removing unreachable block (ram,0x00014888) */
/* WARNING: Removing unreachable block (ram,0x00014890) */
/* WARNING: Removing unreachable block (ram,0x00014692) */
/* WARNING: Removing unreachable block (ram,0x000146a8) */
/* WARNING: Removing unreachable block (ram,0x00014774) */
/* WARNING: Removing unreachable block (ram,0x00014662) */

void gilius_estado_03_ataque_correndo(void)

{
  char cVar1;
  undefined **ppuVar2;
  int a5;
  int obj;
  bool bVar3;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_000145d0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
    bVar3 = false;
    sub_149D8();
    if (bVar3) {
      if (*(char *)(a5 + 0x2d) == '\0') {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(undefined2 *)(obj + ACEL_Z) = 0x80;
        *(undefined1 *)(obj + 0x25) = 0x3c;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        ppuVar2 = &PTR_DAT_00015100;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
          ppuVar2 = &PTR_DAT_00015154;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar2;
        FUN_00014f0e();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000151a8;
      bVar3 = false;
      sub_149D8();
      if (bVar3) {
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
          *(undefined2 *)(obj + ACEL_X) = 0x80;
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_00014f0e();
          return;
        }
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar3 = false;
        sub_149D8();
        if (bVar3) {
          FUN_00014f0e();
          return;
        }
      }
    }
    magia_em_curso = 3;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000150c4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    gilius_estado_20_golpe_1();
    return;
  }
  if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    FUN_00014f0e();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14846 */
/* WARNING: Removing unreachable block (ram,0x000145d0) */
/* WARNING: Removing unreachable block (ram,0x000145e8) */
/* WARNING: Removing unreachable block (ram,0x000145f0) */
/* WARNING: Removing unreachable block (ram,0x000149fe) */
/* WARNING: Removing unreachable block (ram,0x00014a0a) */
/* WARNING: Removing unreachable block (ram,0x00014a90) */
/* WARNING: Removing unreachable block (ram,0x000145f8) */
/* WARNING: Removing unreachable block (ram,0x000145fe) */
/* WARNING: Removing unreachable block (ram,0x00014608) */
/* WARNING: Removing unreachable block (ram,0x0001464c) */
/* WARNING: Removing unreachable block (ram,0x00014692) */
/* WARNING: Removing unreachable block (ram,0x000146a8) */
/* WARNING: Removing unreachable block (ram,0x0001465a) */
/* WARNING: Removing unreachable block (ram,0x000146b4) */
/* WARNING: Removing unreachable block (ram,0x00014662) */
/* WARNING: Removing unreachable block (ram,0x00014686) */
/* WARNING: Removing unreachable block (ram,0x000146c4) */
/* WARNING: Removing unreachable block (ram,0x000146d0) */
/* WARNING: Removing unreachable block (ram,0x000146da) */
/* WARNING: Removing unreachable block (ram,0x000146e6) */
/* WARNING: Removing unreachable block (ram,0x000146ea) */
/* WARNING: Removing unreachable block (ram,0x0001461a) */
/* WARNING: Removing unreachable block (ram,0x00014622) */
/* WARNING: Removing unreachable block (ram,0x0001462a) */
/* WARNING: Removing unreachable block (ram,0x0001463c) */
/* WARNING: Removing unreachable block (ram,0x00014644) */
/* WARNING: Removing unreachable block (ram,0x000146f2) */
/* WARNING: Removing unreachable block (ram,0x0001471c) */
/* WARNING: Removing unreachable block (ram,0x00014724) */
/* WARNING: Removing unreachable block (ram,0x00014794) */
/* WARNING: Removing unreachable block (ram,0x000147c4) */
/* WARNING: Removing unreachable block (ram,0x000147ca) */
/* WARNING: Removing unreachable block (ram,0x000147e2) */
/* WARNING: Removing unreachable block (ram,0x000147d4) */
/* WARNING: Removing unreachable block (ram,0x000147ee) */
/* WARNING: Removing unreachable block (ram,0x000147fe) */
/* WARNING: Removing unreachable block (ram,0x0001472a) */
/* WARNING: Removing unreachable block (ram,0x00014732) */
/* WARNING: Removing unreachable block (ram,0x0001473c) */
/* WARNING: Removing unreachable block (ram,0x0001473e) */
/* WARNING: Removing unreachable block (ram,0x00014746) */
/* WARNING: Removing unreachable block (ram,0x00014752) */
/* WARNING: Removing unreachable block (ram,0x00014784) */
/* WARNING: Removing unreachable block (ram,0x00014762) */
/* WARNING: Removing unreachable block (ram,0x00014768) */
/* WARNING: Removing unreachable block (ram,0x00014774) */
/* WARNING: Removing unreachable block (ram,0x000145ba) */
/* WARNING: Removing unreachable block (ram,0x0001480e) */

void gilius_estado_04_salto(void)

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
          FUN_00014f0e();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00015644;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_149D8();
          if (bVar3) {
            FUN_00014f0e();
            return;
          }
          magia_em_curso = 3;
          ram_ECA1 = ram_ED09;
          *(undefined1 *)(obj + ESTADO) = 0x1f;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000150c4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          gilius_estado_20_golpe_1();
          return;
        }
        FUN_00014f0e();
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
        FUN_00014f0e();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14964 */
/* WARNING: Removing unreachable block (ram,0x00014794) */
/* WARNING: Removing unreachable block (ram,0x000147c4) */
/* WARNING: Removing unreachable block (ram,0x000147ca) */
/* WARNING: Removing unreachable block (ram,0x000147d4) */
/* WARNING: Removing unreachable block (ram,0x000147e2) */
/* WARNING: Removing unreachable block (ram,0x000147ee) */
/* WARNING: Removing unreachable block (ram,0x000147fe) */
/* WARNING: Removing unreachable block (ram,0x000145d0) */
/* WARNING: Removing unreachable block (ram,0x000145e8) */
/* WARNING: Removing unreachable block (ram,0x000145f0) */
/* WARNING: Removing unreachable block (ram,0x000149fe) */
/* WARNING: Removing unreachable block (ram,0x00014a0a) */
/* WARNING: Removing unreachable block (ram,0x00014a90) */
/* WARNING: Removing unreachable block (ram,0x000145f8) */
/* WARNING: Removing unreachable block (ram,0x000145fe) */
/* WARNING: Removing unreachable block (ram,0x00014608) */
/* WARNING: Removing unreachable block (ram,0x0001464c) */
/* WARNING: Removing unreachable block (ram,0x00014692) */
/* WARNING: Removing unreachable block (ram,0x000146a8) */
/* WARNING: Removing unreachable block (ram,0x0001465a) */
/* WARNING: Removing unreachable block (ram,0x000146b4) */
/* WARNING: Removing unreachable block (ram,0x00014662) */
/* WARNING: Removing unreachable block (ram,0x00014686) */
/* WARNING: Removing unreachable block (ram,0x000146c4) */
/* WARNING: Removing unreachable block (ram,0x000146d0) */
/* WARNING: Removing unreachable block (ram,0x000146da) */
/* WARNING: Removing unreachable block (ram,0x000146e6) */
/* WARNING: Removing unreachable block (ram,0x000146ea) */
/* WARNING: Removing unreachable block (ram,0x0001461a) */
/* WARNING: Removing unreachable block (ram,0x00014622) */
/* WARNING: Removing unreachable block (ram,0x0001462a) */
/* WARNING: Removing unreachable block (ram,0x0001463c) */
/* WARNING: Removing unreachable block (ram,0x00014644) */
/* WARNING: Removing unreachable block (ram,0x000146f2) */
/* WARNING: Removing unreachable block (ram,0x0001471c) */
/* WARNING: Removing unreachable block (ram,0x00014724) */
/* WARNING: Removing unreachable block (ram,0x0001472a) */
/* WARNING: Removing unreachable block (ram,0x00014732) */
/* WARNING: Removing unreachable block (ram,0x0001473c) */
/* WARNING: Removing unreachable block (ram,0x0001473e) */
/* WARNING: Removing unreachable block (ram,0x00014746) */
/* WARNING: Removing unreachable block (ram,0x00014752) */
/* WARNING: Removing unreachable block (ram,0x00014784) */
/* WARNING: Removing unreachable block (ram,0x00014762) */
/* WARNING: Removing unreachable block (ram,0x00014768) */
/* WARNING: Removing unreachable block (ram,0x00014774) */
/* WARNING: Removing unreachable block (ram,0x000145ba) */
/* WARNING: Removing unreachable block (ram,0x0001480e) */
/* WARNING: Removing unreachable block (ram,0x00014850) */
/* WARNING: Removing unreachable block (ram,0x00014852) */
/* WARNING: Removing unreachable block (ram,0x0001485c) */
/* WARNING: Removing unreachable block (ram,0x00014868) */
/* WARNING: Removing unreachable block (ram,0x0001486c) */
/* WARNING: Removing unreachable block (ram,0x00014878) */
/* WARNING: Removing unreachable block (ram,0x00014888) */
/* WARNING: Removing unreachable block (ram,0x00014890) */
/* WARNING: Removing unreachable block (ram,0x0001489c) */
/* WARNING: Removing unreachable block (ram,0x000148a4) */
/* WARNING: Removing unreachable block (ram,0x000148b6) */
/* WARNING: Removing unreachable block (ram,0x000148bc) */
/* WARNING: Removing unreachable block (ram,0x000148f6) */
/* WARNING: Removing unreachable block (ram,0x00014934) */

void gilius_estado_29_ataque_no_salto(void)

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
LAB_000148fe:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined **)(obj + SCRIPT) = &DAT_00015644;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00014f0e();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    bVar3 = false;
    sub_149D8();
    if (bVar3) {
      FUN_00014f0e();
      return;
    }
    magia_em_curso = 3;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000150c4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    gilius_estado_20_golpe_1();
    return;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    if ((*(char *)(obj + 0x25) != '\0') ||
       ((ushort)(*(short *)(obj + ALTURA_DO_CHAO) - *(short *)(obj + Y)) < 0x50)) {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00015644;
      FUN_0001489c();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x1e;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000156d6;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    if ((*(byte *)(obj + COLISAO) & 0x10) != 0) goto LAB_000148fe;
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
      FUN_00014f0e();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $149CA */
/* WARNING: Removing unreachable block (ram,0x00014794) */
/* WARNING: Removing unreachable block (ram,0x000147c4) */
/* WARNING: Removing unreachable block (ram,0x000147ca) */
/* WARNING: Removing unreachable block (ram,0x000147d4) */
/* WARNING: Removing unreachable block (ram,0x000147e2) */
/* WARNING: Removing unreachable block (ram,0x000147ee) */
/* WARNING: Removing unreachable block (ram,0x000147fe) */
/* WARNING: Removing unreachable block (ram,0x000145d0) */
/* WARNING: Removing unreachable block (ram,0x000145e8) */
/* WARNING: Removing unreachable block (ram,0x000145f0) */
/* WARNING: Removing unreachable block (ram,0x000149fe) */
/* WARNING: Removing unreachable block (ram,0x00014a0a) */
/* WARNING: Removing unreachable block (ram,0x00014a90) */
/* WARNING: Removing unreachable block (ram,0x000145f8) */
/* WARNING: Removing unreachable block (ram,0x000145fe) */
/* WARNING: Removing unreachable block (ram,0x00014608) */
/* WARNING: Removing unreachable block (ram,0x0001464c) */
/* WARNING: Removing unreachable block (ram,0x00014692) */
/* WARNING: Removing unreachable block (ram,0x000146a8) */
/* WARNING: Removing unreachable block (ram,0x0001465a) */
/* WARNING: Removing unreachable block (ram,0x000146b4) */
/* WARNING: Removing unreachable block (ram,0x00014662) */
/* WARNING: Removing unreachable block (ram,0x00014686) */
/* WARNING: Removing unreachable block (ram,0x000146c4) */
/* WARNING: Removing unreachable block (ram,0x000146d0) */
/* WARNING: Removing unreachable block (ram,0x000146da) */
/* WARNING: Removing unreachable block (ram,0x000146e6) */
/* WARNING: Removing unreachable block (ram,0x000146ea) */
/* WARNING: Removing unreachable block (ram,0x0001461a) */
/* WARNING: Removing unreachable block (ram,0x00014622) */
/* WARNING: Removing unreachable block (ram,0x0001462a) */
/* WARNING: Removing unreachable block (ram,0x0001463c) */
/* WARNING: Removing unreachable block (ram,0x00014644) */
/* WARNING: Removing unreachable block (ram,0x000146f2) */
/* WARNING: Removing unreachable block (ram,0x0001471c) */
/* WARNING: Removing unreachable block (ram,0x00014724) */
/* WARNING: Removing unreachable block (ram,0x0001472a) */
/* WARNING: Removing unreachable block (ram,0x00014732) */
/* WARNING: Removing unreachable block (ram,0x0001473c) */
/* WARNING: Removing unreachable block (ram,0x0001473e) */
/* WARNING: Removing unreachable block (ram,0x00014746) */
/* WARNING: Removing unreachable block (ram,0x00014752) */
/* WARNING: Removing unreachable block (ram,0x00014784) */
/* WARNING: Removing unreachable block (ram,0x00014762) */
/* WARNING: Removing unreachable block (ram,0x00014768) */
/* WARNING: Removing unreachable block (ram,0x00014774) */
/* WARNING: Removing unreachable block (ram,0x000145ba) */
/* WARNING: Removing unreachable block (ram,0x0001480e) */
/* WARNING: Removing unreachable block (ram,0x00014850) */
/* WARNING: Removing unreachable block (ram,0x00014852) */
/* WARNING: Removing unreachable block (ram,0x0001485c) */
/* WARNING: Removing unreachable block (ram,0x00014868) */
/* WARNING: Removing unreachable block (ram,0x0001486c) */
/* WARNING: Removing unreachable block (ram,0x00014878) */
/* WARNING: Removing unreachable block (ram,0x00014888) */
/* WARNING: Removing unreachable block (ram,0x00014890) */
/* WARNING: Removing unreachable block (ram,0x0001489c) */
/* WARNING: Removing unreachable block (ram,0x000148a4) */
/* WARNING: Removing unreachable block (ram,0x000148b6) */
/* WARNING: Removing unreachable block (ram,0x000148bc) */
/* WARNING: Removing unreachable block (ram,0x000148f6) */
/* WARNING: Removing unreachable block (ram,0x00014934) */

void gilius_estado_30_ataque_descendente(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
  int obj;
  bool bVar3;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined **)(obj + SCRIPT) = &DAT_00015644;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00014f0e();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    bVar3 = false;
    sub_149D8();
    if (bVar3) {
      FUN_00014f0e();
      return;
    }
    magia_em_curso = 3;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000150c4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    gilius_estado_20_golpe_1();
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
    FUN_00014f0e();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $149D8 */
void sub_149D8(void)

{
  uint unaff_D7;
  int a5;
  int obj;
  
  if (((((unaff_D7 & 1) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) &&
      (*(char *)(a5 + 0x30) != '\0')) && (magia_em_curso == '\0')) {
    magia_gilius();
    return;
  }
  return;
}

/* $14A22 */
void gilius_golpe_0(void)

{
  undefined *puVar1;
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x90;
  if (*(char *)(obj + ESTADO) == '\x15') {
    *(undefined1 *)(obj + ESTADO) = 0x16;
    puVar1 = (undefined *)0x15300;
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 0x14;
    puVar1 = &switchD_00014574::caseD_2d;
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
  gilius_estado_20_golpe_1();
  return;
}

/* $14A3C */
void gilius_golpe_1(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  *(undefined4 *)(obj + SCRIPT) = 0x15300;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gilius_estado_20_golpe_1();
  return;
}

/* $14A48 */
void gilius_golpe_2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x17;
  *(undefined4 *)(obj + SCRIPT) = 0x1537a;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gilius_estado_20_golpe_1();
  return;
}

/* $14A54 */
void gilius_golpe_3(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x18;
  *(undefined4 *)(obj + SCRIPT) = 0x153da;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gilius_estado_20_golpe_1();
  return;
}

/* $14A60 */
void gilius_golpe_4(void)

{
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x90;
  *(undefined1 *)(obj + ESTADO) = 0x19;
  *(undefined **)(obj + SCRIPT) = &switchD_00014574::caseD_31;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gilius_estado_20_golpe_1();
  return;
}

/* $14A72 */
void gilius_golpe_5(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x1a;
  *(undefined **)(obj + SCRIPT) = &switchD_00014574::caseD_32;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gilius_estado_20_golpe_1();
  return;
}

/* $14A7E */
void gilius_golpe_6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x1b;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  *(undefined4 *)(obj + SCRIPT) = 0x15524;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gilius_estado_20_golpe_1();
  return;
}

/* $14AD0 */
/* WARNING: Removing unreachable block (ram,0x000145ba) */

void gilius_estado_27_arremesso(void)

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
FUN_00014576:
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar5 = false;
        sub_149D8();
        if (bVar5) {
          FUN_00014f0e();
          return;
        }
      }
      else {
        sub_149D8();
        if (bVar5) {
          if ((unaff_D7b & 2) != 0) {
LAB_000149fe:
            if ((unaff_D7b & 6) != 6) {
              jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00014a20. Too many branches */
                    /* WARNING: Treating indirect jump as call */
              (**(code **)((int)&PTR_sub_014a22_00015088 + (int)(short)(unaff_D3w * 4)))();
              return;
            }
            *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
            *(undefined1 *)(obj + ESTADO) = 0x1c;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
            ppuVar4 = (undefined **)&DAT_00015578;
            goto LAB_00014aa6;
          }
          if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0001480e:
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined **)(obj + SCRIPT) = &DAT_00015644;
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
                    FUN_00014f0e();
                    return;
                  }
                }
              }
              else {
                if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                    *(undefined1 *)(obj + ESTADO) = 4;
                    *(undefined **)(obj + SCRIPT) = &DAT_00015644;
                    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                    *(undefined2 *)(obj + VEL_X) = 0;
                    *(undefined2 *)(obj + ACEL_X) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  }
                  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                    FUN_00014f0e();
                    return;
                  }
                  goto FUN_00014576;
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
                  FUN_00014f0e();
                  return;
                }
              }
            }
            goto code_r0x00014f0e;
          }
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00014f0e();
            return;
          }
          while( true ) {
            *(undefined1 *)(obj + ESTADO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
            bVar5 = false;
            sub_149D8();
            if (!bVar5) break;
            if (*(char *)(a5 + 0x2d) == '\0') {
              if ((unaff_D7b & 2) != 0) goto LAB_000149fe;
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
              goto LAB_0001480e;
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
                ppuVar4 = &PTR_DAT_00015100;
                if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                  ppuVar4 = &PTR_DAT_00015154;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar4;
                FUN_00014f0e();
                return;
              }
              if (((ram_EC26 & 0x40) == 0) &&
                 (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
                 cVar2 == '\0')) goto FUN_00014576;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
                FUN_00014f0e();
                return;
              }
              goto code_r0x00014f0e;
            }
            *(undefined1 *)(obj + ESTADO) = 2;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000151a8;
            bVar5 = false;
            sub_149D8();
            if (!bVar5) break;
            if ((unaff_D7b & 2) == 0) {
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
                uVar3 = 0x100;
                if (*(short *)(obj + VEL_X) < 0) {
                  uVar3 = 0xff00;
                }
                *(undefined2 *)(obj + VEL_X) = uVar3;
                FUN_00014806();
                return;
              }
              if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
                *(undefined2 *)(obj + ACEL_X) = 0x80;
                if (unaff_D6w == 0x80) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                  FUN_00014f0e();
                  return;
                }
                if (unaff_D6w == 0x40) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                  FUN_00014f0e();
                  return;
                }
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015100;
                FUN_000145d0();
                return;
              }
              goto FUN_00014576;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0001562c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)
                 ) {
                *(undefined2 *)(obj + VEL_X) = 0;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                FUN_00014f0e();
                return;
              }
              goto code_r0x00014f0e;
            }
            unaff_D6w = 0x80;
            unaff_D7b = 0;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              FUN_000145d0();
              return;
            }
          }
        }
      }
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_000150c4;
LAB_00014aa6:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      gilius_estado_20_golpe_1();
      return;
    }
  }
code_r0x00014f0e:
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
    if (cVar2 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14AD6 */
/* WARNING: Removing unreachable block (ram,0x000145ba) */

void gilius_estado_20_golpe_1(void)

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
FUN_00014576:
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_000150ac;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        bVar5 = false;
        sub_149D8();
        if (bVar5) {
          FUN_00014f0e();
          return;
        }
      }
      else {
        sub_149D8();
        if (bVar5) {
          if ((unaff_D7b & 2) != 0) {
LAB_000149fe:
            if ((unaff_D7b & 6) != 6) {
              jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00014a20. Too many branches */
                    /* WARNING: Treating indirect jump as call */
              (**(code **)((int)&PTR_sub_014a22_00015088 + (int)(short)(unaff_D3w * 4)))();
              return;
            }
            *(undefined1 *)(obj + SOM_DO_GOLPE) = 0xbe;
            *(undefined1 *)(obj + ESTADO) = 0x1c;
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
            ppuVar4 = (undefined **)&DAT_00015578;
            goto LAB_00014aa6;
          }
          if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0001480e:
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined **)(obj + SCRIPT) = &DAT_00015644;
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
                    FUN_00014f0e();
                    return;
                  }
                }
              }
              else {
                if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                    *(undefined1 *)(obj + ESTADO) = 4;
                    *(undefined **)(obj + SCRIPT) = &DAT_00015644;
                    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                    *(undefined2 *)(obj + VEL_X) = 0;
                    *(undefined2 *)(obj + ACEL_X) = 0;
                    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                  }
                  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                    FUN_00014f0e();
                    return;
                  }
                  goto FUN_00014576;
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
                  FUN_00014f0e();
                  return;
                }
              }
            }
            goto code_r0x00014f0e;
          }
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00014f0e();
            return;
          }
          while( true ) {
            *(undefined1 *)(obj + ESTADO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 4;
            bVar5 = false;
            sub_149D8();
            if (!bVar5) break;
            if (*(char *)(a5 + 0x2d) == '\0') {
              if ((unaff_D7b & 2) != 0) goto LAB_000149fe;
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
              goto LAB_0001480e;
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
                ppuVar4 = &PTR_DAT_00015100;
                if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                  ppuVar4 = &PTR_DAT_00015154;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar4;
                FUN_00014f0e();
                return;
              }
              if (((ram_EC26 & 0x40) == 0) &&
                 (cVar2 = *(char *)(obj + 0x25) + -1, *(char *)(obj + 0x25) = cVar2,
                 cVar2 == '\0')) goto FUN_00014576;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
                FUN_00014f0e();
                return;
              }
              goto code_r0x00014f0e;
            }
            *(undefined1 *)(obj + ESTADO) = 2;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000151a8;
            bVar5 = false;
            sub_149D8();
            if (!bVar5) break;
            if ((unaff_D7b & 2) == 0) {
              if (((unaff_D7b & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
                uVar3 = 0x100;
                if (*(short *)(obj + VEL_X) < 0) {
                  uVar3 = 0xff00;
                }
                *(undefined2 *)(obj + VEL_X) = uVar3;
                FUN_00014806();
                return;
              }
              if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
                *(undefined2 *)(obj + ACEL_X) = 0x80;
                if (unaff_D6w == 0x80) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                  FUN_00014f0e();
                  return;
                }
                if (unaff_D6w == 0x40) {
                  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                  FUN_00014f0e();
                  return;
                }
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015100;
                FUN_000145d0();
                return;
              }
              goto FUN_00014576;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0001562c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)
                 ) {
                *(undefined2 *)(obj + VEL_X) = 0;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                FUN_00014f0e();
                return;
              }
              goto code_r0x00014f0e;
            }
            unaff_D6w = 0x80;
            unaff_D7b = 0;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              FUN_000145d0();
              return;
            }
          }
        }
      }
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      ppuVar4 = &PTR_DAT_000150c4;
LAB_00014aa6:
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      gilius_estado_20_golpe_1();
      return;
    }
  }
code_r0x00014f0e:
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
    if (cVar2 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14B32 */
void gilius_estado_31_lancando_magia(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_00014576();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14B42 */
void gilius_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_000156ee;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0001571e;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015772;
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

/* $14B60 */
void gilius_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001571e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $14B74 */
void gilius_reacao_02(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + ESTADO) = 8;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001574e;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015772;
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

/* $14B8C */
void gilius_reacao_03(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + ESTADO) = 9;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001574e;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015772;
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

/* $14BDC */
void gilius_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00014576();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14BF6 */
void gilius_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015772;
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

/* $14C08 */
void sub_14C08(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015772;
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

/* $14C76 */
void gilius_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00014f0e();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_000158c6;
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
  *(undefined **)(obj + SCRIPT) = &DAT_000158f6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $14C84 */
void gilius_reacao_11(void)

{
  undefined2 uVar1;
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
    *(undefined1 *)(obj + ESTADO) = 0x11;
    *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001587a;
                    /* WARNING: Subroutine does not return */
    toca_som();
  }
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015772;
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

/* $14CA4 */
void gilius_estado_17_atingido_por_magia(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + ESTADO) = 10;
    *(undefined **)(obj + SCRIPT) = &DAT_00015896;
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14CE0 */
void gilius_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000157ba;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $14D16 */
void gilius_estado_12_agarrado_e_arremessado(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 4) {
    sVar1 = -0x3a;
    uVar3 = 0xfd00;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x3a;
      uVar3 = 0x300;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x2c;
    *(undefined2 *)(obj + VEL_Y) = 0xfe00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_00014f0e();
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
      *(undefined **)(obj + SCRIPT) = &DAT_000158c6;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000158f6;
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
    if (cVar2 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14D7E */
void gilius_reacao_09(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001581a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $14DB4 */
void gilius_estado_15_arremessado_pelo_gigante(void)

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
    FUN_00014f0e();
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
      *(undefined **)(obj + SCRIPT) = &DAT_000158c6;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000158f6;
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
    if (cVar2 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14E60 */
void gilius_estado_18_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00014576();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14E80 */
void gilius_estado_32_dormindo_no_bonus(void)

{
  char cVar1;
  int obj;
  
  if (bonus_dos_gnomos < 0x5a) {
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 1;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 2;
    FUN_00014f0e();
    return;
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + TEMPORIZADOR) = 0x78;
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00014576();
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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + ESTADO) == '\x14') {
      *(undefined1 *)(obj + ESTADO) = 0x15;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + ESTADO) == '\x13') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $14E98 */
void sub_14E98(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_000158f6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $14EDE */
void gilius_estado_19_morrendo(void)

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
    if (cVar1 == '\0') goto LAB_00014f84;
    if (*(char *)(obj + 0x11) == '\x14') {
      *(undefined1 *)(obj + 0x11) = 0x15;
      *(undefined ***)(obj + Z) = &PTR_DAT_00015286;
      goto LAB_00014f84;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00014f84:
  if ((*(char *)(obj + 0x11) == '\x13') && ((*(byte *)(obj + 0x12) & 4) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}
