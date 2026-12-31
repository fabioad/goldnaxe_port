/*
 * Golden Axe (Sega System 16B) - Cavaleiro de armadura e escudo
 * Pseudo-C do Ghidra 12.1.3, ROM $2A338 a $2B0AD. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define NUMERO_DO_SLOT             0x08
#define PALETA                     0x0B
#define DIRECAO_B7_COSTAS_B4       0x0C
#define FASE_DE_DECISAO            0x0F
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define TEMPORIZADOR               0x26
#define SCRIPT                     0x28
#define X_BASE                     0x2C
#define REGISTRO_DE_IA             0x38
#define TEMPERAMENTO               0x3D
#define SOM_DO_GOLPE               0x3E
#define VARIANTE                   0x3F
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
#define PARAMETRO_DE_APARICAO      0x74
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B

/* $2A338 */
void cria_objeto_2A338(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x88;
  *(code **)(obj + MANIPULADOR) = cavaleiro;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x30;
  *(undefined1 *)(obj + 0x71) = 3;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x70;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x3f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2A358 */
void cria_objeto_2A358(void)

{
  int obj;
  
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) {
    *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 1;
  }
  *(code **)(obj + MANIPULADOR) = cavaleiro_entrada;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002b08e;
  *(undefined1 *)(obj + PALETA) = 0x86;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x30;
  *(undefined1 *)(obj + 0x71) = 3;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x70;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x3f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2A3B2  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */

void cavaleiro_entrada(void)

{
  byte bVar1;
  short sVar2;
  ushort uVar3;
  char cVar4;
  undefined2 uVar5;
  ushort unaff_D3w;
  short sVar6;
  short sVar7;
  char *pcVar8;
  undefined *puVar9;
  undefined **ppuVar10;
  undefined4 *puVar11;
  int iVar12;
  int a5;
  undefined4 *puVar13;
  byte *obj;
  
  restaura_posicao();
  obj[GOLPE_RECEBIDO] = 0xff;
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
      sVar7 = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
      *(short *)(obj + PARAMETRO_DE_APARICAO) = sVar7;
      if (sVar7 != 0) {
        return;
      }
    }
    else if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
      return;
    }
    obj[PARAMETRO_DE_APARICAO] = 0;
    obj[0x75] = 0;
    sub_2821C();
  }
  if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) goto code_r0x0002ab06;
  obj[GOLPE_RECEBIDO] = 0;
  *(code **)(obj + MANIPULADOR) = cavaleiro;
  obj[ESTADO] = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 1;
  obj[DIRECAO_B7_COSTAS_B4] = 0x80;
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
    (**(code **)((int)&PTR_sub_02a87a_0002ac06 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_2AA22();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while( true ) {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002ab06();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002ab06();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      cavaleiro_estado_02();
      if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x0002ab06;
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x20;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x20;
cavaleiro_estado_01:
      cavaleiro_estado_02();
      if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
      if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x0002ab06;
      if (*(char *)(iVar12 + 1) != '\0') break;
code_r0x0002a4ce:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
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
    }
    bVar1 = obj[NUMERO_DO_SLOT];
    puVar13 = (undefined4 *)0xffffc000;
    sVar7 = -0x34;
    if ((bVar1 != vaga_p1_esquerda) && (sVar7 = 0x34, bVar1 != vaga_p1_direita)) {
      puVar13 = &objeto_jogador2;
      sVar7 = -0x34;
      if ((bVar1 != vaga_p2_esquerda) && (sVar7 = 0x34, bVar1 != vaga_p2_direita)) {
        sVar7 = 0;
        sVar2 = 2;
        sVar6 = 6;
        pcVar8 = (char *)&vaga_p1_esquerda;
        puVar11 = &objeto_jogador2;
        puVar13 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar6 = 2;
          pcVar8 = (char *)&vaga_p2_esquerda;
          puVar11 = (undefined4 *)0xffffc000;
          puVar13 = &objeto_jogador2;
        }
        if ((*(short *)(iVar12 + sVar2) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
          sVar2 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0002ab8a + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (sVar2 = -sVar2,
                   (ushort)(*(ushort *)
                             (&DAT_0002ab8a +
                             (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                           (short)*(uint *)(iVar12 + sVar6)) < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002a708();
            return;
          }
          goto LAB_0002a678;
        }
      }
    }
    sVar2 = (sVar7 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
LAB_0002a678:
    if ((-1 < sVar7) && ((sVar7 != 0 || (-1 < sVar2)))) {
      sub_2A696();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0002a708();
      return;
    }
    sub_2A696();
    FUN_0002a708();
    return;
  case 1:
    goto cavaleiro_estado_01;
  default:
    if ((obj[FASE_DE_DECISAO] & 3) == (contador_de_quadros & 3)) {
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
      FUN_0002a4ce();
      return;
    }
    break;
  case 10:
  case 0xb:
  case 0xc:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0002ab06();
      return;
    }
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002b052;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0002b022;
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
      FUN_0002a4ce();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_2AA6A();
      cavaleiro_estado_15();
      return;
    }
    break;
  case 0xf:
    if ((*obj & 8) == 0) {
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
    if (obj[TEMPORIZADOR] != 0) {
      bVar1 = obj[TEMPORIZADOR] - 1;
      obj[TEMPORIZADOR] = bVar1;
      if (bVar1 == 0) {
        obj[PALETA] = 0x87;
      }
      else {
        obj[PALETA] = obj[VARIANTE];
        if ((obj[TEMPORIZADOR] & 1) == 0) {
          obj[PALETA] = 0;
        }
      }
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    break;
  case 0x17:
    obj[0xd] = obj[0xd] | 0x80;
  case 0x10:
  case 0x11:
  case 0x12:
  case 0x13:
  case 0x14:
  case 0x15:
  case 0x16:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002a4ce;
      cavaleiro_estado_02();
      if ((short)unaff_D3w < 0) {
        FUN_0002ab06();
        return;
      }
LAB_0002a7cc:
      if (unaff_D3w < 5) {
        uVar3 = *(short *)(a5 + 0x2c) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar3 << 0x10) < 0) {
          uVar3 = -uVar3;
        }
        if (uVar3 < 0x34) {
cavaleiro_golpe_5:
          obj[SOM_DO_GOLPE] = 0x98;
          obj[ESTADO] = 0x16;
          puVar9 = (undefined *)0x2ade6;
LAB_0002a826:
          *(undefined **)(obj + SCRIPT) = puVar9;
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
          cavaleiro_estado_16();
          return;
        }
      }
                    /* WARNING: Could not recover jumptable at 0x0002a7f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02a7f2_0002ac4e + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    break;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto cavaleiro_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_0002af62;
      goto LAB_0002a8ce;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0002af86;
LAB_0002a8ce:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0002afb6;
    goto LAB_0002a8ce;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0002afb6;
    goto LAB_0002a8ce;
  case 0x1f:
  case 0x20:
cavaleiro_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
LAB_0002a944:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002afda;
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
    obj[VEL_Y] = 0xfd;
    obj[0x4d] = 0;
    *(undefined2 *)(obj + VEL_X) = uVar5;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
    obj[COLISAO] = obj[COLISAO] & 0xef;
    desconta_energia();
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 0xb;
    goto LAB_0002a944;
  case 0x26:
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2a:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
    obj[SOM_DO_GOLPE] = 0x98;
    obj[ESTADO] = 0x15;
    puVar9 = &switchD_0002a4cc::caseD_26;
    goto LAB_0002a826;
  case 0x32:
    goto cavaleiro_golpe_5;
  case 0x33:
    obj[ESTADO] = 0x17;
    obj[0xd] = obj[0xd] | 0x80;
    puVar9 = (undefined *)0x2af1a;
    goto LAB_0002a826;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x0002ab06:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar4 = sub_0ADB2();
    if ((cVar4 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
}

/* $2A42A  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */

void cavaleiro(void)

{
  byte bVar1;
  short sVar2;
  ushort uVar3;
  char cVar4;
  undefined2 uVar5;
  ushort unaff_D3w;
  short sVar6;
  short sVar7;
  char *pcVar8;
  undefined *puVar9;
  undefined **ppuVar10;
  undefined4 *puVar11;
  int iVar12;
  int a5;
  undefined4 *puVar13;
  byte *obj;
  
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
    (**(code **)((int)&PTR_sub_02a87a_0002ac06 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_2AA22();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while( true ) {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002ab06();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002ab06();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      cavaleiro_estado_02();
      if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x0002ab06;
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x20;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x20;
cavaleiro_estado_01:
      cavaleiro_estado_02();
      if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
      if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x0002ab06;
      if (*(char *)(iVar12 + 1) != '\0') break;
code_r0x0002a4ce:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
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
    }
    bVar1 = obj[NUMERO_DO_SLOT];
    puVar13 = (undefined4 *)0xffffc000;
    sVar7 = -0x34;
    if ((bVar1 != vaga_p1_esquerda) && (sVar7 = 0x34, bVar1 != vaga_p1_direita)) {
      puVar13 = &objeto_jogador2;
      sVar7 = -0x34;
      if ((bVar1 != vaga_p2_esquerda) && (sVar7 = 0x34, bVar1 != vaga_p2_direita)) {
        sVar7 = 0;
        sVar2 = 2;
        sVar6 = 6;
        pcVar8 = (char *)&vaga_p1_esquerda;
        puVar11 = &objeto_jogador2;
        puVar13 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar6 = 2;
          pcVar8 = (char *)&vaga_p2_esquerda;
          puVar11 = (undefined4 *)0xffffc000;
          puVar13 = &objeto_jogador2;
        }
        if ((*(short *)(iVar12 + sVar2) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
          sVar2 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0002ab8a + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (sVar2 = -sVar2,
                   (ushort)(*(ushort *)
                             (&DAT_0002ab8a +
                             (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                           (short)*(uint *)(iVar12 + sVar6)) < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002a708();
            return;
          }
          goto LAB_0002a678;
        }
      }
    }
    sVar2 = (sVar7 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
LAB_0002a678:
    if ((-1 < sVar7) && ((sVar7 != 0 || (-1 < sVar2)))) {
      sub_2A696();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0002a708();
      return;
    }
    sub_2A696();
    FUN_0002a708();
    return;
  case 1:
    goto cavaleiro_estado_01;
  default:
    if ((obj[FASE_DE_DECISAO] & 3) == (contador_de_quadros & 3)) {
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
      FUN_0002a4ce();
      return;
    }
    break;
  case 10:
  case 0xb:
  case 0xc:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0002ab06();
      return;
    }
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002b052;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0002b022;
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
      FUN_0002a4ce();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_2AA6A();
      cavaleiro_estado_15();
      return;
    }
    break;
  case 0xf:
    if ((*obj & 8) == 0) {
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
    if (obj[TEMPORIZADOR] != 0) {
      bVar1 = obj[TEMPORIZADOR] - 1;
      obj[TEMPORIZADOR] = bVar1;
      if (bVar1 == 0) {
        obj[PALETA] = 0x87;
      }
      else {
        obj[PALETA] = obj[VARIANTE];
        if ((obj[TEMPORIZADOR] & 1) == 0) {
          obj[PALETA] = 0;
        }
      }
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    break;
  case 0x17:
    obj[0xd] = obj[0xd] | 0x80;
  case 0x10:
  case 0x11:
  case 0x12:
  case 0x13:
  case 0x14:
  case 0x15:
  case 0x16:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002a4ce;
      cavaleiro_estado_02();
      if ((short)unaff_D3w < 0) {
        FUN_0002ab06();
        return;
      }
LAB_0002a7cc:
      if (unaff_D3w < 5) {
        uVar3 = *(short *)(a5 + 0x2c) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar3 << 0x10) < 0) {
          uVar3 = -uVar3;
        }
        if (uVar3 < 0x34) {
cavaleiro_golpe_5:
          obj[SOM_DO_GOLPE] = 0x98;
          obj[ESTADO] = 0x16;
          puVar9 = (undefined *)0x2ade6;
LAB_0002a826:
          *(undefined **)(obj + SCRIPT) = puVar9;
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
          cavaleiro_estado_16();
          return;
        }
      }
                    /* WARNING: Could not recover jumptable at 0x0002a7f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02a7f2_0002ac4e + (int)(short)(unaff_D3w * 4)))();
      return;
    }
    break;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto cavaleiro_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_0002af62;
      goto LAB_0002a8ce;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0002af86;
LAB_0002a8ce:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0002afb6;
    goto LAB_0002a8ce;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0002afb6;
    goto LAB_0002a8ce;
  case 0x1f:
  case 0x20:
cavaleiro_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
LAB_0002a944:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002afda;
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
    obj[VEL_Y] = 0xfd;
    obj[0x4d] = 0;
    *(undefined2 *)(obj + VEL_X) = uVar5;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
    obj[COLISAO] = obj[COLISAO] & 0xef;
    desconta_energia();
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 0xb;
    goto LAB_0002a944;
  case 0x26:
  case 0x27:
  case 0x28:
  case 0x29:
  case 0x2a:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
    obj[SOM_DO_GOLPE] = 0x98;
    obj[ESTADO] = 0x15;
    puVar9 = &switchD_0002a4cc::caseD_26;
    goto LAB_0002a826;
  case 0x32:
    goto cavaleiro_golpe_5;
  case 0x33:
    obj[ESTADO] = 0x17;
    obj[0xd] = obj[0xd] | 0x80;
    puVar9 = (undefined *)0x2af1a;
    goto LAB_0002a826;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x0002ab06:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar4 = sub_0ADB2();
    if ((cVar4 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
}

/* $2A4F8 */
void cavaleiro_estado_00(void)

{
  ushort uVar1;
  char cVar2;
  short sVar3;
  ushort unaff_D3w;
  short sVar4;
  short sVar5;
  char *pcVar6;
  undefined4 *puVar7;
  int unaff_A4;
  int a5;
  undefined4 *puVar8;
  int obj;
  
  do {
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_0002ab06();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002ab06();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cavaleiro_estado_02();
    if (-1 < (short)unaff_D3w) {
LAB_0002a7cc:
      if (unaff_D3w < 5) {
        uVar1 = *(short *)(a5 + 0x2c) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar1 << 0x10) < 0) {
          uVar1 = -uVar1;
        }
        if (uVar1 < 0x34) {
          *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
          *(undefined1 *)(obj + ESTADO) = 0x16;
          *(undefined4 *)(obj + SCRIPT) = 0x2ade6;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          cavaleiro_estado_16();
          return;
        }
      }
                    /* WARNING: Could not recover jumptable at 0x0002a7f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02a7f2_0002ac4e + (int)(short)(unaff_D3w << 2)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x0002ab06:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      ia_distancias();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      if (*(char *)(obj + ESTADO) != '\x17') {
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
          oculta_sprite();
          return;
        }
      }
      desenha_base_centro();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cavaleiro_estado_02();
    if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ab06;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  puVar8 = (undefined4 *)0xffffc000;
  sVar5 = -0x34;
  if ((cVar2 != vaga_p1_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p1_direita)) {
    puVar8 = &objeto_jogador2;
    sVar5 = -0x34;
    if ((cVar2 != vaga_p2_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p2_direita)) {
      sVar5 = 0;
      sVar3 = 2;
      sVar4 = 6;
      pcVar6 = &vaga_p1_esquerda;
      puVar7 = &objeto_jogador2;
      puVar8 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar3 = 6;
        sVar4 = 2;
        pcVar6 = &vaga_p2_esquerda;
        puVar7 = (undefined4 *)0xffffc000;
        puVar8 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar3) < 0) || ((*pcVar6 != '\0' && (pcVar6[1] != '\0')))) {
        sVar3 = *(short *)(puVar7 + 0xb) - *(short *)(obj + X_BASE);
        if ((*(uint *)(unaff_A4 + sVar4) <=
             (uint)*(ushort *)
                    (&DAT_0002ab8a +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) &&
           (sVar3 = -sVar3,
           (ushort)(*(ushort *)
                     (&DAT_0002ab8a +
                     (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                            0xe)) - (short)*(uint *)(unaff_A4 + sVar4)) < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002a708();
          return;
        }
        goto LAB_0002a678;
      }
    }
  }
  sVar3 = (sVar5 + *(short *)(puVar8 + 0xb)) - *(short *)(obj + X_BASE);
LAB_0002a678:
  if ((-1 < sVar5) && ((sVar5 != 0 || (-1 < sVar3)))) {
    sub_2A696();
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    FUN_0002a708();
    return;
  }
  sub_2A696();
  FUN_0002a708();
  return;
}

/* $2A552 */
void cavaleiro_estado_01(void)

{
  ushort uVar1;
  char cVar2;
  short sVar3;
  ushort unaff_D3w;
  short sVar4;
  short sVar5;
  char *pcVar6;
  undefined4 *puVar7;
  int unaff_A4;
  int a5;
  undefined4 *puVar8;
  int obj;
  
  while (cavaleiro_estado_02(), (short)unaff_D3w < 0) {
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
code_r0x0002ab06:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      ia_distancias();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      if (*(char *)(obj + ESTADO) != '\x17') {
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
          oculta_sprite();
          return;
        }
      }
      desenha_base_centro();
      return;
    }
    if (*(char *)(unaff_A4 + 1) != '\0') {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      puVar8 = (undefined4 *)0xffffc000;
      sVar5 = -0x34;
      if ((cVar2 != vaga_p1_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p1_direita)) {
        puVar8 = &objeto_jogador2;
        sVar5 = -0x34;
        if ((cVar2 != vaga_p2_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p2_direita)) {
          sVar5 = 0;
          sVar3 = 2;
          sVar4 = 6;
          pcVar6 = &vaga_p1_esquerda;
          puVar7 = &objeto_jogador2;
          puVar8 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar3 = 6;
            sVar4 = 2;
            pcVar6 = &vaga_p2_esquerda;
            puVar7 = (undefined4 *)0xffffc000;
            puVar8 = &objeto_jogador2;
          }
          if ((*(short *)(unaff_A4 + sVar3) < 0) || ((*pcVar6 != '\0' && (pcVar6[1] != '\0')))) {
            sVar3 = *(short *)(puVar7 + 0xb) - *(short *)(obj + X_BASE);
            if ((*(uint *)(unaff_A4 + sVar4) <=
                 (uint)*(ushort *)
                        (&DAT_0002ab8a +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe))) &&
               (sVar3 = -sVar3,
               (ushort)(*(ushort *)
                         (&DAT_0002ab8a +
                         (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                       *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                       (short)*(uint *)(unaff_A4 + sVar4)) < 0x200)) {
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              FUN_0002a708();
              return;
            }
            goto LAB_0002a678;
          }
        }
      }
      sVar3 = (sVar5 + *(short *)(puVar8 + 0xb)) - *(short *)(obj + X_BASE);
LAB_0002a678:
      if ((-1 < sVar5) && ((sVar5 != 0 || (-1 < sVar3)))) {
        sub_2A696();
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        FUN_0002a708();
        return;
      }
      sub_2A696();
      FUN_0002a708();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_0002ab06();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002ab06();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cavaleiro_estado_02();
    if (-1 < (short)unaff_D3w) break;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ab06;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
  if (unaff_D3w < 5) {
    uVar1 = *(short *)(a5 + 0x2c) - *(short *)(obj + X_BASE);
    if ((int)((uint)uVar1 << 0x10) < 0) {
      uVar1 = -uVar1;
    }
    if (uVar1 < 0x34) {
      *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
      *(undefined1 *)(obj + ESTADO) = 0x16;
      *(undefined4 *)(obj + SCRIPT) = 0x2ade6;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      cavaleiro_estado_16();
      return;
    }
  }
                    /* WARNING: Could not recover jumptable at 0x0002a7f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_02a7f2_0002ac4e + (int)(short)(unaff_D3w << 2)))();
  return;
}

/* $2A696 */
undefined4 sub_2A696(void)

{
  short sVar1;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar2;
  ushort unaff_D6w;
  ushort uVar3;
  char unaff_D7b;
  int obj;
  
  if (in_D1w < 0) {
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto LAB_0002a6cc;
      uVar3 = 2;
      goto LAB_0002a6d0;
    }
    uVar3 = unaff_D6w | 2;
    uVar2 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar2 = -unaff_D2w;
    }
    if (0xf < uVar2) {
      if ((unaff_D7b != '\0') && (0x7f < (ushort)-in_D1w)) {
        return 0xffffffff;
      }
      goto LAB_0002a6e0;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
LAB_0002a6cc:
    uVar3 = 1;
LAB_0002a6d0:
    uVar3 = unaff_D6w | uVar3;
    if (unaff_D2w == 0) goto LAB_0002a6e0;
  }
  if ((short)unaff_D2w < 0) {
    uVar3 = uVar3 | 4;
  }
  else {
    uVar3 = uVar3 | 8;
  }
LAB_0002a6e0:
  sVar1 = (uVar3 & 0xf) * 4;
  *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000198a4 + sVar1) * 2;
  *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000198a6 + sVar1) * 2;
  return 0;
}

/* $2A7AA */
void cavaleiro_estado_02(void)

{
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != (contador_de_quadros & 3)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $2A7F2 */
void cavaleiro_golpe_0(void)

{
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
  *(undefined1 *)(obj + ESTADO) = 0x15;
  *(undefined **)(obj + SCRIPT) = &switchD_0002a4cc::caseD_26;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  cavaleiro_estado_16();
  return;
}

/* $2A804 */
void cavaleiro_golpe_5(void)

{
  int obj;
  
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
  *(undefined1 *)(obj + ESTADO) = 0x16;
  *(undefined4 *)(obj + SCRIPT) = 0x2ade6;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  cavaleiro_estado_16();
  return;
}

/* $2A816 */
void cavaleiro_golpe_6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x17;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  *(undefined4 *)(obj + SCRIPT) = 0x2af1a;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  cavaleiro_estado_16();
  return;
}

/* $2A850 */
void cavaleiro_estado_23(void)

{
  ushort uVar1;
  char cVar2;
  short sVar3;
  short sVar4;
  ushort unaff_D3w;
  short sVar5;
  char *pcVar6;
  undefined4 *puVar7;
  int unaff_A4;
  undefined4 *puVar8;
  int a5;
  int obj;
  
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) != '\0') || (*(byte *)(obj + DURACAO_DO_PASSO) < 2)) {
code_r0x0002ab06:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    toca_som_do_golpe();
    if (*(char *)(obj + ESTADO) != '\x17') {
      cVar2 = sub_0ADB2();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
        oculta_sprite();
        return;
      }
    }
    desenha_base_centro();
    return;
  }
  if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
    cavaleiro_estado_02();
    if ((short)unaff_D3w < 0) {
      FUN_0002ab06();
      return;
    }
LAB_0002a7cc:
    if (unaff_D3w < 5) {
      uVar1 = *(short *)(a5 + 0x2c) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar1 << 0x10) < 0) {
        uVar1 = -uVar1;
      }
      if (uVar1 < 0x34) {
        *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
        *(undefined1 *)(obj + ESTADO) = 0x16;
        *(undefined4 *)(obj + SCRIPT) = 0x2ade6;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        cavaleiro_estado_16();
        return;
      }
    }
                    /* WARNING: Could not recover jumptable at 0x0002a7f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_02a7f2_0002ac4e + (int)(short)(unaff_D3w << 2)))();
    return;
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_0002ab06();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002ab06();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cavaleiro_estado_02();
    if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ab06;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cavaleiro_estado_02();
    if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ab06;
  } while (*(char *)(unaff_A4 + 1) == '\0');
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  puVar8 = (undefined4 *)0xffffc000;
  sVar5 = -0x34;
  if ((cVar2 != vaga_p1_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p1_direita)) {
    puVar8 = &objeto_jogador2;
    sVar5 = -0x34;
    if ((cVar2 != vaga_p2_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p2_direita)) {
      sVar5 = 0;
      sVar3 = 2;
      sVar4 = 6;
      pcVar6 = &vaga_p1_esquerda;
      puVar7 = &objeto_jogador2;
      puVar8 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar3 = 6;
        sVar4 = 2;
        pcVar6 = &vaga_p2_esquerda;
        puVar7 = (undefined4 *)0xffffc000;
        puVar8 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar3) < 0) || ((*pcVar6 != '\0' && (pcVar6[1] != '\0')))) {
        sVar3 = *(short *)(puVar7 + 0xb) - *(short *)(obj + X_BASE);
        if ((*(uint *)(unaff_A4 + sVar4) <=
             (uint)*(ushort *)
                    (&DAT_0002ab8a +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) &&
           (sVar3 = -sVar3,
           (ushort)(*(ushort *)
                     (&DAT_0002ab8a +
                     (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                            0xe)) - (short)*(uint *)(unaff_A4 + sVar4)) < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002a708();
          return;
        }
        goto LAB_0002a678;
      }
    }
  }
  sVar3 = (sVar5 + *(short *)(puVar8 + 0xb)) - *(short *)(obj + X_BASE);
LAB_0002a678:
  if ((-1 < sVar5) && ((sVar5 != 0 || (-1 < sVar3)))) {
    sub_2A696();
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    FUN_0002a708();
    return;
  }
  sub_2A696();
  FUN_0002a708();
  return;
}

/* $2A856 */
void cavaleiro_estado_16(void)

{
  ushort uVar1;
  char cVar2;
  short sVar3;
  short sVar4;
  ushort unaff_D3w;
  short sVar5;
  char *pcVar6;
  undefined4 *puVar7;
  int unaff_A4;
  undefined4 *puVar8;
  int a5;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) != '\0') || (*(byte *)(obj + DURACAO_DO_PASSO) < 2)) {
code_r0x0002ab06:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    toca_som_do_golpe();
    if (*(char *)(obj + ESTADO) != '\x17') {
      cVar2 = sub_0ADB2();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
        oculta_sprite();
        return;
      }
    }
    desenha_base_centro();
    return;
  }
  if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
    cavaleiro_estado_02();
    if ((short)unaff_D3w < 0) {
      FUN_0002ab06();
      return;
    }
LAB_0002a7cc:
    if (unaff_D3w < 5) {
      uVar1 = *(short *)(a5 + 0x2c) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar1 << 0x10) < 0) {
        uVar1 = -uVar1;
      }
      if (uVar1 < 0x34) {
        *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
        *(undefined1 *)(obj + ESTADO) = 0x16;
        *(undefined4 *)(obj + SCRIPT) = 0x2ade6;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        cavaleiro_estado_16();
        return;
      }
    }
                    /* WARNING: Could not recover jumptable at 0x0002a7f0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_02a7f2_0002ac4e + (int)(short)(unaff_D3w << 2)))();
    return;
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002ac72;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_0002ab06();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002ab06();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cavaleiro_estado_02();
    if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ab06;
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cavaleiro_estado_02();
    if (-1 < (short)unaff_D3w) goto LAB_0002a7cc;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ab06;
  } while (*(char *)(unaff_A4 + 1) == '\0');
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  puVar8 = (undefined4 *)0xffffc000;
  sVar5 = -0x34;
  if ((cVar2 != vaga_p1_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p1_direita)) {
    puVar8 = &objeto_jogador2;
    sVar5 = -0x34;
    if ((cVar2 != vaga_p2_esquerda) && (sVar5 = 0x34, cVar2 != vaga_p2_direita)) {
      sVar5 = 0;
      sVar3 = 2;
      sVar4 = 6;
      pcVar6 = &vaga_p1_esquerda;
      puVar7 = &objeto_jogador2;
      puVar8 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar3 = 6;
        sVar4 = 2;
        pcVar6 = &vaga_p2_esquerda;
        puVar7 = (undefined4 *)0xffffc000;
        puVar8 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar3) < 0) || ((*pcVar6 != '\0' && (pcVar6[1] != '\0')))) {
        sVar3 = *(short *)(puVar7 + 0xb) - *(short *)(obj + X_BASE);
        if ((*(uint *)(unaff_A4 + sVar4) <=
             (uint)*(ushort *)
                    (&DAT_0002ab8a +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) &&
           (sVar3 = -sVar3,
           (ushort)(*(ushort *)
                     (&DAT_0002ab8a +
                     (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                            0xe)) - (short)*(uint *)(unaff_A4 + sVar4)) < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002a708();
          return;
        }
        goto LAB_0002a678;
      }
    }
  }
  sVar3 = (sVar5 + *(short *)(puVar8 + 0xb)) - *(short *)(obj + X_BASE);
LAB_0002a678:
  if ((-1 < sVar5) && ((sVar5 != 0 || (-1 < sVar3)))) {
    sub_2A696();
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    FUN_0002a708();
    return;
  }
  sub_2A696();
  FUN_0002a708();
  return;
}

/* $2A87A */
void cavaleiro_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_0002af62;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0002af86;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002afda;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2A8A0 */
void cavaleiro_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002af86;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2A8B4 */
void cavaleiro_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002afb6;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2A8C2 */
void cavaleiro_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002afb6;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2A908 */
void cavaleiro_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0002a4ce();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
}

/* $2A922 */
void cavaleiro_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002afda;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2A934 */
void cavaleiro_reacao_06(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002afda;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2A9B0 */
void cavaleiro_estado_10(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0002ab06();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0002b022;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002b052;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2AA08 */
void cavaleiro_estado_13(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0002a4ce();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
}

/* $2AA22 */
void sub_2AA22(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002b052;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2AA5E */
void cavaleiro_estado_14(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_2AA6A();
    cavaleiro_estado_15();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
}

/* $2AA6A */
void sub_2AA6A(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0002b076;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  inimigos_vivos = inimigos_vivos + -1;
  *(undefined1 *)(obj + VARIANTE) = *(undefined1 *)(obj + PALETA);
  *(undefined1 *)(obj + TEMPORIZADOR) = 0x1e;
  return;
}

/* $2AAB0 */
void cavaleiro_estado_15(void)

{
  byte bVar1;
  char cVar2;
  byte *obj;
  
  if ((*obj & 8) == 0) {
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  if (obj[TEMPORIZADOR] != 0) {
    bVar1 = obj[TEMPORIZADOR] - 1;
    obj[TEMPORIZADOR] = bVar1;
    if (bVar1 == 0) {
      obj[PALETA] = 0x87;
    }
    else {
      obj[PALETA] = obj[VARIANTE];
      if ((obj[TEMPORIZADOR] & 1) == 0) {
        obj[PALETA] = 0;
      }
    }
    libera_paleta();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar2 = sub_0ADB2();
    if ((cVar2 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
}
