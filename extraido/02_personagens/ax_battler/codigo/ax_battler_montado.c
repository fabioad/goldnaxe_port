/*
 * Golden Axe (Sega System 16B) - Ax Battler montado: tres montarias
 * Pseudo-C do Ghidra 12.1.3, ROM $0E880 a $10C7D. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define PALETA                     0x0B
#define DIRECAO_B7_COSTAS_B4       0x0C
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define SCRIPT                     0x28
#define REGISTRO_DE_IA             0x38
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

/* $0E880 */
void sub_0E880(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = sub_0E8D2;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x23;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_0EE00();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0E8D2 */
/* WARNING: Control flow encountered bad instruction data */

void sub_0E8D2(void)

{
  byte bVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  short unaff_D3w;
  byte bVar5;
  byte bVar6;
  undefined **ppuVar7;
  int iVar8;
  byte *obj;
  bool bVar9;
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x01')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_00ee16_0000f030 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_0EEE0();
  }
  bVar5 = *(byte *)(iVar8 + 0x1e);
  bVar6 = bVar5 & ~*(byte *)(iVar8 + 0x20);
  uVar2 = (ushort)obj[ESTADO] * 2;
  bVar9 = CARRY2(uVar2,uVar2);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while (sub_0E956(), bVar9) {
      if ((bVar6 & 2) != 0) goto ax_na_cauda_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_0000ef50();
          return;
        }
code_r0x0000e9d6:
        while( true ) {
          obj[ESTADO] = 1;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          bVar9 = false;
ax_na_cauda_estado_01:
          sub_0E956();
          if (!bVar9) goto LAB_0000edd6;
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto ax_na_cauda_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0000ec08;
            obj[ACEL_X] = 0;
            obj[0x43] = 0x20;
            obj[ACEL_Z] = 0;
            obj[0x49] = 0x20;
            if ((bVar5 & 0xf0) != 0) {
              obj[0x25] = 0x3c;
              if ((bVar5 & 0xc0) == 0) {
                obj[ALVO_VEL_X] = 0;
                obj[0x45] = 0;
                obj[ALVO_VEL_Z] = 1;
                obj[0x4b] = 0x80;
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                if ((bVar5 & 0x10) == 0) {
                  *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                }
              }
              else {
                if ((bVar5 & 0x30) == 0) {
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                  obj[ALVO_VEL_Z] = 0;
                  obj[0x4b] = 0;
                  obj[ALVO_VEL_X] = 0xfe;
                  obj[0x45] = 0x80;
                }
                else {
                  obj[ACEL_X] = 0;
                  obj[0x43] = 0x16;
                  obj[ACEL_Z] = 0;
                  obj[0x49] = 0x16;
                  obj[ALVO_VEL_X] = 0xfe;
                  obj[0x45] = 0xf0;
                  obj[ALVO_VEL_Z] = 1;
                  obj[0x4b] = 0x10;
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                  if ((bVar5 & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                  }
                }
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                if ((bVar5 & 0x80) == 0) {
                  *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                }
              }
              ppuVar7 = &PTR_DAT_0000f144;
              if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                ppuVar7 = &PTR_DAT_0000f1d8;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar7;
              FUN_0000ef50();
              return;
            }
            bVar5 = obj[0x25] - 1;
            obj[0x25] = bVar5;
            if (bVar5 == 0) goto code_r0x0000e97c;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
              FUN_0000ef50();
              return;
            }
            goto code_r0x0000ef50;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f26c;
          bVar9 = false;
ax_na_cauda_estado_02:
          sub_0E956();
          if (!bVar9) goto LAB_0000edd6;
          if ((bVar6 & 2) == 0) break;
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0000f330;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
ax_na_cauda_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_0000ef50();
              return;
            }
            goto code_r0x0000ef50;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_0000e9d6();
            return;
          }
        }
        if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
          uVar4 = 0x100;
          if (*(short *)(obj + VEL_X) < 0) {
            uVar4 = 0xff00;
          }
          *(undefined2 *)(obj + VEL_X) = uVar4;
          FUN_0000ec00();
          return;
        }
        if ((obj[COLISAO] & 0xc0) == 0) {
          obj[ACEL_X] = 0;
          obj[0x43] = 0x80;
          if ((bVar5 & 0xf0) == 0x80) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            obj[ALVO_VEL_X] = 0xfc;
            obj[0x45] = 0;
            FUN_0000ef50();
            return;
          }
          if ((bVar5 & 0xf0) != 0x40) {
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f144;
            FUN_0000e9d6();
            return;
          }
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          FUN_0000ef50();
          return;
        }
      }
      else {
LAB_0000ec08:
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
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
ax_na_cauda_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x0000ef50;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] == 1) {
            uVar4 = 64000;
            if (obj[ESTADO] != 4) {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            if ((bVar5 & 0xc0) != 0) {
              uVar4 = 0xff00;
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
              if ((bVar5 & 0x80) == 0) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                uVar4 = 0x100;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
              FUN_0000ef50();
              return;
            }
          }
          goto code_r0x0000ef50;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0x10;
          if ((bVar5 & 0xc0) != 0) {
            uVar4 = 0xff00;
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            if ((bVar5 & 0x80) == 0) {
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              uVar4 = 0x100;
            }
            *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
            FUN_0000ef50();
            return;
          }
          goto code_r0x0000ef50;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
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
          FUN_0000ef50();
          return;
        }
      }
code_r0x0000e97c:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000f12a;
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
      bVar5 = 0;
      bVar6 = 0;
      bVar9 = false;
    }
    goto LAB_0000edd6;
  case 1:
    goto ax_na_cauda_estado_01;
  case 2:
    goto ax_na_cauda_estado_02;
  case 3:
    goto ax_na_cauda_estado_03;
  case 4:
  case 5:
    goto ax_na_cauda_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0000e97c();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0000e97c();
      return;
    }
    break;
  case 0x13:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      libera_paleta();
      obj[VULNERABILIDADE] = 0;
      *(byte *)(int)*(short *)(iVar8 + 0x1c) = *(byte *)(int)*(short *)(iVar8 + 0x1c) | 0x20;
      oculta_sprite();
      obj[FLAGS] = 0;
      obj[1] = 0;
      return;
    }
    break;
  case 0x14:
  case 0x15:
  case 0x16:
  case 0x17:
  case 0x18:
  case 0x19:
  case 0x1a:
  case 0x1b:
  case 0x1c:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      if ((obj[PASSO_DO_SCRIPT] == 6) && (obj[DURACAO_DO_PASSO] < 2)) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
        FUN_0000ef50();
        return;
      }
      break;
    }
    bVar9 = obj[DURACAO_DO_PASSO] < 2;
    if (bVar9) break;
    if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0000e97c;
    sub_0E956();
    if (bVar9) {
      if ((bVar6 & 2) == 0) {
        if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0000ec08;
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 != 0) goto code_r0x0000e9d6;
        FUN_0000ef50();
        return;
      }
      goto ax_na_cauda_estado_29;
    }
LAB_0000edd6:
    magia_em_curso = '\x01';
    ram_ECA1 = ram_ED09;
    obj[ESTADO] = 0x1f;
    ppuVar7 = &PTR_DAT_0000f0e0;
LAB_0000ed48:
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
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
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
  case 0x1e:
ax_na_cauda_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000ed3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_00ed3e_0000f07c + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_0000e97c();
      return;
    }
    break;
  case 0x20:
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
  case 0x26:
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x2c:
  case 0x2d:
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x33:
  case 0x34:
  case 0x35:
  case 0x36:
  case 0x37:
  case 0x38:
  case 0x39:
    obj[ESTADO] = 0x16;
    ppuVar7 = (undefined **)0xf2b6;
    goto LAB_0000ed48;
  }
code_r0x0000ef50:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar3 = aplica_golpe();
  if ((cVar3 != '\0') && (obj[ESTADO] == 3)) {
    obj[0x25] = 1;
  }
  desenha_base_centro();
  return;
}

/* $0E956 */
void sub_0E956(void)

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

/* $0E9AA */
void ax_na_cauda_estado_00(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  undefined1 in_CF;
  bool bVar5;
  
  do {
    sub_0E956();
    if (!(bool)in_CF) {
LAB_0000ed48:
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f0e0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    if ((unaff_D7 & 2) != 0) {
ax_na_cauda_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000ed3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_00ed3e_0000f07c + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0000ef50();
        return;
      }
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        bVar5 = false;
        sub_0E956();
        if (!bVar5) goto LAB_0000ed48;
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto ax_na_cauda_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_0000ec08;
          *(undefined2 *)(obj + ACEL_X) = 0x20;
          *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                *(undefined2 *)(obj + ACEL_X) = 0x16;
                *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
            ppuVar4 = &PTR_DAT_0000f144;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar4 = &PTR_DAT_0000f1d8;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar4;
            FUN_0000ef50();
            return;
          }
          cVar2 = *(char *)(obj + 0x25) + -1;
          *(char *)(obj + 0x25) = cVar2;
          if (cVar2 == '\0') goto FUN_0000e97c;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0000ef50();
            return;
          }
          goto code_r0x0000ef50;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f26c;
        bVar5 = false;
        sub_0E956();
        if (!bVar5) goto LAB_0000ed48;
        if ((unaff_D7 & 2) == 0) break;
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0000f330;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0000ef50();
            return;
          }
          goto code_r0x0000ef50;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_0000e9d6();
          return;
        }
      }
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar3 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar3 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar3;
        FUN_0000ec00();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (unaff_D6w == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0000ef50();
          return;
        }
        if (unaff_D6w != 0x40) {
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f144;
          FUN_0000e9d6();
          return;
        }
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0000ef50();
        return;
      }
    }
    else {
LAB_0000ec08:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x0000ef50:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        sub_0AF7A();
        colisao_cenario();
        script_com_caixa_salvando();
        cVar2 = aplica_golpe();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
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
            FUN_0000ef50();
            return;
          }
        }
        goto code_r0x0000ef50;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
          FUN_0000ef50();
          return;
        }
        goto code_r0x0000ef50;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0000ef50();
        return;
      }
    }
FUN_0000e97c:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000f12a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    in_CF = 0;
  } while( true );
}

/* $0E9E6 */
/* WARNING: Removing unreachable block (ram,0x0000e9c0) */

void ax_na_cauda_estado_01(void)

{
  char cVar1;
  undefined2 uVar2;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar3;
  int a5;
  int obj;
  bool bVar4;
  undefined1 in_CF;
  
  do {
    sub_0E956();
    if (!(bool)in_CF) {
LAB_0000ed48:
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f0e0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7 & 2) != 0) {
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000ed3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_00ed3e_0000f07c + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
              *(undefined2 *)(obj + ACEL_X) = 0x16;
              *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
          ppuVar3 = &PTR_DAT_0000f144;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar3 = &PTR_DAT_0000f1d8;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar3;
          FUN_0000ef50();
          return;
        }
        cVar1 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar1;
        if (cVar1 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0000ef50();
            return;
          }
          goto code_r0x0000ef50;
        }
      }
      else {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x0000ef50:
          acelera_x();
          acelera_z();
          gravidade();
          integra_posicao();
          sub_0AF7A();
          colisao_cenario();
          script_com_caixa_salvando();
          cVar1 = aplica_golpe();
          if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
            *(undefined1 *)(obj + 0x25) = 1;
          }
          desenha_base_centro();
          return;
        }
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
              FUN_0000ef50();
              return;
            }
          }
          goto code_r0x0000ef50;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
            FUN_0000ef50();
            return;
          }
          goto code_r0x0000ef50;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0000ef50();
          return;
        }
      }
FUN_0000e97c:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000f12a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_0E956();
      if (bVar4) {
        FUN_0000ef50();
        return;
      }
      goto LAB_0000ed48;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f26c;
    bVar4 = false;
    sub_0E956();
    if (!bVar4) goto LAB_0000ed48;
    if ((unaff_D7 & 2) == 0) {
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar2 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar2 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar2;
        FUN_0000ec00();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0000ef50();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_0000ef50();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f144;
        FUN_0000e9d6();
        return;
      }
      goto FUN_0000e97c;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0000f330;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_0000ef50();
        return;
      }
      goto code_r0x0000ef50;
    }
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_0000e9d6();
      return;
    }
    unaff_D6w = 0x80;
    unaff_D7 = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    in_CF = 0;
  } while( true );
}

/* $0EB0E */
/* WARNING: Removing unreachable block (ram,0x0000e9c0) */
/* WARNING: Removing unreachable block (ram,0x0000ea8c) */
/* WARNING: Removing unreachable block (ram,0x0000eaa2) */
/* WARNING: Removing unreachable block (ram,0x0000eaca) */
/* WARNING: Removing unreachable block (ram,0x0000ea04) */
/* WARNING: Removing unreachable block (ram,0x0000ec08) */
/* WARNING: Removing unreachable block (ram,0x0000ec4a) */
/* WARNING: Removing unreachable block (ram,0x0000ec4c) */
/* WARNING: Removing unreachable block (ram,0x0000ec56) */
/* WARNING: Removing unreachable block (ram,0x0000ec62) */
/* WARNING: Removing unreachable block (ram,0x0000ec66) */
/* WARNING: Removing unreachable block (ram,0x0000ec72) */
/* WARNING: Removing unreachable block (ram,0x0000ec82) */
/* WARNING: Removing unreachable block (ram,0x0000ec8a) */
/* WARNING: Removing unreachable block (ram,0x0000ec96) */
/* WARNING: Removing unreachable block (ram,0x0000ec9e) */
/* WARNING: Removing unreachable block (ram,0x0000ecb0) */
/* WARNING: Removing unreachable block (ram,0x0000ecb6) */
/* WARNING: Removing unreachable block (ram,0x0000ecc8) */
/* WARNING: Removing unreachable block (ram,0x0000ece8) */
/* WARNING: Removing unreachable block (ram,0x0000ecf0) */
/* WARNING: Removing unreachable block (ram,0x0000ed18) */
/* WARNING: Removing unreachable block (ram,0x0000ed22) */
/* WARNING: Removing unreachable block (ram,0x0000ecd8) */
/* WARNING: Removing unreachable block (ram,0x0000ece0) */
/* WARNING: Removing unreachable block (ram,0x0000ea1e) */
/* WARNING: Removing unreachable block (ram,0x0000ea26) */
/* WARNING: Removing unreachable block (ram,0x0000ea38) */
/* WARNING: Removing unreachable block (ram,0x0000ea40) */
/* WARNING: Removing unreachable block (ram,0x0000ed26) */
/* WARNING: Removing unreachable block (ram,0x0000ea5e) */

void ax_na_cauda_estado_02(void)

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
    sub_0E956();
    if (!(bool)in_CF) {
LAB_0000ed48:
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f0e0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    if ((unaff_D7 & 2) == 0) {
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar1 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar1 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar1;
        FUN_0000ec00();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0000ef50();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_0000ef50();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f144;
        FUN_0000e9d6();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000f12a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_0E956();
      if (bVar4) {
        FUN_0000ef50();
        return;
      }
      goto LAB_0000ed48;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0000f330;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        sub_0AF7A();
        colisao_cenario();
        script_com_caixa_salvando();
        cVar2 = aplica_golpe();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_0000ef50();
      return;
    }
    unaff_D6w = 0x80;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_0000e9d6();
      return;
    }
    unaff_D7 = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    bVar4 = false;
    sub_0E956();
    if (!bVar4) goto LAB_0000ed48;
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar3 = &PTR_DAT_0000f144;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_0000f1d8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_0000ef50();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f26c;
    in_CF = 0;
  } while( true );
}

/* $0EBB6 */
/* WARNING: Removing unreachable block (ram,0x0000eb8e) */
/* WARNING: Removing unreachable block (ram,0x0000eb24) */
/* WARNING: Removing unreachable block (ram,0x0000eb2c) */
/* WARNING: Removing unreachable block (ram,0x0000eb36) */
/* WARNING: Removing unreachable block (ram,0x0000eb38) */
/* WARNING: Removing unreachable block (ram,0x0000e9c0) */
/* WARNING: Removing unreachable block (ram,0x0000eb5c) */
/* WARNING: Removing unreachable block (ram,0x0000eb62) */
/* WARNING: Removing unreachable block (ram,0x0000ea1e) */
/* WARNING: Removing unreachable block (ram,0x0000ea26) */
/* WARNING: Removing unreachable block (ram,0x0000ea38) */
/* WARNING: Removing unreachable block (ram,0x0000ea40) */
/* WARNING: Removing unreachable block (ram,0x0000ecd8) */
/* WARNING: Removing unreachable block (ram,0x0000ea04) */
/* WARNING: Removing unreachable block (ram,0x0000ec08) */
/* WARNING: Removing unreachable block (ram,0x0000ec4a) */
/* WARNING: Removing unreachable block (ram,0x0000ec4c) */
/* WARNING: Removing unreachable block (ram,0x0000ec56) */
/* WARNING: Removing unreachable block (ram,0x0000ec62) */
/* WARNING: Removing unreachable block (ram,0x0000ec66) */
/* WARNING: Removing unreachable block (ram,0x0000ec72) */
/* WARNING: Removing unreachable block (ram,0x0000ec82) */
/* WARNING: Removing unreachable block (ram,0x0000ec8a) */
/* WARNING: Removing unreachable block (ram,0x0000ec96) */
/* WARNING: Removing unreachable block (ram,0x0000ec9e) */
/* WARNING: Removing unreachable block (ram,0x0000ecb0) */
/* WARNING: Removing unreachable block (ram,0x0000ecb6) */
/* WARNING: Removing unreachable block (ram,0x0000ecc8) */
/* WARNING: Removing unreachable block (ram,0x0000ece0) */
/* WARNING: Removing unreachable block (ram,0x0000ece8) */
/* WARNING: Removing unreachable block (ram,0x0000ecf0) */
/* WARNING: Removing unreachable block (ram,0x0000ed18) */
/* WARNING: Removing unreachable block (ram,0x0000ed22) */
/* WARNING: Removing unreachable block (ram,0x0000eaca) */
/* WARNING: Removing unreachable block (ram,0x0000ea8c) */
/* WARNING: Removing unreachable block (ram,0x0000eaa2) */
/* WARNING: Removing unreachable block (ram,0x0000ed26) */
/* WARNING: Removing unreachable block (ram,0x0000eb6e) */
/* WARNING: Removing unreachable block (ram,0x0000ea5e) */

void ax_na_cauda_estado_03(void)

{
  char cVar1;
  undefined **ppuVar2;
  int a5;
  int obj;
  bool bVar3;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar1 = aplica_golpe();
      if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    FUN_0000ef50();
    return;
  }
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_0000e9d6();
    return;
  }
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar3 = false;
  sub_0E956();
  if (bVar3) {
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar2 = &PTR_DAT_0000f144;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar2 = &PTR_DAT_0000f1d8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar2;
      FUN_0000ef50();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f26c;
    bVar3 = false;
    sub_0E956();
    if (bVar3) {
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0000ef50();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000f12a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar3 = false;
      sub_0E956();
      if (bVar3) {
        FUN_0000ef50();
        return;
      }
    }
  }
  magia_em_curso = 1;
  ram_ECA1 = ram_ED09;
  *(undefined1 *)(obj + ESTADO) = 0x1f;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f0e0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0EC40 */
/* WARNING: Removing unreachable block (ram,0x0000e9d6) */
/* WARNING: Removing unreachable block (ram,0x0000e9ee) */
/* WARNING: Removing unreachable block (ram,0x0000e9f6) */
/* WARNING: Removing unreachable block (ram,0x0000ed26) */
/* WARNING: Removing unreachable block (ram,0x0000e9fe) */
/* WARNING: Removing unreachable block (ram,0x0000ea04) */
/* WARNING: Removing unreachable block (ram,0x0000ea0e) */
/* WARNING: Removing unreachable block (ram,0x0000ea48) */
/* WARNING: Removing unreachable block (ram,0x0000ea8c) */
/* WARNING: Removing unreachable block (ram,0x0000eaa2) */
/* WARNING: Removing unreachable block (ram,0x0000ea56) */
/* WARNING: Removing unreachable block (ram,0x0000eaae) */
/* WARNING: Removing unreachable block (ram,0x0000ea5e) */
/* WARNING: Removing unreachable block (ram,0x0000ea80) */
/* WARNING: Removing unreachable block (ram,0x0000eabe) */
/* WARNING: Removing unreachable block (ram,0x0000eaca) */
/* WARNING: Removing unreachable block (ram,0x0000ead4) */
/* WARNING: Removing unreachable block (ram,0x0000eae0) */
/* WARNING: Removing unreachable block (ram,0x0000eae4) */
/* WARNING: Removing unreachable block (ram,0x0000ea1e) */
/* WARNING: Removing unreachable block (ram,0x0000ea26) */
/* WARNING: Removing unreachable block (ram,0x0000ea38) */
/* WARNING: Removing unreachable block (ram,0x0000ea40) */
/* WARNING: Removing unreachable block (ram,0x0000eaec) */
/* WARNING: Removing unreachable block (ram,0x0000eb16) */
/* WARNING: Removing unreachable block (ram,0x0000eb1e) */
/* WARNING: Removing unreachable block (ram,0x0000eb24) */
/* WARNING: Removing unreachable block (ram,0x0000eb2c) */
/* WARNING: Removing unreachable block (ram,0x0000eb36) */
/* WARNING: Removing unreachable block (ram,0x0000eb38) */
/* WARNING: Removing unreachable block (ram,0x0000eb40) */
/* WARNING: Removing unreachable block (ram,0x0000eb4c) */
/* WARNING: Removing unreachable block (ram,0x0000eb7e) */
/* WARNING: Removing unreachable block (ram,0x0000eb5c) */
/* WARNING: Removing unreachable block (ram,0x0000eb62) */
/* WARNING: Removing unreachable block (ram,0x0000eb6e) */
/* WARNING: Removing unreachable block (ram,0x0000eb8e) */
/* WARNING: Removing unreachable block (ram,0x0000ebbe) */
/* WARNING: Removing unreachable block (ram,0x0000ebc4) */
/* WARNING: Removing unreachable block (ram,0x0000ebdc) */
/* WARNING: Removing unreachable block (ram,0x0000ebce) */
/* WARNING: Removing unreachable block (ram,0x0000ebe8) */
/* WARNING: Removing unreachable block (ram,0x0000ebf8) */
/* WARNING: Removing unreachable block (ram,0x0000e9c0) */
/* WARNING: Removing unreachable block (ram,0x0000ec08) */

void ax_na_cauda_estado_04(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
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
          FUN_0000ef50();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_0000f12a;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_0E956();
          if (bVar3) {
            FUN_0000ef50();
            return;
          }
          magia_em_curso = 1;
          ram_ECA1 = ram_ED09;
          *(undefined1 *)(obj + ESTADO) = 0x1f;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f0e0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
          toca_som();
        }
        FUN_0000ef50();
        return;
      }
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
        FUN_0000ef50();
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
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0ED26 */
void ax_na_cauda_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000ed3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_00ed3e_0000f07c + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $0ED3E */
void ax_na_cauda_golpe_0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  *(undefined4 *)(obj + SCRIPT) = 0xf2b6;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0ED78 */
/* WARNING: Removing unreachable block (ram,0x0000e9c0) */

void ax_na_cauda_estado_20(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x06') && (*(byte *)(obj + DURACAO_DO_PASSO) < 2)) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
      FUN_0000ef50();
      return;
    }
code_r0x0000ef50:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    sub_0AF7A();
    colisao_cenario();
    script_com_caixa_salvando();
    cVar2 = aplica_golpe();
    if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
  if (bVar5) goto code_r0x0000ef50;
  if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
    sub_0E956();
    if (!bVar5) goto LAB_0000ed48;
    if ((unaff_D7 & 2) != 0) {
ax_na_cauda_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000ed3c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_00ed3e_0000f07c + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0000ef50();
        return;
      }
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        bVar5 = false;
        sub_0E956();
        if (!bVar5) break;
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto ax_na_cauda_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_0000ec08;
          *(undefined2 *)(obj + ACEL_X) = 0x20;
          *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                *(undefined2 *)(obj + ACEL_X) = 0x16;
                *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
            ppuVar4 = &PTR_DAT_0000f144;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar4 = &PTR_DAT_0000f1d8;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar4;
            FUN_0000ef50();
            return;
          }
          cVar2 = *(char *)(obj + 0x25) + -1;
          *(char *)(obj + 0x25) = cVar2;
          if (cVar2 == '\0') goto FUN_0000e97c;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0000ef50();
            return;
          }
          goto code_r0x0000ef50;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f26c;
        bVar5 = false;
        sub_0E956();
        if (!bVar5) break;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_0000ec00();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_0000ef50();
              return;
            }
            if (unaff_D6w == 0x40) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              FUN_0000ef50();
              return;
            }
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f144;
            FUN_0000e9d6();
            return;
          }
          goto FUN_0000e97c;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0000f330;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0000ef50();
            return;
          }
          goto code_r0x0000ef50;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_0000e9d6();
          return;
        }
      }
      goto LAB_0000ed48;
    }
LAB_0000ec08:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0000ef50;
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
          FUN_0000ef50();
          return;
        }
      }
      goto code_r0x0000ef50;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
        FUN_0000ef50();
        return;
      }
      goto code_r0x0000ef50;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f35a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0000ef50();
      return;
    }
  }
FUN_0000e97c:
  *(undefined1 *)(obj + ESTADO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0000f12a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  bVar5 = false;
  sub_0E956();
  if (bVar5) {
    FUN_0000ef50();
    return;
  }
LAB_0000ed48:
  magia_em_curso = 1;
  ram_ECA1 = ram_ED09;
  *(undefined1 *)(obj + ESTADO) = 0x1f;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f0e0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0EDF0 */
void ax_na_cauda_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_0000e97c();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0EE00 */
void sub_0EE00(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f46e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $0EE16 */
void ax_na_cauda_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0EE2A */
void sub_0EE2A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f404;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $0EE6E */
void ax_na_cauda_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0000e97c();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0EE88 */
void sub_0EE88(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f4b8;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    return;
  }
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f4b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $0EEC6 */
void ax_na_cauda_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0000e97c();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0EEE0 */
void sub_0EEE0(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000f4b8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $0EF20 */
void ax_na_cauda_estado_19(void)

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
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + 0x11) == '\x03')) {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0F4CC */
void sub_0F4CC(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = ax_battler_no_dragao_azul;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x43;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_0FA46();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0F51E  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */

void ax_battler_no_dragao_azul(void)

{
  byte bVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  short unaff_D3w;
  byte bVar5;
  byte bVar6;
  undefined **ppuVar7;
  int iVar8;
  byte *obj;
  bool bVar9;
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x01')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_00fa5c_0000fc76 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_0FB26();
  }
  bVar5 = *(byte *)(iVar8 + 0x1e);
  bVar6 = bVar5 & ~*(byte *)(iVar8 + 0x20);
  uVar2 = (ushort)obj[ESTADO] * 2;
  bVar9 = CARRY2(uVar2,uVar2);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sub_0F5A2();
      if (!bVar9) goto LAB_0000fa1c;
      if ((bVar6 & 2) != 0) goto ax_no_azul_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_0000fb96();
          return;
        }
        do {
          while( true ) {
            obj[ESTADO] = 1;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            bVar9 = false;
ax_no_azul_estado_01:
            sub_0F5A2();
            if (bVar9) break;
LAB_0000fa1c:
            do {
              magia_em_curso = '\x01';
              ram_ECA1 = ram_ED09;
              obj[ESTADO] = 0x1f;
              ppuVar7 = &PTR_DAT_0000fd26;
LAB_0000f994:
              *(undefined ***)(obj + SCRIPT) = ppuVar7;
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
ax_no_azul_estado_20:
              if (obj[PASSO_DO_SCRIPT] != 0) {
                if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
                  sub_2EC90();
                  FUN_0000fb96();
                  return;
                }
                goto code_r0x0000fb96;
              }
              bVar9 = obj[DURACAO_DO_PASSO] < 2;
              if (bVar9) goto code_r0x0000fb96;
              if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0000f5c8;
              sub_0F5A2();
            } while (!bVar9);
            if ((bVar6 & 2) != 0) goto ax_no_azul_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0000f854;
            bVar1 = bVar5 & 0xf0;
            bVar5 = bVar5 & 0xf0;
            if (bVar1 == 0) {
              FUN_0000fb96();
              return;
            }
          }
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto ax_no_azul_estado_29;
            if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x20;
              obj[ACEL_Z] = 0;
              obj[0x49] = 0x20;
              if ((bVar5 & 0xf0) != 0) {
                obj[0x25] = 0x3c;
                if ((bVar5 & 0xc0) == 0) {
                  obj[ALVO_VEL_X] = 0;
                  obj[0x45] = 0;
                  obj[ALVO_VEL_Z] = 1;
                  obj[0x4b] = 0x80;
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                  if ((bVar5 & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                  }
                }
                else {
                  if ((bVar5 & 0x30) == 0) {
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                    obj[ALVO_VEL_Z] = 0;
                    obj[0x4b] = 0;
                    obj[ALVO_VEL_X] = 0xfe;
                    obj[0x45] = 0x80;
                  }
                  else {
                    obj[ACEL_X] = 0;
                    obj[0x43] = 0x16;
                    obj[ACEL_Z] = 0;
                    obj[0x49] = 0x16;
                    obj[ALVO_VEL_X] = 0xfe;
                    obj[0x45] = 0xf0;
                    obj[ALVO_VEL_Z] = 1;
                    obj[0x4b] = 0x10;
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                    if ((bVar5 & 0x10) == 0) {
                      *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                    }
                  }
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                  if ((bVar5 & 0x80) == 0) {
                    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                  }
                }
                ppuVar7 = &PTR_DAT_0000fd8a;
                if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                  ppuVar7 = &PTR_DAT_0000fdd4;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar7;
                FUN_0000fb96();
                return;
              }
              bVar5 = obj[0x25] - 1;
              obj[0x25] = bVar5;
              if (bVar5 == 0) goto code_r0x0000f5c8;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
                FUN_0000fb96();
                return;
              }
              goto code_r0x0000fb96;
            }
            break;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fe1e;
          bVar9 = false;
ax_no_azul_estado_02:
          sub_0F5A2();
          if (!bVar9) goto LAB_0000fa1c;
          if ((bVar6 & 2) == 0) {
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
              uVar4 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar4 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              FUN_0000f84c();
              return;
            }
            if ((obj[COLISAO] & 0xc0) == 0) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x80;
              if ((bVar5 & 0xf0) == 0x80) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                obj[ALVO_VEL_X] = 0xfc;
                obj[0x45] = 0;
                FUN_0000fb96();
                return;
              }
              if ((bVar5 & 0xf0) != 0x40) {
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd8a;
                FUN_0000f622();
                return;
              }
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              obj[ALVO_VEL_X] = 4;
              obj[0x45] = 0;
              FUN_0000fb96();
              return;
            }
            goto code_r0x0000f5c8;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff54;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
ax_no_azul_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_0000fb96();
              return;
            }
            goto code_r0x0000fb96;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_0000f622();
            return;
          }
        } while( true );
      }
LAB_0000f854:
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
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
ax_no_azul_estado_04:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] == 1) {
          uVar4 = 64000;
          if (obj[ESTADO] != 4) {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
          if ((bVar5 & 0xc0) != 0) {
            uVar4 = 0xff00;
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            if ((bVar5 & 0x80) == 0) {
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              uVar4 = 0x100;
            }
            *(undefined2 *)(obj + VEL_X) = uVar4;
            *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
            FUN_0000fb96();
            return;
          }
        }
        break;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        obj[ALVO_VEL_X] = 0;
        obj[0x45] = 0;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x10;
        if ((bVar5 & 0xc0) != 0) {
          uVar4 = 0xff00;
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          if ((bVar5 & 0x80) == 0) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_0000fb96();
          return;
        }
        break;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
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
        FUN_0000fb96();
        return;
      }
code_r0x0000f5c8:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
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
      bVar5 = 0;
      bVar6 = 0;
      bVar9 = false;
    } while( true );
  case 1:
    goto ax_no_azul_estado_01;
  case 2:
    goto ax_no_azul_estado_02;
  case 3:
    goto ax_no_azul_estado_03;
  case 4:
  case 5:
    goto ax_no_azul_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0000f5c8();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0000f5c8();
      return;
    }
    break;
  case 0x13:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      libera_paleta();
      obj[VULNERABILIDADE] = 0;
      *(byte *)(int)*(short *)(iVar8 + 0x1c) = *(byte *)(int)*(short *)(iVar8 + 0x1c) | 0x20;
      oculta_sprite();
      obj[FLAGS] = 0;
      obj[1] = 0;
      return;
    }
    break;
  case 0x14:
  case 0x15:
  case 0x16:
  case 0x17:
  case 0x18:
  case 0x19:
  case 0x1a:
  case 0x1b:
  case 0x1c:
    goto ax_no_azul_estado_20;
  case 0x1d:
  case 0x1e:
ax_no_azul_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000f988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_00f98a_0000fcc2 + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_0000f5c8();
      return;
    }
    break;
  case 0x20:
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
  case 0x26:
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x2c:
  case 0x2d:
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x33:
  case 0x34:
  case 0x35:
  case 0x36:
  case 0x37:
  case 0x38:
  case 0x39:
    obj[ESTADO] = 0x16;
    ppuVar7 = (undefined **)0xfe68;
    goto LAB_0000f994;
  }
code_r0x0000fb96:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar3 = aplica_golpe();
  if ((cVar3 != '\0') && (obj[ESTADO] == 3)) {
    obj[0x25] = 1;
  }
  desenha_base_centro();
  return;
}

/* $0F5A2 */
void sub_0F5A2(void)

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

/* $0F5F6 */
void ax_no_azul_estado_00(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  undefined1 in_CF;
  bool bVar5;
  
  do {
    sub_0F5A2();
    if (!(bool)in_CF) goto LAB_0000f994;
    if ((unaff_D7 & 2) != 0) {
ax_no_azul_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000f988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_00f98a_0000fcc2 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0000fb96();
        return;
      }
      do {
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_0F5A2();
          if (bVar5) break;
LAB_0000f994:
          do {
            magia_em_curso = 1;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd26;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
              if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01'))
              {
                sub_2EC90();
                FUN_0000fb96();
                return;
              }
              goto code_r0x0000fb96;
            }
            bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar5) goto code_r0x0000fb96;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_0000f5c8;
            sub_0F5A2();
          } while (!bVar5);
          if ((unaff_D7 & 2) != 0) goto ax_no_azul_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_0000f854;
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_0000fb96();
            return;
          }
        }
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto ax_no_azul_estado_29;
          if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
            *(undefined2 *)(obj + ACEL_X) = 0x20;
            *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                  *(undefined2 *)(obj + ACEL_X) = 0x16;
                  *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
              ppuVar4 = &PTR_DAT_0000fd8a;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_0000fdd4;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_0000fb96();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_0000f5c8;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_0000fb96();
              return;
            }
            goto code_r0x0000fb96;
          }
          break;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fe1e;
        bVar5 = false;
        sub_0F5A2();
        if (!bVar5) goto LAB_0000f994;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_0000f84c();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_0000fb96();
              return;
            }
            if (unaff_D6w != 0x40) {
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd8a;
              FUN_0000f622();
              return;
            }
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            FUN_0000fb96();
            return;
          }
          goto FUN_0000f5c8;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff54;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0000fb96();
            return;
          }
          goto code_r0x0000fb96;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_0000f622();
          return;
        }
      } while( true );
    }
LAB_0000f854:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0000fb96;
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
          FUN_0000fb96();
          return;
        }
      }
      goto code_r0x0000fb96;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
        FUN_0000fb96();
        return;
      }
code_r0x0000fb96:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0000fb96();
      return;
    }
FUN_0000f5c8:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    in_CF = 0;
  } while( true );
}

/* $0F632 */
/* WARNING: Removing unreachable block (ram,0x0000f60c) */

void ax_no_azul_estado_01(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  undefined1 in_CF;
  
code_r0x0000f632:
  sub_0F5A2();
  if (!(bool)in_CF) goto LAB_0000f994;
  if (*(char *)(a5 + 0x2d) == '\0') {
    if ((unaff_D7 & 2) != 0) {
ax_no_azul_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000f988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_00f98a_0000fcc2 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_0000f854;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
          *(undefined2 *)(obj + ACEL_X) = 0x16;
          *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
      ppuVar4 = &PTR_DAT_0000fd8a;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar4 = &PTR_DAT_0000fdd4;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      FUN_0000fb96();
      return;
    }
    cVar2 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar2;
    if (cVar2 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_0000fb96();
        return;
      }
code_r0x0000fb96:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
FUN_0000f5c8:
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_0F5A2();
      if (bVar5) {
        FUN_0000fb96();
        return;
      }
LAB_0000f994:
      do {
        magia_em_curso = 1;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd26;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
          if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
            sub_2EC90();
            FUN_0000fb96();
            return;
          }
          goto code_r0x0000fb96;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x0000fb96;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_0000f5c8;
        sub_0F5A2();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto ax_no_azul_estado_29;
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) goto LAB_0000f9f2;
LAB_0000f854:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0000fb96;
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
            FUN_0000fb96();
            return;
          }
        }
        goto code_r0x0000fb96;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
          FUN_0000fb96();
          return;
        }
        goto code_r0x0000fb96;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0000fb96();
        return;
      }
    } while( true );
  }
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fe1e;
  bVar5 = false;
  sub_0F5A2();
  if (!bVar5) goto LAB_0000f994;
  if ((unaff_D7 & 2) == 0) {
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_0000f84c();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0000fb96();
        return;
      }
      if ((unaff_D6w & 0xf0) == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0000fb96();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd8a;
      FUN_0000f622();
      return;
    }
    goto FUN_0000f5c8;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff54;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_0000fb96();
      return;
    }
    goto code_r0x0000fb96;
  }
  unaff_D6w = 0x80;
  unaff_D7 = 0;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_0000f622();
    return;
  }
  goto code_r0x0000f622;
LAB_0000f9f2:
  uVar1 = unaff_D6w & 0xf0;
  unaff_D6w = unaff_D6w & 0xf0;
  if (uVar1 == 0) {
    FUN_0000fb96();
    return;
  }
code_r0x0000f622:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  in_CF = 0;
  goto code_r0x0000f632;
}

/* $0F75A */
/* WARNING: Removing unreachable block (ram,0x0000f60c) */

void ax_no_azul_estado_02(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  undefined1 in_CF;
  
  do {
    sub_0F5A2();
    if (!(bool)in_CF) goto LAB_0000f994;
    if ((unaff_D7 & 2) != 0) {
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff54;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) goto code_r0x0000f622;
        FUN_0000f622();
        return;
      }
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_0000fb96();
        return;
      }
code_r0x0000fb96:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_0000f84c();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0000fb96();
        return;
      }
      if ((unaff_D6w & 0xf0) != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd8a;
        FUN_0000f622();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_0000fb96();
      return;
    }
FUN_0000f5c8:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    bVar5 = false;
    sub_0F5A2();
    if (bVar5) {
      FUN_0000fb96();
      return;
    }
LAB_0000f994:
    do {
      do {
        magia_em_curso = 1;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd26;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
          if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
            sub_2EC90();
            FUN_0000fb96();
            return;
          }
          goto code_r0x0000fb96;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x0000fb96;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_0000f5c8;
        sub_0F5A2();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto ax_no_azul_estado_29;
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_0000f854;
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0000fb96();
        return;
      }
code_r0x0000f622:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      bVar5 = false;
      sub_0F5A2();
    } while (!bVar5);
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7 & 2) != 0) {
ax_no_azul_estado_29:
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000f988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_00f98a_0000fcc2 + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
              *(undefined2 *)(obj + ACEL_X) = 0x16;
              *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
          ppuVar4 = &PTR_DAT_0000fd8a;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_0000fdd4;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_0000fb96();
          return;
        }
        cVar2 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar2;
        if (cVar2 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0000fb96();
            return;
          }
          goto code_r0x0000fb96;
        }
      }
      else {
LAB_0000f854:
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0000fb96;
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
              FUN_0000fb96();
              return;
            }
          }
          goto code_r0x0000fb96;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
            FUN_0000fb96();
            return;
          }
          goto code_r0x0000fb96;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0000fb96();
          return;
        }
      }
      goto FUN_0000f5c8;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fe1e;
    in_CF = 0;
  } while( true );
}

/* $0F802 */
/* WARNING: Removing unreachable block (ram,0x0000f9e8) */
/* WARNING: Removing unreachable block (ram,0x0000f7da) */
/* WARNING: Removing unreachable block (ram,0x0000f770) */
/* WARNING: Removing unreachable block (ram,0x0000f778) */
/* WARNING: Removing unreachable block (ram,0x0000f782) */
/* WARNING: Removing unreachable block (ram,0x0000f784) */
/* WARNING: Removing unreachable block (ram,0x0000f60c) */
/* WARNING: Removing unreachable block (ram,0x0000f650) */
/* WARNING: Removing unreachable block (ram,0x0000f854) */
/* WARNING: Removing unreachable block (ram,0x0000f896) */
/* WARNING: Removing unreachable block (ram,0x0000f898) */
/* WARNING: Removing unreachable block (ram,0x0000f8a2) */
/* WARNING: Removing unreachable block (ram,0x0000f8ae) */
/* WARNING: Removing unreachable block (ram,0x0000f8b2) */
/* WARNING: Removing unreachable block (ram,0x0000f8be) */
/* WARNING: Removing unreachable block (ram,0x0000f8ce) */
/* WARNING: Removing unreachable block (ram,0x0000f8d6) */
/* WARNING: Removing unreachable block (ram,0x0000f8e2) */
/* WARNING: Removing unreachable block (ram,0x0000f8ea) */
/* WARNING: Removing unreachable block (ram,0x0000f8fc) */
/* WARNING: Removing unreachable block (ram,0x0000f902) */
/* WARNING: Removing unreachable block (ram,0x0000f914) */
/* WARNING: Removing unreachable block (ram,0x0000f924) */
/* WARNING: Removing unreachable block (ram,0x0000f92c) */
/* WARNING: Removing unreachable block (ram,0x0000f934) */
/* WARNING: Removing unreachable block (ram,0x0000f93c) */
/* WARNING: Removing unreachable block (ram,0x0000f964) */
/* WARNING: Removing unreachable block (ram,0x0000f96e) */
/* WARNING: Removing unreachable block (ram,0x0000f972) */
/* WARNING: Removing unreachable block (ram,0x0000f6aa) */
/* WARNING: Removing unreachable block (ram,0x0000f6cc) */

void ax_no_azul_estado_03(void)

{
  char cVar1;
  short sVar2;
  undefined **ppuVar3;
  int a5;
  int obj;
  bool bVar4;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_0000fb96();
      return;
    }
code_r0x0000fb96:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    sub_0AF7A();
    colisao_cenario();
    script_com_caixa_salvando();
    cVar1 = aplica_golpe();
    if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  sVar2 = 0x80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_0000f622();
    return;
  }
code_r0x0000f622:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar4 = false;
  sub_0F5A2();
  if (!bVar4) goto LAB_0000f994;
  if (*(char *)(a5 + 0x2d) == '\0') {
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    if (sVar2 != 0) {
      *(undefined1 *)(obj + 0x25) = 0x3c;
      if (sVar2 == 0) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0x180;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
        *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
      }
      else {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        if (sVar2 == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        }
      }
      ppuVar3 = &PTR_DAT_0000fd8a;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_0000fdd4;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_0000fb96();
      return;
    }
    cVar1 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar1;
    if (cVar1 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_0000fb96();
        return;
      }
      goto code_r0x0000fb96;
    }
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fe1e;
    bVar4 = false;
    sub_0F5A2();
    if (!bVar4) goto LAB_0000f994;
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (sVar2 == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0000fb96();
        return;
      }
      if (sVar2 == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0000fb96();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd8a;
      FUN_0000f622();
      return;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    sVar2 = 0;
    bVar4 = false;
    sub_0F5A2();
    if (bVar4) {
      FUN_0000fb96();
      return;
    }
LAB_0000f994:
    while( true ) {
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd26;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
        if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
          sub_2EC90();
          FUN_0000fb96();
          return;
        }
        goto code_r0x0000fb96;
      }
      bVar4 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
      if (bVar4) goto code_r0x0000fb96;
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
      sub_0F5A2();
      if (bVar4) {
        if (sVar2 == 0) {
          FUN_0000fb96();
          return;
        }
        goto code_r0x0000f622;
      }
    }
  } while( true );
}

/* $0F88C */
/* WARNING: Removing unreachable block (ram,0x0000f9e8) */
/* WARNING: Removing unreachable block (ram,0x0000f770) */
/* WARNING: Removing unreachable block (ram,0x0000f778) */
/* WARNING: Removing unreachable block (ram,0x0000f782) */
/* WARNING: Removing unreachable block (ram,0x0000f784) */
/* WARNING: Removing unreachable block (ram,0x0000f60c) */
/* WARNING: Removing unreachable block (ram,0x0000f7da) */
/* WARNING: Removing unreachable block (ram,0x0000f80a) */
/* WARNING: Removing unreachable block (ram,0x0000f810) */
/* WARNING: Removing unreachable block (ram,0x0000f81a) */
/* WARNING: Removing unreachable block (ram,0x0000f828) */
/* WARNING: Removing unreachable block (ram,0x0000f834) */
/* WARNING: Removing unreachable block (ram,0x0000f844) */
/* WARNING: Removing unreachable block (ram,0x0000f6aa) */
/* WARNING: Removing unreachable block (ram,0x0000f6cc) */
/* WARNING: Removing unreachable block (ram,0x0000f7ba) */
/* WARNING: Removing unreachable block (ram,0x0000f622) */
/* WARNING: Removing unreachable block (ram,0x0000f63a) */
/* WARNING: Removing unreachable block (ram,0x0000f642) */
/* WARNING: Removing unreachable block (ram,0x0000f972) */
/* WARNING: Removing unreachable block (ram,0x0000f64a) */
/* WARNING: Removing unreachable block (ram,0x0000f650) */
/* WARNING: Removing unreachable block (ram,0x0000f854) */
/* WARNING: Removing unreachable block (ram,0x0000f65a) */
/* WARNING: Removing unreachable block (ram,0x0000f66a) */
/* WARNING: Removing unreachable block (ram,0x0000f672) */
/* WARNING: Removing unreachable block (ram,0x0000f684) */
/* WARNING: Removing unreachable block (ram,0x0000f68c) */
/* WARNING: Removing unreachable block (ram,0x0000f738) */
/* WARNING: Removing unreachable block (ram,0x0000f762) */
/* WARNING: Removing unreachable block (ram,0x0000f798) */
/* WARNING: Removing unreachable block (ram,0x0000f7a8) */
/* WARNING: Removing unreachable block (ram,0x0000f7ae) */
/* WARNING: Removing unreachable block (ram,0x0000f7ca) */
/* WARNING: Removing unreachable block (ram,0x0000f694) */
/* WARNING: Removing unreachable block (ram,0x0000f6d8) */
/* WARNING: Removing unreachable block (ram,0x0000f6a2) */
/* WARNING: Removing unreachable block (ram,0x0000f716) */
/* WARNING: Removing unreachable block (ram,0x0000f720) */
/* WARNING: Removing unreachable block (ram,0x0000f72c) */
/* WARNING: Removing unreachable block (ram,0x0000f730) */

void ax_no_azul_estado_04(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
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
          FUN_0000fb96();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0000fb96();
          return;
        }
        do {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_0F5A2();
          if (bVar3) {
            FUN_0000fb96();
            return;
          }
          while( true ) {
            magia_em_curso = 1;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd26;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
              if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01'))
              {
                sub_2EC90();
                FUN_0000fb96();
                return;
              }
              goto code_r0x0000fb96;
            }
            bVar3 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar3) goto code_r0x0000fb96;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
            sub_0F5A2();
            if (bVar3) {
              FUN_0000fb96();
              return;
            }
          }
        } while( true );
      }
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
        FUN_0000fb96();
        return;
      }
    }
  }
code_r0x0000fb96:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0F972 */
void ax_no_azul_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000f988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_00f98a_0000fcc2 + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $0F98A */
/* WARNING: Removing unreachable block (ram,0x0000f60c) */

void ax_no_azul_golpe_0(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  ppuVar4 = (undefined **)0xfe68;
  do {
    *(undefined ***)(obj + SCRIPT) = ppuVar4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
      if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
        sub_2EC90();
        FUN_0000fb96();
        return;
      }
code_r0x0000fb96:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
    if (bVar5) goto code_r0x0000fb96;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_0000f5c8:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_0F5A2();
      if (bVar5) {
        FUN_0000fb96();
        return;
      }
    }
    else {
      sub_0F5A2();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
ax_no_azul_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000f988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_00f98a_0000fcc2 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0000f854:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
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
                  FUN_0000fb96();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_0000fb96();
                  return;
                }
                goto FUN_0000f5c8;
              }
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
                FUN_0000fb96();
                return;
              }
            }
          }
          goto code_r0x0000fb96;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_0000fb96();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_0F5A2();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto ax_no_azul_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_0000f854;
            *(undefined2 *)(obj + ACEL_X) = 0x20;
            *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                  *(undefined2 *)(obj + ACEL_X) = 0x16;
                  *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
              ppuVar4 = &PTR_DAT_0000fd8a;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_0000fdd4;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_0000fb96();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_0000f5c8;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_0000fb96();
              return;
            }
            goto code_r0x0000fb96;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fe1e;
          bVar5 = false;
          sub_0F5A2();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_0000f84c();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_0000fb96();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_0000fb96();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd8a;
              FUN_0000f622();
              return;
            }
            goto FUN_0000f5c8;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff54;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_0000fb96();
              return;
            }
            goto code_r0x0000fb96;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_0000f622();
            return;
          }
        }
      }
    }
    magia_em_curso = 1;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    ppuVar4 = &PTR_DAT_0000fd26;
  } while( true );
}

/* $0F9BC */
/* WARNING: Removing unreachable block (ram,0x0000f60c) */

void ax_no_azul_estado_20(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  
  do {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
      if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
        sub_2EC90();
        FUN_0000fb96();
        return;
      }
code_r0x0000fb96:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
    if (bVar5) goto code_r0x0000fb96;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_0000f5c8:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0000fd70;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_0F5A2();
      if (bVar5) {
        FUN_0000fb96();
        return;
      }
    }
    else {
      sub_0F5A2();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
ax_no_azul_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0000f988. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_00f98a_0000fcc2 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0000f854:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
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
                  FUN_0000fb96();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff6e;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_0000fb96();
                  return;
                }
                goto FUN_0000f5c8;
              }
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
                FUN_0000fb96();
                return;
              }
            }
          }
          goto code_r0x0000fb96;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_0000fb96();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_0F5A2();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto ax_no_azul_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_0000f854;
            *(undefined2 *)(obj + ACEL_X) = 0x20;
            *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                  *(undefined2 *)(obj + ACEL_X) = 0x16;
                  *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
              ppuVar4 = &PTR_DAT_0000fd8a;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_0000fdd4;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_0000fb96();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_0000f5c8;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_0000fb96();
              return;
            }
            goto code_r0x0000fb96;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fe1e;
          bVar5 = false;
          sub_0F5A2();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_0000f84c();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_0000fb96();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_0000fb96();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd8a;
              FUN_0000f622();
              return;
            }
            goto FUN_0000f5c8;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ff54;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_0000fb96();
              return;
            }
            goto code_r0x0000fb96;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_0000f622();
            return;
          }
        }
      }
    }
    magia_em_curso = 1;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000fd26;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $0FA36 */
void ax_no_azul_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_0000f5c8();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0FA46 */
void sub_0FA46(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001001c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $0FA5C */
void ax_no_azul_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $0FA70 */
void sub_0FA70(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0000ffc8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $0FAB4 */
void ax_no_azul_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0000f5c8();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0FACE */
void sub_0FACE(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_00010066;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    return;
  }
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_00010066;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $0FB0C */
void ax_no_azul_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0000f5c8();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $0FB26 */
void sub_0FB26(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_00010066;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $0FB66 */
void ax_no_azul_estado_19(void)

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
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + 0x11) == '\x03')) {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $1007A */
void sub_1007A(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = sub_100CC;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x44;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_105FE();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $100CC */
/* WARNING: Control flow encountered bad instruction data */

void sub_100CC(void)

{
  byte bVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  short unaff_D3w;
  byte bVar5;
  byte bVar6;
  undefined **ppuVar7;
  int iVar8;
  byte *obj;
  bool bVar9;
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x01')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_010614_0001082e + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_106DE();
  }
  bVar5 = *(byte *)(iVar8 + 0x1e);
  bVar6 = bVar5 & ~*(byte *)(iVar8 + 0x20);
  uVar2 = (ushort)obj[ESTADO] * 2;
  bVar9 = CARRY2(uVar2,uVar2);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sub_10150();
      if (!bVar9) goto LAB_000105d4;
      if ((bVar6 & 2) != 0) goto ax_no_vermelho_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_0001074e();
          return;
        }
        do {
          while( true ) {
            obj[ESTADO] = 1;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            bVar9 = false;
ax_no_vermelho_estado_01:
            sub_10150();
            if (bVar9) break;
LAB_000105d4:
            do {
              magia_em_curso = '\x01';
              ram_ECA1 = ram_ED09;
              obj[ESTADO] = 0x1f;
              ppuVar7 = &PTR_DAT_000108de;
LAB_00010542:
              *(undefined ***)(obj + SCRIPT) = ppuVar7;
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
ax_no_vermelho_estado_20:
              if (obj[PASSO_DO_SCRIPT] != 0) {
                if (((obj[PASSO_DO_SCRIPT] == 3) && (bVar9 = obj[DURACAO_DO_PASSO] == 0, obj[DURACAO_DO_PASSO] == 1)) &&
                   (sub_32058(), bVar9)) {
                  obj[PASSO_DO_SCRIPT] = 5;
                  FUN_0001074e();
                  return;
                }
                goto code_r0x0001074e;
              }
              bVar9 = obj[DURACAO_DO_PASSO] < 2;
              if (bVar9) goto code_r0x0001074e;
              if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00010176;
              sub_10150();
            } while (!bVar9);
            if ((bVar6 & 2) != 0) goto ax_no_vermelho_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_00010402;
            bVar1 = bVar5 & 0xf0;
            bVar5 = bVar5 & 0xf0;
            if (bVar1 == 0) {
              FUN_0001074e();
              return;
            }
          }
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto ax_no_vermelho_estado_29;
            if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x20;
              obj[ACEL_Z] = 0;
              obj[0x49] = 0x20;
              if ((bVar5 & 0xf0) != 0) {
                obj[0x25] = 0x3c;
                if ((bVar5 & 0xc0) == 0) {
                  obj[ALVO_VEL_X] = 0;
                  obj[0x45] = 0;
                  obj[ALVO_VEL_Z] = 1;
                  obj[0x4b] = 0x80;
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                  if ((bVar5 & 0x10) == 0) {
                    *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                  }
                }
                else {
                  if ((bVar5 & 0x30) == 0) {
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                    obj[ALVO_VEL_Z] = 0;
                    obj[0x4b] = 0;
                    obj[ALVO_VEL_X] = 0xfe;
                    obj[0x45] = 0x80;
                  }
                  else {
                    obj[ACEL_X] = 0;
                    obj[0x43] = 0x16;
                    obj[ACEL_Z] = 0;
                    obj[0x49] = 0x16;
                    obj[ALVO_VEL_X] = 0xfe;
                    obj[0x45] = 0xf0;
                    obj[ALVO_VEL_Z] = 1;
                    obj[0x4b] = 0x10;
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x10;
                    if ((bVar5 & 0x10) == 0) {
                      *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
                      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0xef;
                    }
                  }
                  obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                  if ((bVar5 & 0x80) == 0) {
                    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
                    obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
                  }
                }
                ppuVar7 = &PTR_DAT_00010942;
                if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                  ppuVar7 = &PTR_DAT_0001098c;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar7;
                FUN_0001074e();
                return;
              }
              bVar5 = obj[0x25] - 1;
              obj[0x25] = bVar5;
              if (bVar5 == 0) goto code_r0x00010176;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
                FUN_0001074e();
                return;
              }
              goto code_r0x0001074e;
            }
            break;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000109d6;
          bVar9 = false;
ax_no_vermelho_estado_02:
          sub_10150();
          if (!bVar9) goto LAB_000105d4;
          if ((bVar6 & 2) == 0) {
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
              uVar4 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar4 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              FUN_000103fa();
              return;
            }
            if ((obj[COLISAO] & 0xc0) == 0) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x80;
              if ((bVar5 & 0xf0) == 0x80) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                obj[ALVO_VEL_X] = 0xfc;
                obj[0x45] = 0;
                FUN_0001074e();
                return;
              }
              if ((bVar5 & 0xf0) != 0x40) {
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010942;
                FUN_000101d0();
                return;
              }
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              obj[ALVO_VEL_X] = 4;
              obj[0x45] = 0;
              FUN_0001074e();
              return;
            }
            goto code_r0x00010176;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b0c;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
ax_no_vermelho_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_0001074e();
              return;
            }
            goto code_r0x0001074e;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_000101d0();
            return;
          }
        } while( true );
      }
LAB_00010402:
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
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
ax_no_vermelho_estado_04:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] == 1) {
          uVar4 = 64000;
          if (obj[ESTADO] != 4) {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
          if ((bVar5 & 0xc0) != 0) {
            uVar4 = 0xff00;
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            if ((bVar5 & 0x80) == 0) {
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              uVar4 = 0x100;
            }
            *(undefined2 *)(obj + VEL_X) = uVar4;
            *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
            FUN_0001074e();
            return;
          }
        }
        break;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        obj[ALVO_VEL_X] = 0;
        obj[0x45] = 0;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x10;
        if ((bVar5 & 0xc0) != 0) {
          uVar4 = 0xff00;
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          if ((bVar5 & 0x80) == 0) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_0001074e();
          return;
        }
        break;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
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
        FUN_0001074e();
        return;
      }
code_r0x00010176:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00010928;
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
      bVar5 = 0;
      bVar6 = 0;
      bVar9 = false;
    } while( true );
  case 1:
    goto ax_no_vermelho_estado_01;
  case 2:
    goto ax_no_vermelho_estado_02;
  case 3:
    goto ax_no_vermelho_estado_03;
  case 4:
  case 5:
    goto ax_no_vermelho_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00010176();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00010176();
      return;
    }
    break;
  case 0x13:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      libera_paleta();
      obj[VULNERABILIDADE] = 0;
      *(byte *)(int)*(short *)(iVar8 + 0x1c) = *(byte *)(int)*(short *)(iVar8 + 0x1c) | 0x20;
      oculta_sprite();
      obj[FLAGS] = 0;
      obj[1] = 0;
      return;
    }
    break;
  case 0x14:
  case 0x15:
  case 0x16:
  case 0x17:
  case 0x18:
  case 0x19:
  case 0x1a:
  case 0x1b:
  case 0x1c:
    goto ax_no_vermelho_estado_20;
  case 0x1d:
  case 0x1e:
ax_no_vermelho_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00010536. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_010538_0001087a + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_00010176();
      return;
    }
    break;
  case 0x20:
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
  case 0x26:
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x2c:
  case 0x2d:
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x33:
  case 0x34:
  case 0x35:
  case 0x36:
  case 0x37:
  case 0x38:
  case 0x39:
    obj[ESTADO] = 0x16;
    ppuVar7 = (undefined **)0x10a20;
    goto LAB_00010542;
  }
code_r0x0001074e:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar3 = aplica_golpe();
  if ((cVar3 != '\0') && (obj[ESTADO] == 3)) {
    obj[0x25] = 1;
  }
  desenha_base_centro();
  return;
}

/* $10150 */
void sub_10150(void)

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

/* $101A4 */
void ax_no_vermelho_estado_00(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  undefined1 in_CF;
  bool bVar5;
  
  do {
    sub_10150();
    if (!(bool)in_CF) goto LAB_00010542;
    if ((unaff_D7 & 2) != 0) {
ax_no_vermelho_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00010536. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_010538_0001087a + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0001074e();
        return;
      }
      do {
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_10150();
          if (bVar5) break;
LAB_00010542:
          do {
            magia_em_curso = 1;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000108de;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
              if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') &&
                  (bVar5 = *(char *)(obj + DURACAO_DO_PASSO) == '\0', *(char *)(obj + DURACAO_DO_PASSO) == '\x01')
                  ) && (sub_32058(), bVar5)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 5;
                FUN_0001074e();
                return;
              }
              goto code_r0x0001074e;
            }
            bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar5) goto code_r0x0001074e;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00010176;
            sub_10150();
          } while (!bVar5);
          if ((unaff_D7 & 2) != 0) goto ax_no_vermelho_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_00010402;
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_0001074e();
            return;
          }
        }
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto ax_no_vermelho_estado_29;
          if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
            *(undefined2 *)(obj + ACEL_X) = 0x20;
            *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                  *(undefined2 *)(obj + ACEL_X) = 0x16;
                  *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
              ppuVar4 = &PTR_DAT_00010942;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_0001098c;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_0001074e();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00010176;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_0001074e();
              return;
            }
            goto code_r0x0001074e;
          }
          break;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000109d6;
        bVar5 = false;
        sub_10150();
        if (!bVar5) goto LAB_00010542;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_000103fa();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_0001074e();
              return;
            }
            if (unaff_D6w != 0x40) {
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010942;
              FUN_000101d0();
              return;
            }
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            FUN_0001074e();
            return;
          }
          goto FUN_00010176;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b0c;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0001074e();
            return;
          }
          goto code_r0x0001074e;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_000101d0();
          return;
        }
      } while( true );
    }
LAB_00010402:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001074e;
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
          FUN_0001074e();
          return;
        }
      }
      goto code_r0x0001074e;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
        FUN_0001074e();
        return;
      }
code_r0x0001074e:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0001074e();
      return;
    }
FUN_00010176:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00010928;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    in_CF = 0;
  } while( true );
}

/* $101E0 */
/* WARNING: Removing unreachable block (ram,0x000101ba) */

void ax_no_vermelho_estado_01(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  undefined1 in_CF;
  
code_r0x000101e0:
  sub_10150();
  if (!(bool)in_CF) goto LAB_00010542;
  if (*(char *)(a5 + 0x2d) == '\0') {
    if ((unaff_D7 & 2) != 0) {
ax_no_vermelho_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00010536. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_010538_0001087a + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_00010402;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
          *(undefined2 *)(obj + ACEL_X) = 0x16;
          *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
      ppuVar4 = &PTR_DAT_00010942;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar4 = &PTR_DAT_0001098c;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      FUN_0001074e();
      return;
    }
    cVar2 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar2;
    if (cVar2 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_0001074e();
        return;
      }
code_r0x0001074e:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
FUN_00010176:
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00010928;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_10150();
      if (bVar5) {
        FUN_0001074e();
        return;
      }
LAB_00010542:
      do {
        magia_em_curso = 1;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000108de;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
          if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') &&
              (bVar5 = *(char *)(obj + DURACAO_DO_PASSO) == '\0', *(char *)(obj + DURACAO_DO_PASSO) == '\x01')) &&
             (sub_32058(), bVar5)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 5;
            FUN_0001074e();
            return;
          }
          goto code_r0x0001074e;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x0001074e;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00010176;
        sub_10150();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto ax_no_vermelho_estado_29;
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) goto LAB_000105a0;
LAB_00010402:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001074e;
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
            FUN_0001074e();
            return;
          }
        }
        goto code_r0x0001074e;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
          FUN_0001074e();
          return;
        }
        goto code_r0x0001074e;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0001074e();
        return;
      }
    } while( true );
  }
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000109d6;
  bVar5 = false;
  sub_10150();
  if (!bVar5) goto LAB_00010542;
  if ((unaff_D7 & 2) == 0) {
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_000103fa();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0001074e();
        return;
      }
      if ((unaff_D6w & 0xf0) == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0001074e();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010942;
      FUN_000101d0();
      return;
    }
    goto FUN_00010176;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b0c;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_0001074e();
      return;
    }
    goto code_r0x0001074e;
  }
  unaff_D6w = 0x80;
  unaff_D7 = 0;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_000101d0();
    return;
  }
  goto code_r0x000101d0;
LAB_000105a0:
  uVar1 = unaff_D6w & 0xf0;
  unaff_D6w = unaff_D6w & 0xf0;
  if (uVar1 == 0) {
    FUN_0001074e();
    return;
  }
code_r0x000101d0:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  in_CF = 0;
  goto code_r0x000101e0;
}

/* $10308 */
/* WARNING: Removing unreachable block (ram,0x000101ba) */

void ax_no_vermelho_estado_02(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  undefined1 in_CF;
  
  do {
    sub_10150();
    if (!(bool)in_CF) goto LAB_00010542;
    if ((unaff_D7 & 2) != 0) {
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b0c;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) goto code_r0x000101d0;
        FUN_000101d0();
        return;
      }
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_0001074e();
        return;
      }
code_r0x0001074e:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_000103fa();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0001074e();
        return;
      }
      if ((unaff_D6w & 0xf0) != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010942;
        FUN_000101d0();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_0001074e();
      return;
    }
FUN_00010176:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00010928;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    bVar5 = false;
    sub_10150();
    if (bVar5) {
      FUN_0001074e();
      return;
    }
LAB_00010542:
    do {
      do {
        magia_em_curso = 1;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000108de;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
          if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') &&
              (bVar5 = *(char *)(obj + DURACAO_DO_PASSO) == '\0', *(char *)(obj + DURACAO_DO_PASSO) == '\x01')) &&
             (sub_32058(), bVar5)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 5;
            FUN_0001074e();
            return;
          }
          goto code_r0x0001074e;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x0001074e;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00010176;
        sub_10150();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto ax_no_vermelho_estado_29;
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_00010402;
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0001074e();
        return;
      }
code_r0x000101d0:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      bVar5 = false;
      sub_10150();
    } while (!bVar5);
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7 & 2) != 0) {
ax_no_vermelho_estado_29:
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00010536. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_010538_0001087a + (int)(short)(unaff_D3w * 4)))();
        return;
      }
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
              *(undefined2 *)(obj + ACEL_X) = 0x16;
              *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
          ppuVar4 = &PTR_DAT_00010942;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_0001098c;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_0001074e();
          return;
        }
        cVar2 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar2;
        if (cVar2 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0001074e();
            return;
          }
          goto code_r0x0001074e;
        }
      }
      else {
LAB_00010402:
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001074e;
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
              FUN_0001074e();
              return;
            }
          }
          goto code_r0x0001074e;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
            FUN_0001074e();
            return;
          }
          goto code_r0x0001074e;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0001074e();
          return;
        }
      }
      goto FUN_00010176;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000109d6;
    in_CF = 0;
  } while( true );
}

/* $103B0 */
/* WARNING: Removing unreachable block (ram,0x00010596) */
/* WARNING: Removing unreachable block (ram,0x00010388) */
/* WARNING: Removing unreachable block (ram,0x0001031e) */
/* WARNING: Removing unreachable block (ram,0x00010326) */
/* WARNING: Removing unreachable block (ram,0x00010330) */
/* WARNING: Removing unreachable block (ram,0x00010332) */
/* WARNING: Removing unreachable block (ram,0x000101ba) */
/* WARNING: Removing unreachable block (ram,0x000101fe) */
/* WARNING: Removing unreachable block (ram,0x00010402) */
/* WARNING: Removing unreachable block (ram,0x00010444) */
/* WARNING: Removing unreachable block (ram,0x00010446) */
/* WARNING: Removing unreachable block (ram,0x00010450) */
/* WARNING: Removing unreachable block (ram,0x0001045c) */
/* WARNING: Removing unreachable block (ram,0x00010460) */
/* WARNING: Removing unreachable block (ram,0x0001046c) */
/* WARNING: Removing unreachable block (ram,0x0001047c) */
/* WARNING: Removing unreachable block (ram,0x00010484) */
/* WARNING: Removing unreachable block (ram,0x00010490) */
/* WARNING: Removing unreachable block (ram,0x00010498) */
/* WARNING: Removing unreachable block (ram,0x000104aa) */
/* WARNING: Removing unreachable block (ram,0x000104b0) */
/* WARNING: Removing unreachable block (ram,0x000104c2) */
/* WARNING: Removing unreachable block (ram,0x000104d2) */
/* WARNING: Removing unreachable block (ram,0x000104da) */
/* WARNING: Removing unreachable block (ram,0x000104e2) */
/* WARNING: Removing unreachable block (ram,0x000104ea) */
/* WARNING: Removing unreachable block (ram,0x00010512) */
/* WARNING: Removing unreachable block (ram,0x0001051c) */
/* WARNING: Removing unreachable block (ram,0x00010520) */
/* WARNING: Removing unreachable block (ram,0x00010258) */
/* WARNING: Removing unreachable block (ram,0x0001027a) */

void ax_no_vermelho_estado_03(void)

{
  char cVar1;
  short sVar2;
  undefined **ppuVar3;
  int a5;
  int obj;
  bool bVar4;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_0001074e();
      return;
    }
code_r0x0001074e:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    sub_0AF7A();
    colisao_cenario();
    script_com_caixa_salvando();
    cVar1 = aplica_golpe();
    if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  sVar2 = 0x80;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_000101d0();
    return;
  }
code_r0x000101d0:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar4 = false;
  sub_10150();
  if (!bVar4) goto LAB_00010542;
  if (*(char *)(a5 + 0x2d) == '\0') {
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    if (sVar2 != 0) {
      *(undefined1 *)(obj + 0x25) = 0x3c;
      if (sVar2 == 0) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0x180;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
        *(short *)(obj + ALVO_VEL_Z) = -*(short *)(obj + ALVO_VEL_Z);
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0xef;
      }
      else {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        if (sVar2 == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        }
      }
      ppuVar3 = &PTR_DAT_00010942;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_0001098c;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_0001074e();
      return;
    }
    cVar1 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar1;
    if (cVar1 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_0001074e();
        return;
      }
      goto code_r0x0001074e;
    }
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000109d6;
    bVar4 = false;
    sub_10150();
    if (!bVar4) goto LAB_00010542;
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (sVar2 == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0001074e();
        return;
      }
      if (sVar2 == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0001074e();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010942;
      FUN_000101d0();
      return;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00010928;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    sVar2 = 0;
    bVar4 = false;
    sub_10150();
    if (bVar4) {
      FUN_0001074e();
      return;
    }
LAB_00010542:
    while( true ) {
      magia_em_curso = 1;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000108de;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
        if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') &&
            (bVar4 = *(char *)(obj + DURACAO_DO_PASSO) == '\0', *(char *)(obj + DURACAO_DO_PASSO) == '\x01')) &&
           (sub_32058(), bVar4)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 5;
          FUN_0001074e();
          return;
        }
        goto code_r0x0001074e;
      }
      bVar4 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
      if (bVar4) goto code_r0x0001074e;
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
      sub_10150();
      if (bVar4) {
        if (sVar2 == 0) {
          FUN_0001074e();
          return;
        }
        goto code_r0x000101d0;
      }
    }
  } while( true );
}

/* $1043A */
/* WARNING: Removing unreachable block (ram,0x00010596) */
/* WARNING: Removing unreachable block (ram,0x0001031e) */
/* WARNING: Removing unreachable block (ram,0x00010326) */
/* WARNING: Removing unreachable block (ram,0x00010330) */
/* WARNING: Removing unreachable block (ram,0x00010332) */
/* WARNING: Removing unreachable block (ram,0x000101ba) */
/* WARNING: Removing unreachable block (ram,0x00010388) */
/* WARNING: Removing unreachable block (ram,0x000103b8) */
/* WARNING: Removing unreachable block (ram,0x000103be) */
/* WARNING: Removing unreachable block (ram,0x000103c8) */
/* WARNING: Removing unreachable block (ram,0x000103d6) */
/* WARNING: Removing unreachable block (ram,0x000103e2) */
/* WARNING: Removing unreachable block (ram,0x000103f2) */
/* WARNING: Removing unreachable block (ram,0x00010258) */
/* WARNING: Removing unreachable block (ram,0x0001027a) */
/* WARNING: Removing unreachable block (ram,0x00010368) */
/* WARNING: Removing unreachable block (ram,0x000101d0) */
/* WARNING: Removing unreachable block (ram,0x000101e8) */
/* WARNING: Removing unreachable block (ram,0x000101f0) */
/* WARNING: Removing unreachable block (ram,0x00010520) */
/* WARNING: Removing unreachable block (ram,0x000101f8) */
/* WARNING: Removing unreachable block (ram,0x000101fe) */
/* WARNING: Removing unreachable block (ram,0x00010402) */
/* WARNING: Removing unreachable block (ram,0x00010208) */
/* WARNING: Removing unreachable block (ram,0x00010218) */
/* WARNING: Removing unreachable block (ram,0x00010220) */
/* WARNING: Removing unreachable block (ram,0x00010232) */
/* WARNING: Removing unreachable block (ram,0x0001023a) */
/* WARNING: Removing unreachable block (ram,0x000102e6) */
/* WARNING: Removing unreachable block (ram,0x00010310) */
/* WARNING: Removing unreachable block (ram,0x00010346) */
/* WARNING: Removing unreachable block (ram,0x00010356) */
/* WARNING: Removing unreachable block (ram,0x0001035c) */
/* WARNING: Removing unreachable block (ram,0x00010378) */
/* WARNING: Removing unreachable block (ram,0x00010242) */
/* WARNING: Removing unreachable block (ram,0x00010286) */
/* WARNING: Removing unreachable block (ram,0x00010250) */
/* WARNING: Removing unreachable block (ram,0x000102c4) */
/* WARNING: Removing unreachable block (ram,0x000102ce) */
/* WARNING: Removing unreachable block (ram,0x000102da) */
/* WARNING: Removing unreachable block (ram,0x000102de) */

void ax_no_vermelho_estado_04(void)

{
  char cVar1;
  undefined2 uVar2;
  uint unaff_D6;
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
          FUN_0001074e();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0001074e();
          return;
        }
        do {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_00010928;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_10150();
          if (bVar3) {
            FUN_0001074e();
            return;
          }
          while( true ) {
            magia_em_curso = 1;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000108de;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
              if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') &&
                  (bVar3 = *(char *)(obj + DURACAO_DO_PASSO) == '\0', *(char *)(obj + DURACAO_DO_PASSO) == '\x01')
                  ) && (sub_32058(), bVar3)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 5;
                FUN_0001074e();
                return;
              }
              goto code_r0x0001074e;
            }
            bVar3 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar3) goto code_r0x0001074e;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
            sub_10150();
            if (bVar3) {
              FUN_0001074e();
              return;
            }
          }
        } while( true );
      }
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
        FUN_0001074e();
        return;
      }
    }
  }
code_r0x0001074e:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $10520 */
void ax_no_vermelho_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00010536. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_010538_0001087a + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $10538 */
/* WARNING: Removing unreachable block (ram,0x000101ba) */

void ax_no_vermelho_golpe_0(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  ppuVar4 = (undefined **)0x10a20;
  do {
    *(undefined ***)(obj + SCRIPT) = ppuVar4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
      if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') &&
          (bVar5 = *(char *)(obj + DURACAO_DO_PASSO) == '\0', *(char *)(obj + DURACAO_DO_PASSO) == '\x01')) &&
         (sub_32058(), bVar5)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 5;
        FUN_0001074e();
        return;
      }
code_r0x0001074e:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
    if (bVar5) goto code_r0x0001074e;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_00010176:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00010928;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_10150();
      if (bVar5) {
        FUN_0001074e();
        return;
      }
    }
    else {
      sub_10150();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
ax_no_vermelho_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00010536. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_010538_0001087a + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_00010402:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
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
                  FUN_0001074e();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_0001074e();
                  return;
                }
                goto FUN_00010176;
              }
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
                FUN_0001074e();
                return;
              }
            }
          }
          goto code_r0x0001074e;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_0001074e();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_10150();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto ax_no_vermelho_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_00010402;
            *(undefined2 *)(obj + ACEL_X) = 0x20;
            *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                  *(undefined2 *)(obj + ACEL_X) = 0x16;
                  *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
              ppuVar4 = &PTR_DAT_00010942;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_0001098c;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_0001074e();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00010176;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_0001074e();
              return;
            }
            goto code_r0x0001074e;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000109d6;
          bVar5 = false;
          sub_10150();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_000103fa();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_0001074e();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_0001074e();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010942;
              FUN_000101d0();
              return;
            }
            goto FUN_00010176;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b0c;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_0001074e();
              return;
            }
            goto code_r0x0001074e;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_000101d0();
            return;
          }
        }
      }
    }
    magia_em_curso = 1;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    ppuVar4 = &PTR_DAT_000108de;
  } while( true );
}

/* $1056A */
/* WARNING: Removing unreachable block (ram,0x000101ba) */

void ax_no_vermelho_estado_20(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  short unaff_D3w;
  ushort unaff_D6w;
  uint unaff_D7;
  undefined **ppuVar4;
  int a5;
  int obj;
  bool bVar5;
  
  do {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
      if (((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') &&
          (bVar5 = *(char *)(obj + DURACAO_DO_PASSO) == '\0', *(char *)(obj + DURACAO_DO_PASSO) == '\x01')) &&
         (sub_32058(), bVar5)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 5;
        FUN_0001074e();
        return;
      }
code_r0x0001074e:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      sub_0AF7A();
      colisao_cenario();
      script_com_caixa_salvando();
      cVar2 = aplica_golpe();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
    bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
    if (bVar5) goto code_r0x0001074e;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_00010176:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00010928;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_10150();
      if (bVar5) {
        FUN_0001074e();
        return;
      }
    }
    else {
      sub_10150();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
ax_no_vermelho_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00010536. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_010538_0001087a + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_00010402:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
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
                  FUN_0001074e();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b26;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_0001074e();
                  return;
                }
                goto FUN_00010176;
              }
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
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
                FUN_0001074e();
                return;
              }
            }
          }
          goto code_r0x0001074e;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_0001074e();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_10150();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto ax_no_vermelho_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_00010402;
            *(undefined2 *)(obj + ACEL_X) = 0x20;
            *(undefined2 *)(obj + ACEL_Z) = 0x20;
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
                  *(undefined2 *)(obj + ACEL_X) = 0x16;
                  *(undefined2 *)(obj + ACEL_Z) = 0x16;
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
              ppuVar4 = &PTR_DAT_00010942;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_0001098c;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_0001074e();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00010176;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_0001074e();
              return;
            }
            goto code_r0x0001074e;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000109d6;
          bVar5 = false;
          sub_10150();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_000103fa();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_0001074e();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_0001074e();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010942;
              FUN_000101d0();
              return;
            }
            goto FUN_00010176;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b0c;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_0001074e();
              return;
            }
            goto code_r0x0001074e;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_000101d0();
            return;
          }
        }
      }
    }
    magia_em_curso = 1;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000108de;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $105EE */
void ax_no_vermelho_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_00010176();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $105FE */
void sub_105FE(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010bd4;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $10614 */
void ax_no_vermelho_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $10628 */
void sub_10628(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00010b80;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $1066C */
void ax_no_vermelho_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00010176();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $10686 */
void sub_10686(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_00010c1e;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    return;
  }
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_00010c1e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $106C4 */
void ax_no_vermelho_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00010176();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  sub_0AF7A();
  colisao_cenario();
  script_com_caixa_salvando();
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $106DE */
void sub_106DE(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_00010c1e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $1071E */
void ax_no_vermelho_estado_19(void)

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
  cVar1 = aplica_golpe();
  if ((cVar1 != '\0') && (*(char *)(obj + 0x11) == '\x03')) {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $10C32 */
void sub_10C32(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x14;
  *(undefined1 *)(obj + 1) = 0;
  *(code **)(obj + MANIPULADOR) = tyris_flare;
  *(undefined1 *)(obj + 0x71) = 0;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x7f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
  tyris_reacao_04();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}
