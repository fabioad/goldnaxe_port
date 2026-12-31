/*
 * Golden Axe (Sega System 16B) - Gilius Thunderhead montado: tres montarias
 * Pseudo-C do Ghidra 12.1.3, ROM $15930 a $17B87. Serve para leitura: nao compila.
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

/* $1593A */
void sub_1593A(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = sub_1598C;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x23;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_15EBA();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $1598C */
/* WARNING: Control flow encountered bad instruction data */

void sub_1598C(void)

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
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x03')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_015ed0_000160ea + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_15F9A();
  }
  bVar5 = *(byte *)(iVar8 + 0x1e);
  bVar6 = bVar5 & ~*(byte *)(iVar8 + 0x20);
  uVar2 = (ushort)obj[ESTADO] * 2;
  bVar9 = CARRY2(uVar2,uVar2);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while (sub_15A10(), bVar9) {
      if ((bVar6 & 2) != 0) goto gilius_na_cauda_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_0001600a();
          return;
        }
code_r0x00015a90:
        while( true ) {
          obj[ESTADO] = 1;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          bVar9 = false;
gilius_na_cauda_estado_01:
          sub_15A10();
          if (!bVar9) goto LAB_00015e90;
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto gilius_na_cauda_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_00015cc2;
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
              ppuVar7 = &PTR_DAT_000161fe;
              if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                ppuVar7 = &PTR_DAT_00016292;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar7;
              FUN_0001600a();
              return;
            }
            bVar5 = obj[0x25] - 1;
            obj[0x25] = bVar5;
            if (bVar5 == 0) goto code_r0x00015a36;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
              FUN_0001600a();
              return;
            }
            goto code_r0x0001600a;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016326;
          bVar9 = false;
gilius_na_cauda_estado_02:
          sub_15A10();
          if (!bVar9) goto LAB_00015e90;
          if ((bVar6 & 2) == 0) break;
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_000163ea;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
gilius_na_cauda_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_0001600a();
              return;
            }
            goto code_r0x0001600a;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_00015a90();
            return;
          }
        }
        if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
          uVar4 = 0x100;
          if (*(short *)(obj + VEL_X) < 0) {
            uVar4 = 0xff00;
          }
          *(undefined2 *)(obj + VEL_X) = uVar4;
          FUN_00015cba();
          return;
        }
        if ((obj[COLISAO] & 0xc0) == 0) {
          obj[ACEL_X] = 0;
          obj[0x43] = 0x80;
          if ((bVar5 & 0xf0) == 0x80) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            obj[ALVO_VEL_X] = 0xfc;
            obj[0x45] = 0;
            FUN_0001600a();
            return;
          }
          if ((bVar5 & 0xf0) != 0x40) {
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000161fe;
            FUN_00015a90();
            return;
          }
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          FUN_0001600a();
          return;
        }
      }
      else {
LAB_00015cc2:
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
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
gilius_na_cauda_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x0001600a;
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
              FUN_0001600a();
              return;
            }
          }
          goto code_r0x0001600a;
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
            FUN_0001600a();
            return;
          }
          goto code_r0x0001600a;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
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
          FUN_0001600a();
          return;
        }
      }
code_r0x00015a36:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000161e4;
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
    goto LAB_00015e90;
  case 1:
    goto gilius_na_cauda_estado_01;
  case 2:
    goto gilius_na_cauda_estado_02;
  case 3:
    goto gilius_na_cauda_estado_03;
  case 4:
  case 5:
    goto gilius_na_cauda_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00015a36();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00015a36();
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
        FUN_0001600a();
        return;
      }
      break;
    }
    bVar9 = obj[DURACAO_DO_PASSO] < 2;
    if (bVar9) break;
    if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00015a36;
    sub_15A10();
    if (bVar9) {
      if ((bVar6 & 2) == 0) {
        if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_00015cc2;
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 != 0) goto code_r0x00015a90;
        FUN_0001600a();
        return;
      }
      goto gilius_na_cauda_estado_29;
    }
LAB_00015e90:
    magia_em_curso = '\x03';
    ram_ECA1 = ram_ED09;
    obj[ESTADO] = 0x1f;
    ppuVar7 = &PTR_DAT_0001619a;
LAB_00015e02:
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
gilius_na_cauda_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00015df6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_015df8_00016136 + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_00015a36();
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
    ppuVar7 = (undefined **)0x16370;
    goto LAB_00015e02;
  }
code_r0x0001600a:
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

/* $15A10 */
void sub_15A10(void)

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

/* $15A64 */
void gilius_na_cauda_estado_00(void)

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
    sub_15A10();
    if (!(bool)in_CF) {
LAB_00015e02:
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001619a;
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
gilius_na_cauda_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00015df6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_015df8_00016136 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0001600a();
        return;
      }
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        bVar5 = false;
        sub_15A10();
        if (!bVar5) goto LAB_00015e02;
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto gilius_na_cauda_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_00015cc2;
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
            ppuVar4 = &PTR_DAT_000161fe;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar4 = &PTR_DAT_00016292;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar4;
            FUN_0001600a();
            return;
          }
          cVar2 = *(char *)(obj + 0x25) + -1;
          *(char *)(obj + 0x25) = cVar2;
          if (cVar2 == '\0') goto FUN_00015a36;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0001600a();
            return;
          }
          goto code_r0x0001600a;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016326;
        bVar5 = false;
        sub_15A10();
        if (!bVar5) goto LAB_00015e02;
        if ((unaff_D7 & 2) == 0) break;
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_000163ea;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0001600a();
            return;
          }
          goto code_r0x0001600a;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_00015a90();
          return;
        }
      }
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar3 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar3 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar3;
        FUN_00015cba();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (unaff_D6w == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0001600a();
          return;
        }
        if (unaff_D6w != 0x40) {
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000161fe;
          FUN_00015a90();
          return;
        }
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0001600a();
        return;
      }
    }
    else {
LAB_00015cc2:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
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
code_r0x0001600a:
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
            FUN_0001600a();
            return;
          }
        }
        goto code_r0x0001600a;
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
          FUN_0001600a();
          return;
        }
        goto code_r0x0001600a;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0001600a();
        return;
      }
    }
FUN_00015a36:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_000161e4;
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

/* $15AA0 */
/* WARNING: Removing unreachable block (ram,0x00015a7a) */

void gilius_na_cauda_estado_01(void)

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
    sub_15A10();
    if (!(bool)in_CF) {
LAB_00015e02:
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001619a;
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
                    /* WARNING: Could not recover jumptable at 0x00015df6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_015df8_00016136 + (int)(short)(unaff_D3w * 4)))();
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
          ppuVar3 = &PTR_DAT_000161fe;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar3 = &PTR_DAT_00016292;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar3;
          FUN_0001600a();
          return;
        }
        cVar1 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar1;
        if (cVar1 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0001600a();
            return;
          }
          goto code_r0x0001600a;
        }
      }
      else {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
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
code_r0x0001600a:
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
              FUN_0001600a();
              return;
            }
          }
          goto code_r0x0001600a;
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
            FUN_0001600a();
            return;
          }
          goto code_r0x0001600a;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0001600a();
          return;
        }
      }
FUN_00015a36:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000161e4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_15A10();
      if (bVar4) {
        FUN_0001600a();
        return;
      }
      goto LAB_00015e02;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016326;
    bVar4 = false;
    sub_15A10();
    if (!bVar4) goto LAB_00015e02;
    if ((unaff_D7 & 2) == 0) {
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar2 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar2 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar2;
        FUN_00015cba();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0001600a();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_0001600a();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000161fe;
        FUN_00015a90();
        return;
      }
      goto FUN_00015a36;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_000163ea;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_0001600a();
        return;
      }
      goto code_r0x0001600a;
    }
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_00015a90();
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

/* $15BC8 */
/* WARNING: Removing unreachable block (ram,0x00015a7a) */
/* WARNING: Removing unreachable block (ram,0x00015b46) */
/* WARNING: Removing unreachable block (ram,0x00015b5c) */
/* WARNING: Removing unreachable block (ram,0x00015b84) */
/* WARNING: Removing unreachable block (ram,0x00015abe) */
/* WARNING: Removing unreachable block (ram,0x00015cc2) */
/* WARNING: Removing unreachable block (ram,0x00015d04) */
/* WARNING: Removing unreachable block (ram,0x00015d06) */
/* WARNING: Removing unreachable block (ram,0x00015d10) */
/* WARNING: Removing unreachable block (ram,0x00015d1c) */
/* WARNING: Removing unreachable block (ram,0x00015d20) */
/* WARNING: Removing unreachable block (ram,0x00015d2c) */
/* WARNING: Removing unreachable block (ram,0x00015d3c) */
/* WARNING: Removing unreachable block (ram,0x00015d44) */
/* WARNING: Removing unreachable block (ram,0x00015d50) */
/* WARNING: Removing unreachable block (ram,0x00015d58) */
/* WARNING: Removing unreachable block (ram,0x00015d6a) */
/* WARNING: Removing unreachable block (ram,0x00015d70) */
/* WARNING: Removing unreachable block (ram,0x00015d82) */
/* WARNING: Removing unreachable block (ram,0x00015da2) */
/* WARNING: Removing unreachable block (ram,0x00015daa) */
/* WARNING: Removing unreachable block (ram,0x00015dd2) */
/* WARNING: Removing unreachable block (ram,0x00015ddc) */
/* WARNING: Removing unreachable block (ram,0x00015d92) */
/* WARNING: Removing unreachable block (ram,0x00015d9a) */
/* WARNING: Removing unreachable block (ram,0x00015ad8) */
/* WARNING: Removing unreachable block (ram,0x00015ae0) */
/* WARNING: Removing unreachable block (ram,0x00015af2) */
/* WARNING: Removing unreachable block (ram,0x00015afa) */
/* WARNING: Removing unreachable block (ram,0x00015de0) */
/* WARNING: Removing unreachable block (ram,0x00015b18) */

void gilius_na_cauda_estado_02(void)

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
    sub_15A10();
    if (!(bool)in_CF) {
LAB_00015e02:
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001619a;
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
        FUN_00015cba();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0001600a();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_0001600a();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000161fe;
        FUN_00015a90();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000161e4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_15A10();
      if (bVar4) {
        FUN_0001600a();
        return;
      }
      goto LAB_00015e02;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_000163ea;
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
      FUN_0001600a();
      return;
    }
    unaff_D6w = 0x80;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_00015a90();
      return;
    }
    unaff_D7 = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    bVar4 = false;
    sub_15A10();
    if (!bVar4) goto LAB_00015e02;
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar3 = &PTR_DAT_000161fe;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_00016292;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_0001600a();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016326;
    in_CF = 0;
  } while( true );
}

/* $15C70 */
/* WARNING: Removing unreachable block (ram,0x00015c48) */
/* WARNING: Removing unreachable block (ram,0x00015bde) */
/* WARNING: Removing unreachable block (ram,0x00015be6) */
/* WARNING: Removing unreachable block (ram,0x00015bf0) */
/* WARNING: Removing unreachable block (ram,0x00015bf2) */
/* WARNING: Removing unreachable block (ram,0x00015a7a) */
/* WARNING: Removing unreachable block (ram,0x00015c16) */
/* WARNING: Removing unreachable block (ram,0x00015c1c) */
/* WARNING: Removing unreachable block (ram,0x00015ad8) */
/* WARNING: Removing unreachable block (ram,0x00015ae0) */
/* WARNING: Removing unreachable block (ram,0x00015af2) */
/* WARNING: Removing unreachable block (ram,0x00015afa) */
/* WARNING: Removing unreachable block (ram,0x00015d92) */
/* WARNING: Removing unreachable block (ram,0x00015abe) */
/* WARNING: Removing unreachable block (ram,0x00015cc2) */
/* WARNING: Removing unreachable block (ram,0x00015d04) */
/* WARNING: Removing unreachable block (ram,0x00015d06) */
/* WARNING: Removing unreachable block (ram,0x00015d10) */
/* WARNING: Removing unreachable block (ram,0x00015d1c) */
/* WARNING: Removing unreachable block (ram,0x00015d20) */
/* WARNING: Removing unreachable block (ram,0x00015d2c) */
/* WARNING: Removing unreachable block (ram,0x00015d3c) */
/* WARNING: Removing unreachable block (ram,0x00015d44) */
/* WARNING: Removing unreachable block (ram,0x00015d50) */
/* WARNING: Removing unreachable block (ram,0x00015d58) */
/* WARNING: Removing unreachable block (ram,0x00015d6a) */
/* WARNING: Removing unreachable block (ram,0x00015d70) */
/* WARNING: Removing unreachable block (ram,0x00015d82) */
/* WARNING: Removing unreachable block (ram,0x00015d9a) */
/* WARNING: Removing unreachable block (ram,0x00015da2) */
/* WARNING: Removing unreachable block (ram,0x00015daa) */
/* WARNING: Removing unreachable block (ram,0x00015dd2) */
/* WARNING: Removing unreachable block (ram,0x00015ddc) */
/* WARNING: Removing unreachable block (ram,0x00015b84) */
/* WARNING: Removing unreachable block (ram,0x00015b46) */
/* WARNING: Removing unreachable block (ram,0x00015b5c) */
/* WARNING: Removing unreachable block (ram,0x00015de0) */
/* WARNING: Removing unreachable block (ram,0x00015c28) */
/* WARNING: Removing unreachable block (ram,0x00015b18) */

void gilius_na_cauda_estado_03(void)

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
    FUN_0001600a();
    return;
  }
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_00015a90();
    return;
  }
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar3 = false;
  sub_15A10();
  if (bVar3) {
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar2 = &PTR_DAT_000161fe;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar2 = &PTR_DAT_00016292;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar2;
      FUN_0001600a();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016326;
    bVar3 = false;
    sub_15A10();
    if (bVar3) {
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0001600a();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000161e4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar3 = false;
      sub_15A10();
      if (bVar3) {
        FUN_0001600a();
        return;
      }
    }
  }
  magia_em_curso = 3;
  ram_ECA1 = ram_ED09;
  *(undefined1 *)(obj + ESTADO) = 0x1f;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001619a;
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

/* $15CFA */
/* WARNING: Removing unreachable block (ram,0x00015a90) */
/* WARNING: Removing unreachable block (ram,0x00015aa8) */
/* WARNING: Removing unreachable block (ram,0x00015ab0) */
/* WARNING: Removing unreachable block (ram,0x00015de0) */
/* WARNING: Removing unreachable block (ram,0x00015ab8) */
/* WARNING: Removing unreachable block (ram,0x00015abe) */
/* WARNING: Removing unreachable block (ram,0x00015ac8) */
/* WARNING: Removing unreachable block (ram,0x00015b02) */
/* WARNING: Removing unreachable block (ram,0x00015b46) */
/* WARNING: Removing unreachable block (ram,0x00015b5c) */
/* WARNING: Removing unreachable block (ram,0x00015b10) */
/* WARNING: Removing unreachable block (ram,0x00015b68) */
/* WARNING: Removing unreachable block (ram,0x00015b18) */
/* WARNING: Removing unreachable block (ram,0x00015b3a) */
/* WARNING: Removing unreachable block (ram,0x00015b78) */
/* WARNING: Removing unreachable block (ram,0x00015b84) */
/* WARNING: Removing unreachable block (ram,0x00015b8e) */
/* WARNING: Removing unreachable block (ram,0x00015b9a) */
/* WARNING: Removing unreachable block (ram,0x00015b9e) */
/* WARNING: Removing unreachable block (ram,0x00015ad8) */
/* WARNING: Removing unreachable block (ram,0x00015ae0) */
/* WARNING: Removing unreachable block (ram,0x00015af2) */
/* WARNING: Removing unreachable block (ram,0x00015afa) */
/* WARNING: Removing unreachable block (ram,0x00015ba6) */
/* WARNING: Removing unreachable block (ram,0x00015bd0) */
/* WARNING: Removing unreachable block (ram,0x00015bd8) */
/* WARNING: Removing unreachable block (ram,0x00015bde) */
/* WARNING: Removing unreachable block (ram,0x00015be6) */
/* WARNING: Removing unreachable block (ram,0x00015bf0) */
/* WARNING: Removing unreachable block (ram,0x00015bf2) */
/* WARNING: Removing unreachable block (ram,0x00015bfa) */
/* WARNING: Removing unreachable block (ram,0x00015c06) */
/* WARNING: Removing unreachable block (ram,0x00015c38) */
/* WARNING: Removing unreachable block (ram,0x00015c16) */
/* WARNING: Removing unreachable block (ram,0x00015c1c) */
/* WARNING: Removing unreachable block (ram,0x00015c28) */
/* WARNING: Removing unreachable block (ram,0x00015c48) */
/* WARNING: Removing unreachable block (ram,0x00015c78) */
/* WARNING: Removing unreachable block (ram,0x00015c7e) */
/* WARNING: Removing unreachable block (ram,0x00015c96) */
/* WARNING: Removing unreachable block (ram,0x00015c88) */
/* WARNING: Removing unreachable block (ram,0x00015ca2) */
/* WARNING: Removing unreachable block (ram,0x00015cb2) */
/* WARNING: Removing unreachable block (ram,0x00015a7a) */
/* WARNING: Removing unreachable block (ram,0x00015cc2) */

void gilius_na_cauda_estado_04(void)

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
          FUN_0001600a();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_000161e4;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_15A10();
          if (bVar3) {
            FUN_0001600a();
            return;
          }
          magia_em_curso = 3;
          ram_ECA1 = ram_ED09;
          *(undefined1 *)(obj + ESTADO) = 0x1f;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001619a;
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
        FUN_0001600a();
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
        FUN_0001600a();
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

/* $15DE0 */
void gilius_na_cauda_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00015df6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_015df8_00016136 + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $15DF8 */
void gilius_na_cauda_golpe_0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  *(undefined4 *)(obj + SCRIPT) = 0x16370;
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

/* $15E32 */
/* WARNING: Removing unreachable block (ram,0x00015a7a) */

void gilius_na_cauda_estado_20(void)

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
      FUN_0001600a();
      return;
    }
code_r0x0001600a:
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
  if (bVar5) goto code_r0x0001600a;
  if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
    sub_15A10();
    if (!bVar5) goto LAB_00015e02;
    if ((unaff_D7 & 2) != 0) {
gilius_na_cauda_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00015df6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_015df8_00016136 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0001600a();
        return;
      }
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        bVar5 = false;
        sub_15A10();
        if (!bVar5) break;
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto gilius_na_cauda_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_00015cc2;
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
            ppuVar4 = &PTR_DAT_000161fe;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar4 = &PTR_DAT_00016292;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar4;
            FUN_0001600a();
            return;
          }
          cVar2 = *(char *)(obj + 0x25) + -1;
          *(char *)(obj + 0x25) = cVar2;
          if (cVar2 == '\0') goto FUN_00015a36;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0001600a();
            return;
          }
          goto code_r0x0001600a;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016326;
        bVar5 = false;
        sub_15A10();
        if (!bVar5) break;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_00015cba();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_0001600a();
              return;
            }
            if (unaff_D6w == 0x40) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              FUN_0001600a();
              return;
            }
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000161fe;
            FUN_00015a90();
            return;
          }
          goto FUN_00015a36;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_000163ea;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0001600a();
            return;
          }
          goto code_r0x0001600a;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_00015a90();
          return;
        }
      }
      goto LAB_00015e02;
    }
LAB_00015cc2:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001600a;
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
          FUN_0001600a();
          return;
        }
      }
      goto code_r0x0001600a;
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
        FUN_0001600a();
        return;
      }
      goto code_r0x0001600a;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016414;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0001600a();
      return;
    }
  }
FUN_00015a36:
  *(undefined1 *)(obj + ESTADO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000161e4;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  bVar5 = false;
  sub_15A10();
  if (bVar5) {
    FUN_0001600a();
    return;
  }
LAB_00015e02:
  magia_em_curso = 3;
  ram_ECA1 = ram_ED09;
  *(undefined1 *)(obj + ESTADO) = 0x1f;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001619a;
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

/* $15EAA */
void gilius_na_cauda_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_00015a36();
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

/* $15EBA */
void sub_15EBA(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000164d8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $15ED0 */
void gilius_na_cauda_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $15EE4 */
void sub_15EE4(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001646e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $15F28 */
void gilius_na_cauda_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00015a36();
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

/* $15F42 */
void sub_15F42(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016512;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016512;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $15F80 */
void gilius_na_cauda_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00015a36();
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

/* $15F9A */
void sub_15F9A(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016512;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $15FDA */
void gilius_na_cauda_estado_19(void)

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

/* $16526 */
void sub_16526(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = gilius_no_dragao_azul;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x43;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_16AA0();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $16578  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */

void gilius_no_dragao_azul(void)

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
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x03')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_016ab6_00016cd0 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_16B80();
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
      sub_165FC();
      if (!bVar9) goto LAB_00016a76;
      if ((bVar6 & 2) != 0) goto gilius_no_azul_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_00016bf0();
          return;
        }
        do {
          while( true ) {
            obj[ESTADO] = 1;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            bVar9 = false;
gilius_no_azul_estado_01:
            sub_165FC();
            if (bVar9) break;
LAB_00016a76:
            do {
              magia_em_curso = '\x03';
              ram_ECA1 = ram_ED09;
              obj[ESTADO] = 0x1f;
              ppuVar7 = &PTR_DAT_00016d80;
LAB_000169ee:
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
gilius_no_azul_estado_20:
              if (obj[PASSO_DO_SCRIPT] != 0) {
                if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
                  sub_2EC90();
                  FUN_00016bf0();
                  return;
                }
                goto code_r0x00016bf0;
              }
              bVar9 = obj[DURACAO_DO_PASSO] < 2;
              if (bVar9) goto code_r0x00016bf0;
              if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00016622;
              sub_165FC();
            } while (!bVar9);
            if ((bVar6 & 2) != 0) goto gilius_no_azul_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_000168ae;
            bVar1 = bVar5 & 0xf0;
            bVar5 = bVar5 & 0xf0;
            if (bVar1 == 0) {
              FUN_00016bf0();
              return;
            }
          }
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto gilius_no_azul_estado_29;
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
                ppuVar7 = &PTR_DAT_00016de4;
                if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                  ppuVar7 = &PTR_DAT_00016e2e;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar7;
                FUN_00016bf0();
                return;
              }
              bVar5 = obj[0x25] - 1;
              obj[0x25] = bVar5;
              if (bVar5 == 0) goto code_r0x00016622;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
                FUN_00016bf0();
                return;
              }
              goto code_r0x00016bf0;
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
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016e78;
          bVar9 = false;
gilius_no_azul_estado_02:
          sub_165FC();
          if (!bVar9) goto LAB_00016a76;
          if ((bVar6 & 2) == 0) {
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
              uVar4 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar4 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              FUN_000168a6();
              return;
            }
            if ((obj[COLISAO] & 0xc0) == 0) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x80;
              if ((bVar5 & 0xf0) == 0x80) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                obj[ALVO_VEL_X] = 0xfc;
                obj[0x45] = 0;
                FUN_00016bf0();
                return;
              }
              if ((bVar5 & 0xf0) != 0x40) {
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016de4;
                FUN_0001667c();
                return;
              }
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              obj[ALVO_VEL_X] = 4;
              obj[0x45] = 0;
              FUN_00016bf0();
              return;
            }
            goto code_r0x00016622;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f3c;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
gilius_no_azul_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_00016bf0();
              return;
            }
            goto code_r0x00016bf0;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_0001667c();
            return;
          }
        } while( true );
      }
LAB_000168ae:
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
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
gilius_no_azul_estado_04:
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
            FUN_00016bf0();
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
          FUN_00016bf0();
          return;
        }
        break;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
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
        FUN_00016bf0();
        return;
      }
code_r0x00016622:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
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
    goto gilius_no_azul_estado_01;
  case 2:
    goto gilius_no_azul_estado_02;
  case 3:
    goto gilius_no_azul_estado_03;
  case 4:
  case 5:
    goto gilius_no_azul_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00016622();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00016622();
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
    goto gilius_no_azul_estado_20;
  case 0x1d:
  case 0x1e:
gilius_no_azul_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x000169e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_0169e4_00016d1c + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_00016622();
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
    ppuVar7 = (undefined **)0x16ec2;
    goto LAB_000169ee;
  }
code_r0x00016bf0:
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

/* $165FC */
void sub_165FC(void)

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

/* $16650 */
void gilius_no_azul_estado_00(void)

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
    sub_165FC();
    if (!(bool)in_CF) goto LAB_000169ee;
    if ((unaff_D7 & 2) != 0) {
gilius_no_azul_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x000169e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0169e4_00016d1c + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00016bf0();
        return;
      }
      do {
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_165FC();
          if (bVar5) break;
LAB_000169ee:
          do {
            magia_em_curso = 3;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016d80;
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
                FUN_00016bf0();
                return;
              }
              goto code_r0x00016bf0;
            }
            bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar5) goto code_r0x00016bf0;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00016622;
            sub_165FC();
          } while (!bVar5);
          if ((unaff_D7 & 2) != 0) goto gilius_no_azul_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_000168ae;
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00016bf0();
            return;
          }
        }
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto gilius_no_azul_estado_29;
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
              ppuVar4 = &PTR_DAT_00016de4;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00016e2e;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00016bf0();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00016622;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00016bf0();
              return;
            }
            goto code_r0x00016bf0;
          }
          break;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016e78;
        bVar5 = false;
        sub_165FC();
        if (!bVar5) goto LAB_000169ee;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_000168a6();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_00016bf0();
              return;
            }
            if (unaff_D6w != 0x40) {
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016de4;
              FUN_0001667c();
              return;
            }
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            FUN_00016bf0();
            return;
          }
          goto FUN_00016622;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f3c;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_00016bf0();
            return;
          }
          goto code_r0x00016bf0;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_0001667c();
          return;
        }
      } while( true );
    }
LAB_000168ae:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00016bf0;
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
          FUN_00016bf0();
          return;
        }
      }
      goto code_r0x00016bf0;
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
        FUN_00016bf0();
        return;
      }
code_r0x00016bf0:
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
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00016bf0();
      return;
    }
FUN_00016622:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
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

/* $1668C */
/* WARNING: Removing unreachable block (ram,0x00016666) */

void gilius_no_azul_estado_01(void)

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
  
code_r0x0001668c:
  sub_165FC();
  if (!(bool)in_CF) goto LAB_000169ee;
  if (*(char *)(a5 + 0x2d) == '\0') {
    if ((unaff_D7 & 2) != 0) {
gilius_no_azul_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x000169e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0169e4_00016d1c + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_000168ae;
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
      ppuVar4 = &PTR_DAT_00016de4;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar4 = &PTR_DAT_00016e2e;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      FUN_00016bf0();
      return;
    }
    cVar2 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar2;
    if (cVar2 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00016bf0();
        return;
      }
code_r0x00016bf0:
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
FUN_00016622:
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_165FC();
      if (bVar5) {
        FUN_00016bf0();
        return;
      }
LAB_000169ee:
      do {
        magia_em_curso = 3;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016d80;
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
            FUN_00016bf0();
            return;
          }
          goto code_r0x00016bf0;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00016bf0;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00016622;
        sub_165FC();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto gilius_no_azul_estado_29;
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) goto LAB_00016a4c;
LAB_000168ae:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00016bf0;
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
            FUN_00016bf0();
            return;
          }
        }
        goto code_r0x00016bf0;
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
          FUN_00016bf0();
          return;
        }
        goto code_r0x00016bf0;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00016bf0();
        return;
      }
    } while( true );
  }
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016e78;
  bVar5 = false;
  sub_165FC();
  if (!bVar5) goto LAB_000169ee;
  if ((unaff_D7 & 2) == 0) {
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_000168a6();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00016bf0();
        return;
      }
      if ((unaff_D6w & 0xf0) == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00016bf0();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016de4;
      FUN_0001667c();
      return;
    }
    goto FUN_00016622;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f3c;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_00016bf0();
      return;
    }
    goto code_r0x00016bf0;
  }
  unaff_D6w = 0x80;
  unaff_D7 = 0;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_0001667c();
    return;
  }
  goto code_r0x0001667c;
LAB_00016a4c:
  uVar1 = unaff_D6w & 0xf0;
  unaff_D6w = unaff_D6w & 0xf0;
  if (uVar1 == 0) {
    FUN_00016bf0();
    return;
  }
code_r0x0001667c:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  in_CF = 0;
  goto code_r0x0001668c;
}

/* $167B4 */
/* WARNING: Removing unreachable block (ram,0x00016666) */

void gilius_no_azul_estado_02(void)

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
    sub_165FC();
    if (!(bool)in_CF) goto LAB_000169ee;
    if ((unaff_D7 & 2) != 0) {
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f3c;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) goto code_r0x0001667c;
        FUN_0001667c();
        return;
      }
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00016bf0();
        return;
      }
code_r0x00016bf0:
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
      FUN_000168a6();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00016bf0();
        return;
      }
      if ((unaff_D6w & 0xf0) != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016de4;
        FUN_0001667c();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_00016bf0();
      return;
    }
FUN_00016622:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    bVar5 = false;
    sub_165FC();
    if (bVar5) {
      FUN_00016bf0();
      return;
    }
LAB_000169ee:
    do {
      do {
        magia_em_curso = 3;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016d80;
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
            FUN_00016bf0();
            return;
          }
          goto code_r0x00016bf0;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00016bf0;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00016622;
        sub_165FC();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto gilius_no_azul_estado_29;
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_000168ae;
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00016bf0();
        return;
      }
code_r0x0001667c:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      bVar5 = false;
      sub_165FC();
    } while (!bVar5);
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7 & 2) != 0) {
gilius_no_azul_estado_29:
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x000169e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0169e4_00016d1c + (int)(short)(unaff_D3w * 4)))();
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
          ppuVar4 = &PTR_DAT_00016de4;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_00016e2e;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_00016bf0();
          return;
        }
        cVar2 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar2;
        if (cVar2 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_00016bf0();
            return;
          }
          goto code_r0x00016bf0;
        }
      }
      else {
LAB_000168ae:
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00016bf0;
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
              FUN_00016bf0();
              return;
            }
          }
          goto code_r0x00016bf0;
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
            FUN_00016bf0();
            return;
          }
          goto code_r0x00016bf0;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00016bf0();
          return;
        }
      }
      goto FUN_00016622;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016e78;
    in_CF = 0;
  } while( true );
}

/* $1685C */
/* WARNING: Removing unreachable block (ram,0x00016a42) */
/* WARNING: Removing unreachable block (ram,0x00016834) */
/* WARNING: Removing unreachable block (ram,0x000167ca) */
/* WARNING: Removing unreachable block (ram,0x000167d2) */
/* WARNING: Removing unreachable block (ram,0x000167dc) */
/* WARNING: Removing unreachable block (ram,0x000167de) */
/* WARNING: Removing unreachable block (ram,0x00016666) */
/* WARNING: Removing unreachable block (ram,0x000166aa) */
/* WARNING: Removing unreachable block (ram,0x000168ae) */
/* WARNING: Removing unreachable block (ram,0x000168f0) */
/* WARNING: Removing unreachable block (ram,0x000168f2) */
/* WARNING: Removing unreachable block (ram,0x000168fc) */
/* WARNING: Removing unreachable block (ram,0x00016908) */
/* WARNING: Removing unreachable block (ram,0x0001690c) */
/* WARNING: Removing unreachable block (ram,0x00016918) */
/* WARNING: Removing unreachable block (ram,0x00016928) */
/* WARNING: Removing unreachable block (ram,0x00016930) */
/* WARNING: Removing unreachable block (ram,0x0001693c) */
/* WARNING: Removing unreachable block (ram,0x00016944) */
/* WARNING: Removing unreachable block (ram,0x00016956) */
/* WARNING: Removing unreachable block (ram,0x0001695c) */
/* WARNING: Removing unreachable block (ram,0x0001696e) */
/* WARNING: Removing unreachable block (ram,0x0001697e) */
/* WARNING: Removing unreachable block (ram,0x00016986) */
/* WARNING: Removing unreachable block (ram,0x0001698e) */
/* WARNING: Removing unreachable block (ram,0x00016996) */
/* WARNING: Removing unreachable block (ram,0x000169be) */
/* WARNING: Removing unreachable block (ram,0x000169c8) */
/* WARNING: Removing unreachable block (ram,0x000169cc) */
/* WARNING: Removing unreachable block (ram,0x00016704) */
/* WARNING: Removing unreachable block (ram,0x00016726) */

void gilius_no_azul_estado_03(void)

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
      FUN_00016bf0();
      return;
    }
code_r0x00016bf0:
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
    FUN_0001667c();
    return;
  }
code_r0x0001667c:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar4 = false;
  sub_165FC();
  if (!bVar4) goto LAB_000169ee;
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
      ppuVar3 = &PTR_DAT_00016de4;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_00016e2e;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_00016bf0();
      return;
    }
    cVar1 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar1;
    if (cVar1 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00016bf0();
        return;
      }
      goto code_r0x00016bf0;
    }
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016e78;
    bVar4 = false;
    sub_165FC();
    if (!bVar4) goto LAB_000169ee;
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (sVar2 == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00016bf0();
        return;
      }
      if (sVar2 == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00016bf0();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016de4;
      FUN_0001667c();
      return;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    sVar2 = 0;
    bVar4 = false;
    sub_165FC();
    if (bVar4) {
      FUN_00016bf0();
      return;
    }
LAB_000169ee:
    while( true ) {
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016d80;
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
          FUN_00016bf0();
          return;
        }
        goto code_r0x00016bf0;
      }
      bVar4 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
      if (bVar4) goto code_r0x00016bf0;
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
      sub_165FC();
      if (bVar4) {
        if (sVar2 == 0) {
          FUN_00016bf0();
          return;
        }
        goto code_r0x0001667c;
      }
    }
  } while( true );
}

/* $168E6 */
/* WARNING: Removing unreachable block (ram,0x00016a42) */
/* WARNING: Removing unreachable block (ram,0x000167ca) */
/* WARNING: Removing unreachable block (ram,0x000167d2) */
/* WARNING: Removing unreachable block (ram,0x000167dc) */
/* WARNING: Removing unreachable block (ram,0x000167de) */
/* WARNING: Removing unreachable block (ram,0x00016666) */
/* WARNING: Removing unreachable block (ram,0x00016834) */
/* WARNING: Removing unreachable block (ram,0x00016864) */
/* WARNING: Removing unreachable block (ram,0x0001686a) */
/* WARNING: Removing unreachable block (ram,0x00016874) */
/* WARNING: Removing unreachable block (ram,0x00016882) */
/* WARNING: Removing unreachable block (ram,0x0001688e) */
/* WARNING: Removing unreachable block (ram,0x0001689e) */
/* WARNING: Removing unreachable block (ram,0x00016704) */
/* WARNING: Removing unreachable block (ram,0x00016726) */
/* WARNING: Removing unreachable block (ram,0x00016814) */
/* WARNING: Removing unreachable block (ram,0x0001667c) */
/* WARNING: Removing unreachable block (ram,0x00016694) */
/* WARNING: Removing unreachable block (ram,0x0001669c) */
/* WARNING: Removing unreachable block (ram,0x000169cc) */
/* WARNING: Removing unreachable block (ram,0x000166a4) */
/* WARNING: Removing unreachable block (ram,0x000166aa) */
/* WARNING: Removing unreachable block (ram,0x000168ae) */
/* WARNING: Removing unreachable block (ram,0x000166b4) */
/* WARNING: Removing unreachable block (ram,0x000166c4) */
/* WARNING: Removing unreachable block (ram,0x000166cc) */
/* WARNING: Removing unreachable block (ram,0x000166de) */
/* WARNING: Removing unreachable block (ram,0x000166e6) */
/* WARNING: Removing unreachable block (ram,0x00016792) */
/* WARNING: Removing unreachable block (ram,0x000167bc) */
/* WARNING: Removing unreachable block (ram,0x000167f2) */
/* WARNING: Removing unreachable block (ram,0x00016802) */
/* WARNING: Removing unreachable block (ram,0x00016808) */
/* WARNING: Removing unreachable block (ram,0x00016824) */
/* WARNING: Removing unreachable block (ram,0x000166ee) */
/* WARNING: Removing unreachable block (ram,0x00016732) */
/* WARNING: Removing unreachable block (ram,0x000166fc) */
/* WARNING: Removing unreachable block (ram,0x00016770) */
/* WARNING: Removing unreachable block (ram,0x0001677a) */
/* WARNING: Removing unreachable block (ram,0x00016786) */
/* WARNING: Removing unreachable block (ram,0x0001678a) */

void gilius_no_azul_estado_04(void)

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
          FUN_00016bf0();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00016bf0();
          return;
        }
        do {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_165FC();
          if (bVar3) {
            FUN_00016bf0();
            return;
          }
          while( true ) {
            magia_em_curso = 3;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016d80;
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
                FUN_00016bf0();
                return;
              }
              goto code_r0x00016bf0;
            }
            bVar3 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar3) goto code_r0x00016bf0;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
            sub_165FC();
            if (bVar3) {
              FUN_00016bf0();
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
        FUN_00016bf0();
        return;
      }
    }
  }
code_r0x00016bf0:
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

/* $169CC */
void gilius_no_azul_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x000169e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_0169e4_00016d1c + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $169E4 */
/* WARNING: Removing unreachable block (ram,0x00016666) */

void gilius_no_azul_golpe_0(void)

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
  ppuVar4 = (undefined **)0x16ec2;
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
        FUN_00016bf0();
        return;
      }
code_r0x00016bf0:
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
    if (bVar5) goto code_r0x00016bf0;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_00016622:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_165FC();
      if (bVar5) {
        FUN_00016bf0();
        return;
      }
    }
    else {
      sub_165FC();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
gilius_no_azul_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x000169e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0169e4_00016d1c + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_000168ae:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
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
                  FUN_00016bf0();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00016bf0();
                  return;
                }
                goto FUN_00016622;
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
                FUN_00016bf0();
                return;
              }
            }
          }
          goto code_r0x00016bf0;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00016bf0();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_165FC();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto gilius_no_azul_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_000168ae;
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
              ppuVar4 = &PTR_DAT_00016de4;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00016e2e;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00016bf0();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00016622;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00016bf0();
              return;
            }
            goto code_r0x00016bf0;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016e78;
          bVar5 = false;
          sub_165FC();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_000168a6();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00016bf0();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00016bf0();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016de4;
              FUN_0001667c();
              return;
            }
            goto FUN_00016622;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f3c;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00016bf0();
              return;
            }
            goto code_r0x00016bf0;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_0001667c();
            return;
          }
        }
      }
    }
    magia_em_curso = 3;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    ppuVar4 = &PTR_DAT_00016d80;
  } while( true );
}

/* $16A16 */
/* WARNING: Removing unreachable block (ram,0x00016666) */

void gilius_no_azul_estado_20(void)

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
        FUN_00016bf0();
        return;
      }
code_r0x00016bf0:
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
    if (bVar5) goto code_r0x00016bf0;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_00016622:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00016dca;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_165FC();
      if (bVar5) {
        FUN_00016bf0();
        return;
      }
    }
    else {
      sub_165FC();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
gilius_no_azul_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x000169e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0169e4_00016d1c + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_000168ae:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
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
                  FUN_00016bf0();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f56;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00016bf0();
                  return;
                }
                goto FUN_00016622;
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
                FUN_00016bf0();
                return;
              }
            }
          }
          goto code_r0x00016bf0;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00016bf0();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_165FC();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto gilius_no_azul_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_000168ae;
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
              ppuVar4 = &PTR_DAT_00016de4;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00016e2e;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00016bf0();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00016622;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00016bf0();
              return;
            }
            goto code_r0x00016bf0;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016e78;
          bVar5 = false;
          sub_165FC();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_000168a6();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00016bf0();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00016bf0();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016de4;
              FUN_0001667c();
              return;
            }
            goto FUN_00016622;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016f3c;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00016bf0();
              return;
            }
            goto code_r0x00016bf0;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_0001667c();
            return;
          }
        }
      }
    }
    magia_em_curso = 3;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016d80;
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

/* $16A90 */
void gilius_no_azul_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_00016622();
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

/* $16AA0 */
void sub_16AA0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00017004;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $16AB6 */
void gilius_no_azul_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $16ACA */
void sub_16ACA(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00016fb0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $16B0E */
void gilius_no_azul_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00016622();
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

/* $16B28 */
void sub_16B28(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_0001703e;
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
  *(undefined **)(obj + SCRIPT) = &DAT_0001703e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $16B66 */
void gilius_no_azul_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00016622();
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

/* $16B80 */
void sub_16B80(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_0001703e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $16BC0 */
void gilius_no_azul_estado_19(void)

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

/* $17052 */
void sub_17052(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = sub_170A4;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x44;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_175D6();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $170A4 */
/* WARNING: Control flow encountered bad instruction data */

void sub_170A4(void)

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
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x03')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_0175ec_00017806 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_176B6();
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
      sub_17128();
      if (!bVar9) goto LAB_000175ac;
      if ((bVar6 & 2) != 0) goto gilius_no_vermelho_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_00017726();
          return;
        }
        do {
          while( true ) {
            obj[ESTADO] = 1;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            bVar9 = false;
gilius_no_vermelho_estado_01:
            sub_17128();
            if (bVar9) break;
LAB_000175ac:
            do {
              magia_em_curso = '\x03';
              ram_ECA1 = ram_ED09;
              obj[ESTADO] = 0x1f;
              ppuVar7 = &PTR_DAT_000178b6;
LAB_0001751a:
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
gilius_no_vermelho_estado_20:
              if (obj[PASSO_DO_SCRIPT] != 0) {
                if (((obj[PASSO_DO_SCRIPT] == 3) && (bVar9 = obj[DURACAO_DO_PASSO] == 0, obj[DURACAO_DO_PASSO] == 1)) &&
                   (sub_32058(), bVar9)) {
                  obj[PASSO_DO_SCRIPT] = 5;
                  FUN_00017726();
                  return;
                }
                goto code_r0x00017726;
              }
              bVar9 = obj[DURACAO_DO_PASSO] < 2;
              if (bVar9) goto code_r0x00017726;
              if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0001714e;
              sub_17128();
            } while (!bVar9);
            if ((bVar6 & 2) != 0) goto gilius_no_vermelho_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_000173da;
            bVar1 = bVar5 & 0xf0;
            bVar5 = bVar5 & 0xf0;
            if (bVar1 == 0) {
              FUN_00017726();
              return;
            }
          }
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto gilius_no_vermelho_estado_29;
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
                ppuVar7 = &PTR_DAT_0001791a;
                if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                  ppuVar7 = &PTR_DAT_00017964;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar7;
                FUN_00017726();
                return;
              }
              bVar5 = obj[0x25] - 1;
              obj[0x25] = bVar5;
              if (bVar5 == 0) goto code_r0x0001714e;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
                FUN_00017726();
                return;
              }
              goto code_r0x00017726;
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
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000179ae;
          bVar9 = false;
gilius_no_vermelho_estado_02:
          sub_17128();
          if (!bVar9) goto LAB_000175ac;
          if ((bVar6 & 2) == 0) {
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
              uVar4 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar4 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              FUN_000173d2();
              return;
            }
            if ((obj[COLISAO] & 0xc0) == 0) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x80;
              if ((bVar5 & 0xf0) == 0x80) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                obj[ALVO_VEL_X] = 0xfc;
                obj[0x45] = 0;
                FUN_00017726();
                return;
              }
              if ((bVar5 & 0xf0) != 0x40) {
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001791a;
                FUN_000171a8();
                return;
              }
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              obj[ALVO_VEL_X] = 4;
              obj[0x45] = 0;
              FUN_00017726();
              return;
            }
            goto code_r0x0001714e;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a72;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
gilius_no_vermelho_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_00017726();
              return;
            }
            goto code_r0x00017726;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_000171a8();
            return;
          }
        } while( true );
      }
LAB_000173da:
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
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
gilius_no_vermelho_estado_04:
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
            FUN_00017726();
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
          FUN_00017726();
          return;
        }
        break;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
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
        FUN_00017726();
        return;
      }
code_r0x0001714e:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00017900;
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
    goto gilius_no_vermelho_estado_01;
  case 2:
    goto gilius_no_vermelho_estado_02;
  case 3:
    goto gilius_no_vermelho_estado_03;
  case 4:
  case 5:
    goto gilius_no_vermelho_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001714e();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001714e();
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
    goto gilius_no_vermelho_estado_20;
  case 0x1d:
  case 0x1e:
gilius_no_vermelho_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0001750e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_017510_00017852 + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_0001714e();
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
    ppuVar7 = (undefined **)0x179f8;
    goto LAB_0001751a;
  }
code_r0x00017726:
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

/* $17128 */
void sub_17128(void)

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

/* $1717C */
void gilius_no_vermelho_estado_00(void)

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
    sub_17128();
    if (!(bool)in_CF) goto LAB_0001751a;
    if ((unaff_D7 & 2) != 0) {
gilius_no_vermelho_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0001750e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_017510_00017852 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00017726();
        return;
      }
      do {
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_17128();
          if (bVar5) break;
LAB_0001751a:
          do {
            magia_em_curso = 3;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000178b6;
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
                FUN_00017726();
                return;
              }
              goto code_r0x00017726;
            }
            bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar5) goto code_r0x00017726;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_0001714e;
            sub_17128();
          } while (!bVar5);
          if ((unaff_D7 & 2) != 0) goto gilius_no_vermelho_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_000173da;
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00017726();
            return;
          }
        }
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto gilius_no_vermelho_estado_29;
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
              ppuVar4 = &PTR_DAT_0001791a;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00017964;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00017726();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_0001714e;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00017726();
              return;
            }
            goto code_r0x00017726;
          }
          break;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000179ae;
        bVar5 = false;
        sub_17128();
        if (!bVar5) goto LAB_0001751a;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_000173d2();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_00017726();
              return;
            }
            if (unaff_D6w != 0x40) {
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001791a;
              FUN_000171a8();
              return;
            }
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            FUN_00017726();
            return;
          }
          goto FUN_0001714e;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a72;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_00017726();
            return;
          }
          goto code_r0x00017726;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_000171a8();
          return;
        }
      } while( true );
    }
LAB_000173da:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00017726;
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
          FUN_00017726();
          return;
        }
      }
      goto code_r0x00017726;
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
        FUN_00017726();
        return;
      }
code_r0x00017726:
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
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00017726();
      return;
    }
FUN_0001714e:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00017900;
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

/* $171B8 */
/* WARNING: Removing unreachable block (ram,0x00017192) */

void gilius_no_vermelho_estado_01(void)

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
  
code_r0x000171b8:
  sub_17128();
  if (!(bool)in_CF) goto LAB_0001751a;
  if (*(char *)(a5 + 0x2d) == '\0') {
    if ((unaff_D7 & 2) != 0) {
gilius_no_vermelho_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0001750e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_017510_00017852 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_000173da;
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
      ppuVar4 = &PTR_DAT_0001791a;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar4 = &PTR_DAT_00017964;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      FUN_00017726();
      return;
    }
    cVar2 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar2;
    if (cVar2 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00017726();
        return;
      }
code_r0x00017726:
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
FUN_0001714e:
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00017900;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_17128();
      if (bVar5) {
        FUN_00017726();
        return;
      }
LAB_0001751a:
      do {
        magia_em_curso = 3;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000178b6;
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
            FUN_00017726();
            return;
          }
          goto code_r0x00017726;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00017726;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_0001714e;
        sub_17128();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto gilius_no_vermelho_estado_29;
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) goto LAB_00017578;
LAB_000173da:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00017726;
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
            FUN_00017726();
            return;
          }
        }
        goto code_r0x00017726;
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
          FUN_00017726();
          return;
        }
        goto code_r0x00017726;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00017726();
        return;
      }
    } while( true );
  }
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000179ae;
  bVar5 = false;
  sub_17128();
  if (!bVar5) goto LAB_0001751a;
  if ((unaff_D7 & 2) == 0) {
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_000173d2();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00017726();
        return;
      }
      if ((unaff_D6w & 0xf0) == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00017726();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001791a;
      FUN_000171a8();
      return;
    }
    goto FUN_0001714e;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a72;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_00017726();
      return;
    }
    goto code_r0x00017726;
  }
  unaff_D6w = 0x80;
  unaff_D7 = 0;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_000171a8();
    return;
  }
  goto code_r0x000171a8;
LAB_00017578:
  uVar1 = unaff_D6w & 0xf0;
  unaff_D6w = unaff_D6w & 0xf0;
  if (uVar1 == 0) {
    FUN_00017726();
    return;
  }
code_r0x000171a8:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  in_CF = 0;
  goto code_r0x000171b8;
}

/* $172E0 */
/* WARNING: Removing unreachable block (ram,0x00017192) */

void gilius_no_vermelho_estado_02(void)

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
    sub_17128();
    if (!(bool)in_CF) goto LAB_0001751a;
    if ((unaff_D7 & 2) != 0) {
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a72;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) goto code_r0x000171a8;
        FUN_000171a8();
        return;
      }
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00017726();
        return;
      }
code_r0x00017726:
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
      FUN_000173d2();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00017726();
        return;
      }
      if ((unaff_D6w & 0xf0) != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001791a;
        FUN_000171a8();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_00017726();
      return;
    }
FUN_0001714e:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00017900;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    bVar5 = false;
    sub_17128();
    if (bVar5) {
      FUN_00017726();
      return;
    }
LAB_0001751a:
    do {
      do {
        magia_em_curso = 3;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000178b6;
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
            FUN_00017726();
            return;
          }
          goto code_r0x00017726;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00017726;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_0001714e;
        sub_17128();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto gilius_no_vermelho_estado_29;
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_000173da;
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00017726();
        return;
      }
code_r0x000171a8:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      bVar5 = false;
      sub_17128();
    } while (!bVar5);
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7 & 2) != 0) {
gilius_no_vermelho_estado_29:
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0001750e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_017510_00017852 + (int)(short)(unaff_D3w * 4)))();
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
          ppuVar4 = &PTR_DAT_0001791a;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_00017964;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_00017726();
          return;
        }
        cVar2 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar2;
        if (cVar2 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_00017726();
            return;
          }
          goto code_r0x00017726;
        }
      }
      else {
LAB_000173da:
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00017726;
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
              FUN_00017726();
              return;
            }
          }
          goto code_r0x00017726;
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
            FUN_00017726();
            return;
          }
          goto code_r0x00017726;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00017726();
          return;
        }
      }
      goto FUN_0001714e;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000179ae;
    in_CF = 0;
  } while( true );
}

/* $17388 */
/* WARNING: Removing unreachable block (ram,0x0001756e) */
/* WARNING: Removing unreachable block (ram,0x00017360) */
/* WARNING: Removing unreachable block (ram,0x000172f6) */
/* WARNING: Removing unreachable block (ram,0x000172fe) */
/* WARNING: Removing unreachable block (ram,0x00017308) */
/* WARNING: Removing unreachable block (ram,0x0001730a) */
/* WARNING: Removing unreachable block (ram,0x00017192) */
/* WARNING: Removing unreachable block (ram,0x000171d6) */
/* WARNING: Removing unreachable block (ram,0x000173da) */
/* WARNING: Removing unreachable block (ram,0x0001741c) */
/* WARNING: Removing unreachable block (ram,0x0001741e) */
/* WARNING: Removing unreachable block (ram,0x00017428) */
/* WARNING: Removing unreachable block (ram,0x00017434) */
/* WARNING: Removing unreachable block (ram,0x00017438) */
/* WARNING: Removing unreachable block (ram,0x00017444) */
/* WARNING: Removing unreachable block (ram,0x00017454) */
/* WARNING: Removing unreachable block (ram,0x0001745c) */
/* WARNING: Removing unreachable block (ram,0x00017468) */
/* WARNING: Removing unreachable block (ram,0x00017470) */
/* WARNING: Removing unreachable block (ram,0x00017482) */
/* WARNING: Removing unreachable block (ram,0x00017488) */
/* WARNING: Removing unreachable block (ram,0x0001749a) */
/* WARNING: Removing unreachable block (ram,0x000174aa) */
/* WARNING: Removing unreachable block (ram,0x000174b2) */
/* WARNING: Removing unreachable block (ram,0x000174ba) */
/* WARNING: Removing unreachable block (ram,0x000174c2) */
/* WARNING: Removing unreachable block (ram,0x000174ea) */
/* WARNING: Removing unreachable block (ram,0x000174f4) */
/* WARNING: Removing unreachable block (ram,0x000174f8) */
/* WARNING: Removing unreachable block (ram,0x00017230) */
/* WARNING: Removing unreachable block (ram,0x00017252) */

void gilius_no_vermelho_estado_03(void)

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
      FUN_00017726();
      return;
    }
code_r0x00017726:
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
    FUN_000171a8();
    return;
  }
code_r0x000171a8:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar4 = false;
  sub_17128();
  if (!bVar4) goto LAB_0001751a;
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
      ppuVar3 = &PTR_DAT_0001791a;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_00017964;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_00017726();
      return;
    }
    cVar1 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar1;
    if (cVar1 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00017726();
        return;
      }
      goto code_r0x00017726;
    }
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000179ae;
    bVar4 = false;
    sub_17128();
    if (!bVar4) goto LAB_0001751a;
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (sVar2 == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00017726();
        return;
      }
      if (sVar2 == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00017726();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001791a;
      FUN_000171a8();
      return;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00017900;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    sVar2 = 0;
    bVar4 = false;
    sub_17128();
    if (bVar4) {
      FUN_00017726();
      return;
    }
LAB_0001751a:
    while( true ) {
      magia_em_curso = 3;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000178b6;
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
          FUN_00017726();
          return;
        }
        goto code_r0x00017726;
      }
      bVar4 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
      if (bVar4) goto code_r0x00017726;
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
      sub_17128();
      if (bVar4) {
        if (sVar2 == 0) {
          FUN_00017726();
          return;
        }
        goto code_r0x000171a8;
      }
    }
  } while( true );
}

/* $17412 */
/* WARNING: Removing unreachable block (ram,0x0001756e) */
/* WARNING: Removing unreachable block (ram,0x000172f6) */
/* WARNING: Removing unreachable block (ram,0x000172fe) */
/* WARNING: Removing unreachable block (ram,0x00017308) */
/* WARNING: Removing unreachable block (ram,0x0001730a) */
/* WARNING: Removing unreachable block (ram,0x00017192) */
/* WARNING: Removing unreachable block (ram,0x00017360) */
/* WARNING: Removing unreachable block (ram,0x00017390) */
/* WARNING: Removing unreachable block (ram,0x00017396) */
/* WARNING: Removing unreachable block (ram,0x000173a0) */
/* WARNING: Removing unreachable block (ram,0x000173ae) */
/* WARNING: Removing unreachable block (ram,0x000173ba) */
/* WARNING: Removing unreachable block (ram,0x000173ca) */
/* WARNING: Removing unreachable block (ram,0x00017230) */
/* WARNING: Removing unreachable block (ram,0x00017252) */
/* WARNING: Removing unreachable block (ram,0x00017340) */
/* WARNING: Removing unreachable block (ram,0x000171a8) */
/* WARNING: Removing unreachable block (ram,0x000171c0) */
/* WARNING: Removing unreachable block (ram,0x000171c8) */
/* WARNING: Removing unreachable block (ram,0x000174f8) */
/* WARNING: Removing unreachable block (ram,0x000171d0) */
/* WARNING: Removing unreachable block (ram,0x000171d6) */
/* WARNING: Removing unreachable block (ram,0x000173da) */
/* WARNING: Removing unreachable block (ram,0x000171e0) */
/* WARNING: Removing unreachable block (ram,0x000171f0) */
/* WARNING: Removing unreachable block (ram,0x000171f8) */
/* WARNING: Removing unreachable block (ram,0x0001720a) */
/* WARNING: Removing unreachable block (ram,0x00017212) */
/* WARNING: Removing unreachable block (ram,0x000172be) */
/* WARNING: Removing unreachable block (ram,0x000172e8) */
/* WARNING: Removing unreachable block (ram,0x0001731e) */
/* WARNING: Removing unreachable block (ram,0x0001732e) */
/* WARNING: Removing unreachable block (ram,0x00017334) */
/* WARNING: Removing unreachable block (ram,0x00017350) */
/* WARNING: Removing unreachable block (ram,0x0001721a) */
/* WARNING: Removing unreachable block (ram,0x0001725e) */
/* WARNING: Removing unreachable block (ram,0x00017228) */
/* WARNING: Removing unreachable block (ram,0x0001729c) */
/* WARNING: Removing unreachable block (ram,0x000172a6) */
/* WARNING: Removing unreachable block (ram,0x000172b2) */
/* WARNING: Removing unreachable block (ram,0x000172b6) */

void gilius_no_vermelho_estado_04(void)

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
          FUN_00017726();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00017726();
          return;
        }
        do {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_00017900;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_17128();
          if (bVar3) {
            FUN_00017726();
            return;
          }
          while( true ) {
            magia_em_curso = 3;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000178b6;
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
                FUN_00017726();
                return;
              }
              goto code_r0x00017726;
            }
            bVar3 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar3) goto code_r0x00017726;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
            sub_17128();
            if (bVar3) {
              FUN_00017726();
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
        FUN_00017726();
        return;
      }
    }
  }
code_r0x00017726:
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

/* $174F8 */
void gilius_no_vermelho_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0001750e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_017510_00017852 + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $17510 */
/* WARNING: Removing unreachable block (ram,0x00017192) */

void gilius_no_vermelho_golpe_0(void)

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
  ppuVar4 = (undefined **)0x179f8;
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
        FUN_00017726();
        return;
      }
code_r0x00017726:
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
    if (bVar5) goto code_r0x00017726;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_0001714e:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00017900;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_17128();
      if (bVar5) {
        FUN_00017726();
        return;
      }
    }
    else {
      sub_17128();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
gilius_no_vermelho_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0001750e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_017510_00017852 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_000173da:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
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
                  FUN_00017726();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00017726();
                  return;
                }
                goto FUN_0001714e;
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
                FUN_00017726();
                return;
              }
            }
          }
          goto code_r0x00017726;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00017726();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_17128();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto gilius_no_vermelho_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_000173da;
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
              ppuVar4 = &PTR_DAT_0001791a;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00017964;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00017726();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_0001714e;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00017726();
              return;
            }
            goto code_r0x00017726;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000179ae;
          bVar5 = false;
          sub_17128();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_000173d2();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00017726();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00017726();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001791a;
              FUN_000171a8();
              return;
            }
            goto FUN_0001714e;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a72;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00017726();
              return;
            }
            goto code_r0x00017726;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_000171a8();
            return;
          }
        }
      }
    }
    magia_em_curso = 3;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    ppuVar4 = &PTR_DAT_000178b6;
  } while( true );
}

/* $17542 */
/* WARNING: Removing unreachable block (ram,0x00017192) */

void gilius_no_vermelho_estado_20(void)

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
        FUN_00017726();
        return;
      }
code_r0x00017726:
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
    if (bVar5) goto code_r0x00017726;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_0001714e:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00017900;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_17128();
      if (bVar5) {
        FUN_00017726();
        return;
      }
    }
    else {
      sub_17128();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
gilius_no_vermelho_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x0001750e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_017510_00017852 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_000173da:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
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
                  FUN_00017726();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a8c;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00017726();
                  return;
                }
                goto FUN_0001714e;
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
                FUN_00017726();
                return;
              }
            }
          }
          goto code_r0x00017726;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00017726();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_17128();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto gilius_no_vermelho_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_000173da;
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
              ppuVar4 = &PTR_DAT_0001791a;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00017964;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00017726();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_0001714e;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00017726();
              return;
            }
            goto code_r0x00017726;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000179ae;
          bVar5 = false;
          sub_17128();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_000173d2();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00017726();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00017726();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001791a;
              FUN_000171a8();
              return;
            }
            goto FUN_0001714e;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017a72;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00017726();
              return;
            }
            goto code_r0x00017726;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_000171a8();
            return;
          }
        }
      }
    }
    magia_em_curso = 3;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000178b6;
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

/* $175C6 */
void gilius_no_vermelho_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_0001714e();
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

/* $175D6 */
void sub_175D6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00017b3a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $175EC */
void gilius_no_vermelho_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $17600 */
void sub_17600(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00017ae6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $17644 */
void gilius_no_vermelho_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001714e();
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

/* $1765E */
void sub_1765E(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_00017b74;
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
  *(undefined **)(obj + SCRIPT) = &DAT_00017b74;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $1769C */
void gilius_no_vermelho_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001714e();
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

/* $176B6 */
void sub_176B6(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_00017b74;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $176F6 */
void gilius_no_vermelho_estado_19(void)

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
