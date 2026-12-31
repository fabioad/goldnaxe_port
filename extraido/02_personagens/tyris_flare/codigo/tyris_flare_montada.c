/*
 * Golden Axe (Sega System 16B) - Tyris Flare montada: tres montarias
 * Pseudo-C do Ghidra 12.1.3, ROM $12134 a $14459. Serve para leitura: nao compila.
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

/* $1213E */
void sub_1213E(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = sub_12190;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x23;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_126BE();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $12190 */
/* WARNING: Control flow encountered bad instruction data */

void sub_12190(void)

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
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x02')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_0126d4_000128ee + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_1279E();
  }
  bVar5 = *(byte *)(iVar8 + 0x1e);
  bVar6 = bVar5 & ~*(byte *)(iVar8 + 0x20);
  uVar2 = (ushort)obj[ESTADO] * 2;
  bVar9 = CARRY2(uVar2,uVar2);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while (sub_12214(), bVar9) {
      if ((bVar6 & 2) != 0) goto tyris_na_cauda_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_0001280e();
          return;
        }
code_r0x000122be:
        while( true ) {
          obj[ESTADO] = 1;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          bVar9 = false;
tyris_na_cauda_estado_01:
          sub_12214();
          if (!bVar9) goto LAB_0001223a;
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto tyris_na_cauda_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_000124f0;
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
              ppuVar7 = &PTR_DAT_00012a02;
              if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                ppuVar7 = &PTR_DAT_00012a96;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar7;
              FUN_0001280e();
              return;
            }
            bVar5 = obj[0x25] - 1;
            obj[0x25] = bVar5;
            if (bVar5 == 0) goto code_r0x00012264;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
              FUN_0001280e();
              return;
            }
            goto code_r0x0001280e;
          }
          obj[ESTADO] = 2;
          obj[VEL_Z] = 0;
          obj[0x47] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012b2a;
          bVar9 = false;
tyris_na_cauda_estado_02:
          sub_12214();
          if (!bVar9) goto LAB_0001223a;
          if ((bVar6 & 2) == 0) break;
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00012bee;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
tyris_na_cauda_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_0001280e();
              return;
            }
            goto code_r0x0001280e;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_000122be();
            return;
          }
        }
        if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
          uVar4 = 0x100;
          if (*(short *)(obj + VEL_X) < 0) {
            uVar4 = 0xff00;
          }
          *(undefined2 *)(obj + VEL_X) = uVar4;
          FUN_000124e8();
          return;
        }
        if ((obj[COLISAO] & 0xc0) == 0) {
          obj[ACEL_X] = 0;
          obj[0x43] = 0x80;
          if ((bVar5 & 0xf0) == 0x80) {
            obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
            obj[ALVO_VEL_X] = 0xfc;
            obj[0x45] = 0;
            FUN_0001280e();
            return;
          }
          if ((bVar5 & 0xf0) != 0x40) {
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012a02;
            FUN_000122be();
            return;
          }
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          FUN_0001280e();
          return;
        }
      }
      else {
LAB_000124f0:
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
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
tyris_na_cauda_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x0001280e;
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
              FUN_0001280e();
              return;
            }
          }
          goto code_r0x0001280e;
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
            FUN_0001280e();
            return;
          }
          goto code_r0x0001280e;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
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
          FUN_0001280e();
          return;
        }
      }
code_r0x00012264:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000129e8;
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
    goto LAB_0001223a;
  case 1:
    goto tyris_na_cauda_estado_01;
  case 2:
    goto tyris_na_cauda_estado_02;
  case 3:
    goto tyris_na_cauda_estado_03;
  case 4:
  case 5:
    goto tyris_na_cauda_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00012264();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00012264();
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
        FUN_0001280e();
        return;
      }
      break;
    }
    bVar9 = obj[DURACAO_DO_PASSO] < 2;
    if (bVar9) break;
    if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00012264;
    sub_12214();
    if (bVar9) {
      if ((bVar6 & 2) == 0) {
        if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_000124f0;
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 != 0) goto code_r0x000122be;
        FUN_0001280e();
        return;
      }
      goto tyris_na_cauda_estado_29;
    }
LAB_0001223a:
    magia_em_curso = '\x02';
    ram_ECA1 = ram_ED09;
    obj[ESTADO] = 0x1f;
    ppuVar7 = &PTR_DAT_0001299e;
LAB_00012630:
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
tyris_na_cauda_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00012624. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_012626_0001293a + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_00012264();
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
    ppuVar7 = (undefined **)0x12b74;
    goto LAB_00012630;
  }
code_r0x0001280e:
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

/* $12214 */
void sub_12214(void)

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

/* $12254 */
void tyris_na_cauda_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_00012264();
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

/* $12292 */
void tyris_na_cauda_estado_00(void)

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
    sub_12214();
    if (!(bool)in_CF) {
LAB_0001223a:
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001299e;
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
tyris_na_cauda_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00012624. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_012626_0001293a + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0001280e();
        return;
      }
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        bVar5 = false;
        sub_12214();
        if (!bVar5) goto LAB_0001223a;
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto tyris_na_cauda_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_000124f0;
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
            ppuVar4 = &PTR_DAT_00012a02;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar4 = &PTR_DAT_00012a96;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar4;
            FUN_0001280e();
            return;
          }
          cVar2 = *(char *)(obj + 0x25) + -1;
          *(char *)(obj + 0x25) = cVar2;
          if (cVar2 == '\0') goto FUN_00012264;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0001280e();
            return;
          }
          goto code_r0x0001280e;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012b2a;
        bVar5 = false;
        sub_12214();
        if (!bVar5) goto LAB_0001223a;
        if ((unaff_D7 & 2) == 0) break;
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00012bee;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0001280e();
            return;
          }
          goto code_r0x0001280e;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_000122be();
          return;
        }
      }
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar3 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar3 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar3;
        FUN_000124e8();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (unaff_D6w == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0001280e();
          return;
        }
        if (unaff_D6w != 0x40) {
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012a02;
          FUN_000122be();
          return;
        }
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_0001280e();
        return;
      }
    }
    else {
LAB_000124f0:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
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
code_r0x0001280e:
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
            FUN_0001280e();
            return;
          }
        }
        goto code_r0x0001280e;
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
          FUN_0001280e();
          return;
        }
        goto code_r0x0001280e;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0001280e();
        return;
      }
    }
FUN_00012264:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_000129e8;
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

/* $122CE */
/* WARNING: Removing unreachable block (ram,0x000122a8) */

void tyris_na_cauda_estado_01(void)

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
    sub_12214();
    if (!(bool)in_CF) {
LAB_0001223a:
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001299e;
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
                    /* WARNING: Could not recover jumptable at 0x00012624. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_012626_0001293a + (int)(short)(unaff_D3w * 4)))();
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
          ppuVar3 = &PTR_DAT_00012a02;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar3 = &PTR_DAT_00012a96;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar3;
          FUN_0001280e();
          return;
        }
        cVar1 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar1;
        if (cVar1 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0001280e();
            return;
          }
          goto code_r0x0001280e;
        }
      }
      else {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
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
code_r0x0001280e:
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
              FUN_0001280e();
              return;
            }
          }
          goto code_r0x0001280e;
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
            FUN_0001280e();
            return;
          }
          goto code_r0x0001280e;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0001280e();
          return;
        }
      }
FUN_00012264:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000129e8;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_12214();
      if (bVar4) {
        FUN_0001280e();
        return;
      }
      goto LAB_0001223a;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012b2a;
    bVar4 = false;
    sub_12214();
    if (!bVar4) goto LAB_0001223a;
    if ((unaff_D7 & 2) == 0) {
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
        uVar2 = 0x100;
        if (*(short *)(obj + VEL_X) < 0) {
          uVar2 = 0xff00;
        }
        *(undefined2 *)(obj + VEL_X) = uVar2;
        FUN_000124e8();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0001280e();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_0001280e();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012a02;
        FUN_000122be();
        return;
      }
      goto FUN_00012264;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00012bee;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_0001280e();
        return;
      }
      goto code_r0x0001280e;
    }
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_000122be();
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

/* $123F6 */
/* WARNING: Removing unreachable block (ram,0x000122a8) */
/* WARNING: Removing unreachable block (ram,0x00012374) */
/* WARNING: Removing unreachable block (ram,0x0001238a) */
/* WARNING: Removing unreachable block (ram,0x000123b2) */
/* WARNING: Removing unreachable block (ram,0x000122ec) */
/* WARNING: Removing unreachable block (ram,0x000124f0) */
/* WARNING: Removing unreachable block (ram,0x00012532) */
/* WARNING: Removing unreachable block (ram,0x00012534) */
/* WARNING: Removing unreachable block (ram,0x0001253e) */
/* WARNING: Removing unreachable block (ram,0x0001254a) */
/* WARNING: Removing unreachable block (ram,0x0001254e) */
/* WARNING: Removing unreachable block (ram,0x0001255a) */
/* WARNING: Removing unreachable block (ram,0x0001256a) */
/* WARNING: Removing unreachable block (ram,0x00012572) */
/* WARNING: Removing unreachable block (ram,0x0001257e) */
/* WARNING: Removing unreachable block (ram,0x00012586) */
/* WARNING: Removing unreachable block (ram,0x00012598) */
/* WARNING: Removing unreachable block (ram,0x0001259e) */
/* WARNING: Removing unreachable block (ram,0x000125b0) */
/* WARNING: Removing unreachable block (ram,0x000125d0) */
/* WARNING: Removing unreachable block (ram,0x000125d8) */
/* WARNING: Removing unreachable block (ram,0x00012600) */
/* WARNING: Removing unreachable block (ram,0x0001260a) */
/* WARNING: Removing unreachable block (ram,0x000125c0) */
/* WARNING: Removing unreachable block (ram,0x000125c8) */
/* WARNING: Removing unreachable block (ram,0x00012306) */
/* WARNING: Removing unreachable block (ram,0x0001230e) */
/* WARNING: Removing unreachable block (ram,0x00012320) */
/* WARNING: Removing unreachable block (ram,0x00012328) */
/* WARNING: Removing unreachable block (ram,0x0001260e) */
/* WARNING: Removing unreachable block (ram,0x00012346) */

void tyris_na_cauda_estado_02(void)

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
    sub_12214();
    if (!(bool)in_CF) {
LAB_0001223a:
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001299e;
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
        FUN_000124e8();
        return;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if ((unaff_D6w & 0xf0) == 0x80) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
          FUN_0001280e();
          return;
        }
        if ((unaff_D6w & 0xf0) == 0x40) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          FUN_0001280e();
          return;
        }
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012a02;
        FUN_000122be();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000129e8;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar4 = false;
      sub_12214();
      if (bVar4) {
        FUN_0001280e();
        return;
      }
      goto LAB_0001223a;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00012bee;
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
      FUN_0001280e();
      return;
    }
    unaff_D6w = 0x80;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
      FUN_000122be();
      return;
    }
    unaff_D7 = 0;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    bVar4 = false;
    sub_12214();
    if (!bVar4) goto LAB_0001223a;
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar3 = &PTR_DAT_00012a02;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_00012a96;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_0001280e();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012b2a;
    in_CF = 0;
  } while( true );
}

/* $1249E */
/* WARNING: Removing unreachable block (ram,0x00012476) */
/* WARNING: Removing unreachable block (ram,0x0001240c) */
/* WARNING: Removing unreachable block (ram,0x00012414) */
/* WARNING: Removing unreachable block (ram,0x0001241e) */
/* WARNING: Removing unreachable block (ram,0x00012420) */
/* WARNING: Removing unreachable block (ram,0x000122a8) */
/* WARNING: Removing unreachable block (ram,0x00012444) */
/* WARNING: Removing unreachable block (ram,0x0001244a) */
/* WARNING: Removing unreachable block (ram,0x00012306) */
/* WARNING: Removing unreachable block (ram,0x0001230e) */
/* WARNING: Removing unreachable block (ram,0x00012320) */
/* WARNING: Removing unreachable block (ram,0x00012328) */
/* WARNING: Removing unreachable block (ram,0x000125c0) */
/* WARNING: Removing unreachable block (ram,0x000122ec) */
/* WARNING: Removing unreachable block (ram,0x000124f0) */
/* WARNING: Removing unreachable block (ram,0x00012532) */
/* WARNING: Removing unreachable block (ram,0x00012534) */
/* WARNING: Removing unreachable block (ram,0x0001253e) */
/* WARNING: Removing unreachable block (ram,0x0001254a) */
/* WARNING: Removing unreachable block (ram,0x0001254e) */
/* WARNING: Removing unreachable block (ram,0x0001255a) */
/* WARNING: Removing unreachable block (ram,0x0001256a) */
/* WARNING: Removing unreachable block (ram,0x00012572) */
/* WARNING: Removing unreachable block (ram,0x0001257e) */
/* WARNING: Removing unreachable block (ram,0x00012586) */
/* WARNING: Removing unreachable block (ram,0x00012598) */
/* WARNING: Removing unreachable block (ram,0x0001259e) */
/* WARNING: Removing unreachable block (ram,0x000125b0) */
/* WARNING: Removing unreachable block (ram,0x000125c8) */
/* WARNING: Removing unreachable block (ram,0x000125d0) */
/* WARNING: Removing unreachable block (ram,0x000125d8) */
/* WARNING: Removing unreachable block (ram,0x00012600) */
/* WARNING: Removing unreachable block (ram,0x0001260a) */
/* WARNING: Removing unreachable block (ram,0x000123b2) */
/* WARNING: Removing unreachable block (ram,0x00012374) */
/* WARNING: Removing unreachable block (ram,0x0001238a) */
/* WARNING: Removing unreachable block (ram,0x0001260e) */
/* WARNING: Removing unreachable block (ram,0x00012456) */
/* WARNING: Removing unreachable block (ram,0x00012346) */

void tyris_na_cauda_estado_03(void)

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
    FUN_0001280e();
    return;
  }
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_000122be();
    return;
  }
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar3 = false;
  sub_12214();
  if (bVar3) {
    if (*(char *)(a5 + 0x2d) == '\0') {
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      *(undefined1 *)(obj + 0x25) = 0x3c;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x10;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe80;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      ppuVar2 = &PTR_DAT_00012a02;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar2 = &PTR_DAT_00012a96;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar2;
      FUN_0001280e();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012b2a;
    bVar3 = false;
    sub_12214();
    if (bVar3) {
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_0001280e();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000129e8;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      bVar3 = false;
      sub_12214();
      if (bVar3) {
        FUN_0001280e();
        return;
      }
    }
  }
  magia_em_curso = 2;
  ram_ECA1 = ram_ED09;
  *(undefined1 *)(obj + ESTADO) = 0x1f;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001299e;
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

/* $12528 */
/* WARNING: Removing unreachable block (ram,0x000122be) */
/* WARNING: Removing unreachable block (ram,0x000122d6) */
/* WARNING: Removing unreachable block (ram,0x000122de) */
/* WARNING: Removing unreachable block (ram,0x0001260e) */
/* WARNING: Removing unreachable block (ram,0x000122e6) */
/* WARNING: Removing unreachable block (ram,0x000122ec) */
/* WARNING: Removing unreachable block (ram,0x000122f6) */
/* WARNING: Removing unreachable block (ram,0x00012330) */
/* WARNING: Removing unreachable block (ram,0x00012374) */
/* WARNING: Removing unreachable block (ram,0x0001238a) */
/* WARNING: Removing unreachable block (ram,0x0001233e) */
/* WARNING: Removing unreachable block (ram,0x00012396) */
/* WARNING: Removing unreachable block (ram,0x00012346) */
/* WARNING: Removing unreachable block (ram,0x00012368) */
/* WARNING: Removing unreachable block (ram,0x000123a6) */
/* WARNING: Removing unreachable block (ram,0x000123b2) */
/* WARNING: Removing unreachable block (ram,0x000123bc) */
/* WARNING: Removing unreachable block (ram,0x000123c8) */
/* WARNING: Removing unreachable block (ram,0x000123cc) */
/* WARNING: Removing unreachable block (ram,0x00012306) */
/* WARNING: Removing unreachable block (ram,0x0001230e) */
/* WARNING: Removing unreachable block (ram,0x00012320) */
/* WARNING: Removing unreachable block (ram,0x00012328) */
/* WARNING: Removing unreachable block (ram,0x000123d4) */
/* WARNING: Removing unreachable block (ram,0x000123fe) */
/* WARNING: Removing unreachable block (ram,0x00012406) */
/* WARNING: Removing unreachable block (ram,0x0001240c) */
/* WARNING: Removing unreachable block (ram,0x00012414) */
/* WARNING: Removing unreachable block (ram,0x0001241e) */
/* WARNING: Removing unreachable block (ram,0x00012420) */
/* WARNING: Removing unreachable block (ram,0x00012428) */
/* WARNING: Removing unreachable block (ram,0x00012434) */
/* WARNING: Removing unreachable block (ram,0x00012466) */
/* WARNING: Removing unreachable block (ram,0x00012444) */
/* WARNING: Removing unreachable block (ram,0x0001244a) */
/* WARNING: Removing unreachable block (ram,0x00012456) */
/* WARNING: Removing unreachable block (ram,0x00012476) */
/* WARNING: Removing unreachable block (ram,0x000124a6) */
/* WARNING: Removing unreachable block (ram,0x000124ac) */
/* WARNING: Removing unreachable block (ram,0x000124c4) */
/* WARNING: Removing unreachable block (ram,0x000124b6) */
/* WARNING: Removing unreachable block (ram,0x000124d0) */
/* WARNING: Removing unreachable block (ram,0x000124e0) */
/* WARNING: Removing unreachable block (ram,0x000122a8) */
/* WARNING: Removing unreachable block (ram,0x000124f0) */

void tyris_na_cauda_estado_04(void)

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
          FUN_0001280e();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_000129e8;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_12214();
          if (bVar3) {
            FUN_0001280e();
            return;
          }
          magia_em_curso = 2;
          ram_ECA1 = ram_ED09;
          *(undefined1 *)(obj + ESTADO) = 0x1f;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001299e;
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
        FUN_0001280e();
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
        FUN_0001280e();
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

/* $1260E */
void tyris_na_cauda_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00012624. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_012626_0001293a + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $12626 */
void tyris_na_cauda_golpe_0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  *(undefined4 *)(obj + SCRIPT) = 0x12b74;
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

/* $12660 */
/* WARNING: Removing unreachable block (ram,0x000122a8) */

void tyris_na_cauda_estado_20(void)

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
      FUN_0001280e();
      return;
    }
code_r0x0001280e:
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
  if (bVar5) goto code_r0x0001280e;
  if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
    sub_12214();
    if (!bVar5) goto LAB_0001223a;
    if ((unaff_D7 & 2) != 0) {
tyris_na_cauda_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00012624. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_012626_0001293a + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_0001280e();
        return;
      }
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        bVar5 = false;
        sub_12214();
        if (!bVar5) break;
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto tyris_na_cauda_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_000124f0;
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
            ppuVar4 = &PTR_DAT_00012a02;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
              ppuVar4 = &PTR_DAT_00012a96;
            }
            *(undefined ***)(obj + SCRIPT) = ppuVar4;
            FUN_0001280e();
            return;
          }
          cVar2 = *(char *)(obj + 0x25) + -1;
          *(char *)(obj + 0x25) = cVar2;
          if (cVar2 == '\0') goto FUN_00012264;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_0001280e();
            return;
          }
          goto code_r0x0001280e;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012b2a;
        bVar5 = false;
        sub_12214();
        if (!bVar5) break;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_000124e8();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_0001280e();
              return;
            }
            if (unaff_D6w == 0x40) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              FUN_0001280e();
              return;
            }
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012a02;
            FUN_000122be();
            return;
          }
          goto FUN_00012264;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00012bee;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_0001280e();
            return;
          }
          goto code_r0x0001280e;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_000122be();
          return;
        }
      }
      goto LAB_0001223a;
    }
LAB_000124f0:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001280e;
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
          FUN_0001280e();
          return;
        }
      }
      goto code_r0x0001280e;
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
        FUN_0001280e();
        return;
      }
      goto code_r0x0001280e;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012c18;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0001280e();
      return;
    }
  }
FUN_00012264:
  *(undefined1 *)(obj + ESTADO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000129e8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  bVar5 = false;
  sub_12214();
  if (bVar5) {
    FUN_0001280e();
    return;
  }
LAB_0001223a:
  magia_em_curso = 2;
  ram_ECA1 = ram_ED09;
  *(undefined1 *)(obj + ESTADO) = 0x1f;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001299e;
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

/* $126BE */
void sub_126BE(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012d2c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $126D4 */
void tyris_na_cauda_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $126E8 */
void sub_126E8(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012cc2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $1272C */
void tyris_na_cauda_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00012264();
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

/* $12746 */
void sub_12746(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012d76;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012d76;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $12784 */
void tyris_na_cauda_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00012264();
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

/* $1279E */
void sub_1279E(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00012d76;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $127DE */
void tyris_na_cauda_estado_19(void)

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

/* $12D8A */
void sub_12D8A(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = sub_12DDC;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x43;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_13304();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $12DDC */
/* WARNING: Control flow encountered bad instruction data */

void sub_12DDC(void)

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
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x02')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_01331a_00013534 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_133E4();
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
      sub_12E60();
      if (!bVar9) goto LAB_00012e86;
      if ((bVar6 & 2) != 0) goto tyris_no_azul_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_00013454();
          return;
        }
        do {
          while( true ) {
            obj[ESTADO] = 1;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            bVar9 = false;
tyris_no_azul_estado_01:
            sub_12E60();
            if (bVar9) break;
LAB_00012e86:
            do {
              magia_em_curso = '\x02';
              ram_ECA1 = ram_ED09;
              obj[ESTADO] = 0x1f;
              ppuVar7 = &PTR_DAT_000135e4;
LAB_0001327c:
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
tyris_no_azul_estado_20:
              if (obj[PASSO_DO_SCRIPT] != 0) {
                if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
                  sub_2EC90();
                  FUN_00013454();
                  return;
                }
                goto code_r0x00013454;
              }
              bVar9 = obj[DURACAO_DO_PASSO] < 2;
              if (bVar9) goto code_r0x00013454;
              if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00012eb0;
              sub_12E60();
            } while (!bVar9);
            if ((bVar6 & 2) != 0) goto tyris_no_azul_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_0001313c;
            bVar1 = bVar5 & 0xf0;
            bVar5 = bVar5 & 0xf0;
            if (bVar1 == 0) {
              FUN_00013454();
              return;
            }
          }
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto tyris_no_azul_estado_29;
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
                ppuVar7 = &PTR_DAT_00013648;
                if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                  ppuVar7 = &PTR_DAT_00013692;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar7;
                FUN_00013454();
                return;
              }
              bVar5 = obj[0x25] - 1;
              obj[0x25] = bVar5;
              if (bVar5 == 0) goto code_r0x00012eb0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
                FUN_00013454();
                return;
              }
              goto code_r0x00013454;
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
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000136dc;
          bVar9 = false;
tyris_no_azul_estado_02:
          sub_12E60();
          if (!bVar9) goto LAB_00012e86;
          if ((bVar6 & 2) == 0) {
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
              uVar4 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar4 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              FUN_00013134();
              return;
            }
            if ((obj[COLISAO] & 0xc0) == 0) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x80;
              if ((bVar5 & 0xf0) == 0x80) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                obj[ALVO_VEL_X] = 0xfc;
                obj[0x45] = 0;
                FUN_00013454();
                return;
              }
              if ((bVar5 & 0xf0) != 0x40) {
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013648;
                FUN_00012f0a();
                return;
              }
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              obj[ALVO_VEL_X] = 4;
              obj[0x45] = 0;
              FUN_00013454();
              return;
            }
            goto code_r0x00012eb0;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137a0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
tyris_no_azul_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_00013454();
              return;
            }
            goto code_r0x00013454;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_00012f0a();
            return;
          }
        } while( true );
      }
LAB_0001313c:
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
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
tyris_no_azul_estado_04:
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
            FUN_00013454();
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
          FUN_00013454();
          return;
        }
        break;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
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
        FUN_00013454();
        return;
      }
code_r0x00012eb0:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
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
    goto tyris_no_azul_estado_01;
  case 2:
    goto tyris_no_azul_estado_02;
  case 3:
    goto tyris_no_azul_estado_03;
  case 4:
  case 5:
    goto tyris_no_azul_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00012eb0();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00012eb0();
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
    goto tyris_no_azul_estado_20;
  case 0x1d:
  case 0x1e:
tyris_no_azul_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013270. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_013272_00013580 + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_00012eb0();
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
    ppuVar7 = (undefined **)0x13726;
    goto LAB_0001327c;
  }
code_r0x00013454:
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

/* $12E60 */
void sub_12E60(void)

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

/* $12EA0 */
void tyris_no_azul_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_00012eb0();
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

/* $12EDE */
void tyris_no_azul_estado_00(void)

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
    sub_12E60();
    if (!(bool)in_CF) goto LAB_00012e86;
    if ((unaff_D7 & 2) != 0) {
tyris_no_azul_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013270. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_013272_00013580 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00013454();
        return;
      }
      do {
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_12E60();
          if (bVar5) break;
LAB_00012e86:
          do {
            magia_em_curso = 2;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000135e4;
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
                FUN_00013454();
                return;
              }
              goto code_r0x00013454;
            }
            bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar5) goto code_r0x00013454;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00012eb0;
            sub_12E60();
          } while (!bVar5);
          if ((unaff_D7 & 2) != 0) goto tyris_no_azul_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_0001313c;
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00013454();
            return;
          }
        }
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto tyris_no_azul_estado_29;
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
              ppuVar4 = &PTR_DAT_00013648;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00013692;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00013454();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00012eb0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00013454();
              return;
            }
            goto code_r0x00013454;
          }
          break;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000136dc;
        bVar5 = false;
        sub_12E60();
        if (!bVar5) goto LAB_00012e86;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_00013134();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_00013454();
              return;
            }
            if (unaff_D6w != 0x40) {
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013648;
              FUN_00012f0a();
              return;
            }
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            FUN_00013454();
            return;
          }
          goto FUN_00012eb0;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137a0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_00013454();
            return;
          }
          goto code_r0x00013454;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_00012f0a();
          return;
        }
      } while( true );
    }
LAB_0001313c:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00013454;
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
          FUN_00013454();
          return;
        }
      }
      goto code_r0x00013454;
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
        FUN_00013454();
        return;
      }
code_r0x00013454:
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
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00013454();
      return;
    }
FUN_00012eb0:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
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

/* $12F1A */
/* WARNING: Removing unreachable block (ram,0x00012ef4) */

void tyris_no_azul_estado_01(void)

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
  
code_r0x00012f1a:
  sub_12E60();
  if (!(bool)in_CF) goto LAB_00012e86;
  if (*(char *)(a5 + 0x2d) == '\0') {
    if ((unaff_D7 & 2) != 0) {
tyris_no_azul_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013270. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_013272_00013580 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_0001313c;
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
      ppuVar4 = &PTR_DAT_00013648;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar4 = &PTR_DAT_00013692;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      FUN_00013454();
      return;
    }
    cVar2 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar2;
    if (cVar2 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00013454();
        return;
      }
code_r0x00013454:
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
FUN_00012eb0:
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_12E60();
      if (bVar5) {
        FUN_00013454();
        return;
      }
LAB_00012e86:
      do {
        magia_em_curso = 2;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000135e4;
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
            FUN_00013454();
            return;
          }
          goto code_r0x00013454;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00013454;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00012eb0;
        sub_12E60();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto tyris_no_azul_estado_29;
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) goto LAB_000132da;
LAB_0001313c:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00013454;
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
            FUN_00013454();
            return;
          }
        }
        goto code_r0x00013454;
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
          FUN_00013454();
          return;
        }
        goto code_r0x00013454;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00013454();
        return;
      }
    } while( true );
  }
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000136dc;
  bVar5 = false;
  sub_12E60();
  if (!bVar5) goto LAB_00012e86;
  if ((unaff_D7 & 2) == 0) {
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_00013134();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00013454();
        return;
      }
      if ((unaff_D6w & 0xf0) == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00013454();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013648;
      FUN_00012f0a();
      return;
    }
    goto FUN_00012eb0;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137a0;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_00013454();
      return;
    }
    goto code_r0x00013454;
  }
  unaff_D6w = 0x80;
  unaff_D7 = 0;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_00012f0a();
    return;
  }
  goto code_r0x00012f0a;
LAB_000132da:
  uVar1 = unaff_D6w & 0xf0;
  unaff_D6w = unaff_D6w & 0xf0;
  if (uVar1 == 0) {
    FUN_00013454();
    return;
  }
code_r0x00012f0a:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  in_CF = 0;
  goto code_r0x00012f1a;
}

/* $13042 */
/* WARNING: Removing unreachable block (ram,0x00012ef4) */

void tyris_no_azul_estado_02(void)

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
    sub_12E60();
    if (!(bool)in_CF) goto LAB_00012e86;
    if ((unaff_D7 & 2) != 0) {
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137a0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) goto code_r0x00012f0a;
        FUN_00012f0a();
        return;
      }
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00013454();
        return;
      }
code_r0x00013454:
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
      FUN_00013134();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00013454();
        return;
      }
      if ((unaff_D6w & 0xf0) != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013648;
        FUN_00012f0a();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_00013454();
      return;
    }
FUN_00012eb0:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    bVar5 = false;
    sub_12E60();
    if (bVar5) {
      FUN_00013454();
      return;
    }
LAB_00012e86:
    do {
      do {
        magia_em_curso = 2;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000135e4;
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
            FUN_00013454();
            return;
          }
          goto code_r0x00013454;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00013454;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_00012eb0;
        sub_12E60();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto tyris_no_azul_estado_29;
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_0001313c;
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00013454();
        return;
      }
code_r0x00012f0a:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      bVar5 = false;
      sub_12E60();
    } while (!bVar5);
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7 & 2) != 0) {
tyris_no_azul_estado_29:
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013270. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_013272_00013580 + (int)(short)(unaff_D3w * 4)))();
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
          ppuVar4 = &PTR_DAT_00013648;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_00013692;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_00013454();
          return;
        }
        cVar2 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar2;
        if (cVar2 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_00013454();
            return;
          }
          goto code_r0x00013454;
        }
      }
      else {
LAB_0001313c:
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00013454;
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
              FUN_00013454();
              return;
            }
          }
          goto code_r0x00013454;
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
            FUN_00013454();
            return;
          }
          goto code_r0x00013454;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00013454();
          return;
        }
      }
      goto FUN_00012eb0;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000136dc;
    in_CF = 0;
  } while( true );
}

/* $130EA */
/* WARNING: Removing unreachable block (ram,0x000132d0) */
/* WARNING: Removing unreachable block (ram,0x000130c2) */
/* WARNING: Removing unreachable block (ram,0x00013058) */
/* WARNING: Removing unreachable block (ram,0x00013060) */
/* WARNING: Removing unreachable block (ram,0x0001306a) */
/* WARNING: Removing unreachable block (ram,0x0001306c) */
/* WARNING: Removing unreachable block (ram,0x00012ef4) */
/* WARNING: Removing unreachable block (ram,0x00012f38) */
/* WARNING: Removing unreachable block (ram,0x0001313c) */
/* WARNING: Removing unreachable block (ram,0x0001317e) */
/* WARNING: Removing unreachable block (ram,0x00013180) */
/* WARNING: Removing unreachable block (ram,0x0001318a) */
/* WARNING: Removing unreachable block (ram,0x00013196) */
/* WARNING: Removing unreachable block (ram,0x0001319a) */
/* WARNING: Removing unreachable block (ram,0x000131a6) */
/* WARNING: Removing unreachable block (ram,0x000131b6) */
/* WARNING: Removing unreachable block (ram,0x000131be) */
/* WARNING: Removing unreachable block (ram,0x000131ca) */
/* WARNING: Removing unreachable block (ram,0x000131d2) */
/* WARNING: Removing unreachable block (ram,0x000131e4) */
/* WARNING: Removing unreachable block (ram,0x000131ea) */
/* WARNING: Removing unreachable block (ram,0x000131fc) */
/* WARNING: Removing unreachable block (ram,0x0001320c) */
/* WARNING: Removing unreachable block (ram,0x00013214) */
/* WARNING: Removing unreachable block (ram,0x0001321c) */
/* WARNING: Removing unreachable block (ram,0x00013224) */
/* WARNING: Removing unreachable block (ram,0x0001324c) */
/* WARNING: Removing unreachable block (ram,0x00013256) */
/* WARNING: Removing unreachable block (ram,0x0001325a) */
/* WARNING: Removing unreachable block (ram,0x00012f92) */
/* WARNING: Removing unreachable block (ram,0x00012fb4) */

void tyris_no_azul_estado_03(void)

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
      FUN_00013454();
      return;
    }
code_r0x00013454:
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
    FUN_00012f0a();
    return;
  }
code_r0x00012f0a:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar4 = false;
  sub_12E60();
  if (!bVar4) goto LAB_00012e86;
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
      ppuVar3 = &PTR_DAT_00013648;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_00013692;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_00013454();
      return;
    }
    cVar1 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar1;
    if (cVar1 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00013454();
        return;
      }
      goto code_r0x00013454;
    }
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000136dc;
    bVar4 = false;
    sub_12E60();
    if (!bVar4) goto LAB_00012e86;
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (sVar2 == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00013454();
        return;
      }
      if (sVar2 == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00013454();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013648;
      FUN_00012f0a();
      return;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    sVar2 = 0;
    bVar4 = false;
    sub_12E60();
    if (bVar4) {
      FUN_00013454();
      return;
    }
LAB_00012e86:
    while( true ) {
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000135e4;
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
          FUN_00013454();
          return;
        }
        goto code_r0x00013454;
      }
      bVar4 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
      if (bVar4) goto code_r0x00013454;
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
      sub_12E60();
      if (bVar4) {
        if (sVar2 == 0) {
          FUN_00013454();
          return;
        }
        goto code_r0x00012f0a;
      }
    }
  } while( true );
}

/* $13174 */
/* WARNING: Removing unreachable block (ram,0x000132d0) */
/* WARNING: Removing unreachable block (ram,0x00013058) */
/* WARNING: Removing unreachable block (ram,0x00013060) */
/* WARNING: Removing unreachable block (ram,0x0001306a) */
/* WARNING: Removing unreachable block (ram,0x0001306c) */
/* WARNING: Removing unreachable block (ram,0x00012ef4) */
/* WARNING: Removing unreachable block (ram,0x000130c2) */
/* WARNING: Removing unreachable block (ram,0x000130f2) */
/* WARNING: Removing unreachable block (ram,0x000130f8) */
/* WARNING: Removing unreachable block (ram,0x00013102) */
/* WARNING: Removing unreachable block (ram,0x00013110) */
/* WARNING: Removing unreachable block (ram,0x0001311c) */
/* WARNING: Removing unreachable block (ram,0x0001312c) */
/* WARNING: Removing unreachable block (ram,0x00012f92) */
/* WARNING: Removing unreachable block (ram,0x00012fb4) */
/* WARNING: Removing unreachable block (ram,0x000130a2) */
/* WARNING: Removing unreachable block (ram,0x00012f0a) */
/* WARNING: Removing unreachable block (ram,0x00012f22) */
/* WARNING: Removing unreachable block (ram,0x00012f2a) */
/* WARNING: Removing unreachable block (ram,0x0001325a) */
/* WARNING: Removing unreachable block (ram,0x00012f32) */
/* WARNING: Removing unreachable block (ram,0x00012f38) */
/* WARNING: Removing unreachable block (ram,0x0001313c) */
/* WARNING: Removing unreachable block (ram,0x00012f42) */
/* WARNING: Removing unreachable block (ram,0x00012f52) */
/* WARNING: Removing unreachable block (ram,0x00012f5a) */
/* WARNING: Removing unreachable block (ram,0x00012f6c) */
/* WARNING: Removing unreachable block (ram,0x00012f74) */
/* WARNING: Removing unreachable block (ram,0x00013020) */
/* WARNING: Removing unreachable block (ram,0x0001304a) */
/* WARNING: Removing unreachable block (ram,0x00013080) */
/* WARNING: Removing unreachable block (ram,0x00013090) */
/* WARNING: Removing unreachable block (ram,0x00013096) */
/* WARNING: Removing unreachable block (ram,0x000130b2) */
/* WARNING: Removing unreachable block (ram,0x00012f7c) */
/* WARNING: Removing unreachable block (ram,0x00012fc0) */
/* WARNING: Removing unreachable block (ram,0x00012f8a) */
/* WARNING: Removing unreachable block (ram,0x00012ffe) */
/* WARNING: Removing unreachable block (ram,0x00013008) */
/* WARNING: Removing unreachable block (ram,0x00013014) */
/* WARNING: Removing unreachable block (ram,0x00013018) */

void tyris_no_azul_estado_04(void)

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
          FUN_00013454();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00013454();
          return;
        }
        do {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_12E60();
          if (bVar3) {
            FUN_00013454();
            return;
          }
          while( true ) {
            magia_em_curso = 2;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000135e4;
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
                FUN_00013454();
                return;
              }
              goto code_r0x00013454;
            }
            bVar3 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar3) goto code_r0x00013454;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
            sub_12E60();
            if (bVar3) {
              FUN_00013454();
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
        FUN_00013454();
        return;
      }
    }
  }
code_r0x00013454:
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

/* $1325A */
void tyris_no_azul_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013270. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_013272_00013580 + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $13272 */
/* WARNING: Removing unreachable block (ram,0x00012ef4) */

void tyris_no_azul_golpe_0(void)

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
  ppuVar4 = (undefined **)0x13726;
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
        FUN_00013454();
        return;
      }
code_r0x00013454:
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
    if (bVar5) goto code_r0x00013454;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_00012eb0:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_12E60();
      if (bVar5) {
        FUN_00013454();
        return;
      }
    }
    else {
      sub_12E60();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
tyris_no_azul_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013270. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_013272_00013580 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0001313c:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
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
                  FUN_00013454();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00013454();
                  return;
                }
                goto FUN_00012eb0;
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
                FUN_00013454();
                return;
              }
            }
          }
          goto code_r0x00013454;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00013454();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_12E60();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto tyris_no_azul_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_0001313c;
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
              ppuVar4 = &PTR_DAT_00013648;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00013692;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00013454();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00012eb0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00013454();
              return;
            }
            goto code_r0x00013454;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000136dc;
          bVar5 = false;
          sub_12E60();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_00013134();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00013454();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00013454();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013648;
              FUN_00012f0a();
              return;
            }
            goto FUN_00012eb0;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137a0;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00013454();
              return;
            }
            goto code_r0x00013454;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_00012f0a();
            return;
          }
        }
      }
    }
    magia_em_curso = 2;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    ppuVar4 = &PTR_DAT_000135e4;
  } while( true );
}

/* $132A4 */
/* WARNING: Removing unreachable block (ram,0x00012ef4) */

void tyris_no_azul_estado_20(void)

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
        FUN_00013454();
        return;
      }
code_r0x00013454:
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
    if (bVar5) goto code_r0x00013454;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_00012eb0:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0001362e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_12E60();
      if (bVar5) {
        FUN_00013454();
        return;
      }
    }
    else {
      sub_12E60();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
tyris_no_azul_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013270. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_013272_00013580 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_0001313c:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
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
                  FUN_00013454();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137ba;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00013454();
                  return;
                }
                goto FUN_00012eb0;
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
                FUN_00013454();
                return;
              }
            }
          }
          goto code_r0x00013454;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00013454();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_12E60();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto tyris_no_azul_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_0001313c;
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
              ppuVar4 = &PTR_DAT_00013648;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_00013692;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00013454();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_00012eb0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00013454();
              return;
            }
            goto code_r0x00013454;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000136dc;
          bVar5 = false;
          sub_12E60();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_00013134();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00013454();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00013454();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013648;
              FUN_00012f0a();
              return;
            }
            goto FUN_00012eb0;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000137a0;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00013454();
              return;
            }
            goto code_r0x00013454;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_00012f0a();
            return;
          }
        }
      }
    }
    magia_em_curso = 2;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000135e4;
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

/* $13304 */
void sub_13304(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013868;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $1331A */
void tyris_no_azul_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1332E */
void sub_1332E(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00013814;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $13372 */
void tyris_no_azul_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00012eb0();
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

/* $1338C */
void sub_1338C(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_000138b2;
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
  *(undefined **)(obj + SCRIPT) = &DAT_000138b2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $133CA */
void tyris_no_azul_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00012eb0();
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

/* $133E4 */
void sub_133E4(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_000138b2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $13424 */
void tyris_no_azul_estado_19(void)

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

/* $138C6 */
void sub_138C6(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = tyris_flare_no_dragao_vermelho;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x44;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
  sub_13E4A();
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $13918  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */

void tyris_flare_no_dragao_vermelho(void)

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
  
  if ((magia_em_curso != '\0') && (magia_em_curso != '\x02')) {
    desenha_base_centro();
    return;
  }
  restaura_posicao();
  obj[0xd] = obj[0xd] & 0x7f;
  iVar8 = (int)*(short *)(obj + REGISTRO_DE_IA);
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_013e60_0001407a + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0x13)) &&
      (0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO))) && (0x13ff < *(ushort *)(obj + Y))) {
    sub_13F2A();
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
      sub_1399C();
      if (!bVar9) goto LAB_000139c2;
      if ((bVar6 & 2) != 0) goto tyris_no_vermelho_estado_29;
      if (((bVar6 & 4) == 0) || ((obj[COLISAO] & 0x10) == 0)) {
        bVar1 = bVar5 & 0xf0;
        bVar5 = bVar5 & 0xf0;
        if (bVar1 == 0) {
          FUN_00013f9a();
          return;
        }
        do {
          while( true ) {
            obj[ESTADO] = 1;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            bVar9 = false;
tyris_no_vermelho_estado_01:
            sub_1399C();
            if (bVar9) break;
LAB_000139c2:
            do {
              magia_em_curso = '\x02';
              ram_ECA1 = ram_ED09;
              obj[ESTADO] = 0x1f;
              ppuVar7 = &PTR_DAT_0001412a;
LAB_00013db8:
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
tyris_no_vermelho_estado_20:
              if (obj[PASSO_DO_SCRIPT] != 0) {
                if (((obj[PASSO_DO_SCRIPT] == 3) && (bVar9 = obj[DURACAO_DO_PASSO] == 0, obj[DURACAO_DO_PASSO] == 1)) &&
                   (sub_32058(), bVar9)) {
                  obj[PASSO_DO_SCRIPT] = 5;
                  FUN_00013f9a();
                  return;
                }
                goto code_r0x00013f9a;
              }
              bVar9 = obj[DURACAO_DO_PASSO] < 2;
              if (bVar9) goto code_r0x00013f9a;
              if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x000139ec;
              sub_1399C();
            } while (!bVar9);
            if ((bVar6 & 2) != 0) goto tyris_no_vermelho_estado_29;
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) goto LAB_00013c78;
            bVar1 = bVar5 & 0xf0;
            bVar5 = bVar5 & 0xf0;
            if (bVar1 == 0) {
              FUN_00013f9a();
              return;
            }
          }
          if (*(char *)(iVar8 + 0x2d) == '\0') {
            if ((bVar6 & 2) != 0) goto tyris_no_vermelho_estado_29;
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
                ppuVar7 = &PTR_DAT_0001418e;
                if ((obj[DIRECAO_B7_COSTAS_B4] & 0x10) == 0) {
                  ppuVar7 = &PTR_DAT_000141d8;
                }
                *(undefined ***)(obj + SCRIPT) = ppuVar7;
                FUN_00013f9a();
                return;
              }
              bVar5 = obj[0x25] - 1;
              obj[0x25] = bVar5;
              if (bVar5 == 0) goto code_r0x000139ec;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              obj[ALVO_VEL_Z] = 0;
              obj[0x4b] = 0;
              if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
                obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
                FUN_00013f9a();
                return;
              }
              goto code_r0x00013f9a;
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
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014222;
          bVar9 = false;
tyris_no_vermelho_estado_02:
          sub_1399C();
          if (!bVar9) goto LAB_000139c2;
          if ((bVar6 & 2) == 0) {
            if (((bVar6 & 4) != 0) && ((obj[COLISAO] & 0x10) != 0)) {
              uVar4 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar4 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar4;
              FUN_00013c70();
              return;
            }
            if ((obj[COLISAO] & 0xc0) == 0) {
              obj[ACEL_X] = 0;
              obj[0x43] = 0x80;
              if ((bVar5 & 0xf0) == 0x80) {
                obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
                obj[ALVO_VEL_X] = 0xfc;
                obj[0x45] = 0;
                FUN_00013f9a();
                return;
              }
              if ((bVar5 & 0xf0) != 0x40) {
                *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001418e;
                FUN_00013a46();
                return;
              }
              obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
              obj[ALVO_VEL_X] = 4;
              obj[0x45] = 0;
              FUN_00013f9a();
              return;
            }
            goto code_r0x000139ec;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000142e6;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
tyris_no_vermelho_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] != 0) || ((obj[COLISAO] & 0xc0) != 0)) {
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
              FUN_00013f9a();
              return;
            }
            goto code_r0x00013f9a;
          }
          bVar5 = 0x80;
          bVar6 = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            FUN_00013a46();
            return;
          }
        } while( true );
      }
LAB_00013c78:
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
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
tyris_no_vermelho_estado_04:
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
            FUN_00013f9a();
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
          FUN_00013f9a();
          return;
        }
        break;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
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
        FUN_00013f9a();
        return;
      }
code_r0x000139ec:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00014174;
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
    goto tyris_no_vermelho_estado_01;
  case 2:
    goto tyris_no_vermelho_estado_02;
  case 3:
    goto tyris_no_vermelho_estado_03;
  case 4:
  case 5:
    goto tyris_no_vermelho_estado_04;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_000139ec();
      return;
    }
    break;
  case 0x12:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_000139ec();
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
    goto tyris_no_vermelho_estado_20;
  case 0x1d:
  case 0x1e:
tyris_no_vermelho_estado_29:
    jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_013dae_000140c6 + (int)(short)(unaff_D3w * 4)))();
    return;
  case 0x1f:
    if (magia_em_curso == '\0') {
      *(undefined1 *)(iVar8 + 0x30) = 0;
      FUN_000139ec();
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
    ppuVar7 = (undefined **)0x1426c;
    goto LAB_00013db8;
  }
code_r0x00013f9a:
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

/* $1399C */
void sub_1399C(void)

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

/* $139DC */
void tyris_no_vermelho_estado_31(void)

{
  char cVar1;
  int a5;
  int obj;
  
  if (magia_em_curso == '\0') {
    *(undefined1 *)(a5 + 0x30) = 0;
    FUN_000139ec();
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

/* $13A1A */
void tyris_no_vermelho_estado_00(void)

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
    sub_1399C();
    if (!(bool)in_CF) goto LAB_000139c2;
    if ((unaff_D7 & 2) != 0) {
tyris_no_vermelho_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_013dae_000140c6 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00013f9a();
        return;
      }
      do {
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_1399C();
          if (bVar5) break;
LAB_000139c2:
          do {
            magia_em_curso = 2;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001412a;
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
                FUN_00013f9a();
                return;
              }
              goto code_r0x00013f9a;
            }
            bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar5) goto code_r0x00013f9a;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_000139ec;
            sub_1399C();
          } while (!bVar5);
          if ((unaff_D7 & 2) != 0) goto tyris_no_vermelho_estado_29;
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
          goto LAB_00013c78;
          uVar1 = unaff_D6w & 0xf0;
          unaff_D6w = unaff_D6w & 0xf0;
          if (uVar1 == 0) {
            FUN_00013f9a();
            return;
          }
        }
        if (*(char *)(a5 + 0x2d) == '\0') {
          if ((unaff_D7 & 2) != 0) goto tyris_no_vermelho_estado_29;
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
              ppuVar4 = &PTR_DAT_0001418e;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_000141d8;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00013f9a();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_000139ec;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00013f9a();
              return;
            }
            goto code_r0x00013f9a;
          }
          break;
        }
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014222;
        bVar5 = false;
        sub_1399C();
        if (!bVar5) goto LAB_000139c2;
        if ((unaff_D7 & 2) == 0) {
          if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
            uVar3 = 0x100;
            if (*(short *)(obj + VEL_X) < 0) {
              uVar3 = 0xff00;
            }
            *(undefined2 *)(obj + VEL_X) = uVar3;
            FUN_00013c70();
            return;
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
            *(undefined2 *)(obj + ACEL_X) = 0x80;
            if (unaff_D6w == 0x80) {
              *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
              FUN_00013f9a();
              return;
            }
            if (unaff_D6w != 0x40) {
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001418e;
              FUN_00013a46();
              return;
            }
            *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            FUN_00013f9a();
            return;
          }
          goto FUN_000139ec;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000142e6;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            FUN_00013f9a();
            return;
          }
          goto code_r0x00013f9a;
        }
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          FUN_00013a46();
          return;
        }
      } while( true );
    }
LAB_00013c78:
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00013f9a;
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
          FUN_00013f9a();
          return;
        }
      }
      goto code_r0x00013f9a;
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
        FUN_00013f9a();
        return;
      }
code_r0x00013f9a:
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
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00013f9a();
      return;
    }
FUN_000139ec:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00014174;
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

/* $13A56 */
/* WARNING: Removing unreachable block (ram,0x00013a30) */

void tyris_no_vermelho_estado_01(void)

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
  
code_r0x00013a56:
  sub_1399C();
  if (!(bool)in_CF) goto LAB_000139c2;
  if (*(char *)(a5 + 0x2d) == '\0') {
    if ((unaff_D7 & 2) != 0) {
tyris_no_vermelho_estado_29:
      jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_013dae_000140c6 + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_00013c78;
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
      ppuVar4 = &PTR_DAT_0001418e;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar4 = &PTR_DAT_000141d8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar4;
      FUN_00013f9a();
      return;
    }
    cVar2 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar2;
    if (cVar2 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00013f9a();
        return;
      }
code_r0x00013f9a:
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
FUN_000139ec:
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00014174;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_1399C();
      if (bVar5) {
        FUN_00013f9a();
        return;
      }
LAB_000139c2:
      do {
        magia_em_curso = 2;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001412a;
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
            FUN_00013f9a();
            return;
          }
          goto code_r0x00013f9a;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00013f9a;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_000139ec;
        sub_1399C();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto tyris_no_vermelho_estado_29;
      if (((unaff_D7 & 4) == 0) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) goto LAB_00013e16;
LAB_00013c78:
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00013f9a;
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
            FUN_00013f9a();
            return;
          }
        }
        goto code_r0x00013f9a;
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
          FUN_00013f9a();
          return;
        }
        goto code_r0x00013f9a;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00013f9a();
        return;
      }
    } while( true );
  }
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014222;
  bVar5 = false;
  sub_1399C();
  if (!bVar5) goto LAB_000139c2;
  if ((unaff_D7 & 2) == 0) {
    if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
      uVar3 = 0x100;
      if (*(short *)(obj + VEL_X) < 0) {
        uVar3 = 0xff00;
      }
      *(undefined2 *)(obj + VEL_X) = uVar3;
      FUN_00013c70();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00013f9a();
        return;
      }
      if ((unaff_D6w & 0xf0) == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00013f9a();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001418e;
      FUN_00013a46();
      return;
    }
    goto FUN_000139ec;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000142e6;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      FUN_00013f9a();
      return;
    }
    goto code_r0x00013f9a;
  }
  unaff_D6w = 0x80;
  unaff_D7 = 0;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
    FUN_00013a46();
    return;
  }
  goto code_r0x00013a46;
LAB_00013e16:
  uVar1 = unaff_D6w & 0xf0;
  unaff_D6w = unaff_D6w & 0xf0;
  if (uVar1 == 0) {
    FUN_00013f9a();
    return;
  }
code_r0x00013a46:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  in_CF = 0;
  goto code_r0x00013a56;
}

/* $13B7E */
/* WARNING: Removing unreachable block (ram,0x00013a30) */

void tyris_no_vermelho_estado_02(void)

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
    sub_1399C();
    if (!(bool)in_CF) goto LAB_000139c2;
    if ((unaff_D7 & 2) != 0) {
      *(undefined1 *)(obj + ESTADO) = 3;
      *(undefined2 *)(obj + VEL_Y) = 0xfd00;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000142e6;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      *(undefined1 *)(obj + 0x25) = 0;
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        unaff_D6w = 0x80;
        unaff_D7 = 0;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) goto code_r0x00013a46;
        FUN_00013a46();
        return;
      }
      if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        FUN_00013f9a();
        return;
      }
code_r0x00013f9a:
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
      FUN_00013c70();
      return;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if ((unaff_D6w & 0xf0) == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00013f9a();
        return;
      }
      if ((unaff_D6w & 0xf0) != 0x40) {
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001418e;
        FUN_00013a46();
        return;
      }
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      FUN_00013f9a();
      return;
    }
FUN_000139ec:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00014174;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    unaff_D6w = 0;
    unaff_D7 = 0;
    bVar5 = false;
    sub_1399C();
    if (bVar5) {
      FUN_00013f9a();
      return;
    }
LAB_000139c2:
    do {
      do {
        magia_em_curso = 2;
        ram_ECA1 = ram_ED09;
        *(undefined1 *)(obj + ESTADO) = 0x1f;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001412a;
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
            FUN_00013f9a();
            return;
          }
          goto code_r0x00013f9a;
        }
        bVar5 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
        if (bVar5) goto code_r0x00013f9a;
        if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) goto FUN_000139ec;
        sub_1399C();
      } while (!bVar5);
      if ((unaff_D7 & 2) != 0) goto tyris_no_vermelho_estado_29;
      if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) goto LAB_00013c78;
      uVar1 = unaff_D6w & 0xf0;
      unaff_D6w = unaff_D6w & 0xf0;
      if (uVar1 == 0) {
        FUN_00013f9a();
        return;
      }
code_r0x00013a46:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      bVar5 = false;
      sub_1399C();
    } while (!bVar5);
    if (*(char *)(a5 + 0x2d) == '\0') {
      if ((unaff_D7 & 2) != 0) {
tyris_no_vermelho_estado_29:
        jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_013dae_000140c6 + (int)(short)(unaff_D3w * 4)))();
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
          ppuVar4 = &PTR_DAT_0001418e;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
            ppuVar4 = &PTR_DAT_000141d8;
          }
          *(undefined ***)(obj + SCRIPT) = ppuVar4;
          FUN_00013f9a();
          return;
        }
        cVar2 = *(char *)(obj + 0x25) + -1;
        *(char *)(obj + 0x25) = cVar2;
        if (cVar2 != '\0') {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
            *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
            FUN_00013f9a();
            return;
          }
          goto code_r0x00013f9a;
        }
      }
      else {
LAB_00013c78:
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00013f9a;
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
              FUN_00013f9a();
              return;
            }
          }
          goto code_r0x00013f9a;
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
            FUN_00013f9a();
            return;
          }
          goto code_r0x00013f9a;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00013f9a();
          return;
        }
      }
      goto FUN_000139ec;
    }
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014222;
    in_CF = 0;
  } while( true );
}

/* $13C26 */
/* WARNING: Removing unreachable block (ram,0x00013e0c) */
/* WARNING: Removing unreachable block (ram,0x00013bfe) */
/* WARNING: Removing unreachable block (ram,0x00013b94) */
/* WARNING: Removing unreachable block (ram,0x00013b9c) */
/* WARNING: Removing unreachable block (ram,0x00013ba6) */
/* WARNING: Removing unreachable block (ram,0x00013ba8) */
/* WARNING: Removing unreachable block (ram,0x00013a30) */
/* WARNING: Removing unreachable block (ram,0x00013a74) */
/* WARNING: Removing unreachable block (ram,0x00013c78) */
/* WARNING: Removing unreachable block (ram,0x00013cba) */
/* WARNING: Removing unreachable block (ram,0x00013cbc) */
/* WARNING: Removing unreachable block (ram,0x00013cc6) */
/* WARNING: Removing unreachable block (ram,0x00013cd2) */
/* WARNING: Removing unreachable block (ram,0x00013cd6) */
/* WARNING: Removing unreachable block (ram,0x00013ce2) */
/* WARNING: Removing unreachable block (ram,0x00013cf2) */
/* WARNING: Removing unreachable block (ram,0x00013cfa) */
/* WARNING: Removing unreachable block (ram,0x00013d06) */
/* WARNING: Removing unreachable block (ram,0x00013d0e) */
/* WARNING: Removing unreachable block (ram,0x00013d20) */
/* WARNING: Removing unreachable block (ram,0x00013d26) */
/* WARNING: Removing unreachable block (ram,0x00013d38) */
/* WARNING: Removing unreachable block (ram,0x00013d48) */
/* WARNING: Removing unreachable block (ram,0x00013d50) */
/* WARNING: Removing unreachable block (ram,0x00013d58) */
/* WARNING: Removing unreachable block (ram,0x00013d60) */
/* WARNING: Removing unreachable block (ram,0x00013d88) */
/* WARNING: Removing unreachable block (ram,0x00013d92) */
/* WARNING: Removing unreachable block (ram,0x00013d96) */
/* WARNING: Removing unreachable block (ram,0x00013ace) */
/* WARNING: Removing unreachable block (ram,0x00013af0) */

void tyris_no_vermelho_estado_03(void)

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
      FUN_00013f9a();
      return;
    }
code_r0x00013f9a:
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
    FUN_00013a46();
    return;
  }
code_r0x00013a46:
  *(undefined1 *)(obj + ESTADO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  bVar4 = false;
  sub_1399C();
  if (!bVar4) goto LAB_000139c2;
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
      ppuVar3 = &PTR_DAT_0001418e;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
        ppuVar3 = &PTR_DAT_000141d8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar3;
      FUN_00013f9a();
      return;
    }
    cVar1 = *(char *)(obj + 0x25) + -1;
    *(char *)(obj + 0x25) = cVar1;
    if (cVar1 != '\0') {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
        *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
        FUN_00013f9a();
        return;
      }
      goto code_r0x00013f9a;
    }
  }
  else {
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014222;
    bVar4 = false;
    sub_1399C();
    if (!bVar4) goto LAB_000139c2;
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (sVar2 == 0x80) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
        FUN_00013f9a();
        return;
      }
      if (sVar2 == 0x40) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        FUN_00013f9a();
        return;
      }
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001418e;
      FUN_00013a46();
      return;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00014174;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    sVar2 = 0;
    bVar4 = false;
    sub_1399C();
    if (bVar4) {
      FUN_00013f9a();
      return;
    }
LAB_000139c2:
    while( true ) {
      magia_em_curso = 2;
      ram_ECA1 = ram_ED09;
      *(undefined1 *)(obj + ESTADO) = 0x1f;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001412a;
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
          FUN_00013f9a();
          return;
        }
        goto code_r0x00013f9a;
      }
      bVar4 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
      if (bVar4) goto code_r0x00013f9a;
      if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
      sub_1399C();
      if (bVar4) {
        if (sVar2 == 0) {
          FUN_00013f9a();
          return;
        }
        goto code_r0x00013a46;
      }
    }
  } while( true );
}

/* $13CB0 */
/* WARNING: Removing unreachable block (ram,0x00013e0c) */
/* WARNING: Removing unreachable block (ram,0x00013b94) */
/* WARNING: Removing unreachable block (ram,0x00013b9c) */
/* WARNING: Removing unreachable block (ram,0x00013ba6) */
/* WARNING: Removing unreachable block (ram,0x00013ba8) */
/* WARNING: Removing unreachable block (ram,0x00013a30) */
/* WARNING: Removing unreachable block (ram,0x00013bfe) */
/* WARNING: Removing unreachable block (ram,0x00013c2e) */
/* WARNING: Removing unreachable block (ram,0x00013c34) */
/* WARNING: Removing unreachable block (ram,0x00013c3e) */
/* WARNING: Removing unreachable block (ram,0x00013c4c) */
/* WARNING: Removing unreachable block (ram,0x00013c58) */
/* WARNING: Removing unreachable block (ram,0x00013c68) */
/* WARNING: Removing unreachable block (ram,0x00013ace) */
/* WARNING: Removing unreachable block (ram,0x00013af0) */
/* WARNING: Removing unreachable block (ram,0x00013bde) */
/* WARNING: Removing unreachable block (ram,0x00013a46) */
/* WARNING: Removing unreachable block (ram,0x00013a5e) */
/* WARNING: Removing unreachable block (ram,0x00013a66) */
/* WARNING: Removing unreachable block (ram,0x00013d96) */
/* WARNING: Removing unreachable block (ram,0x00013a6e) */
/* WARNING: Removing unreachable block (ram,0x00013a74) */
/* WARNING: Removing unreachable block (ram,0x00013c78) */
/* WARNING: Removing unreachable block (ram,0x00013a7e) */
/* WARNING: Removing unreachable block (ram,0x00013a8e) */
/* WARNING: Removing unreachable block (ram,0x00013a96) */
/* WARNING: Removing unreachable block (ram,0x00013aa8) */
/* WARNING: Removing unreachable block (ram,0x00013ab0) */
/* WARNING: Removing unreachable block (ram,0x00013b5c) */
/* WARNING: Removing unreachable block (ram,0x00013b86) */
/* WARNING: Removing unreachable block (ram,0x00013bbc) */
/* WARNING: Removing unreachable block (ram,0x00013bcc) */
/* WARNING: Removing unreachable block (ram,0x00013bd2) */
/* WARNING: Removing unreachable block (ram,0x00013bee) */
/* WARNING: Removing unreachable block (ram,0x00013ab8) */
/* WARNING: Removing unreachable block (ram,0x00013afc) */
/* WARNING: Removing unreachable block (ram,0x00013ac6) */
/* WARNING: Removing unreachable block (ram,0x00013b3a) */
/* WARNING: Removing unreachable block (ram,0x00013b44) */
/* WARNING: Removing unreachable block (ram,0x00013b50) */
/* WARNING: Removing unreachable block (ram,0x00013b54) */

void tyris_no_vermelho_estado_04(void)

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
          FUN_00013f9a();
          return;
        }
      }
    }
    else {
      if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00013f9a();
          return;
        }
        do {
          *(undefined1 *)(obj + ESTADO) = 0;
          *(undefined **)(obj + SCRIPT) = &DAT_00014174;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          bVar3 = false;
          sub_1399C();
          if (bVar3) {
            FUN_00013f9a();
            return;
          }
          while( true ) {
            magia_em_curso = 2;
            ram_ECA1 = ram_ED09;
            *(undefined1 *)(obj + ESTADO) = 0x1f;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001412a;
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
                FUN_00013f9a();
                return;
              }
              goto code_r0x00013f9a;
            }
            bVar3 = *(byte *)(obj + DURACAO_DO_PASSO) < 2;
            if (bVar3) goto code_r0x00013f9a;
            if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) break;
            sub_1399C();
            if (bVar3) {
              FUN_00013f9a();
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
        FUN_00013f9a();
        return;
      }
    }
  }
code_r0x00013f9a:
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

/* $13D96 */
void tyris_no_vermelho_estado_29(void)

{
  short unaff_D3w;
  
  jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_013dae_000140c6 + (int)(short)(unaff_D3w * 4)))();
  return;
}

/* $13DAE */
/* WARNING: Removing unreachable block (ram,0x00013a30) */

void tyris_no_vermelho_golpe_0(void)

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
  ppuVar4 = (undefined **)0x1426c;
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
        FUN_00013f9a();
        return;
      }
code_r0x00013f9a:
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
    if (bVar5) goto code_r0x00013f9a;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_000139ec:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00014174;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_1399C();
      if (bVar5) {
        FUN_00013f9a();
        return;
      }
    }
    else {
      sub_1399C();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
tyris_no_vermelho_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_013dae_000140c6 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_00013c78:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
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
                  FUN_00013f9a();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00013f9a();
                  return;
                }
                goto FUN_000139ec;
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
                FUN_00013f9a();
                return;
              }
            }
          }
          goto code_r0x00013f9a;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00013f9a();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_1399C();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto tyris_no_vermelho_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_00013c78;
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
              ppuVar4 = &PTR_DAT_0001418e;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_000141d8;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00013f9a();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_000139ec;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00013f9a();
              return;
            }
            goto code_r0x00013f9a;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014222;
          bVar5 = false;
          sub_1399C();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_00013c70();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00013f9a();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00013f9a();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001418e;
              FUN_00013a46();
              return;
            }
            goto FUN_000139ec;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000142e6;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00013f9a();
              return;
            }
            goto code_r0x00013f9a;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_00013a46();
            return;
          }
        }
      }
    }
    magia_em_curso = 2;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    ppuVar4 = &PTR_DAT_0001412a;
  } while( true );
}

/* $13DE0 */
/* WARNING: Removing unreachable block (ram,0x00013a30) */

void tyris_no_vermelho_estado_20(void)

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
        FUN_00013f9a();
        return;
      }
code_r0x00013f9a:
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
    if (bVar5) goto code_r0x00013f9a;
    if (*(byte *)(obj + DURACAO_DO_PASSO) == 2) {
FUN_000139ec:
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00014174;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      unaff_D6w = 0;
      unaff_D7 = 0;
      bVar5 = false;
      sub_1399C();
      if (bVar5) {
        FUN_00013f9a();
        return;
      }
    }
    else {
      sub_1399C();
      if (bVar5) {
        if ((unaff_D7 & 2) != 0) {
tyris_no_vermelho_estado_29:
          jogador_escolhe_ataque();
                    /* WARNING: Could not recover jumptable at 0x00013dac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_013dae_000140c6 + (int)(short)(unaff_D3w * 4)))();
          return;
        }
        if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
LAB_00013c78:
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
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
                  FUN_00013f9a();
                  return;
                }
              }
            }
            else {
              if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
                if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
                  *(undefined1 *)(obj + ESTADO) = 4;
                  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014300;
                  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
                  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
                  *(undefined2 *)(obj + VEL_X) = 0;
                  *(undefined2 *)(obj + ACEL_X) = 0;
                  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
                }
                if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
                  FUN_00013f9a();
                  return;
                }
                goto FUN_000139ec;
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
                FUN_00013f9a();
                return;
              }
            }
          }
          goto code_r0x00013f9a;
        }
        uVar1 = unaff_D6w & 0xf0;
        unaff_D6w = unaff_D6w & 0xf0;
        if (uVar1 == 0) {
          FUN_00013f9a();
          return;
        }
        while( true ) {
          *(undefined1 *)(obj + ESTADO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          bVar5 = false;
          sub_1399C();
          if (!bVar5) break;
          if (*(char *)(a5 + 0x2d) == '\0') {
            if ((unaff_D7 & 2) != 0) goto tyris_no_vermelho_estado_29;
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0))
            goto LAB_00013c78;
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
              ppuVar4 = &PTR_DAT_0001418e;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x10) == 0) {
                ppuVar4 = &PTR_DAT_000141d8;
              }
              *(undefined ***)(obj + SCRIPT) = ppuVar4;
              FUN_00013f9a();
              return;
            }
            cVar2 = *(char *)(obj + 0x25) + -1;
            *(char *)(obj + 0x25) = cVar2;
            if (cVar2 == '\0') goto FUN_000139ec;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            if ((*(short *)(obj + VEL_X) == 0) && (*(short *)(obj + VEL_Z) == 0)) {
              *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
              FUN_00013f9a();
              return;
            }
            goto code_r0x00013f9a;
          }
          *(undefined1 *)(obj + ESTADO) = 2;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00014222;
          bVar5 = false;
          sub_1399C();
          if (!bVar5) break;
          if ((unaff_D7 & 2) == 0) {
            if (((unaff_D7 & 4) != 0) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
              uVar3 = 0x100;
              if (*(short *)(obj + VEL_X) < 0) {
                uVar3 = 0xff00;
              }
              *(undefined2 *)(obj + VEL_X) = uVar3;
              FUN_00013c70();
              return;
            }
            if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) {
              *(undefined2 *)(obj + ACEL_X) = 0x80;
              if (unaff_D6w == 0x80) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0xfc00;
                FUN_00013f9a();
                return;
              }
              if (unaff_D6w == 0x40) {
                *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
                *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
                FUN_00013f9a();
                return;
              }
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001418e;
              FUN_00013a46();
              return;
            }
            goto FUN_000139ec;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000142e6;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0))
            {
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              FUN_00013f9a();
              return;
            }
            goto code_r0x00013f9a;
          }
          unaff_D6w = 0x80;
          unaff_D7 = 0;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            FUN_00013a46();
            return;
          }
        }
      }
    }
    magia_em_curso = 2;
    ram_ECA1 = ram_ED09;
    *(undefined1 *)(obj + ESTADO) = 0x1f;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001412a;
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

/* $13E4A */
void sub_13E4A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + 0x7a) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000143ae;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $13E60 */
void tyris_no_vermelho_reacao_00(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $13E74 */
void sub_13E74(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001435a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  desconta_energia();
  return;
}

/* $13EB8 */
void tyris_no_vermelho_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_000139ec();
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

/* $13ED2 */
void sub_13ED2(void)

{
  int obj;
  
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0x12;
    *(undefined **)(obj + SCRIPT) = &DAT_000143f8;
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
  *(undefined **)(obj + SCRIPT) = &DAT_000143f8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $13F10 */
void tyris_no_vermelho_estado_18(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_000139ec();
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

/* $13F2A */
void sub_13F2A(void)

{
  int obj;
  
  sub_0A824();
  *(undefined1 *)(obj + ENERGIA) = 0;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0x13;
  *(undefined **)(obj + SCRIPT) = &DAT_000143f8;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $13F6A */
void tyris_no_vermelho_estado_19(void)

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

/* $1440C */
void sub_1440C(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x15;
  *(undefined1 *)(obj + 1) = 0;
  *(code **)(obj + MANIPULADOR) = gilius_thunderhead;
  *(undefined1 *)(obj + 0x71) = 1;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x7f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
  gilius_reacao_04();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}
