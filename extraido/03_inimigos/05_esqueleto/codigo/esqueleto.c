/*
 * Golden Axe (Sega System 16B) - Esqueletos, inclusive o que sai do chao e o reforco continuo
 * Pseudo-C do Ghidra 12.1.3, ROM $23B02 a $2821B. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define NUMERO_DO_SLOT             0x08
#define PALETA                     0x0B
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
#define ESPERA                     0x64
#define ALTURA_DO_DEGRAU           0x66
#define ENERGIA                    0x70
#define GOLPES_QUE_RECEBE          0x72
#define GOLPES_QUE_DA              0x73
#define PARAMETRO_DE_APARICAO      0x74
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B

/* $23B02 */
void sub_23B02(void)

{
  short sVar1;
  short *psVar2;
  int obj;
  
  psVar2 = &objetos_pequenos;
  sVar1 = 0xf;
  do {
    if (*psVar2 == 0) {
      *psVar2 = -0x8000;
      *(code **)(psVar2 + 1) = buraco_do_esqueleto;
      *(undefined1 *)((int)psVar2 + 9) = 2;
      *(undefined1 *)((int)psVar2 + 0xd) = 0;
      *(undefined1 *)((int)psVar2 + 0xb) = 0x74;
      *(undefined ***)(psVar2 + 0x14) = &PTR_caseD_34_000249ce;
      *(undefined1 *)((int)psVar2 + 0x23) = 0;
      *(undefined1 *)(psVar2 + 0x12) = 1;
      *(undefined1 *)(psVar2 + 7) = 0;
      psVar2[0x16] = *(short *)(obj + X_BASE);
      psVar2[0x18] = *(short *)(obj + Z_BASE);
      psVar2[0x1a] = *(short *)(obj + Y_BASE);
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    psVar2 = psVar2 + 0x20;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $23B78  Manipulador de objeto. */
void buraco_do_esqueleto(void)

{
  byte *obj;
  
  restaura_posicao();
  if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] != 1)) {
    obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
  }
  if (((*obj & 8) == 0) && (*(ushort *)(obj + X) <= camera_x)) {
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $23BBE */
void sub_23BBE(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x71;
  sub_23C06();
  sub_0C174();
  cria_arma();
  return;
}

/* $23BDA */
void cria_objeto_23BDA(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x71;
  sub_23C06();
  *(code **)(obj + MANIPULADOR) = esqueleto_saindo_do_chao;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024a00;
  sub_0C174();
  cria_arma();
  return;
}

/* $23C06 */
void sub_23C06(void)

{
  int obj;
  
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) {
    *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 1;
  }
  *(code **)(obj + MANIPULADOR) = esqueleto_1;
  *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x3f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $23C46  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00024206) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void esqueleto_saindo_do_chao(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  uint unaff_D5;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  ushort *unaff_A3;
  undefined4 *puVar11;
  int iVar12;
  uint *a5;
  undefined4 *puVar13;
  byte *obj;
  
  restaura_posicao();
  obj[GOLPE_RECEBIDO] = 0xff;
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
      sVar8 = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
      *(short *)(obj + PARAMETRO_DE_APARICAO) = sVar8;
      if (sVar8 != 0) {
        return;
      }
    }
    else if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
      return;
    }
    obj[PARAMETRO_DE_APARICAO] = 0;
    obj[0x75] = 0;
    sub_23B02();
  }
  if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) goto code_r0x0002484c;
  obj[GOLPE_RECEBIDO] = 0;
  *(code **)(obj + MANIPULADOR) = esqueleto_1;
  obj[ESTADO] = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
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
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  restaura_posicao();
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_02451a_0002496a + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_24768();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
  sVar8 = (short)unaff_D3;
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002484c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002484c();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      esqueleto_1_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_000243ca;
      if (*(char *)(iVar12 + 1) == '\0') break;
LAB_00023de8:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      obj[ACEL_Z] = 0x10;
      obj[0x49] = 0;
esqueleto_1_estado_01_perseguindo:
      esqueleto_1_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_000243ca;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x00023d7e;
      if (obj[DURACAO_DO_PASSO] != 1) {
        if (4 < obj[DURACAO_DO_PASSO]) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002484c();
          return;
        }
        break;
      }
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar8 = -0x28;
      puVar13 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) {
LAB_00023efa:
        puVar11 = puVar13;
        uVar4 = (sVar8 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
        sVar2 = *(short *)(puVar11 + 0xc);
        if (sVar8 == 0) {
          sVar2 = sVar2 + 1;
        }
        uVar7 = sVar2 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar8 == 0)) goto LAB_00023f54;
        if (-1 < sVar8) {
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) {
            unaff_D3 = (uint)(ushort)-uVar4;
            goto LAB_00023f30;
          }
          goto LAB_00023f54;
        }
        unaff_D3 = (uint)uVar4;
        if ((short)uVar4 < 0) goto LAB_00023f54;
LAB_00023f30:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_00023f54;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00023f54;
        obj[0x3c] = 1;
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00024c10;
      }
      else {
        sVar8 = -0x28;
        puVar13 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_00023efa;
        sVar8 = 0;
        sVar2 = 2;
        sVar6 = 6;
        pcVar9 = (char *)&vaga_p1_esquerda;
        puVar11 = &objeto_jogador2;
        puVar13 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar6 = 2;
          pcVar9 = (char *)&vaga_p2_esquerda;
          puVar11 = (undefined4 *)0xffffc000;
          puVar13 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
        goto LAB_00023efa;
        uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000248ee +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar12 + sVar6);
        if ((*(uint *)(iVar12 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000248ee + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00024010();
          return;
        }
LAB_00023f54:
        if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar4 < 0)))) {
          sVar2 = sub_23F7E();
          if (-1 < sVar2) {
            FUN_00024010();
            return;
          }
        }
        else {
          sVar2 = sub_23F7E();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00024010();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x40;
        sVar8 = -sVar8;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00024bbc;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      if (-1 < sVar8) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
esqueleto_1_estado_02_investida:
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_00024160;
LAB_00024192:
        if (obj[0x3c] != 0) {
          if ((contador_de_quadros & 4) != 0) {
            obj[ESTADO] = 5;
            ppuVar10 = &PTR_DAT_00025150;
            goto LAB_0002423c;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00025076;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
esqueleto_1_estado_03_salto_da_investida:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_00023de8;
      }
      if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
      goto LAB_00024192;
LAB_00024160:
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      if (obj[DURACAO_DO_PASSO] == 1) {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_00023de8;
      }
      obj[ESTADO] = 4;
      ppuVar10 = (undefined **)&DAT_0002508e;
LAB_0002423c:
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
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
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x10;
      obj[COLISAO] = obj[COLISAO] & 0xef;
esqueleto_1_estado_04_salto_de_degrau:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (obj[ESTADO] != 4) {
          obj[VEL_Y] = 0xf8;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[ESTADO] = 0x19;
          obj[ALVO_VEL_X] = 0xfe;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002484c();
            return;
          }
          break;
        }
        obj[VEL_Y] = 0xfa;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar5 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar5 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
        FUN_0002484c();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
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
        FUN_0002484c();
        return;
      }
code_r0x00023d7e:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
      obj[PASSO_DO_SCRIPT] = obj[PASSO_DO_SCRIPT] & 1;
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
    goto esqueleto_1_estado_01_perseguindo;
  case 2:
    goto esqueleto_1_estado_02_investida;
  case 3:
    goto esqueleto_1_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto esqueleto_1_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00023d7e();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0002484c();
      return;
    }
LAB_00024704:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002531a;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000252ea;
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
    if (obj[PASSO_DO_SCRIPT] == 4) {
      sVar8 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_0002484c();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
        sub_195E2();
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00024704;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00023d7e();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_247B0();
      esqueleto_1_estado_15_sumindo();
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
        obj[PALETA] = 0x72;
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
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00023d7e;
      esqueleto_1_estado_26_sem_uso();
      if (sVar8 < 0) {
        FUN_0002484c();
        return;
      }
LAB_000243ca:
      if ((short)unaff_D3 == 0x10) {
        obj[0x8b] = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    break;
  case 0x18:
    obj[0xd] = obj[0xd] | 0x80;
    if (obj[PASSO_DO_SCRIPT] == 0) {
      if (1 < obj[DURACAO_DO_PASSO]) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00023d7e;
        esqueleto_1_estado_26_sem_uso();
        if (sVar8 < 0) {
          FUN_0002484c();
          return;
        }
        goto LAB_000243ca;
      }
    }
    else if ((obj[PASSO_DO_SCRIPT] == 10) && (obj[DURACAO_DO_PASSO] < 2)) {
      obj[0x8b] = 0x75;
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    break;
  case 0x19:
    goto esqueleto_1_estado_25_pulo_contra_montado;
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) != ((byte)contador_de_quadros & 3)) {
      return;
    }
    sub_0AC94();
    if (sVar8 < 0) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto esqueleto_1_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_000251ca;
      goto LAB_0002456e;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_000251ee;
LAB_0002456e:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0002521e;
    goto LAB_0002456e;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0002521e;
    goto LAB_0002456e;
  case 0x1f:
  case 0x20:
esqueleto_1_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00025242;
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
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002528a;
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
  case 0x26:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x29:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2a:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto esqueleto_1_golpe_1;
    if ((contador_de_quadros & 4) == 0) {
      obj[ESTADO] = 0x10;
      FUN_0002446e();
      return;
    }
    if ((contador_de_quadros & 8) == 0) {
      esqueleto_1_golpe_4();
      return;
    }
    obj[ESTADO] = 0x19;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000250d6;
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
esqueleto_1_estado_25_pulo_contra_montado:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      if (obj[PASSO_DO_SCRIPT] != 1) {
LAB_0002438a:
        if ((obj[COLISAO] & 0x10) != 0) goto code_r0x00023d7e;
        FUN_0002484c();
        return;
      }
      if (obj[DURACAO_DO_PASSO] == 1) {
        obj[VEL_Y] = 0xfc;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
        goto LAB_0002438a;
      }
    }
    break;
  case 0x2e:
esqueleto_1_golpe_1:
    obj[ESTADO] = 0x12;
    FUN_0002446e();
    return;
  case 0x2f:
    obj[ESTADO] = 0x13;
    FUN_0002446e();
    return;
  case 0x30:
    obj[ESTADO] = 0x14;
    FUN_0002446e();
    return;
  case 0x31:
  case 0x33:
    obj[ESTADO] = 0x15;
    FUN_0002446e();
    return;
  case 0x32:
    obj[ESTADO] = 0x16;
    FUN_0002446e();
    return;
  case 0x34:
    iVar12 = (unaff_D5 & 0xffff) * (uint)*unaff_A3;
    *a5 = (*a5 << unaff_D3) >> 0x20 - iVar12 &
                ~((1 << iVar12) + -1 << (0x20 - unaff_D3) - iVar12);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x35:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x0002484c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar3 = sub_0ADB2();
    if (cVar3 == '\0') goto LAB_000248b4;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $23CBC  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00024206) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void esqueleto_1(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  uint unaff_D5;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  ushort *unaff_A3;
  undefined4 *puVar11;
  int iVar12;
  uint *a5;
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
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  restaura_posicao();
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_02451a_0002496a + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_24768();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
  sVar8 = (short)unaff_D3;
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002484c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002484c();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      esqueleto_1_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_000243ca;
      if (*(char *)(iVar12 + 1) == '\0') break;
LAB_00023de8:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      obj[ACEL_Z] = 0x10;
      obj[0x49] = 0;
esqueleto_1_estado_01_perseguindo:
      esqueleto_1_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_000243ca;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x00023d7e;
      if (obj[DURACAO_DO_PASSO] != 1) {
        if (4 < obj[DURACAO_DO_PASSO]) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002484c();
          return;
        }
        break;
      }
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar8 = -0x28;
      puVar13 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) {
LAB_00023efa:
        puVar11 = puVar13;
        uVar4 = (sVar8 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
        sVar2 = *(short *)(puVar11 + 0xc);
        if (sVar8 == 0) {
          sVar2 = sVar2 + 1;
        }
        uVar7 = sVar2 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar8 == 0)) goto LAB_00023f54;
        if (-1 < sVar8) {
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) {
            unaff_D3 = (uint)(ushort)-uVar4;
            goto LAB_00023f30;
          }
          goto LAB_00023f54;
        }
        unaff_D3 = (uint)uVar4;
        if ((short)uVar4 < 0) goto LAB_00023f54;
LAB_00023f30:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_00023f54;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00023f54;
        obj[0x3c] = 1;
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00024c10;
      }
      else {
        sVar8 = -0x28;
        puVar13 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_00023efa;
        sVar8 = 0;
        sVar2 = 2;
        sVar6 = 6;
        pcVar9 = (char *)&vaga_p1_esquerda;
        puVar11 = &objeto_jogador2;
        puVar13 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar6 = 2;
          pcVar9 = (char *)&vaga_p2_esquerda;
          puVar11 = (undefined4 *)0xffffc000;
          puVar13 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
        goto LAB_00023efa;
        uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000248ee +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar12 + sVar6);
        if ((*(uint *)(iVar12 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000248ee + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00024010();
          return;
        }
LAB_00023f54:
        if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar4 < 0)))) {
          sVar2 = sub_23F7E();
          if (-1 < sVar2) {
            FUN_00024010();
            return;
          }
        }
        else {
          sVar2 = sub_23F7E();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00024010();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x40;
        sVar8 = -sVar8;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00024bbc;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      if (-1 < sVar8) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
esqueleto_1_estado_02_investida:
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_00024160;
LAB_00024192:
        if (obj[0x3c] != 0) {
          if ((contador_de_quadros & 4) != 0) {
            obj[ESTADO] = 5;
            ppuVar10 = &PTR_DAT_00025150;
            goto LAB_0002423c;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00025076;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
esqueleto_1_estado_03_salto_da_investida:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_00023de8;
      }
      if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
      goto LAB_00024192;
LAB_00024160:
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      if (obj[DURACAO_DO_PASSO] == 1) {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_00023de8;
      }
      obj[ESTADO] = 4;
      ppuVar10 = (undefined **)&DAT_0002508e;
LAB_0002423c:
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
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
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x10;
      obj[COLISAO] = obj[COLISAO] & 0xef;
esqueleto_1_estado_04_salto_de_degrau:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (obj[ESTADO] != 4) {
          obj[VEL_Y] = 0xf8;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[ESTADO] = 0x19;
          obj[ALVO_VEL_X] = 0xfe;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002484c();
            return;
          }
          break;
        }
        obj[VEL_Y] = 0xfa;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar5 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar5 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
        FUN_0002484c();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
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
        FUN_0002484c();
        return;
      }
code_r0x00023d7e:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
      obj[PASSO_DO_SCRIPT] = obj[PASSO_DO_SCRIPT] & 1;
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
    goto esqueleto_1_estado_01_perseguindo;
  case 2:
    goto esqueleto_1_estado_02_investida;
  case 3:
    goto esqueleto_1_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto esqueleto_1_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00023d7e();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0002484c();
      return;
    }
LAB_00024704:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002531a;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000252ea;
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
    if (obj[PASSO_DO_SCRIPT] == 4) {
      sVar8 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_0002484c();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
        sub_195E2();
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00024704;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00023d7e();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_247B0();
      esqueleto_1_estado_15_sumindo();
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
        obj[PALETA] = 0x72;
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
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00023d7e;
      esqueleto_1_estado_26_sem_uso();
      if (sVar8 < 0) {
        FUN_0002484c();
        return;
      }
LAB_000243ca:
      if ((short)unaff_D3 == 0x10) {
        obj[0x8b] = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    break;
  case 0x18:
    obj[0xd] = obj[0xd] | 0x80;
    if (obj[PASSO_DO_SCRIPT] == 0) {
      if (1 < obj[DURACAO_DO_PASSO]) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00023d7e;
        esqueleto_1_estado_26_sem_uso();
        if (sVar8 < 0) {
          FUN_0002484c();
          return;
        }
        goto LAB_000243ca;
      }
    }
    else if ((obj[PASSO_DO_SCRIPT] == 10) && (obj[DURACAO_DO_PASSO] < 2)) {
      obj[0x8b] = 0x75;
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    break;
  case 0x19:
    goto esqueleto_1_estado_25_pulo_contra_montado;
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) != ((byte)contador_de_quadros & 3)) {
      return;
    }
    sub_0AC94();
    if (sVar8 < 0) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto esqueleto_1_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_000251ca;
      goto LAB_0002456e;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_000251ee;
LAB_0002456e:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0002521e;
    goto LAB_0002456e;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0002521e;
    goto LAB_0002456e;
  case 0x1f:
  case 0x20:
esqueleto_1_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00025242;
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
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002528a;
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
  case 0x26:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x29:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2a:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto esqueleto_1_golpe_1;
    if ((contador_de_quadros & 4) == 0) {
      obj[ESTADO] = 0x10;
      FUN_0002446e();
      return;
    }
    if ((contador_de_quadros & 8) == 0) {
      esqueleto_1_golpe_4();
      return;
    }
    obj[ESTADO] = 0x19;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000250d6;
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
esqueleto_1_estado_25_pulo_contra_montado:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      if (obj[PASSO_DO_SCRIPT] != 1) {
LAB_0002438a:
        if ((obj[COLISAO] & 0x10) != 0) goto code_r0x00023d7e;
        FUN_0002484c();
        return;
      }
      if (obj[DURACAO_DO_PASSO] == 1) {
        obj[VEL_Y] = 0xfc;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
        goto LAB_0002438a;
      }
    }
    break;
  case 0x2e:
esqueleto_1_golpe_1:
    obj[ESTADO] = 0x12;
    FUN_0002446e();
    return;
  case 0x2f:
    obj[ESTADO] = 0x13;
    FUN_0002446e();
    return;
  case 0x30:
    obj[ESTADO] = 0x14;
    FUN_0002446e();
    return;
  case 0x31:
  case 0x33:
    obj[ESTADO] = 0x15;
    FUN_0002446e();
    return;
  case 0x32:
    obj[ESTADO] = 0x16;
    FUN_0002446e();
    return;
  case 0x34:
    iVar12 = (unaff_D5 & 0xffff) * (uint)*unaff_A3;
    *a5 = (*a5 << unaff_D3) >> 0x20 - iVar12 &
                ~((1 << iVar12) + -1 << (0x20 - unaff_D3) - iVar12);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x35:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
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
    cVar3 = sub_0ADB2();
    if (cVar3 == '\0') goto LAB_000248b4;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $23DAA */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_00_parado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    sVar5 = (short)unaff_D3;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_0002484c();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002484c();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    esqueleto_1_estado_26_sem_uso();
    if (-1 < sVar5) {
LAB_000243ca:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x0002484c:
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
        if (cVar2 == '\0') goto LAB_000248b4;
        if (*(char *)(obj + ESTADO) == '\x10') {
          *(undefined1 *)(obj + ESTADO) = 0x11;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
          goto LAB_000248b4;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_000248b4:
      desenha_base_centro();
      return;
    }
LAB_00023de8:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    *(undefined2 *)(obj + ACEL_Z) = 0x1000;
    esqueleto_1_estado_26_sem_uso();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_000243ca;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00023d7e;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002484c();
        return;
      }
      goto code_r0x0002484c;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00023f30;
        }
        goto LAB_00023f54;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00023f54;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024c10;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00023efa;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000248ee +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000248ee +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00024010();
        return;
      }
LAB_00023f54:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          FUN_00024010();
          return;
        }
      }
      else {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00024010();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024bbc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + TEMPORIZADOR)) {
      if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
      if (*(char *)(obj + 0x3c) != '\0') {
        if (((byte)contador_de_quadros & 4) != 0) {
          *(undefined1 *)(obj + ESTADO) = 5;
          ppuVar9 = &PTR_DAT_00025150;
          goto LAB_0002423c;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00025076;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x0002484c;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_00023de8;
    }
    if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002484c;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00023de8;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    ppuVar9 = (undefined **)&DAT_0002508e;
LAB_0002423c:
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002484c;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        if (*(char *)(obj + ESTADO) == '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto LAB_000242c2;
        }
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002484c();
          return;
        }
      }
      goto code_r0x0002484c;
    }
LAB_000242c2:
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_0002484c();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0002484c();
      return;
    }
FUN_00023d7e:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
    *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $23E04 */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_01_perseguindo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    esqueleto_1_estado_26_sem_uso();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) {
LAB_000243ca:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_00023d7e:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002484c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002484c();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_1_estado_26_sem_uso();
      if (sVar5 < 0) {
        if (*(char *)(unaff_A4 + 1) != '\0') goto LAB_00023de8;
code_r0x0002484c:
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
          if (cVar2 == '\0') goto LAB_000248b4;
          if (*(char *)(obj + ESTADO) == '\x10') {
            *(undefined1 *)(obj + ESTADO) = 0x11;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
            goto LAB_000248b4;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_000248b4:
        desenha_base_centro();
        return;
      }
      goto LAB_000243ca;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002484c();
        return;
      }
      goto code_r0x0002484c;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00023f30;
        }
        goto LAB_00023f54;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00023f54;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024c10;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00023efa;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000248ee +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000248ee +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00024010();
        return;
      }
LAB_00023f54:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          FUN_00024010();
          return;
        }
      }
      else {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00024010();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024bbc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (*(short *)(obj + TEMPORIZADOR) < 0) {
      if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00023de8;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002508e;
LAB_0002423c:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_000242c2:
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
              FUN_0002484c();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_0002484c();
              return;
            }
            goto FUN_00023d7e;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
            if (*(char *)(obj + ESTADO) == '\x04') {
              *(undefined2 *)(obj + VEL_Y) = 64000;
              *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
              goto LAB_000242c2;
            }
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002484c();
              return;
            }
          }
        }
      }
      goto code_r0x0002484c;
    }
    if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
    if (*(char *)(obj + 0x3c) != '\0') {
      if (((byte)contador_de_quadros & 4) == 0) {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00025076;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x0002484c;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        goto LAB_00023de8;
      }
      *(undefined1 *)(obj + ESTADO) = 5;
      ppuVar9 = &PTR_DAT_00025150;
      goto LAB_0002423c;
    }
LAB_00023de8:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    *(undefined2 *)(obj + ACEL_Z) = 0x1000;
  } while( true );
}

/* $23F7E */
undefined4 sub_23F7E(void)

{
  undefined4 uVar1;
  short sVar2;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  short sVar5;
  short unaff_D7w;
  byte *obj;
  
  if (in_D1w < 0) {
    if (obj[ESPERA] != 0) {
      uVar1 = sub_23FC8();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x00023fc8;
      uVar4 = unaff_D6w | 2;
      goto LAB_00023fcc;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_00023fcc;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_00023fdc;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00023fc8:
    uVar4 = unaff_D6w | 1;
LAB_00023fcc:
    if (unaff_D2w == 0) goto LAB_00023fdc;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00023fdc:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 2;
    sVar5 = sVar5 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2 << 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5 << 2;
  return 0;
}

/* $23FC8 */
undefined4 sub_23FC8(void)

{
  short sVar1;
  short unaff_D2w;
  ushort unaff_D6w;
  ushort uVar2;
  short sVar3;
  byte *obj;
  
  uVar2 = unaff_D6w | 1;
  if (unaff_D2w != 0) {
    if (unaff_D2w < 0) {
      uVar2 = unaff_D6w | 5;
    }
    else {
      uVar2 = unaff_D6w | 9;
    }
  }
  sVar3 = (uVar2 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a4 + sVar3);
  sVar3 = *(short *)(&DAT_000198a6 + sVar3);
  if ((*obj & 8) == 0) {
    sVar1 = sVar1 * 2;
    sVar3 = sVar3 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1 << 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar3 << 2;
  return 0;
}

/* $24148 */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_02_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  while( true ) {
    sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    sVar1 = (short)unaff_D3;
    if (-1 < *(short *)(obj + TEMPORIZADOR)) break;
    if (-1 < sVar7) goto LAB_00024192;
LAB_00024160:
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002484c;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00023de8;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    ppuVar9 = (undefined **)&DAT_0002508e;
LAB_0002423c:
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002484c;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        if (*(char *)(obj + ESTADO) == '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto LAB_000242c2;
        }
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002484c();
          return;
        }
      }
      goto code_r0x0002484c;
    }
LAB_000242c2:
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_0002484c();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0002484c();
      return;
    }
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002484c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002484c();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_1_estado_26_sem_uso();
      if (-1 < sVar1) {
LAB_000243ca:
        if (sVar1 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar1 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002484c;
LAB_00023de8:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_1_estado_26_sem_uso();
      if (-1 < sVar1) goto LAB_000243ca;
    } while (*(char *)(unaff_A4 + 1) == '\0');
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002484c();
        return;
      }
      goto code_r0x0002484c;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar7 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
      puVar10 = puVar11;
      uVar3 = (sVar7 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar7 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar6 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00023f54;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00023f30;
        }
        goto LAB_00023f54;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
      uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_00023f54;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024c10;
    }
    else {
      sVar7 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00023efa;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000248ee +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar5);
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_000248ee +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00024010();
        return;
      }
LAB_00023f54:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          FUN_00024010();
          return;
        }
      }
      else {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00024010();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024bbc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar7) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  }
  if (-1 < sVar7) goto LAB_00024160;
LAB_00024192:
  if (*(char *)(obj + 0x3c) == '\0') goto LAB_00023de8;
  if (((byte)contador_de_quadros & 4) != 0) {
    *(undefined1 *)(obj + ESTADO) = 5;
    ppuVar9 = &PTR_DAT_00025150;
    goto LAB_0002423c;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined **)(obj + SCRIPT) = &DAT_00025076;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
  }
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) goto LAB_00023de8;
  if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    goto LAB_00023de8;
  }
code_r0x0002484c:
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
    if (cVar2 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $241E0 */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_03_salto_da_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002484c:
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
          if (cVar2 == '\0') goto LAB_000248b4;
          if (*(char *)(obj + ESTADO) == '\x10') {
            *(undefined1 *)(obj + ESTADO) = 0x11;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
            goto LAB_000248b4;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_000248b4:
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_00023de8:
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_1_estado_26_sem_uso();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000243ca;
      if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00023d7e:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002484c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002484c();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_1_estado_26_sem_uso();
      if (-1 < sVar5) {
LAB_000243ca:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002484c;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002484c();
        return;
      }
      goto code_r0x0002484c;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00023f30;
        }
        goto LAB_00023f54;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00023f54;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024c10;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00023efa;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000248ee +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000248ee +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00024010();
        return;
      }
LAB_00023f54:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          FUN_00024010();
          return;
        }
      }
      else {
        sVar1 = sub_23F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00024010();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00024bbc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (*(short *)(obj + TEMPORIZADOR) < 0) {
      if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002484c;
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002508e;
        goto LAB_0002423c;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00023de8;
    }
    if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
    if (*(char *)(obj + 0x3c) == '\0') goto LAB_00023de8;
    if (((byte)contador_de_quadros & 4) != 0) {
      *(undefined1 *)(obj + ESTADO) = 5;
      ppuVar9 = &PTR_DAT_00025150;
LAB_0002423c:
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002484c;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002484c;
        if (*(char *)(obj + ESTADO) != '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 0xf800;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + ESTADO) = 0x19;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002484c();
            return;
          }
          goto code_r0x0002484c;
        }
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        FUN_0002484c();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0002484c();
        return;
      }
      goto FUN_00023d7e;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00025076;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    }
  } while( true );
}

/* $2426C */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_04_salto_de_degrau(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
code_r0x0002426c:
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002484c;
      if (*(char *)(obj + ESTADO) != '\x04') {
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002484c();
          return;
        }
        goto code_r0x0002484c;
      }
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_0002484c();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0002484c();
      return;
    }
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002484c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002484c();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_1_estado_26_sem_uso();
      if (-1 < sVar5) {
LAB_000243ca:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_1_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000243ca;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002484c();
            return;
          }
          goto code_r0x0002484c;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00023f30;
            }
            goto LAB_00023f54;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00023f54;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024c10;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00023efa;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000248ee +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000248ee +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00024010();
            return;
          }
LAB_00023f54:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              FUN_00024010();
              return;
            }
          }
          else {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00024010();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024bbc;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + TEMPORIZADOR) < 0) {
          if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
            *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002484c;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            ppuVar9 = (undefined **)&DAT_0002508e;
            goto LAB_0002423c;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
        }
        else {
          if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00025150;
LAB_0002423c:
              *(undefined ***)(obj + SCRIPT) = ppuVar9;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + VEL_Z) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0x10;
              *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
              goto code_r0x0002426c;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00025076;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x0002484c;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
        }
      }
    } while( true );
  }
code_r0x0002484c:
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
    if (cVar2 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $24368 */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_25_pulo_contra_montado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_0002438a:
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        FUN_0002484c();
        return;
      }
FUN_00023d7e:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002484c();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002484c();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        esqueleto_1_estado_26_sem_uso();
        if (-1 < sVar5) {
LAB_000243ca:
          if (sVar5 == 0x10) {
            *(undefined1 *)(obj + 0x8b) = 0x71;
            libera_paleta();
                    /* WARNING: Subroutine does not return */
            aloca_paleta();
          }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002484c;
LAB_00023de8:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_1_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000243ca;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00023d7e;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002484c();
            return;
          }
          goto code_r0x0002484c;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00023f30;
            }
            goto LAB_00023f54;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00023f54;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024c10;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00023efa;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000248ee +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000248ee +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00024010();
            return;
          }
LAB_00023f54:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              FUN_00024010();
              return;
            }
          }
          else {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00024010();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024bbc;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00025150;
              goto LAB_0002423c;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00025076;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x0002484c;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00023de8;
        }
        if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002484c;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00023de8;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002508e;
LAB_0002423c:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002484c;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002484c;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002484c();
              return;
            }
            goto code_r0x0002484c;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_0002484c();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0002484c();
          return;
        }
      } while( true );
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + VEL_Y) = 0xfc00;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      goto LAB_0002438a;
    }
  }
code_r0x0002484c:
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
    if (cVar2 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $24398 */
void esqueleto_1_estado_26_sem_uso(void)

{
  short unaff_D3w;
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  sub_0AC94();
  if (-1 < unaff_D3w) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $243E0 */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_golpe_0(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  if (*(char *)(obj + ESTADO) == '\x11') {
    *(undefined1 *)(obj + ESTADO) = 0x12;
    FUN_0002446e();
    return;
  }
  if (((byte)contador_de_quadros & 4) == 0) {
    *(undefined1 *)(obj + ESTADO) = 0x10;
    FUN_0002446e();
    return;
  }
  if (((byte)contador_de_quadros & 8) == 0) {
    esqueleto_1_golpe_4();
    return;
  }
  *(undefined1 *)(obj + ESTADO) = 0x19;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000250d6;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_0002438a:
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        FUN_0002484c();
        return;
      }
FUN_00023d7e:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002484c();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002484c();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        esqueleto_1_estado_26_sem_uso();
        if (-1 < sVar5) {
LAB_000243ca:
          if (sVar5 == 0x10) {
            *(undefined1 *)(obj + 0x8b) = 0x71;
            libera_paleta();
                    /* WARNING: Subroutine does not return */
            aloca_paleta();
          }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002484c;
LAB_00023de8:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_1_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000243ca;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00023d7e;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002484c();
            return;
          }
          goto code_r0x0002484c;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00023f30;
            }
            goto LAB_00023f54;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00023f54;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024c10;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00023efa;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000248ee +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000248ee +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00024010();
            return;
          }
LAB_00023f54:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              FUN_00024010();
              return;
            }
          }
          else {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00024010();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024bbc;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00025150;
              goto LAB_0002423c;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00025076;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x0002484c;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00023de8;
        }
        if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002484c;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00023de8;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002508e;
LAB_0002423c:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002484c;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002484c;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002484c();
              return;
            }
            goto code_r0x0002484c;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_0002484c();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0002484c();
          return;
        }
      } while( true );
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + VEL_Y) = 0xfc00;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      goto LAB_0002438a;
    }
  }
code_r0x0002484c:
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
    if (cVar2 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $24408 */
void esqueleto_1_golpe_1(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x12;
  FUN_0002446e();
  return;
}

/* $24414 */
void esqueleto_1_golpe_2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x13;
  FUN_0002446e();
  return;
}

/* $24420 */
void esqueleto_1_golpe_3(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x14;
  FUN_0002446e();
  return;
}

/* $2442C */
void esqueleto_1_golpe_4(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x15;
  FUN_0002446e();
  return;
}

/* $24438 */
void esqueleto_1_golpe_5(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  FUN_0002446e();
  return;
}

/* $2449C */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_16_ataque_1(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  sVar5 = (short)unaff_D3;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      esqueleto_1_estado_26_sem_uso();
      if (sVar5 < 0) {
        FUN_0002484c();
        return;
      }
LAB_000243ca:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
      return;
    }
FUN_00023d7e:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002484c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002484c();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_1_estado_26_sem_uso();
      if (-1 < sVar5) goto LAB_000243ca;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00023de8:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_1_estado_26_sem_uso();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000243ca;
      if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00023d7e;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002484c();
          return;
        }
        break;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x28;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        sVar1 = *(short *)(puVar10 + 0xc);
        if (sVar5 == 0) {
          sVar1 = sVar1 + 1;
        }
        uVar7 = sVar1 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00023f30;
          }
          goto LAB_00023f54;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00023f54;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
        ppuVar9 = &PTR_DAT_00024c10;
      }
      else {
        sVar5 = -0x28;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar10 = &objeto_jogador2;
        puVar11 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar10 = (undefined4 *)0xffffc000;
          puVar11 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00023efa;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000248ee +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000248ee +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00024010();
          return;
        }
LAB_00023f54:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_23F7E();
          if (-1 < sVar1) {
            FUN_00024010();
            return;
          }
        }
        else {
          sVar1 = sub_23F7E();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00024010();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x40;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
        ppuVar9 = &PTR_DAT_00024bbc;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
        if (*(char *)(obj + 0x3c) != '\0') {
          if (((byte)contador_de_quadros & 4) != 0) {
            *(undefined1 *)(obj + ESTADO) = 5;
            ppuVar9 = &PTR_DAT_00025150;
            goto LAB_0002423c;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00025076;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            break;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
        goto LAB_00023de8;
      }
      if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_00023de8;
      }
      *(undefined1 *)(obj + ESTADO) = 4;
      ppuVar9 = (undefined **)&DAT_0002508e;
LAB_0002423c:
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(obj + ESTADO) != '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 0xf800;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + ESTADO) = 0x19;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002484c();
            return;
          }
          break;
        }
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        FUN_0002484c();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0002484c();
        return;
      }
    } while( true );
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
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $244C0 */
/* WARNING: Removing unreachable block (ram,0x00024206) */

void esqueleto_1_estado_24_ataque_giratorio(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  sVar5 = (short)unaff_D3;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
        esqueleto_1_estado_26_sem_uso();
        if (sVar5 < 0) {
          FUN_0002484c();
          return;
        }
LAB_000243ca:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000243de. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0243e0_000249b2 + (int)(short)(sVar5 << 2)))();
        return;
      }
FUN_00023d7e:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00024a54;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002484c();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002484c();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        esqueleto_1_estado_26_sem_uso();
        if (-1 < sVar5) goto LAB_000243ca;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00023de8:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_1_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000243ca;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00023d7e;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002484c();
            return;
          }
          break;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00023efa:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00023f54;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00023f30;
            }
            goto LAB_00023f54;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00023f54;
LAB_00023f30:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00023f54;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00023f54;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024c10;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00023efa;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00023efa;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000248ee +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000248ee +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00024010();
            return;
          }
LAB_00023f54:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              FUN_00024010();
              return;
            }
          }
          else {
            sVar1 = sub_23F7E();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00024010();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00024bbc;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_00024160;
LAB_00024192:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00025150;
              goto LAB_0002423c;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00025076;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00023de8;
        }
        if (-1 < sVar5) goto LAB_00024192;
LAB_00024160:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00023de8;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002508e;
LAB_0002423c:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002484c();
              return;
            }
            break;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_0002484c();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0002508e;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0002484c();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\n') && (*(byte *)(obj + DURACAO_DO_PASSO) < 2)) {
    *(undefined1 *)(obj + 0x8b) = 0x75;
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
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $2451A */
void esqueleto_1_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_000251ca;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_000251ee;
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
  *(undefined **)(obj + SCRIPT) = &DAT_00025242;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $24540 */
void esqueleto_1_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000251ee;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $24554 */
void esqueleto_1_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002521e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $24562 */
void esqueleto_1_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002521e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $245A8 */
void esqueleto_1_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00023d7e();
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
    if (cVar1 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $245C2 */
void esqueleto_1_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00025242;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $245D4 */
void sub_245D4(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00025242;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $24650 */
void esqueleto_1_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0002484c();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_000252ea;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002531a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2465E */
void esqueleto_1_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002528a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $24694 */
void esqueleto_1_estado_12_arremessado(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 4) {
    sVar1 = -0x20;
    uVar3 = 0xfd00;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x20;
      uVar3 = 0x300;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
    *(undefined2 *)(obj + VEL_Y) = 0xfe00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_0002484c();
    return;
  }
  if ((3 < *(byte *)(obj + PASSO_DO_SCRIPT)) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
    desconta_energia();
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
    if (*(char *)(obj + ENERGIA) == '\0') {
      sub_195E2();
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    ram_ECA5 = 1;
    if (*(char *)(obj + ENERGIA) != '\0') {
      *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined **)(obj + SCRIPT) = &DAT_000252ea;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002531a;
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
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $2474E */
void esqueleto_1_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00023d7e();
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
    if (cVar1 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $24768 */
void sub_24768(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002531a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $247A4 */
void esqueleto_1_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_247B0();
    esqueleto_1_estado_15_sumindo();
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
    if (cVar1 == '\0') goto LAB_000248b4;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $247B0 */
void sub_247B0(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0002533e;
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

/* $247F6 */
void esqueleto_1_estado_15_sumindo(void)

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
      obj[PALETA] = 0x72;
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
    if (cVar2 == '\0') goto LAB_000248b4;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00024cee;
      goto LAB_000248b4;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_000248b4:
  desenha_base_centro();
  return;
}

/* $248BA */
void sub_248BA(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $25352 */
void cria_objeto_25352(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x28;
  *(undefined1 *)(obj + PALETA) = 0x70;
  sub_253B6();
  sub_0C174();
  cria_arma();
  return;
}

/* $2536E */
void cria_objeto_2536E(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x18;
  *(undefined1 *)(obj + PALETA) = 0x6f;
  sub_253B6();
  sub_0C174();
  cria_arma();
  return;
}

/* $2538A */
void cria_objeto_2538A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x18;
  *(undefined1 *)(obj + PALETA) = 0x6f;
  sub_253B6();
  *(code **)(obj + MANIPULADOR) = esqueleto_saindo_2;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000261cc;
  sub_0C174();
  cria_arma();
  return;
}

/* $253B6 */
void sub_253B6(void)

{
  int obj;
  
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) {
    *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 1;
  }
  *(code **)(obj + MANIPULADOR) = esqueleto_2;
  *(undefined **)(obj + SCRIPT) = &DAT_00026220;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x3f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $253F6  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000259d2) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void esqueleto_saindo_2(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  uint unaff_D5;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  ushort *unaff_A3;
  undefined4 *puVar11;
  int iVar12;
  uint *a5;
  undefined4 *puVar13;
  byte *obj;
  
  restaura_posicao();
  obj[GOLPE_RECEBIDO] = 0xff;
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
      sVar8 = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
      *(short *)(obj + PARAMETRO_DE_APARICAO) = sVar8;
      if (sVar8 != 0) {
        return;
      }
    }
    else if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
      return;
    }
    obj[PARAMETRO_DE_APARICAO] = 0;
    obj[0x75] = 0;
    sub_23B02();
  }
  if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) goto code_r0x00026018;
  obj[GOLPE_RECEBIDO] = 0;
  *(code **)(obj + MANIPULADOR) = esqueleto_2;
  obj[ESTADO] = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00026220;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 1;
  obj[DIRECAO_B7_COSTAS_B4] = 0x80;
  if ((ram_ECCC != '\0') && ((obj[ESTADO] != 0xe && (obj[ESTADO] != 0xf)))) {
    sub_0A83A();
    return;
  }
  if (magia_em_curso != '\0') {
    if ((obj[ESTADO] != 0xe) && (obj[ESTADO] != 0xf)) {
      sub_0A8A0();
      return;
    }
    desenha_base_centro();
    return;
  }
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  restaura_posicao();
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_025ce6_00026136 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_25F34();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
  sVar8 = (short)unaff_D3;
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00026018();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00026018();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      esqueleto_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00025b96;
      if (*(char *)(iVar12 + 1) == '\0') break;
LAB_000255b4:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      obj[ACEL_Z] = 0x10;
      obj[0x49] = 0;
esqueleto_2_estado_01_perseguindo:
      esqueleto_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00025b96;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x0002554a;
      if (obj[DURACAO_DO_PASSO] != 1) {
        if (4 < obj[DURACAO_DO_PASSO]) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00026018();
          return;
        }
        break;
      }
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar8 = -0x28;
      puVar13 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) {
LAB_000256c6:
        puVar11 = puVar13;
        uVar4 = (sVar8 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
        sVar2 = *(short *)(puVar11 + 0xc);
        if (sVar8 == 0) {
          sVar2 = sVar2 + 1;
        }
        uVar7 = sVar2 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar8 == 0)) goto LAB_00025720;
        if (-1 < sVar8) {
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) {
            unaff_D3 = (uint)(ushort)-uVar4;
            goto LAB_000256fc;
          }
          goto LAB_00025720;
        }
        unaff_D3 = (uint)uVar4;
        if ((short)uVar4 < 0) goto LAB_00025720;
LAB_000256fc:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_00025720;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00025720;
        obj[0x3c] = 1;
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_000263dc;
      }
      else {
        sVar8 = -0x28;
        puVar13 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_000256c6;
        sVar8 = 0;
        sVar2 = 2;
        sVar6 = 6;
        pcVar9 = (char *)&vaga_p1_esquerda;
        puVar11 = &objeto_jogador2;
        puVar13 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar6 = 2;
          pcVar9 = (char *)&vaga_p2_esquerda;
          puVar11 = (undefined4 *)0xffffc000;
          puVar13 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
        goto LAB_000256c6;
        uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000260ba +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar12 + sVar6);
        if ((*(uint *)(iVar12 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000260ba + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_000257dc();
          return;
        }
LAB_00025720:
        if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar4 < 0)))) {
          sVar2 = sub_2574A();
          if (-1 < sVar2) {
            FUN_000257dc();
            return;
          }
        }
        else {
          sVar2 = sub_2574A();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000257dc();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x40;
        sVar8 = -sVar8;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00026388;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      if (-1 < sVar8) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
esqueleto_2_estado_02_investida:
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_0002592c;
LAB_0002595e:
        if (obj[0x3c] != 0) {
          if ((contador_de_quadros & 4) != 0) {
            obj[ESTADO] = 5;
            ppuVar10 = &PTR_DAT_0002691c;
            goto LAB_00025a08;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00026842;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
esqueleto_2_estado_03_salto_da_investida:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_000255b4;
      }
      if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
      goto LAB_0002595e;
LAB_0002592c:
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      if (obj[DURACAO_DO_PASSO] == 1) {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_000255b4;
      }
      obj[ESTADO] = 4;
      ppuVar10 = (undefined **)&DAT_0002685a;
LAB_00025a08:
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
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
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x10;
      obj[COLISAO] = obj[COLISAO] & 0xef;
esqueleto_2_estado_04_salto_de_degrau:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (obj[ESTADO] != 4) {
          obj[VEL_Y] = 0xf8;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[ESTADO] = 0x19;
          obj[ALVO_VEL_X] = 0xfe;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00026018();
            return;
          }
          break;
        }
        obj[VEL_Y] = 0xfa;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar5 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar5 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
        FUN_00026018();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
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
        FUN_00026018();
        return;
      }
code_r0x0002554a:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00026220;
      obj[PASSO_DO_SCRIPT] = obj[PASSO_DO_SCRIPT] & 1;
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
    goto esqueleto_2_estado_01_perseguindo;
  case 2:
    goto esqueleto_2_estado_02_investida;
  case 3:
    goto esqueleto_2_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto esqueleto_2_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0002554a();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00026018();
      return;
    }
LAB_00025ed0:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026ae6;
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
    *(undefined **)(obj + SCRIPT) = &DAT_00026ab6;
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
    if (obj[PASSO_DO_SCRIPT] == 4) {
      sVar8 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00026018();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
        sub_195E2();
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00025ed0;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0002554a();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_25F7C();
      esqueleto_2_estado_15_sumindo();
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
        obj[PALETA] = 0x72;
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
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002554a;
      esqueleto_2_estado_26_sem_uso();
      if (sVar8 < 0) {
        FUN_00026018();
        return;
      }
LAB_00025b96:
      if ((short)unaff_D3 == 0x10) {
        obj[0x8b] = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    break;
  case 0x18:
    obj[0xd] = obj[0xd] | 0x80;
    if (obj[PASSO_DO_SCRIPT] == 0) {
      if (1 < obj[DURACAO_DO_PASSO]) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002554a;
        esqueleto_2_estado_26_sem_uso();
        if (sVar8 < 0) {
          FUN_00026018();
          return;
        }
        goto LAB_00025b96;
      }
    }
    else if ((obj[PASSO_DO_SCRIPT] == 10) && (obj[DURACAO_DO_PASSO] < 2)) {
      obj[0x8b] = 0x75;
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    break;
  case 0x19:
    goto esqueleto_2_estado_25_pulo_contra_montado;
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) != ((byte)contador_de_quadros & 3)) {
      return;
    }
    sub_0AC94();
    if (sVar8 < 0) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto esqueleto_2_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_00026996;
      goto LAB_00025d3a;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_000269ba;
LAB_00025d3a:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_000269ea;
    goto LAB_00025d3a;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_000269ea;
    goto LAB_00025d3a;
  case 0x1f:
  case 0x20:
esqueleto_2_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00026a0e;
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
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026a56;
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
  case 0x26:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x29:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2a:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto esqueleto_2_golpe_1;
    if ((contador_de_quadros & 4) == 0) {
      obj[ESTADO] = 0x10;
      FUN_00025c3a();
      return;
    }
    if ((contador_de_quadros & 8) == 0) {
      esqueleto_2_golpe_4();
      return;
    }
    obj[ESTADO] = 0x19;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000268a2;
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
esqueleto_2_estado_25_pulo_contra_montado:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      if (obj[PASSO_DO_SCRIPT] != 1) {
LAB_00025b56:
        if ((obj[COLISAO] & 0x10) != 0) goto code_r0x0002554a;
        FUN_00026018();
        return;
      }
      if (obj[DURACAO_DO_PASSO] == 1) {
        obj[VEL_Y] = 0xfc;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
        goto LAB_00025b56;
      }
    }
    break;
  case 0x2e:
esqueleto_2_golpe_1:
    obj[ESTADO] = 0x12;
    FUN_00025c3a();
    return;
  case 0x2f:
    obj[ESTADO] = 0x13;
    FUN_00025c3a();
    return;
  case 0x30:
    obj[ESTADO] = 0x14;
    FUN_00025c3a();
    return;
  case 0x31:
  case 0x33:
    obj[ESTADO] = 0x15;
    FUN_00025c3a();
    return;
  case 0x32:
    obj[ESTADO] = 0x16;
    FUN_00025c3a();
    return;
  case 0x34:
    iVar12 = (unaff_D5 & 0xffff) * (uint)*unaff_A3;
    *a5 = (*a5 << unaff_D3) >> 0x20 - iVar12 &
                ~((1 << iVar12) + -1 << (0x20 - unaff_D3) - iVar12);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x35:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00026018:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar3 = sub_0ADB2();
    if (cVar3 == '\0') goto LAB_00026080;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $2546C  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000259d2) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void esqueleto_2(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  uint unaff_D5;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  ushort *unaff_A3;
  undefined4 *puVar11;
  int iVar12;
  uint *a5;
  undefined4 *puVar13;
  byte *obj;
  
  if (((ram_ECCC != '\0') && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) {
    sub_0A83A();
    return;
  }
  if (magia_em_curso != '\0') {
    if ((obj[ESTADO] != 0xe) && (obj[ESTADO] != 0xf)) {
      sub_0A8A0();
      return;
    }
    desenha_base_centro();
    return;
  }
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  restaura_posicao();
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_025ce6_00026136 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_25F34();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
  sVar8 = (short)unaff_D3;
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00026018();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00026018();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      esqueleto_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00025b96;
      if (*(char *)(iVar12 + 1) == '\0') break;
LAB_000255b4:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      obj[ACEL_Z] = 0x10;
      obj[0x49] = 0;
esqueleto_2_estado_01_perseguindo:
      esqueleto_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00025b96;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x0002554a;
      if (obj[DURACAO_DO_PASSO] != 1) {
        if (4 < obj[DURACAO_DO_PASSO]) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00026018();
          return;
        }
        break;
      }
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar8 = -0x28;
      puVar13 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) {
LAB_000256c6:
        puVar11 = puVar13;
        uVar4 = (sVar8 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
        sVar2 = *(short *)(puVar11 + 0xc);
        if (sVar8 == 0) {
          sVar2 = sVar2 + 1;
        }
        uVar7 = sVar2 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar8 == 0)) goto LAB_00025720;
        if (-1 < sVar8) {
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) {
            unaff_D3 = (uint)(ushort)-uVar4;
            goto LAB_000256fc;
          }
          goto LAB_00025720;
        }
        unaff_D3 = (uint)uVar4;
        if ((short)uVar4 < 0) goto LAB_00025720;
LAB_000256fc:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_00025720;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00025720;
        obj[0x3c] = 1;
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_000263dc;
      }
      else {
        sVar8 = -0x28;
        puVar13 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_000256c6;
        sVar8 = 0;
        sVar2 = 2;
        sVar6 = 6;
        pcVar9 = (char *)&vaga_p1_esquerda;
        puVar11 = &objeto_jogador2;
        puVar13 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar6 = 2;
          pcVar9 = (char *)&vaga_p2_esquerda;
          puVar11 = (undefined4 *)0xffffc000;
          puVar13 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
        goto LAB_000256c6;
        uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000260ba +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar12 + sVar6);
        if ((*(uint *)(iVar12 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000260ba + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_000257dc();
          return;
        }
LAB_00025720:
        if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar4 < 0)))) {
          sVar2 = sub_2574A();
          if (-1 < sVar2) {
            FUN_000257dc();
            return;
          }
        }
        else {
          sVar2 = sub_2574A();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000257dc();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x40;
        sVar8 = -sVar8;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00026388;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      if (-1 < sVar8) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
esqueleto_2_estado_02_investida:
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_0002592c;
LAB_0002595e:
        if (obj[0x3c] != 0) {
          if ((contador_de_quadros & 4) != 0) {
            obj[ESTADO] = 5;
            ppuVar10 = &PTR_DAT_0002691c;
            goto LAB_00025a08;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00026842;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
esqueleto_2_estado_03_salto_da_investida:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_000255b4;
      }
      if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
      goto LAB_0002595e;
LAB_0002592c:
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      if (obj[DURACAO_DO_PASSO] == 1) {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_000255b4;
      }
      obj[ESTADO] = 4;
      ppuVar10 = (undefined **)&DAT_0002685a;
LAB_00025a08:
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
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
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x10;
      obj[COLISAO] = obj[COLISAO] & 0xef;
esqueleto_2_estado_04_salto_de_degrau:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (obj[ESTADO] != 4) {
          obj[VEL_Y] = 0xf8;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[ESTADO] = 0x19;
          obj[ALVO_VEL_X] = 0xfe;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00026018();
            return;
          }
          break;
        }
        obj[VEL_Y] = 0xfa;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar5 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar5 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
        FUN_00026018();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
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
        FUN_00026018();
        return;
      }
code_r0x0002554a:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00026220;
      obj[PASSO_DO_SCRIPT] = obj[PASSO_DO_SCRIPT] & 1;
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
    goto esqueleto_2_estado_01_perseguindo;
  case 2:
    goto esqueleto_2_estado_02_investida;
  case 3:
    goto esqueleto_2_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto esqueleto_2_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0002554a();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00026018();
      return;
    }
LAB_00025ed0:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026ae6;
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
    *(undefined **)(obj + SCRIPT) = &DAT_00026ab6;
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
    if (obj[PASSO_DO_SCRIPT] == 4) {
      sVar8 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00026018();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
        sub_195E2();
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_00025ed0;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0002554a();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_25F7C();
      esqueleto_2_estado_15_sumindo();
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
        obj[PALETA] = 0x72;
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
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002554a;
      esqueleto_2_estado_26_sem_uso();
      if (sVar8 < 0) {
        FUN_00026018();
        return;
      }
LAB_00025b96:
      if ((short)unaff_D3 == 0x10) {
        obj[0x8b] = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    break;
  case 0x18:
    obj[0xd] = obj[0xd] | 0x80;
    if (obj[PASSO_DO_SCRIPT] == 0) {
      if (1 < obj[DURACAO_DO_PASSO]) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002554a;
        esqueleto_2_estado_26_sem_uso();
        if (sVar8 < 0) {
          FUN_00026018();
          return;
        }
        goto LAB_00025b96;
      }
    }
    else if ((obj[PASSO_DO_SCRIPT] == 10) && (obj[DURACAO_DO_PASSO] < 2)) {
      obj[0x8b] = 0x75;
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    break;
  case 0x19:
    goto esqueleto_2_estado_25_pulo_contra_montado;
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) != ((byte)contador_de_quadros & 3)) {
      return;
    }
    sub_0AC94();
    if (sVar8 < 0) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto esqueleto_2_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_00026996;
      goto LAB_00025d3a;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_000269ba;
LAB_00025d3a:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_000269ea;
    goto LAB_00025d3a;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_000269ea;
    goto LAB_00025d3a;
  case 0x1f:
  case 0x20:
esqueleto_2_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00026a0e;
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
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026a56;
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
  case 0x26:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x29:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2a:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto esqueleto_2_golpe_1;
    if ((contador_de_quadros & 4) == 0) {
      obj[ESTADO] = 0x10;
      FUN_00025c3a();
      return;
    }
    if ((contador_de_quadros & 8) == 0) {
      esqueleto_2_golpe_4();
      return;
    }
    obj[ESTADO] = 0x19;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000268a2;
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
esqueleto_2_estado_25_pulo_contra_montado:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      if (obj[PASSO_DO_SCRIPT] != 1) {
LAB_00025b56:
        if ((obj[COLISAO] & 0x10) != 0) goto code_r0x0002554a;
        FUN_00026018();
        return;
      }
      if (obj[DURACAO_DO_PASSO] == 1) {
        obj[VEL_Y] = 0xfc;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
        goto LAB_00025b56;
      }
    }
    break;
  case 0x2e:
esqueleto_2_golpe_1:
    obj[ESTADO] = 0x12;
    FUN_00025c3a();
    return;
  case 0x2f:
    obj[ESTADO] = 0x13;
    FUN_00025c3a();
    return;
  case 0x30:
    obj[ESTADO] = 0x14;
    FUN_00025c3a();
    return;
  case 0x31:
  case 0x33:
    obj[ESTADO] = 0x15;
    FUN_00025c3a();
    return;
  case 0x32:
    obj[ESTADO] = 0x16;
    FUN_00025c3a();
    return;
  case 0x34:
    iVar12 = (unaff_D5 & 0xffff) * (uint)*unaff_A3;
    *a5 = (*a5 << unaff_D3) >> 0x20 - iVar12 &
                ~((1 << iVar12) + -1 << (0x20 - unaff_D3) - iVar12);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x35:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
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
    cVar3 = sub_0ADB2();
    if (cVar3 == '\0') goto LAB_00026080;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25576 */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_00_parado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    sVar5 = (short)unaff_D3;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00026018();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00026018();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    esqueleto_2_estado_26_sem_uso();
    if (-1 < sVar5) {
LAB_00025b96:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00026018:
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
        if (cVar2 == '\0') goto LAB_00026080;
        if (*(char *)(obj + ESTADO) == '\x10') {
          *(undefined1 *)(obj + ESTADO) = 0x11;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
          goto LAB_00026080;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_00026080:
      desenha_base_centro();
      return;
    }
LAB_000255b4:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    *(undefined2 *)(obj + ACEL_Z) = 0x1000;
    esqueleto_2_estado_26_sem_uso();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_00025b96;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002554a;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026018();
        return;
      }
      goto code_r0x00026018;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_000256fc;
        }
        goto LAB_00025720;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00025720;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_000263dc;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_000256c6;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000260ba +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000260ba +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_000257dc();
        return;
      }
LAB_00025720:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          FUN_000257dc();
          return;
        }
      }
      else {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_000257dc();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00026388;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + TEMPORIZADOR)) {
      if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
      if (*(char *)(obj + 0x3c) != '\0') {
        if (((byte)contador_de_quadros & 4) != 0) {
          *(undefined1 *)(obj + ESTADO) = 5;
          ppuVar9 = &PTR_DAT_0002691c;
          goto LAB_00025a08;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00026842;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00026018;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_000255b4;
    }
    if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00026018;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_000255b4;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    ppuVar9 = (undefined **)&DAT_0002685a;
LAB_00025a08:
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00026018;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        if (*(char *)(obj + ESTADO) == '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto LAB_00025a8e;
        }
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00026018();
          return;
        }
      }
      goto code_r0x00026018;
    }
LAB_00025a8e:
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00026018();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00026018();
      return;
    }
FUN_0002554a:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00026220;
    *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $255D0 */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_01_perseguindo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    esqueleto_2_estado_26_sem_uso();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) {
LAB_00025b96:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_0002554a:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00026220;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00026018();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00026018();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_2_estado_26_sem_uso();
      if (sVar5 < 0) {
        if (*(char *)(unaff_A4 + 1) != '\0') goto LAB_000255b4;
code_r0x00026018:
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
          if (cVar2 == '\0') goto LAB_00026080;
          if (*(char *)(obj + ESTADO) == '\x10') {
            *(undefined1 *)(obj + ESTADO) = 0x11;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
            goto LAB_00026080;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_00026080:
        desenha_base_centro();
        return;
      }
      goto LAB_00025b96;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026018();
        return;
      }
      goto code_r0x00026018;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_000256fc;
        }
        goto LAB_00025720;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00025720;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_000263dc;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_000256c6;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000260ba +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000260ba +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_000257dc();
        return;
      }
LAB_00025720:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          FUN_000257dc();
          return;
        }
      }
      else {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_000257dc();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00026388;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (*(short *)(obj + TEMPORIZADOR) < 0) {
      if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_000255b4;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002685a;
LAB_00025a08:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_00025a8e:
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
              FUN_00026018();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00026018();
              return;
            }
            goto FUN_0002554a;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
            if (*(char *)(obj + ESTADO) == '\x04') {
              *(undefined2 *)(obj + VEL_Y) = 64000;
              *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
              goto LAB_00025a8e;
            }
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026018();
              return;
            }
          }
        }
      }
      goto code_r0x00026018;
    }
    if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
    if (*(char *)(obj + 0x3c) != '\0') {
      if (((byte)contador_de_quadros & 4) == 0) {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00026842;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00026018;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        goto LAB_000255b4;
      }
      *(undefined1 *)(obj + ESTADO) = 5;
      ppuVar9 = &PTR_DAT_0002691c;
      goto LAB_00025a08;
    }
LAB_000255b4:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    *(undefined2 *)(obj + ACEL_Z) = 0x1000;
  } while( true );
}

/* $2574A */
undefined4 sub_2574A(void)

{
  undefined4 uVar1;
  short sVar2;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  short sVar5;
  short unaff_D7w;
  byte *obj;
  
  if (in_D1w < 0) {
    if (obj[ESPERA] != 0) {
      uVar1 = sub_25794();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x00025794;
      uVar4 = unaff_D6w | 2;
      goto LAB_00025798;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_00025798;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_000257a8;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00025794:
    uVar4 = unaff_D6w | 1;
LAB_00025798:
    if (unaff_D2w == 0) goto LAB_000257a8;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_000257a8:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 2;
    sVar5 = sVar5 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2 << 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5 << 2;
  return 0;
}

/* $25794 */
undefined4 sub_25794(void)

{
  short sVar1;
  short unaff_D2w;
  ushort unaff_D6w;
  ushort uVar2;
  short sVar3;
  byte *obj;
  
  uVar2 = unaff_D6w | 1;
  if (unaff_D2w != 0) {
    if (unaff_D2w < 0) {
      uVar2 = unaff_D6w | 5;
    }
    else {
      uVar2 = unaff_D6w | 9;
    }
  }
  sVar3 = (uVar2 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a4 + sVar3);
  sVar3 = *(short *)(&DAT_000198a6 + sVar3);
  if ((*obj & 8) == 0) {
    sVar1 = sVar1 * 2;
    sVar3 = sVar3 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1 << 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar3 << 2;
  return 0;
}

/* $25914 */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_02_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  while( true ) {
    sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    sVar1 = (short)unaff_D3;
    if (-1 < *(short *)(obj + TEMPORIZADOR)) break;
    if (-1 < sVar7) goto LAB_0002595e;
LAB_0002592c:
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00026018;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_000255b4;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    ppuVar9 = (undefined **)&DAT_0002685a;
LAB_00025a08:
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00026018;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        if (*(char *)(obj + ESTADO) == '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto LAB_00025a8e;
        }
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00026018();
          return;
        }
      }
      goto code_r0x00026018;
    }
LAB_00025a8e:
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00026018();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00026018();
      return;
    }
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00026220;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00026018();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00026018();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_2_estado_26_sem_uso();
      if (-1 < sVar1) {
LAB_00025b96:
        if (sVar1 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar1 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00026018;
LAB_000255b4:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_2_estado_26_sem_uso();
      if (-1 < sVar1) goto LAB_00025b96;
    } while (*(char *)(unaff_A4 + 1) == '\0');
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026018();
        return;
      }
      goto code_r0x00026018;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar7 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
      puVar10 = puVar11;
      uVar3 = (sVar7 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar7 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar6 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00025720;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_000256fc;
        }
        goto LAB_00025720;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
      uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_00025720;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_000263dc;
    }
    else {
      sVar7 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_000256c6;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000260ba +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar5);
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_000260ba +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_000257dc();
        return;
      }
LAB_00025720:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          FUN_000257dc();
          return;
        }
      }
      else {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_000257dc();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00026388;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar7) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  }
  if (-1 < sVar7) goto LAB_0002592c;
LAB_0002595e:
  if (*(char *)(obj + 0x3c) == '\0') goto LAB_000255b4;
  if (((byte)contador_de_quadros & 4) != 0) {
    *(undefined1 *)(obj + ESTADO) = 5;
    ppuVar9 = &PTR_DAT_0002691c;
    goto LAB_00025a08;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined **)(obj + SCRIPT) = &DAT_00026842;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
  }
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) goto LAB_000255b4;
  if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    goto LAB_000255b4;
  }
code_r0x00026018:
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
    if (cVar2 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $259AC */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_03_salto_da_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00026018:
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
          if (cVar2 == '\0') goto LAB_00026080;
          if (*(char *)(obj + ESTADO) == '\x10') {
            *(undefined1 *)(obj + ESTADO) = 0x11;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
            goto LAB_00026080;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_00026080:
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_000255b4:
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_2_estado_26_sem_uso();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00025b96;
      if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002554a:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00026220;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00026018();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00026018();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_2_estado_26_sem_uso();
      if (-1 < sVar5) {
LAB_00025b96:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00026018;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026018();
        return;
      }
      goto code_r0x00026018;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_000256fc;
        }
        goto LAB_00025720;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00025720;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_000263dc;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_000256c6;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000260ba +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000260ba +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_000257dc();
        return;
      }
LAB_00025720:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          FUN_000257dc();
          return;
        }
      }
      else {
        sVar1 = sub_2574A();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_000257dc();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00026388;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (*(short *)(obj + TEMPORIZADOR) < 0) {
      if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00026018;
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002685a;
        goto LAB_00025a08;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_000255b4;
    }
    if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
    if (*(char *)(obj + 0x3c) == '\0') goto LAB_000255b4;
    if (((byte)contador_de_quadros & 4) != 0) {
      *(undefined1 *)(obj + ESTADO) = 5;
      ppuVar9 = &PTR_DAT_0002691c;
LAB_00025a08:
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00026018;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00026018;
        if (*(char *)(obj + ESTADO) != '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 0xf800;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + ESTADO) = 0x19;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00026018();
            return;
          }
          goto code_r0x00026018;
        }
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        FUN_00026018();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00026018();
        return;
      }
      goto FUN_0002554a;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00026842;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    }
  } while( true );
}

/* $25A38 */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_04_salto_de_degrau(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
code_r0x00025a38:
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00026018;
      if (*(char *)(obj + ESTADO) != '\x04') {
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00026018();
          return;
        }
        goto code_r0x00026018;
      }
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00026018();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00026018();
      return;
    }
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00026220;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00026018();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00026018();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_2_estado_26_sem_uso();
      if (-1 < sVar5) {
LAB_00025b96:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_2_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00025b96;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026018();
            return;
          }
          goto code_r0x00026018;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000256fc;
            }
            goto LAB_00025720;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00025720;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_000263dc;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_000256c6;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000260ba +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000260ba +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000257dc();
            return;
          }
LAB_00025720:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              FUN_000257dc();
              return;
            }
          }
          else {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000257dc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00026388;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + TEMPORIZADOR) < 0) {
          if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
            *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00026018;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            ppuVar9 = (undefined **)&DAT_0002685a;
            goto LAB_00025a08;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
        }
        else {
          if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_0002691c;
LAB_00025a08:
              *(undefined ***)(obj + SCRIPT) = ppuVar9;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + VEL_Z) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0x10;
              *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
              goto code_r0x00025a38;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00026842;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x00026018;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
        }
      }
    } while( true );
  }
code_r0x00026018:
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
    if (cVar2 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25B34 */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_25_pulo_contra_montado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_00025b56:
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        FUN_00026018();
        return;
      }
FUN_0002554a:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00026220;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00026018();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00026018();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        esqueleto_2_estado_26_sem_uso();
        if (-1 < sVar5) {
LAB_00025b96:
          if (sVar5 == 0x10) {
            *(undefined1 *)(obj + 0x8b) = 0x71;
            libera_paleta();
                    /* WARNING: Subroutine does not return */
            aloca_paleta();
          }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00026018;
LAB_000255b4:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_2_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00025b96;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002554a;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026018();
            return;
          }
          goto code_r0x00026018;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000256fc;
            }
            goto LAB_00025720;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00025720;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_000263dc;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_000256c6;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000260ba +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000260ba +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000257dc();
            return;
          }
LAB_00025720:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              FUN_000257dc();
              return;
            }
          }
          else {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000257dc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00026388;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_0002691c;
              goto LAB_00025a08;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00026842;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x00026018;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_000255b4;
        }
        if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00026018;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_000255b4;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002685a;
LAB_00025a08:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00026018;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00026018;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026018();
              return;
            }
            goto code_r0x00026018;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_00026018();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00026018();
          return;
        }
      } while( true );
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + VEL_Y) = 0xfc00;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      goto LAB_00025b56;
    }
  }
code_r0x00026018:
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
    if (cVar2 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25B64 */
void esqueleto_2_estado_26_sem_uso(void)

{
  short unaff_D3w;
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  sub_0AC94();
  if (-1 < unaff_D3w) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $25BAC */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_golpe_0(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  if (*(char *)(obj + ESTADO) == '\x11') {
    *(undefined1 *)(obj + ESTADO) = 0x12;
    FUN_00025c3a();
    return;
  }
  if (((byte)contador_de_quadros & 4) == 0) {
    *(undefined1 *)(obj + ESTADO) = 0x10;
    FUN_00025c3a();
    return;
  }
  if (((byte)contador_de_quadros & 8) == 0) {
    esqueleto_2_golpe_4();
    return;
  }
  *(undefined1 *)(obj + ESTADO) = 0x19;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000268a2;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_00025b56:
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        FUN_00026018();
        return;
      }
FUN_0002554a:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00026220;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00026018();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00026018();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        esqueleto_2_estado_26_sem_uso();
        if (-1 < sVar5) {
LAB_00025b96:
          if (sVar5 == 0x10) {
            *(undefined1 *)(obj + 0x8b) = 0x71;
            libera_paleta();
                    /* WARNING: Subroutine does not return */
            aloca_paleta();
          }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00026018;
LAB_000255b4:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_2_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00025b96;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002554a;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026018();
            return;
          }
          goto code_r0x00026018;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000256fc;
            }
            goto LAB_00025720;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00025720;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_000263dc;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_000256c6;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000260ba +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000260ba +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000257dc();
            return;
          }
LAB_00025720:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              FUN_000257dc();
              return;
            }
          }
          else {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000257dc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00026388;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_0002691c;
              goto LAB_00025a08;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00026842;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x00026018;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_000255b4;
        }
        if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00026018;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_000255b4;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002685a;
LAB_00025a08:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00026018;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00026018;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026018();
              return;
            }
            goto code_r0x00026018;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_00026018();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00026018();
          return;
        }
      } while( true );
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + VEL_Y) = 0xfc00;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      goto LAB_00025b56;
    }
  }
code_r0x00026018:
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
    if (cVar2 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25BD4 */
void esqueleto_2_golpe_1(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x12;
  FUN_00025c3a();
  return;
}

/* $25BE0 */
void esqueleto_2_golpe_2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x13;
  FUN_00025c3a();
  return;
}

/* $25BEC */
void esqueleto_2_golpe_3(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x14;
  FUN_00025c3a();
  return;
}

/* $25BF8 */
void esqueleto_2_golpe_4(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x15;
  FUN_00025c3a();
  return;
}

/* $25C04 */
void esqueleto_2_golpe_5(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  FUN_00025c3a();
  return;
}

/* $25C68 */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_16_ataque_1(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  sVar5 = (short)unaff_D3;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      esqueleto_2_estado_26_sem_uso();
      if (sVar5 < 0) {
        FUN_00026018();
        return;
      }
LAB_00025b96:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x71;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
      return;
    }
FUN_0002554a:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00026220;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00026018();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00026018();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      esqueleto_2_estado_26_sem_uso();
      if (-1 < sVar5) goto LAB_00025b96;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_000255b4:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_2_estado_26_sem_uso();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00025b96;
      if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002554a;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00026018();
          return;
        }
        break;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x28;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        sVar1 = *(short *)(puVar10 + 0xc);
        if (sVar5 == 0) {
          sVar1 = sVar1 + 1;
        }
        uVar7 = sVar1 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000256fc;
          }
          goto LAB_00025720;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00025720;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
        ppuVar9 = &PTR_DAT_000263dc;
      }
      else {
        sVar5 = -0x28;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar10 = &objeto_jogador2;
        puVar11 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar10 = (undefined4 *)0xffffc000;
          puVar11 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_000256c6;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000260ba +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000260ba +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_000257dc();
          return;
        }
LAB_00025720:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2574A();
          if (-1 < sVar1) {
            FUN_000257dc();
            return;
          }
        }
        else {
          sVar1 = sub_2574A();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000257dc();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x40;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
        ppuVar9 = &PTR_DAT_00026388;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
        if (*(char *)(obj + 0x3c) != '\0') {
          if (((byte)contador_de_quadros & 4) != 0) {
            *(undefined1 *)(obj + ESTADO) = 5;
            ppuVar9 = &PTR_DAT_0002691c;
            goto LAB_00025a08;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00026842;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            break;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
        goto LAB_000255b4;
      }
      if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_000255b4;
      }
      *(undefined1 *)(obj + ESTADO) = 4;
      ppuVar9 = (undefined **)&DAT_0002685a;
LAB_00025a08:
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(obj + ESTADO) != '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 0xf800;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + ESTADO) = 0x19;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00026018();
            return;
          }
          break;
        }
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        FUN_00026018();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00026018();
        return;
      }
    } while( true );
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
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25C8C */
/* WARNING: Removing unreachable block (ram,0x000259d2) */

void esqueleto_2_estado_24_ataque_giratorio(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  sVar5 = (short)unaff_D3;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
        esqueleto_2_estado_26_sem_uso();
        if (sVar5 < 0) {
          FUN_00026018();
          return;
        }
LAB_00025b96:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x71;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x00025baa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_025bac_0002617e + (int)(short)(sVar5 << 2)))();
        return;
      }
FUN_0002554a:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00026220;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00026018();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00026018();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        esqueleto_2_estado_26_sem_uso();
        if (-1 < sVar5) goto LAB_00025b96;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_000255b4:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_2_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00025b96;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002554a;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026018();
            return;
          }
          break;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_000256c6:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00025720;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000256fc;
            }
            goto LAB_00025720;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00025720;
LAB_000256fc:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00025720;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00025720;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_000263dc;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_000256c6;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_000256c6;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000260ba +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000260ba +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000257dc();
            return;
          }
LAB_00025720:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              FUN_000257dc();
              return;
            }
          }
          else {
            sVar1 = sub_2574A();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000257dc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00026388;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_0002592c;
LAB_0002595e:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_0002691c;
              goto LAB_00025a08;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00026842;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_000255b4;
        }
        if (-1 < sVar5) goto LAB_0002595e;
LAB_0002592c:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_000255b4;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_0002685a;
LAB_00025a08:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026018();
              return;
            }
            break;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_00026018();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0002685a;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00026018();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\n') && (*(byte *)(obj + DURACAO_DO_PASSO) < 2)) {
    *(undefined1 *)(obj + 0x8b) = 0x75;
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
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25CE6 */
void esqueleto_2_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_00026996;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_000269ba;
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
  *(undefined **)(obj + SCRIPT) = &DAT_00026a0e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25D0C */
void esqueleto_2_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000269ba;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25D20 */
void esqueleto_2_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000269ea;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25D2E */
void esqueleto_2_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000269ea;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25D74 */
void esqueleto_2_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0002554a();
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
    if (cVar1 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25D8E */
void esqueleto_2_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00026a0e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25DA0 */
void sub_25DA0(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00026a0e;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25E1C */
void esqueleto_2_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00026018();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_00026ab6;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026ae6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25E2A */
void esqueleto_2_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026a56;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $25E60 */
void esqueleto_2_estado_12_arremessado(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 4) {
    sVar1 = -0x20;
    uVar3 = 0xfd00;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x20;
      uVar3 = 0x300;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
    *(undefined2 *)(obj + VEL_Y) = 0xfe00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_00026018();
    return;
  }
  if ((3 < *(byte *)(obj + PASSO_DO_SCRIPT)) && ((*(byte *)(obj + COLISAO) & 0x10) != 0)) {
    desconta_energia();
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) ^ 0x80;
    if (*(char *)(obj + ENERGIA) == '\0') {
      sub_195E2();
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    ram_ECA5 = 1;
    if (*(char *)(obj + ENERGIA) != '\0') {
      *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined **)(obj + SCRIPT) = &DAT_00026ab6;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026ae6;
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
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25F1A */
void esqueleto_2_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0002554a();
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
    if (cVar1 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25F34 */
void sub_25F34(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00026ae6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $25F70 */
void esqueleto_2_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_25F7C();
    esqueleto_2_estado_15_sumindo();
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
    if (cVar1 == '\0') goto LAB_00026080;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $25F7C */
void sub_25F7C(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_00026b0a;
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

/* $25FC2 */
void esqueleto_2_estado_15_sumindo(void)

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
      obj[PALETA] = 0x72;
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
    if (cVar2 == '\0') goto LAB_00026080;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000264ba;
      goto LAB_00026080;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00026080:
  desenha_base_centro();
  return;
}

/* $26086 */
void sub_26086(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $26B1E */
void sub_26B1E(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x73;
  sub_26B46();
  *(undefined1 *)(obj + 0x5c) = 0x3c;
  *(undefined1 *)(obj + 0x5d) = *(undefined1 *)(obj + 10);
  sub_0C174();
  cria_arma();
  return;
}

/* $26B46 */
void sub_26B46(void)

{
  int obj;
  
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) {
    *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 1;
  }
  *(code **)(obj + MANIPULADOR) = esqueleto_de_reforco;
  *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x3f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $26B86  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000270ec) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void esqueleto_de_reforco(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  uint unaff_D5;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  ushort *unaff_A3;
  undefined4 *puVar11;
  int iVar12;
  uint *a5;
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
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  restaura_posicao();
  obj[10] = obj[0x5d];
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_027400_00027840 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    sub_2763E();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
  sVar8 = (short)unaff_D3;
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while( true ) {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00027728();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00027728();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      if (obj[0x5c] != 0) break;
      esqueleto_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_000272b0;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x00027728;
LAB_00026cce:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      obj[ACEL_Z] = 0x10;
      obj[0x49] = 0;
esqueleto_3_estado_01_perseguindo:
      esqueleto_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_000272b0;
      if (*(char *)(iVar12 + 1) == '\0') goto code_r0x00026c46;
      if (obj[DURACAO_DO_PASSO] != 1) {
        if (4 < obj[DURACAO_DO_PASSO]) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00027728();
          return;
        }
        goto code_r0x00027728;
      }
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar8 = -0x28;
      puVar13 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) {
LAB_00026de0:
        puVar11 = puVar13;
        uVar4 = (sVar8 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
        sVar2 = *(short *)(puVar11 + 0xc);
        if (sVar8 == 0) {
          sVar2 = sVar2 + 1;
        }
        uVar7 = sVar2 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar8 == 0)) goto LAB_00026e3a;
        if (-1 < sVar8) {
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) {
            unaff_D3 = (uint)(ushort)-uVar4;
            goto LAB_00026e16;
          }
          goto LAB_00026e3a;
        }
        unaff_D3 = (uint)uVar4;
        if ((short)uVar4 < 0) goto LAB_00026e3a;
LAB_00026e16:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_00026e3a;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00026e3a;
        obj[0x3c] = 1;
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00027ae6;
      }
      else {
        sVar8 = -0x28;
        puVar13 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_00026de0;
        sVar8 = 0;
        sVar2 = 2;
        sVar6 = 6;
        pcVar9 = (char *)&vaga_p1_esquerda;
        puVar11 = &objeto_jogador2;
        puVar13 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar6 = 2;
          pcVar9 = (char *)&vaga_p2_esquerda;
          puVar11 = (undefined4 *)0xffffc000;
          puVar13 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
        goto LAB_00026de0;
        uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000277c4 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar12 + sVar6);
        if ((*(uint *)(iVar12 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000277c4 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00026ef6();
          return;
        }
LAB_00026e3a:
        if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar4 < 0)))) {
          sVar2 = sub_26E64();
          if (-1 < sVar2) {
            FUN_00026ef6();
            return;
          }
        }
        else {
          sVar2 = sub_26E64();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00026ef6();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x40;
        sVar8 = -sVar8;
        obj[ALVO_VEL_X] = 0xc;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00027a92;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0x10;
      obj[0x43] = 0;
      if (-1 < sVar8) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
esqueleto_3_estado_02_investida:
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_00027046;
LAB_00027078:
        if (obj[0x3c] != 0) {
          if ((contador_de_quadros & 4) != 0) {
            obj[ESTADO] = 5;
            ppuVar10 = &PTR_DAT_00028026;
            goto LAB_00027122;
          }
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
esqueleto_3_estado_03_salto_da_investida:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) goto code_r0x00027728;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_00026cce;
      }
      if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
      goto LAB_00027078;
LAB_00027046:
      obj[ALVO_VEL_X] = 0;
      obj[0x45] = 0;
      if (obj[DURACAO_DO_PASSO] == 1) {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((obj[COLISAO] & 0xc0) == 0) goto code_r0x00027728;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_00026cce;
      }
      obj[ESTADO] = 4;
      ppuVar10 = (undefined **)&DAT_00027f64;
LAB_00027122:
      *(undefined ***)(obj + SCRIPT) = ppuVar10;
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
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x10;
      obj[COLISAO] = obj[COLISAO] & 0xef;
esqueleto_3_estado_04_salto_de_degrau:
      if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x00027728;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00027728;
        if (obj[ESTADO] != 4) {
          obj[VEL_Y] = 0xf8;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[ESTADO] = 0x19;
          obj[ALVO_VEL_X] = 0xfe;
          obj[0x45] = 0;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00027728();
            return;
          }
          goto code_r0x00027728;
        }
        obj[VEL_Y] = 0xfa;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar5 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar5 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
        FUN_00027728();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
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
        FUN_00027728();
        return;
      }
code_r0x00026c46:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
      obj[PASSO_DO_SCRIPT] = obj[PASSO_DO_SCRIPT] & 1;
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
    obj[0x5c] = obj[0x5c] - 1;
    if ((obj[0x5c] & 1) == 0) {
      obj[10] = 0x3f;
      FUN_00027728();
      return;
    }
    break;
  case 1:
    goto esqueleto_3_estado_01_perseguindo;
  case 2:
    goto esqueleto_3_estado_02_investida;
  case 3:
    goto esqueleto_3_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto esqueleto_3_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00026c46();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00027728();
      return;
    }
LAB_000275da:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined **)(obj + SCRIPT) = &DAT_000281f0;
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
      inimigos_vivos = inimigos_vivos - 1;
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_000281c0;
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
    if (obj[PASSO_DO_SCRIPT] == 4) {
      sVar8 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00027728();
      return;
    }
    if ((3 < obj[PASSO_DO_SCRIPT]) && ((obj[COLISAO] & 0x10) != 0)) {
      desconta_energia();
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] ^ 0x80;
      if (obj[ENERGIA] == 0) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      goto LAB_000275da;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00026c46();
      return;
    }
    break;
  case 0xe:
    if (obj[DURACAO_DO_PASSO] == 2) {
      FUN_00027714();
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
        obj[PALETA] = 0x72;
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
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00026c46;
      esqueleto_3_estado_26_sem_uso();
      if (sVar8 < 0) {
        FUN_00027728();
        return;
      }
LAB_000272b0:
      if ((short)unaff_D3 == 0x10) {
        obj[0x8b] = 0x73;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    break;
  case 0x18:
    obj[0xd] = obj[0xd] | 0x80;
    if (obj[PASSO_DO_SCRIPT] == 0) {
      if (1 < obj[DURACAO_DO_PASSO]) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00026c46;
        esqueleto_3_estado_26_sem_uso();
        if (sVar8 < 0) {
          FUN_00027728();
          return;
        }
        goto LAB_000272b0;
      }
    }
    else if ((obj[PASSO_DO_SCRIPT] == 10) && (obj[DURACAO_DO_PASSO] < 2)) {
      obj[0x8b] = 0;
      libera_paleta();
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    break;
  case 0x19:
    goto esqueleto_3_estado_25_pulo_contra_montado;
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) != ((byte)contador_de_quadros & 3)) {
      return;
    }
    sub_0AC94();
    if (sVar8 < 0) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto esqueleto_3_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_000280a0;
      goto LAB_00027454;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_000280c4;
LAB_00027454:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_000280f4;
    goto LAB_00027454;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_000280f4;
    goto LAB_00027454;
  case 0x1f:
  case 0x20:
esqueleto_3_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00028118;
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
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
    obj[VULNERABILIDADE] = 0xff;
    obj[GOLPE_RECEBIDO] = 0;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00028160;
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
  case 0x26:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x29:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2a:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto esqueleto_3_golpe_1;
    if ((contador_de_quadros & 4) == 0) {
      obj[ESTADO] = 0x10;
      FUN_00027354();
      return;
    }
    if ((contador_de_quadros & 8) == 0) {
      esqueleto_3_golpe_4();
      return;
    }
    obj[ESTADO] = 0x19;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027fac;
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
esqueleto_3_estado_25_pulo_contra_montado:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      if (obj[PASSO_DO_SCRIPT] != 1) {
LAB_00027270:
        if ((obj[COLISAO] & 0x10) != 0) goto code_r0x00026c46;
        FUN_00027728();
        return;
      }
      if (obj[DURACAO_DO_PASSO] == 1) {
        obj[VEL_Y] = 0xfc;
        obj[0x4d] = 0;
        obj[COLISAO] = obj[COLISAO] & 0xef;
        goto LAB_00027270;
      }
    }
    break;
  case 0x2e:
esqueleto_3_golpe_1:
    obj[ESTADO] = 0x12;
    FUN_00027354();
    return;
  case 0x2f:
    obj[ESTADO] = 0x13;
    FUN_00027354();
    return;
  case 0x30:
    obj[ESTADO] = 0x14;
    FUN_00027354();
    return;
  case 0x31:
  case 0x33:
    obj[ESTADO] = 0x15;
    FUN_00027354();
    return;
  case 0x32:
    obj[ESTADO] = 0x16;
    FUN_00027354();
    return;
  case 0x34:
    iVar12 = (unaff_D5 & 0xffff) * (uint)*unaff_A3;
    *a5 = (*a5 << unaff_D3) >> 0x20 - iVar12 &
                ~((1 << iVar12) + -1 << (0x20 - unaff_D3) - iVar12);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x35:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00027728:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar3 = sub_0ADB2();
    if (cVar3 == '\0') goto LAB_00027790;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00027790:
  if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $26C72 */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_00_parado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  while( true ) {
    sVar5 = (short)unaff_D3;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00027728();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00027728();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    if (*(char *)(obj + 0x5c) != '\0') break;
    esqueleto_3_estado_26_sem_uso();
    if (-1 < sVar5) {
LAB_000272b0:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x73;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00027728;
LAB_00026cce:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    *(undefined2 *)(obj + ACEL_Z) = 0x1000;
    esqueleto_3_estado_26_sem_uso();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_000272b0;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00026c46;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00027728();
        return;
      }
      goto code_r0x00027728;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00026e16;
        }
        goto LAB_00026e3a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00026e3a;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027ae6;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00026de0;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000277c4 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000277c4 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026ef6();
        return;
      }
LAB_00026e3a:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          FUN_00026ef6();
          return;
        }
      }
      else {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00026ef6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027a92;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + TEMPORIZADOR)) {
      if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
      if (*(char *)(obj + 0x3c) != '\0') {
        if (((byte)contador_de_quadros & 4) != 0) {
          *(undefined1 *)(obj + ESTADO) = 5;
          ppuVar9 = &PTR_DAT_00028026;
          goto LAB_00027122;
        }
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00027728;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_00026cce;
    }
    if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00027728;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00026cce;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    ppuVar9 = (undefined **)&DAT_00027f64;
LAB_00027122:
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00027728;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        if (*(char *)(obj + ESTADO) == '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto LAB_000271a8;
        }
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00027728();
          return;
        }
      }
      goto code_r0x00027728;
    }
LAB_000271a8:
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00027728();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00027728();
      return;
    }
FUN_00026c46:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
    *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  }
  *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
  if ((*(byte *)(obj + 0x5c) & 1) == 0) {
    *(undefined1 *)(obj + 10) = 0x3f;
    FUN_00027728();
    return;
  }
code_r0x00027728:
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
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $26CEA */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_01_perseguindo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    esqueleto_3_estado_26_sem_uso();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) {
LAB_000272b0:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x73;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_00026c46:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00027728();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00027728();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      if (*(char *)(obj + 0x5c) == '\0') {
        esqueleto_3_estado_26_sem_uso();
        if (-1 < sVar5) goto LAB_000272b0;
        if (*(char *)(unaff_A4 + 1) != '\0') goto LAB_00026cce;
      }
      else {
        *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
        if ((*(byte *)(obj + 0x5c) & 1) == 0) {
          *(undefined1 *)(obj + 10) = 0x3f;
          FUN_00027728();
          return;
        }
      }
code_r0x00027728:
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
        if (cVar2 == '\0') goto LAB_00027790;
        if (*(char *)(obj + ESTADO) == '\x10') {
          *(undefined1 *)(obj + ESTADO) = 0x11;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
          goto LAB_00027790;
        }
      }
      if (*(char *)(obj + ESTADO) == '\x03') {
        *(undefined1 *)(obj + 0x25) = 1;
      }
LAB_00027790:
      if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
        oculta_sprite();
        return;
      }
      desenha_base_centro();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00027728();
        return;
      }
      goto code_r0x00027728;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00026e16;
        }
        goto LAB_00026e3a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00026e3a;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027ae6;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00026de0;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000277c4 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000277c4 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026ef6();
        return;
      }
LAB_00026e3a:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          FUN_00026ef6();
          return;
        }
      }
      else {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00026ef6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027a92;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (*(short *)(obj + TEMPORIZADOR) < 0) {
      if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00026cce;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_00027f64;
LAB_00027122:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_000271a8:
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + VEL_Y)) {
                *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
              FUN_00027728();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00027728();
              return;
            }
            goto FUN_00026c46;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
            if (*(char *)(obj + ESTADO) == '\x04') {
              *(undefined2 *)(obj + VEL_Y) = 64000;
              *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
              goto LAB_000271a8;
            }
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00027728();
              return;
            }
          }
        }
      }
      goto code_r0x00027728;
    }
    if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
    if (*(char *)(obj + 0x3c) != '\0') {
      if (((byte)contador_de_quadros & 4) == 0) {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00027728;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        goto LAB_00026cce;
      }
      *(undefined1 *)(obj + ESTADO) = 5;
      ppuVar9 = &PTR_DAT_00028026;
      goto LAB_00027122;
    }
LAB_00026cce:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    *(undefined2 *)(obj + ACEL_Z) = 0x1000;
  } while( true );
}

/* $26E64 */
undefined4 sub_26E64(void)

{
  undefined4 uVar1;
  short sVar2;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  short sVar5;
  short unaff_D7w;
  byte *obj;
  
  if (in_D1w < 0) {
    if (obj[ESPERA] != 0) {
      uVar1 = sub_26EAE();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x00026eae;
      uVar4 = unaff_D6w | 2;
      goto LAB_00026eb2;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_00026eb2;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_00026ec2;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00026eae:
    uVar4 = unaff_D6w | 1;
LAB_00026eb2:
    if (unaff_D2w == 0) goto LAB_00026ec2;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00026ec2:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 2;
    sVar5 = sVar5 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2 << 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5 << 2;
  return 0;
}

/* $26EAE */
undefined4 sub_26EAE(void)

{
  short sVar1;
  short unaff_D2w;
  ushort unaff_D6w;
  ushort uVar2;
  short sVar3;
  byte *obj;
  
  uVar2 = unaff_D6w | 1;
  if (unaff_D2w != 0) {
    if (unaff_D2w < 0) {
      uVar2 = unaff_D6w | 5;
    }
    else {
      uVar2 = unaff_D6w | 9;
    }
  }
  sVar3 = (uVar2 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a4 + sVar3);
  sVar3 = *(short *)(&DAT_000198a6 + sVar3);
  if ((*obj & 8) == 0) {
    sVar1 = sVar1 * 2;
    sVar3 = sVar3 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1 << 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar3 << 2;
  return 0;
}

/* $2702E */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_02_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  while( true ) {
    sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    sVar1 = (short)unaff_D3;
    if (-1 < *(short *)(obj + TEMPORIZADOR)) break;
    if (-1 < sVar7) goto LAB_00027078;
LAB_00027046:
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00027728;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00026cce;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    ppuVar9 = (undefined **)&DAT_00027f64;
LAB_00027122:
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00027728;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        if (*(char *)(obj + ESTADO) == '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto LAB_000271a8;
        }
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00027728();
          return;
        }
      }
      goto code_r0x00027728;
    }
LAB_000271a8:
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00027728();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00027728();
      return;
    }
    do {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00027728();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00027728();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      if (*(char *)(obj + 0x5c) != '\0') {
        *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
        if ((*(byte *)(obj + 0x5c) & 1) == 0) {
          *(undefined1 *)(obj + 10) = 0x3f;
          FUN_00027728();
          return;
        }
        goto code_r0x00027728;
      }
      esqueleto_3_estado_26_sem_uso();
      if (-1 < sVar1) {
LAB_000272b0:
        if (sVar1 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x73;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar1 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00027728;
LAB_00026cce:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_3_estado_26_sem_uso();
      if (-1 < sVar1) goto LAB_000272b0;
    } while (*(char *)(unaff_A4 + 1) == '\0');
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00027728();
        return;
      }
      goto code_r0x00027728;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar7 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
      puVar10 = puVar11;
      uVar3 = (sVar7 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar7 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar6 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00026e3a;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00026e16;
        }
        goto LAB_00026e3a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
      uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_00026e3a;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027ae6;
    }
    else {
      sVar7 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00026de0;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000277c4 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar5);
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_000277c4 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026ef6();
        return;
      }
LAB_00026e3a:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          FUN_00026ef6();
          return;
        }
      }
      else {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00026ef6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027a92;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar7) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  }
  if (-1 < sVar7) goto LAB_00027046;
LAB_00027078:
  if (*(char *)(obj + 0x3c) == '\0') goto LAB_00026cce;
  if (((byte)contador_de_quadros & 4) != 0) {
    *(undefined1 *)(obj + ESTADO) = 5;
    ppuVar9 = &PTR_DAT_00028026;
    goto LAB_00027122;
  }
  *(undefined1 *)(obj + ESTADO) = 3;
  *(undefined2 *)(obj + VEL_Y) = 0xfd00;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  *(undefined1 *)(obj + 0x25) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
  }
  if ((*(byte *)(obj + COLISAO) & 0x10) != 0) goto LAB_00026cce;
  if ((*(char *)(obj + 0x25) != '\0') || ((*(byte *)(obj + COLISAO) & 0xc0) != 0)) {
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    goto LAB_00026cce;
  }
code_r0x00027728:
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
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $270C6 */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_03_salto_da_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00027728:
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
          if (cVar2 == '\0') goto LAB_00027790;
          if (*(char *)(obj + ESTADO) == '\x10') {
            *(undefined1 *)(obj + ESTADO) = 0x11;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
            goto LAB_00027790;
          }
        }
        if (*(char *)(obj + ESTADO) == '\x03') {
          *(undefined1 *)(obj + 0x25) = 1;
        }
LAB_00027790:
        if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
          oculta_sprite();
          return;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_00026cce:
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_3_estado_26_sem_uso();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000272b0;
      if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00026c46:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00027728();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00027728();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      if (*(char *)(obj + 0x5c) != '\0') {
        *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
        if ((*(byte *)(obj + 0x5c) & 1) == 0) {
          *(undefined1 *)(obj + 10) = 0x3f;
          FUN_00027728();
          return;
        }
        goto code_r0x00027728;
      }
      esqueleto_3_estado_26_sem_uso();
      if (-1 < sVar5) {
LAB_000272b0:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x73;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00027728;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00027728();
        return;
      }
      goto code_r0x00027728;
    }
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x28;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      sVar1 = *(short *)(puVar10 + 0xc);
      if (sVar5 == 0) {
        sVar1 = sVar1 + 1;
      }
      uVar7 = sVar1 - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00026e16;
        }
        goto LAB_00026e3a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00026e3a;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027ae6;
    }
    else {
      sVar5 = -0x28;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar10 = &objeto_jogador2;
      puVar11 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar10 = (undefined4 *)0xffffc000;
        puVar11 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00026de0;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000277c4 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000277c4 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00026ef6();
        return;
      }
LAB_00026e3a:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          FUN_00026ef6();
          return;
        }
      }
      else {
        sVar1 = sub_26E64();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00026ef6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x40;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
      ppuVar9 = &PTR_DAT_00027a92;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x1000;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (*(short *)(obj + TEMPORIZADOR) < 0) {
      if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00027728;
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_00027f64;
        goto LAB_00027122;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00026cce;
    }
    if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
    if (*(char *)(obj + 0x3c) == '\0') goto LAB_00026cce;
    if (((byte)contador_de_quadros & 4) != 0) {
      *(undefined1 *)(obj + ESTADO) = 5;
      ppuVar9 = &PTR_DAT_00028026;
LAB_00027122:
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00027728;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00027728;
        if (*(char *)(obj + ESTADO) != '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 0xf800;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + ESTADO) = 0x19;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00027728();
            return;
          }
          goto code_r0x00027728;
        }
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        FUN_00027728();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00027728();
        return;
      }
      goto FUN_00026c46;
    }
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    }
  } while( true );
}

/* $27152 */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_04_salto_de_degrau(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
code_r0x00027152:
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00027728;
      if (*(char *)(obj + ESTADO) != '\x04') {
        *(undefined2 *)(obj + VEL_Y) = 0xf800;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + ESTADO) = 0x19;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00027728();
          return;
        }
        goto code_r0x00027728;
      }
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
      FUN_00027728();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00027728();
      return;
    }
    while( true ) {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00027728();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00027728();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      if (*(char *)(obj + 0x5c) != '\0') break;
      esqueleto_3_estado_26_sem_uso();
      if (-1 < sVar5) {
LAB_000272b0:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x73;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
        return;
      }
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00027728;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_3_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000272b0;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00027728();
            return;
          }
          goto code_r0x00027728;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00026e16;
            }
            goto LAB_00026e3a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00026e3a;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027ae6;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00026de0;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000277c4 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000277c4 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026ef6();
            return;
          }
LAB_00026e3a:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              FUN_00026ef6();
              return;
            }
          }
          else {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026ef6();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027a92;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + TEMPORIZADOR) < 0) {
          if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
            *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
          }
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00027728;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            ppuVar9 = (undefined **)&DAT_00027f64;
            goto LAB_00027122;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
        }
        else {
          if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00028026;
LAB_00027122:
              *(undefined ***)(obj + SCRIPT) = ppuVar9;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
              *(undefined2 *)(obj + VEL_Z) = 0;
              *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0x10;
              *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
              goto code_r0x00027152;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x00027728;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
        }
      }
    }
    *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
    if ((*(byte *)(obj + 0x5c) & 1) == 0) {
      *(undefined1 *)(obj + 10) = 0x3f;
      FUN_00027728();
      return;
    }
  }
code_r0x00027728:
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
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $2724E */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_25_pulo_contra_montado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_00027270:
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        FUN_00027728();
        return;
      }
FUN_00026c46:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00027728();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00027728();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        if (*(char *)(obj + 0x5c) != '\0') {
          *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
          if ((*(byte *)(obj + 0x5c) & 1) == 0) {
            *(undefined1 *)(obj + 10) = 0x3f;
            FUN_00027728();
            return;
          }
          goto code_r0x00027728;
        }
        esqueleto_3_estado_26_sem_uso();
        if (-1 < sVar5) {
LAB_000272b0:
          if (sVar5 == 0x10) {
            *(undefined1 *)(obj + 0x8b) = 0x73;
            libera_paleta();
                    /* WARNING: Subroutine does not return */
            aloca_paleta();
          }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00027728;
LAB_00026cce:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_3_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000272b0;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00026c46;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00027728();
            return;
          }
          goto code_r0x00027728;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00026e16;
            }
            goto LAB_00026e3a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00026e3a;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027ae6;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00026de0;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000277c4 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000277c4 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026ef6();
            return;
          }
LAB_00026e3a:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              FUN_00026ef6();
              return;
            }
          }
          else {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026ef6();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027a92;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00028026;
              goto LAB_00027122;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x00027728;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00026cce;
        }
        if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00027728;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00026cce;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_00027f64;
LAB_00027122:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00027728;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00027728;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00027728();
              return;
            }
            goto code_r0x00027728;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_00027728();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00027728();
          return;
        }
      } while( true );
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + VEL_Y) = 0xfc00;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      goto LAB_00027270;
    }
  }
code_r0x00027728:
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
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $2727E */
void esqueleto_3_estado_26_sem_uso(void)

{
  short unaff_D3w;
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  sub_0AC94();
  if (-1 < unaff_D3w) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $272C6 */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_golpe_0(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  if (*(char *)(obj + ESTADO) == '\x11') {
    *(undefined1 *)(obj + ESTADO) = 0x12;
    FUN_00027354();
    return;
  }
  if (((byte)contador_de_quadros & 4) == 0) {
    *(undefined1 *)(obj + ESTADO) = 0x10;
    FUN_00027354();
    return;
  }
  if (((byte)contador_de_quadros & 8) == 0) {
    esqueleto_3_golpe_4();
    return;
  }
  *(undefined1 *)(obj + ESTADO) = 0x19;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027fac;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_00027270:
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        FUN_00027728();
        return;
      }
FUN_00026c46:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00027728();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00027728();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        if (*(char *)(obj + 0x5c) != '\0') {
          *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
          if ((*(byte *)(obj + 0x5c) & 1) == 0) {
            *(undefined1 *)(obj + 10) = 0x3f;
            FUN_00027728();
            return;
          }
          goto code_r0x00027728;
        }
        esqueleto_3_estado_26_sem_uso();
        if (-1 < sVar5) {
LAB_000272b0:
          if (sVar5 == 0x10) {
            *(undefined1 *)(obj + 0x8b) = 0x73;
            libera_paleta();
                    /* WARNING: Subroutine does not return */
            aloca_paleta();
          }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00027728;
LAB_00026cce:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_3_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000272b0;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00026c46;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00027728();
            return;
          }
          goto code_r0x00027728;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00026e16;
            }
            goto LAB_00026e3a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00026e3a;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027ae6;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00026de0;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000277c4 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000277c4 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026ef6();
            return;
          }
LAB_00026e3a:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              FUN_00026ef6();
              return;
            }
          }
          else {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026ef6();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027a92;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00028026;
              goto LAB_00027122;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) goto code_r0x00027728;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00026cce;
        }
        if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00027728;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00026cce;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_00027f64;
LAB_00027122:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00027728;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00027728;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00027728();
              return;
            }
            goto code_r0x00027728;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_00027728();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00027728();
          return;
        }
      } while( true );
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      *(undefined2 *)(obj + VEL_Y) = 0xfc00;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      goto LAB_00027270;
    }
  }
code_r0x00027728:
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
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $272EE */
void esqueleto_3_golpe_1(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x12;
  FUN_00027354();
  return;
}

/* $272FA */
void esqueleto_3_golpe_2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x13;
  FUN_00027354();
  return;
}

/* $27306 */
void esqueleto_3_golpe_3(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x14;
  FUN_00027354();
  return;
}

/* $27312 */
void esqueleto_3_golpe_4(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x15;
  FUN_00027354();
  return;
}

/* $2731E */
void esqueleto_3_golpe_5(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  FUN_00027354();
  return;
}

/* $27382 */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_16_ataque_1(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  sVar5 = (short)unaff_D3;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      esqueleto_3_estado_26_sem_uso();
      if (sVar5 < 0) {
        FUN_00027728();
        return;
      }
LAB_000272b0:
      if (sVar5 == 0x10) {
        *(undefined1 *)(obj + 0x8b) = 0x73;
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
      return;
    }
FUN_00026c46:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
      *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00027728();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00027728();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      if (*(char *)(obj + 0x5c) != '\0') {
        *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
        if ((*(byte *)(obj + 0x5c) & 1) == 0) {
          *(undefined1 *)(obj + 10) = 0x3f;
          FUN_00027728();
          return;
        }
        break;
      }
      esqueleto_3_estado_26_sem_uso();
      if (-1 < sVar5) goto LAB_000272b0;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00026cce:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      *(undefined2 *)(obj + ACEL_Z) = 0x1000;
      esqueleto_3_estado_26_sem_uso();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000272b0;
      if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00026c46;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00027728();
          return;
        }
        break;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x28;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        sVar1 = *(short *)(puVar10 + 0xc);
        if (sVar5 == 0) {
          sVar1 = sVar1 + 1;
        }
        uVar7 = sVar1 - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00026e16;
          }
          goto LAB_00026e3a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00026e3a;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
        ppuVar9 = &PTR_DAT_00027ae6;
      }
      else {
        sVar5 = -0x28;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar10 = &objeto_jogador2;
        puVar11 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar10 = (undefined4 *)0xffffc000;
          puVar11 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00026de0;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000277c4 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000277c4 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00026ef6();
          return;
        }
LAB_00026e3a:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_26E64();
          if (-1 < sVar1) {
            FUN_00026ef6();
            return;
          }
        }
        else {
          sVar1 = sub_26E64();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00026ef6();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x40;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
        ppuVar9 = &PTR_DAT_00027a92;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x1000;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (-1 < *(short *)(obj + TEMPORIZADOR)) {
        if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
        if (*(char *)(obj + 0x3c) != '\0') {
          if (((byte)contador_de_quadros & 4) != 0) {
            *(undefined1 *)(obj + ESTADO) = 5;
            ppuVar9 = &PTR_DAT_00028026;
            goto LAB_00027122;
          }
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            break;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
        goto LAB_00026cce;
      }
      if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
        *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_00026cce;
      }
      *(undefined1 *)(obj + ESTADO) = 4;
      ppuVar9 = (undefined **)&DAT_00027f64;
LAB_00027122:
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0x10;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(obj + ESTADO) != '\x04') {
          *(undefined2 *)(obj + VEL_Y) = 0xf800;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + ESTADO) = 0x19;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00027728();
            return;
          }
          break;
        }
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
        FUN_00027728();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00027728();
        return;
      }
    } while( true );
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
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $273A6 */
/* WARNING: Removing unreachable block (ram,0x000270ec) */

void esqueleto_3_estado_24_ataque_giratorio(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  short sVar6;
  uint unaff_D3;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  undefined4 *puVar10;
  int unaff_A4;
  undefined4 *puVar11;
  int obj;
  
  sVar5 = (short)unaff_D3;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
        esqueleto_3_estado_26_sem_uso();
        if (sVar5 < 0) {
          FUN_00027728();
          return;
        }
LAB_000272b0:
        if (sVar5 == 0x10) {
          *(undefined1 *)(obj + 0x8b) = 0x73;
          libera_paleta();
                    /* WARNING: Subroutine does not return */
          aloca_paleta();
        }
                    /* WARNING: Could not recover jumptable at 0x000272c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0272c6_00027888 + (int)(short)(sVar5 << 2)))();
        return;
      }
FUN_00026c46:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002792a;
        *(byte *)(obj + PASSO_DO_SCRIPT) = *(byte *)(obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00027728();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00027728();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        if (*(char *)(obj + 0x5c) != '\0') {
          *(char *)(obj + 0x5c) = *(char *)(obj + 0x5c) + -1;
          if ((*(byte *)(obj + 0x5c) & 1) == 0) {
            *(undefined1 *)(obj + 10) = 0x3f;
            FUN_00027728();
            return;
          }
          break;
        }
        esqueleto_3_estado_26_sem_uso();
        if (-1 < sVar5) goto LAB_000272b0;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00026cce:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        *(undefined2 *)(obj + ACEL_Z) = 0x1000;
        esqueleto_3_estado_26_sem_uso();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000272b0;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00026c46;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          if (4 < *(byte *)(obj + DURACAO_DO_PASSO)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00027728();
            return;
          }
          break;
        }
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x28;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00026de0:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          sVar1 = *(short *)(puVar10 + 0xc);
          if (sVar5 == 0) {
            sVar1 = sVar1 + 1;
          }
          uVar7 = sVar1 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00026e3a;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00026e16;
            }
            goto LAB_00026e3a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00026e3a;
LAB_00026e16:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_00026e3a;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00026e3a;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027ae6;
        }
        else {
          sVar5 = -0x28;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00026de0;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar10 = &objeto_jogador2;
          puVar11 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar10 = (undefined4 *)0xffffc000;
            puVar11 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00026de0;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000277c4 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000277c4 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00026ef6();
            return;
          }
LAB_00026e3a:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              FUN_00026ef6();
              return;
            }
          }
          else {
            sVar1 = sub_26E64();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00026ef6();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x40;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0xc00;
          ppuVar9 = &PTR_DAT_00027a92;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x1000;
        if (-1 < sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
        *(undefined2 *)(obj + TEMPORIZADOR) = *(undefined2 *)(obj + ALVO_VEL_X);
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + TEMPORIZADOR)) {
          if (-1 < sVar5) goto LAB_00027046;
LAB_00027078:
          if (*(char *)(obj + 0x3c) != '\0') {
            if (((byte)contador_de_quadros & 4) != 0) {
              *(undefined1 *)(obj + ESTADO) = 5;
              ppuVar9 = &PTR_DAT_00028026;
              goto LAB_00027122;
            }
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00027f4c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            }
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00026cce;
        }
        if (-1 < sVar5) goto LAB_00027078;
LAB_00027046:
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
          *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(obj + TEMPORIZADOR);
        }
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00026cce;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        ppuVar9 = (undefined **)&DAT_00027f64;
LAB_00027122:
        *(undefined ***)(obj + SCRIPT) = ppuVar9;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0x10;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
          if (*(char *)(obj + ESTADO) != '\x04') {
            *(undefined2 *)(obj + VEL_Y) = 0xf800;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + ESTADO) = 0x19;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0xfe00;
            if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00027728();
              return;
            }
            break;
          }
          *(undefined2 *)(obj + VEL_Y) = 64000;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        }
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + VEL_Y)) {
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar4;
          FUN_00027728();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00027f64;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00027728();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\n') && (*(byte *)(obj + DURACAO_DO_PASSO) < 2)) {
    *(undefined1 *)(obj + 0x8b) = 0;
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
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $27400 */
void esqueleto_3_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_000280a0;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_000280c4;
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
  *(undefined **)(obj + SCRIPT) = &DAT_00028118;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $27426 */
void esqueleto_3_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000280c4;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2743A */
void esqueleto_3_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000280f4;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $27448 */
void esqueleto_3_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000280f4;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2748E */
void esqueleto_3_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00026c46();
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
    if (cVar1 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $274A8 */
void esqueleto_3_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00028118;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $274BA */
void sub_274BA(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00028118;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  uVar1 = 0xfd00;
  if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
    uVar1 = 0x300;
  }
  *(undefined2 *)(obj + VEL_Y) = 0xfc00;
  *(undefined2 *)(obj + VEL_X) = uVar1;
  *(undefined2 *)(obj + ALVO_VEL_X) = uVar1;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  desconta_energia();
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2752E */
void esqueleto_3_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00027728();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_000281c0;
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
  *(undefined **)(obj + SCRIPT) = &DAT_000281f0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  inimigos_vivos = inimigos_vivos + -1;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2753C */
void esqueleto_3_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00028160;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $27572 */
void esqueleto_3_estado_12_arremessado(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 4) {
    sVar1 = -0x20;
    uVar3 = 0xfd00;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x20;
      uVar3 = 0x300;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
    *(undefined2 *)(obj + VEL_Y) = 0xfe00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_00027728();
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
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined **)(obj + SCRIPT) = &DAT_000281c0;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000281f0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    inimigos_vivos = inimigos_vivos + -1;
                    /* WARNING: Subroutine does not return */
    toca_som();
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
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $27624 */
void esqueleto_3_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00026c46();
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
    if (cVar1 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $2763E */
void sub_2763E(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined **)(obj + SCRIPT) = &DAT_000281f0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  inimigos_vivos = inimigos_vivos + -1;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2767E */
void esqueleto_3_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + DURACAO_DO_PASSO) == '\x02') {
    FUN_00027714();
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
    if (cVar1 == '\0') goto LAB_00027790;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00027790:
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $2768C */
void sub_2768C(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_00028208;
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

/* $276D2 */
void esqueleto_3_estado_15_sumindo(void)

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
      obj[PALETA] = 0x72;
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
    if (cVar2 == '\0') goto LAB_00027790;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00027bc4;
      goto LAB_00027790;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00027790:
  if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}
