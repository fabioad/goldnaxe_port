/*
 * Golden Axe (Sega System 16B) - Gigantes de martelo (chefes) e portao
 * Pseudo-C do Ghidra 12.1.3, ROM $2821C a $2A337. Serve para leitura: nao compila.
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

/* $2821C */
void sub_2821C(void)

{
  short sVar1;
  short *psVar2;
  int obj;
  
  psVar2 = &objetos_pequenos;
  sVar1 = 0xf;
  do {
    if (*psVar2 == 0) {
      *psVar2 = -0x8000;
      *(code **)(psVar2 + 1) = portao;
      *(undefined1 *)((int)psVar2 + 9) = 2;
      *(undefined1 *)((int)psVar2 + 0xd) = 0;
      *(undefined ***)(psVar2 + 0x14) = &PTR_DAT_0002931a;
      *(undefined1 *)((int)psVar2 + 0x23) = 0;
      *(undefined1 *)(psVar2 + 0x12) = 1;
      *(undefined1 *)(psVar2 + 7) = 0;
      psVar2[0x16] = *(short *)(obj + X_BASE);
      psVar2[0x18] = *(short *)(obj + Z_BASE) + 8;
      psVar2[0x1a] = *(short *)(obj + Y_BASE);
      *(undefined1 *)((int)psVar2 + 0xb) = 0x68;
      if (0x14ff < (ushort)psVar2[0x16]) {
        *(undefined1 *)((int)psVar2 + 0xb) = 0x6a;
      }
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    psVar2 = psVar2 + 0x20;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $282A4  Manipulador de objeto. */
void portao(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  script_simples_salvando();
  desenha_no_fundo();
  return;
}

/* $282D4 */
void cria_objeto_282D4(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = gigante_verde;
  *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
  *(undefined1 *)(obj + PALETA) = 0x38;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + 0x71) = 3;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x70;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x73;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $282EC */
void cria_objeto_282EC(void)

{
  int obj;
  
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) {
    *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 1;
  }
  *(code **)(obj + MANIPULADOR) = gigante_entrada;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00029344;
  *(undefined1 *)(obj + PALETA) = 0x38;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + 0x71) = 3;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x70;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x73;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $28346  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_entrada(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  short sVar7;
  ushort uVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined4 *puVar11;
  int iVar12;
  undefined4 *puVar13;
  byte *obj;
  
  sVar6 = (short)unaff_D3;
  restaura_posicao();
  obj[GOLPE_RECEBIDO] = 0xff;
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
      sVar2 = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
      *(short *)(obj + PARAMETRO_DE_APARICAO) = sVar2;
      if (sVar2 != 0) {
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
  if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) goto code_r0x00028c3e;
  obj[GOLPE_RECEBIDO] = 0;
  *(code **)(obj + MANIPULADOR) = gigante_verde;
  obj[ESTADO] = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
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
    (**(code **)((int)&PTR_sub_028928_00028d3e + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_28B5A();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while( true ) {
      sVar6 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00028c3e();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00028c3e();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      gigante_verde_estado_04();
      if (-1 < sVar6) goto LAB_00028886;
      if (*(char *)(iVar12 + 1) == '\0') break;
      while( true ) {
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
gigante_verde_estado_01:
        gigante_verde_estado_04();
        sVar6 = (short)unaff_D3;
        if (-1 < sVar6) goto LAB_00028886;
        if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00028c3e;
        if (*(char *)(iVar12 + 1) == '\0') break;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar6 = -0x30;
        puVar13 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_000285c2:
          puVar11 = puVar13;
          uVar4 = (sVar6 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
          uVar8 = *(short *)(puVar11 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar8 < 0) {
            uVar8 = -uVar8;
          }
          unaff_D3 = (uint)uVar8;
          if ((2 < uVar8) || (sVar6 == 0)) goto LAB_00028610;
          if (-1 < sVar6) {
            unaff_D3 = (uint)uVar4;
            if ((short)uVar4 < 0) {
              unaff_D3 = (uint)(ushort)-uVar4;
              goto LAB_000285f2;
            }
            goto LAB_00028610;
          }
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) goto LAB_00028610;
LAB_000285f2:
          if ((ushort)unaff_D3 < 0x50) goto LAB_00028610;
          uVar8 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar8 << 0x10) < 0) {
            uVar8 = -uVar8;
          }
          if (0x7f < uVar8) goto LAB_00028610;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00028f12;
        }
        else {
          sVar6 = -0x30;
          puVar13 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_000285c2;
          sVar6 = 0;
          sVar2 = 2;
          sVar7 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          puVar11 = &objeto_jogador2;
          puVar13 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar7 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            puVar11 = (undefined4 *)0xffffc000;
            puVar13 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_000285c2;
          uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00028cc2 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar7);
          if ((*(uint *)(iVar12 + sVar7) <=
               (uint)*(ushort *)
                      (&DAT_00028cc2 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_000286b6();
            return;
          }
LAB_00028610:
          if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar4 < 0)))) {
            sVar2 = sub_28638();
            if (-1 < sVar2) {
              FUN_000286b6();
              return;
            }
          }
          else {
            sVar2 = sub_28638();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000286b6();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x20;
          sVar6 = -sVar6;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00028ebe;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar10;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar6) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -sVar2;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
gigante_verde_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_000287dc;
        }
        else if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE))) {
LAB_000287dc:
          if ((obj[COLISAO] & 0xc0) != 0) {
            obj[ESTADO] = 1;
            FUN_00028c3e();
            return;
          }
          goto code_r0x00028c3e;
        }
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
gigante_verde_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) goto code_r0x00028c3e;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
      }
code_r0x00028460:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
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
    break;
  case 1:
    goto gigante_verde_estado_01;
  case 2:
    goto gigante_verde_estado_02;
  case 3:
    goto gigante_verde_estado_03;
  case 4:
  case 5:
  case 0x18:
  case 0x19:
  case 0x1a:
    if (((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) {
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
      FUN_00028460();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00028c3e();
      return;
    }
LAB_00028af6:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000292e6;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000292b6;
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
      sVar6 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar6 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar6 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00028c3e();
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
      goto LAB_00028af6;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00028460();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_28BA2();
      gigante_verde_estado_15();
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
        obj[PALETA] = 0x97;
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
    goto code_r0x00028904;
  case 0x17:
    obj[0xd] = obj[0xd] | 0x80;
    goto code_r0x00028904;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto gigante_verde_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_000291ba;
      goto LAB_00028960;
    }
  case 0x1c:
  case 0x1d:
  case 0x1e:
    obj[GOLPE_RECEBIDO] = 4;
    obj[ESTADO] = 9;
    ppuVar10 = &PTR_DAT_000291de;
LAB_00028960:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1f:
  case 0x20:
gigante_verde_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002920e;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00029256;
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
    obj[ESTADO] = 0x15;
    obj[SOM_DO_GOLPE] = 0x98;
    ppuVar10 = (undefined **)&switchD_0002845e::caseD_26;
    goto LAB_000288d4;
  case 0x32:
    obj[ESTADO] = 0x16;
    ppuVar10 = (undefined **)&switchD_0002845e::caseD_2b;
    if ((obj[TEMPERAMENTO] & 1) != 0) {
      obj[SOM_DO_GOLPE] = 0x98;
      ppuVar10 = &PTR_DAT_00028f66;
    }
    goto LAB_000288d4;
  case 0x33:
    obj[ESTADO] = 0x17;
    obj[0xd] = obj[0xd] | 0x80;
    ppuVar10 = (undefined **)0x2915a;
LAB_000288d4:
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
    gigante_verde_estado_16();
    return;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00028c3e:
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
    if ((cVar3 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
code_r0x00028904:
  if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
    if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00028460;
    gigante_verde_estado_04();
    if (sVar6 < 0) {
      FUN_00028c3e();
      return;
    }
LAB_00028886:
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar6 * 4)))();
    return;
  }
  goto code_r0x00028c3e;
}

/* $283BC  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_verde(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  short sVar7;
  ushort uVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined4 *puVar11;
  int iVar12;
  undefined4 *puVar13;
  byte *obj;
  
  sVar6 = (short)unaff_D3;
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
    (**(code **)((int)&PTR_sub_028928_00028d3e + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_28B5A();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while( true ) {
      sVar6 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00028c3e();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00028c3e();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      gigante_verde_estado_04();
      if (-1 < sVar6) goto LAB_00028886;
      if (*(char *)(iVar12 + 1) == '\0') break;
      while( true ) {
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
gigante_verde_estado_01:
        gigante_verde_estado_04();
        sVar6 = (short)unaff_D3;
        if (-1 < sVar6) goto LAB_00028886;
        if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00028c3e;
        if (*(char *)(iVar12 + 1) == '\0') break;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar6 = -0x30;
        puVar13 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_000285c2:
          puVar11 = puVar13;
          uVar4 = (sVar6 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
          uVar8 = *(short *)(puVar11 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar8 < 0) {
            uVar8 = -uVar8;
          }
          unaff_D3 = (uint)uVar8;
          if ((2 < uVar8) || (sVar6 == 0)) goto LAB_00028610;
          if (-1 < sVar6) {
            unaff_D3 = (uint)uVar4;
            if ((short)uVar4 < 0) {
              unaff_D3 = (uint)(ushort)-uVar4;
              goto LAB_000285f2;
            }
            goto LAB_00028610;
          }
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) goto LAB_00028610;
LAB_000285f2:
          if ((ushort)unaff_D3 < 0x50) goto LAB_00028610;
          uVar8 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar8 << 0x10) < 0) {
            uVar8 = -uVar8;
          }
          if (0x7f < uVar8) goto LAB_00028610;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00028f12;
        }
        else {
          sVar6 = -0x30;
          puVar13 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_000285c2;
          sVar6 = 0;
          sVar2 = 2;
          sVar7 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          puVar11 = &objeto_jogador2;
          puVar13 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar7 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            puVar11 = (undefined4 *)0xffffc000;
            puVar13 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_000285c2;
          uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00028cc2 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar7);
          if ((*(uint *)(iVar12 + sVar7) <=
               (uint)*(ushort *)
                      (&DAT_00028cc2 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_000286b6();
            return;
          }
LAB_00028610:
          if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar4 < 0)))) {
            sVar2 = sub_28638();
            if (-1 < sVar2) {
              FUN_000286b6();
              return;
            }
          }
          else {
            sVar2 = sub_28638();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000286b6();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x20;
          sVar6 = -sVar6;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00028ebe;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar10;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar6) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -sVar2;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
gigante_verde_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_000287dc;
        }
        else if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE))) {
LAB_000287dc:
          if ((obj[COLISAO] & 0xc0) != 0) {
            obj[ESTADO] = 1;
            FUN_00028c3e();
            return;
          }
          goto code_r0x00028c3e;
        }
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
gigante_verde_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) goto code_r0x00028c3e;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
      }
code_r0x00028460:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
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
    break;
  case 1:
    goto gigante_verde_estado_01;
  case 2:
    goto gigante_verde_estado_02;
  case 3:
    goto gigante_verde_estado_03;
  case 4:
  case 5:
  case 0x18:
  case 0x19:
  case 0x1a:
    if (((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) {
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
      FUN_00028460();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00028c3e();
      return;
    }
LAB_00028af6:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000292e6;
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
    *(undefined **)(obj + SCRIPT) = &DAT_000292b6;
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
      sVar6 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar6 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar6 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00028c3e();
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
      goto LAB_00028af6;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00028460();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_28BA2();
      gigante_verde_estado_15();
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
        obj[PALETA] = 0x97;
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
    goto code_r0x00028904;
  case 0x17:
    obj[0xd] = obj[0xd] | 0x80;
    goto code_r0x00028904;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto gigante_verde_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_000291ba;
      goto LAB_00028960;
    }
  case 0x1c:
  case 0x1d:
  case 0x1e:
    obj[GOLPE_RECEBIDO] = 4;
    obj[ESTADO] = 9;
    ppuVar10 = &PTR_DAT_000291de;
LAB_00028960:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1f:
  case 0x20:
gigante_verde_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002920e;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00029256;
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
    obj[ESTADO] = 0x15;
    obj[SOM_DO_GOLPE] = 0x98;
    ppuVar10 = (undefined **)&switchD_0002845e::caseD_26;
    goto LAB_000288d4;
  case 0x32:
    obj[ESTADO] = 0x16;
    ppuVar10 = (undefined **)&switchD_0002845e::caseD_2b;
    if ((obj[TEMPERAMENTO] & 1) != 0) {
      obj[SOM_DO_GOLPE] = 0x98;
      ppuVar10 = &PTR_DAT_00028f66;
    }
    goto LAB_000288d4;
  case 0x33:
    obj[ESTADO] = 0x17;
    obj[0xd] = obj[0xd] | 0x80;
    ppuVar10 = (undefined **)0x2915a;
LAB_000288d4:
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
    gigante_verde_estado_16();
    return;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00028c3e:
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
    if ((cVar3 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
code_r0x00028904:
  if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
    if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00028460;
    gigante_verde_estado_04();
    if (sVar6 < 0) {
      FUN_00028c3e();
      return;
    }
LAB_00028886:
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar6 * 4)))();
    return;
  }
  goto code_r0x00028c3e;
}

/* $2848A */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_verde_estado_00(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  short sVar5;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  while( true ) {
    sVar4 = (short)unaff_D3;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00028c3e();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00028c3e();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    gigante_verde_estado_04();
    if (-1 < sVar4) break;
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00028c3e:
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
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      gigante_verde_estado_04();
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_00028886;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00028c3e;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000285c2:
        puVar9 = puVar10;
        uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00028610;
        if (-1 < sVar4) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000285f2;
          }
          goto LAB_00028610;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00028610;
LAB_000285f2:
        if ((ushort)unaff_D3 < 0x50) goto LAB_00028610;
        uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00028610;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar8 = &PTR_DAT_00028f12;
      }
      else {
        sVar4 = -0x30;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000285c2;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_000285c2;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00028cc2 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00028cc2 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_000286b6();
          return;
        }
LAB_00028610:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_28638();
          if (-1 < sVar1) {
            FUN_000286b6();
            return;
          }
        }
        else {
          sVar1 = sub_28638();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000286b6();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar4 = -sVar4;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar8 = &PTR_DAT_00028ebe;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_000287dc;
      }
      else if (-1 < sVar4) {
LAB_000287dc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00028c3e();
          return;
        }
        goto code_r0x00028c3e;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00028c3e;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  }
LAB_00028886:
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar4 * 4)))();
  return;
}

/* $284E2 */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_verde_estado_01(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  short sVar5;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  while( true ) {
    gigante_verde_estado_04();
    sVar4 = (short)unaff_D3;
    if (-1 < sVar4) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00028c3e;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00028c3e();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00028c3e();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      gigante_verde_estado_04();
      if (-1 < sVar4) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00028c3e;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000285c2:
        puVar9 = puVar10;
        uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00028610;
        if (-1 < sVar4) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000285f2;
          }
          goto LAB_00028610;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00028610;
LAB_000285f2:
        if ((ushort)unaff_D3 < 0x50) goto LAB_00028610;
        uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00028610;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar8 = &PTR_DAT_00028f12;
      }
      else {
        sVar4 = -0x30;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000285c2;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_000285c2;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00028cc2 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00028cc2 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_000286b6();
          return;
        }
LAB_00028610:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_28638();
          if (-1 < sVar1) {
            FUN_000286b6();
            return;
          }
        }
        else {
          sVar1 = sub_28638();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000286b6();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar4 = -sVar4;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar8 = &PTR_DAT_00028ebe;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_000287dc;
      }
      else if (-1 < sVar4) {
LAB_000287dc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00028c3e();
          return;
        }
        goto code_r0x00028c3e;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00028c3e:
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
              if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0))
              {
                oculta_sprite();
                return;
              }
            }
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
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar4 << 2)))();
  return;
}

/* $28638 */
undefined4 sub_28638(void)

{
  short sVar1;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar2;
  ushort unaff_D6w;
  ushort uVar3;
  short sVar4;
  char unaff_D7b;
  byte *obj;
  
  if (in_D1w < 0) {
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto LAB_0002866e;
      uVar3 = 2;
      goto LAB_00028672;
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
      goto LAB_00028682;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
LAB_0002866e:
    uVar3 = 1;
LAB_00028672:
    uVar3 = unaff_D6w | uVar3;
    if (unaff_D2w == 0) goto LAB_00028682;
  }
  if ((short)unaff_D2w < 0) {
    uVar3 = uVar3 | 4;
  }
  else {
    uVar3 = uVar3 | 8;
  }
LAB_00028682:
  sVar4 = (uVar3 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a4 + sVar4);
  sVar4 = *(short *)(&DAT_000198a6 + sVar4);
  if ((*obj & 8) == 0) {
    sVar1 = sVar1 * 4;
    sVar4 = sVar4 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1;
  *(short *)(obj + ALVO_VEL_Z) = sVar4;
  return 0;
}

/* $287C4 */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_verde_estado_02(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x000287c4:
  sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar4 < 0) goto LAB_000287dc;
  }
  else if (-1 < sVar4) {
LAB_000287dc:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      *(undefined1 *)(obj + ESTADO) = 1;
      FUN_00028c3e();
      return;
    }
    goto code_r0x00028c3e;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00028c3e:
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
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    gigante_verde_estado_04();
    sVar4 = (short)unaff_D3;
    if (-1 < sVar4) {
LAB_00028886:
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar4 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00028c3e;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00028c3e();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00028c3e();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    gigante_verde_estado_04();
    if (-1 < sVar4) goto LAB_00028886;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00028c3e;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar4 = -0x30;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000285c2:
    puVar9 = puVar10;
    uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
    uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
    if ((short)uVar6 < 0) {
      uVar6 = -uVar6;
    }
    unaff_D3 = (uint)uVar6;
    if ((uVar6 < 3) && (sVar4 != 0)) {
      if (sVar4 < 0) {
        unaff_D3 = (uint)uVar3;
        if (-1 < (short)uVar3) {
LAB_000285f2:
          if (0x4f < (ushort)unaff_D3) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar8 = &PTR_DAT_00028f12;
              goto LAB_00028782;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_000285f2;
        }
      }
    }
  }
  else {
    sVar4 = -0x30;
    puVar10 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000285c2;
    sVar4 = 0;
    sVar1 = 2;
    sVar5 = 6;
    pcVar7 = &vaga_p1_esquerda;
    puVar9 = &objeto_jogador2;
    puVar10 = (undefined4 *)0xffffc000;
    if (*(char *)(unaff_A4 + 1) != '\x02') {
      sVar1 = 6;
      sVar5 = 2;
      pcVar7 = &vaga_p2_esquerda;
      puVar9 = (undefined4 *)0xffffc000;
      puVar10 = &objeto_jogador2;
    }
    if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
    goto LAB_000285c2;
    uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_00028cc2 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_00028cc2 +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_000286b6();
      return;
    }
  }
  if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_28638();
    if (-1 < sVar1) {
      FUN_000286b6();
      return;
    }
  }
  else {
    sVar1 = sub_28638();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_000286b6();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar4 = -sVar4;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar8 = &PTR_DAT_00028ebe;
LAB_00028782:
  *(undefined ***)(obj + SCRIPT) = ppuVar8;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < sVar4) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x000287c4;
}

/* $28824 */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_verde_estado_03(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00028c3e:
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
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_000284c8:
    do {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      gigante_verde_estado_04();
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) {
LAB_00028886:
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar4 << 2)))();
        return;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00028c3e;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00028c3e();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00028c3e();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        gigante_verde_estado_04();
        if (-1 < sVar4) goto LAB_00028886;
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00028c3e;
        goto LAB_000284c8;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000285c2:
        puVar9 = puVar10;
        uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00028610;
        if (-1 < sVar4) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000285f2;
          }
          goto LAB_00028610;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00028610;
LAB_000285f2:
        if ((ushort)unaff_D3 < 0x50) goto LAB_00028610;
        uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00028610;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar8 = &PTR_DAT_00028f12;
      }
      else {
        sVar4 = -0x30;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000285c2;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_000285c2;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00028cc2 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00028cc2 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_000286b6();
          return;
        }
LAB_00028610:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_28638();
          if (-1 < sVar1) {
            FUN_000286b6();
            return;
          }
        }
        else {
          sVar1 = sub_28638();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000286b6();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar4 = -sVar4;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar8 = &PTR_DAT_00028ebe;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_000287dc;
      }
      else if (-1 < sVar4) {
LAB_000287dc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00028c3e();
          return;
        }
        goto code_r0x00028c3e;
      }
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $2886A */
void gigante_verde_estado_04(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $28894 */
void gigante_verde_golpe_5(void)

{
  undefined **ppuVar1;
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  ppuVar1 = (undefined **)&switchD_0002845e::caseD_2b;
  if ((*(byte *)(obj + TEMPERAMENTO) & 1) != 0) {
    *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
    ppuVar1 = &PTR_DAT_00028f66;
  }
  *(undefined ***)(obj + SCRIPT) = ppuVar1;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gigante_verde_estado_16();
  return;
}

/* $288B2 */
void gigante_verde_golpe_0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x15;
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
  *(undefined **)(obj + SCRIPT) = &switchD_0002845e::caseD_26;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gigante_verde_estado_16();
  return;
}

/* $288C4 */
void gigante_verde_golpe_6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x17;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  *(undefined4 *)(obj + SCRIPT) = 0x2915a;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gigante_verde_estado_16();
  return;
}

/* $288FE */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_verde_estado_23(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  sVar4 = (short)unaff_D3;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      gigante_verde_estado_04();
      if (sVar4 < 0) {
        FUN_00028c3e();
        return;
      }
LAB_00028886:
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar4 * 4)))();
      return;
    }
    while( true ) {
      sVar4 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00028c3e();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00028c3e();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      gigante_verde_estado_04();
      if (-1 < sVar4) goto LAB_00028886;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        gigante_verde_estado_04();
        sVar4 = (short)unaff_D3;
        if (-1 < sVar4) goto LAB_00028886;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00028c3e;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar4 = -0x30;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000285c2:
          puVar9 = puVar10;
          uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00028610;
          if (-1 < sVar4) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000285f2;
            }
            goto LAB_00028610;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00028610;
LAB_000285f2:
          if ((ushort)unaff_D3 < 0x50) goto LAB_00028610;
          uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00028610;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar8 = &PTR_DAT_00028f12;
        }
        else {
          sVar4 = -0x30;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000285c2;
          sVar4 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar7 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar7 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
          goto LAB_000285c2;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00028cc2 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00028cc2 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000286b6();
            return;
          }
LAB_00028610:
          if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_28638();
            if (-1 < sVar1) {
              FUN_000286b6();
              return;
            }
          }
          else {
            sVar1 = sub_28638();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000286b6();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar4 = -sVar4;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar8 = &PTR_DAT_00028ebe;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar8;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < sVar4) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if (sVar4 < 0) goto LAB_000287dc;
        }
        else if (-1 < sVar4) {
LAB_000287dc:
          if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
            *(undefined1 *)(obj + ESTADO) = 1;
            FUN_00028c3e();
            return;
          }
          goto code_r0x00028c3e;
        }
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00028c3e;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  }
code_r0x00028c3e:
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

/* $28904 */
/* WARNING: Removing unreachable block (ram,0x0002884a) */

void gigante_verde_estado_16(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  sVar4 = (short)unaff_D3;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      gigante_verde_estado_04();
      if (sVar4 < 0) {
        FUN_00028c3e();
        return;
      }
LAB_00028886:
                    /* WARNING: Could not recover jumptable at 0x00028892. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0288b2_00028d86 + (int)(short)(sVar4 * 4)))();
      return;
    }
    while( true ) {
      sVar4 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00028daa;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00028c3e();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00028c3e();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      gigante_verde_estado_04();
      if (-1 < sVar4) goto LAB_00028886;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        gigante_verde_estado_04();
        sVar4 = (short)unaff_D3;
        if (-1 < sVar4) goto LAB_00028886;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00028c3e;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar4 = -0x30;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000285c2:
          puVar9 = puVar10;
          uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00028610;
          if (-1 < sVar4) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000285f2;
            }
            goto LAB_00028610;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00028610;
LAB_000285f2:
          if ((ushort)unaff_D3 < 0x50) goto LAB_00028610;
          uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00028610;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar8 = &PTR_DAT_00028f12;
        }
        else {
          sVar4 = -0x30;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000285c2;
          sVar4 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar7 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar7 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
          goto LAB_000285c2;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00028cc2 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00028cc2 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000286b6();
            return;
          }
LAB_00028610:
          if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_28638();
            if (-1 < sVar1) {
              FUN_000286b6();
              return;
            }
          }
          else {
            sVar1 = sub_28638();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000286b6();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar4 = -sVar4;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar8 = &PTR_DAT_00028ebe;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar8;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < sVar4) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if (sVar4 < 0) goto LAB_000287dc;
        }
        else if (-1 < sVar4) {
LAB_000287dc:
          if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
            *(undefined1 *)(obj + ESTADO) = 1;
            FUN_00028c3e();
            return;
          }
          goto code_r0x00028c3e;
        }
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_000291a2;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00028c3e;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  }
code_r0x00028c3e:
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

/* $28928 */
void gigante_verde_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_000291ba;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 4;
      *(undefined1 *)(obj + ESTADO) = 9;
      ppuVar2 = &PTR_DAT_000291de;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002920e;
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

/* $2894E */
void gigante_verde_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 4;
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000291de;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2899A */
void gigante_verde_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00028460();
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

/* $289B4 */
void gigante_verde_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002920e;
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

/* $289C6 */
void sub_289C6(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002920e;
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

/* $28A42 */
void gigante_verde_estado_10(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00028c3e();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_000292b6;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000292e6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $28A50 */
void gigante_verde_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00029256;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $28A86 */
void gigante_verde_estado_12(void)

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
    FUN_00028c3e();
    return;
  }
  if ((*(byte *)(obj + PASSO_DO_SCRIPT) < 4) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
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
    *(undefined **)(obj + SCRIPT) = &DAT_000292b6;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000292e6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $28B40 */
void gigante_verde_estado_13(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00028460();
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

/* $28B5A */
void sub_28B5A(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000292e6;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $28B96 */
void gigante_verde_estado_14(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_28BA2();
    gigante_verde_estado_15();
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

/* $28BA2 */
void sub_28BA2(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0002930a;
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

/* $28BE8 */
void gigante_verde_estado_15(void)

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
      obj[PALETA] = 0x97;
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

/* $29364 */
void cria_objeto_29364(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x39;
  *(code **)(obj + MANIPULADOR) = gigante_vermelho;
  *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x30;
  *(undefined1 *)(obj + 0x71) = 3;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x70;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x73;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $293B2  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002985e) */

void gigante_vermelho(void)

{
  byte bVar1;
  short sVar2;
  char cVar3;
  ushort uVar4;
  undefined2 uVar5;
  uint unaff_D3;
  short sVar6;
  short sVar7;
  ushort uVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined4 *puVar11;
  int iVar12;
  undefined4 *puVar13;
  byte *obj;
  
  sVar6 = (short)unaff_D3;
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
  restaura_posicao();
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    obj[PARAMETRO_DE_APARICAO] = 0;
    obj[0x75] = 0;
    (**(code **)((int)&PTR_sub_029942_00029d58 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_29B74();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    while( true ) {
      sVar6 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00029c58();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00029c58();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      gigante_vermelho_estado_04();
      if (-1 < sVar6) goto LAB_000298a0;
      if (*(char *)(iVar12 + 1) == '\0') break;
      while( true ) {
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x40;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x40;
gigante_vermelho_estado_01:
        gigante_vermelho_estado_04();
        sVar6 = (short)unaff_D3;
        if (-1 < sVar6) goto LAB_000298a0;
        if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00029c58;
        if (*(char *)(iVar12 + 1) == '\0') break;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar6 = -0x30;
        puVar13 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_000295d4:
          puVar11 = puVar13;
          uVar4 = (sVar6 + *(short *)(puVar11 + 0xb)) - *(short *)(obj + X_BASE);
          uVar8 = *(short *)(puVar11 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar8 < 0) {
            uVar8 = -uVar8;
          }
          unaff_D3 = (uint)uVar8;
          if ((2 < uVar8) || (sVar6 == 0)) goto LAB_00029622;
          if (-1 < sVar6) {
            unaff_D3 = (uint)uVar4;
            if ((short)uVar4 < 0) {
              unaff_D3 = (uint)(ushort)-uVar4;
              goto LAB_00029604;
            }
            goto LAB_00029622;
          }
          unaff_D3 = (uint)uVar4;
          if ((short)uVar4 < 0) goto LAB_00029622;
LAB_00029604:
          if ((ushort)unaff_D3 < 0x50) goto LAB_00029622;
          uVar8 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar8 << 0x10) < 0) {
            uVar8 = -uVar8;
          }
          if (0x7f < uVar8) goto LAB_00029622;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00029f2c;
        }
        else {
          sVar6 = -0x30;
          puVar13 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_000295d4;
          sVar6 = 0;
          sVar2 = 2;
          sVar7 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          puVar11 = &objeto_jogador2;
          puVar13 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar7 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            puVar11 = (undefined4 *)0xffffc000;
            puVar13 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_000295d4;
          uVar4 = *(short *)(puVar11 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00029cdc +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar7);
          if ((*(uint *)(iVar12 + sVar7) <=
               (uint)*(ushort *)
                      (&DAT_00029cdc + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar4 = -uVar4, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_000296ca();
            return;
          }
LAB_00029622:
          if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar4 < 0)))) {
            sVar2 = sub_2964C();
            if (-1 < sVar2) {
              FUN_000296ca();
              return;
            }
          }
          else {
            sVar2 = sub_2964C();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000296ca();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x20;
          sVar6 = -sVar6;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00029ed8;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar10;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar6) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -sVar2;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar11 + 0xb) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
gigante_vermelho_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_000297f0;
        }
        else if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE))) {
LAB_000297f0:
          if ((obj[COLISAO] & 0xc0) != 0) {
            obj[ESTADO] = 1;
            FUN_00029c58();
            return;
          }
          goto code_r0x00029c58;
        }
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002a1bc;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
gigante_vermelho_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) goto code_r0x00029c58;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
      }
code_r0x00029472:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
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
    break;
  case 1:
    goto gigante_vermelho_estado_01;
  case 2:
    goto gigante_vermelho_estado_02;
  case 3:
    goto gigante_vermelho_estado_03;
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
      FUN_00029472();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00029c58();
      return;
    }
LAB_00029b10:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a300;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0002a2d0;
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
      sVar6 = -0x20;
      uVar5 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar6 = 0x20;
        uVar5 = 0x300;
      }
      *(short *)(obj + X) = sVar6 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_00029c58();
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
      goto LAB_00029b10;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00029472();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_29BBC();
      gigante_vermelho_estado_15();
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
        obj[PALETA] = 0x97;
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
    goto code_r0x0002991e;
  case 0x17:
    obj[0xd] = obj[0xd] | 0x80;
    goto code_r0x0002991e;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto gigante_vermelho_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_0002a1d4;
      goto LAB_0002997a;
    }
  case 0x1c:
  case 0x1d:
  case 0x1e:
    obj[GOLPE_RECEBIDO] = 4;
    obj[ESTADO] = 9;
    ppuVar10 = &PTR_DAT_0002a1f8;
LAB_0002997a:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1f:
  case 0x20:
gigante_vermelho_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a228;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a270;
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
    obj[ESTADO] = 0x15;
    obj[SOM_DO_GOLPE] = 0x98;
    ppuVar10 = (undefined **)&switchD_00029470::caseD_26;
    goto LAB_000298ee;
  case 0x32:
    obj[ESTADO] = 0x16;
    ppuVar10 = (undefined **)&switchD_00029470::caseD_2b;
    if ((obj[TEMPERAMENTO] & 1) != 0) {
      obj[SOM_DO_GOLPE] = 0x98;
      ppuVar10 = &PTR_DAT_00029f80;
    }
    goto LAB_000298ee;
  case 0x33:
    obj[ESTADO] = 0x17;
    obj[0xd] = obj[0xd] | 0x80;
    ppuVar10 = (undefined **)0x2a174;
LAB_000298ee:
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
    gigante_vermelho_estado_16();
    return;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00029c58:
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
    if ((cVar3 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    if ((obj[ESTADO] == 0xe) && ((obj[DURACAO_DO_PASSO] & 4) != 0)) {
      oculta_sprite();
      return;
    }
  }
  desenha_base_centro();
  return;
code_r0x0002991e:
  if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
    if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00029472;
    gigante_vermelho_estado_04();
    if (sVar6 < 0) {
      FUN_00029c58();
      return;
    }
LAB_000298a0:
                    /* WARNING: Could not recover jumptable at 0x000298ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_0298cc_00029da0 + (int)(short)(sVar6 * 4)))();
    return;
  }
  goto code_r0x00029c58;
}

/* $2949C */
/* WARNING: Removing unreachable block (ram,0x0002985e) */

void gigante_vermelho_estado_00(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  short sVar5;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  while( true ) {
    sVar4 = (short)unaff_D3;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00029c58();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00029c58();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    gigante_vermelho_estado_04();
    if (-1 < sVar4) break;
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00029c58:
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
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x40;
      *(undefined2 *)(obj + ACEL_Z) = 0x40;
      gigante_vermelho_estado_04();
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_000298a0;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00029c58;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000295d4:
        puVar9 = puVar10;
        uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00029622;
        if (-1 < sVar4) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00029604;
          }
          goto LAB_00029622;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00029622;
LAB_00029604:
        if ((ushort)unaff_D3 < 0x50) goto LAB_00029622;
        uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00029622;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar8 = &PTR_DAT_00029f2c;
      }
      else {
        sVar4 = -0x30;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000295d4;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_000295d4;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00029cdc +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00029cdc +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_000296ca();
          return;
        }
LAB_00029622:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2964C();
          if (-1 < sVar1) {
            FUN_000296ca();
            return;
          }
        }
        else {
          sVar1 = sub_2964C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000296ca();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar4 = -sVar4;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar8 = &PTR_DAT_00029ed8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_000297f0;
      }
      else if (-1 < sVar4) {
LAB_000297f0:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00029c58();
          return;
        }
        goto code_r0x00029c58;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002a1bc;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00029c58;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
    }
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  }
LAB_000298a0:
                    /* WARNING: Could not recover jumptable at 0x000298ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_0298cc_00029da0 + (int)(short)(sVar4 * 4)))();
  return;
}

/* $294F4 */
/* WARNING: Removing unreachable block (ram,0x0002985e) */

void gigante_vermelho_estado_01(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  short sVar5;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  while( true ) {
    gigante_vermelho_estado_04();
    sVar4 = (short)unaff_D3;
    if (-1 < sVar4) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00029c58;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00029c58();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00029c58();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      gigante_vermelho_estado_04();
      if (-1 < sVar4) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00029c58;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000295d4:
        puVar9 = puVar10;
        uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00029622;
        if (-1 < sVar4) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00029604;
          }
          goto LAB_00029622;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00029622;
LAB_00029604:
        if ((ushort)unaff_D3 < 0x50) goto LAB_00029622;
        uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00029622;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar8 = &PTR_DAT_00029f2c;
      }
      else {
        sVar4 = -0x30;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000295d4;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_000295d4;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00029cdc +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00029cdc +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_000296ca();
          return;
        }
LAB_00029622:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2964C();
          if (-1 < sVar1) {
            FUN_000296ca();
            return;
          }
        }
        else {
          sVar1 = sub_2964C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000296ca();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar4 = -sVar4;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar8 = &PTR_DAT_00029ed8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_000297f0;
      }
      else if (-1 < sVar4) {
LAB_000297f0:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00029c58();
          return;
        }
        goto code_r0x00029c58;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002a1bc;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00029c58:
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
              if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 4) != 0))
              {
                oculta_sprite();
                return;
              }
            }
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
                    /* WARNING: Could not recover jumptable at 0x000298ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_0298cc_00029da0 + (int)(short)(sVar4 << 2)))();
  return;
}

/* $2964C */
undefined4 sub_2964C(void)

{
  short sVar1;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar2;
  ushort unaff_D6w;
  ushort uVar3;
  short sVar4;
  char unaff_D7b;
  byte *obj;
  
  if (in_D1w < 0) {
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto LAB_00029682;
      uVar3 = 2;
      goto LAB_00029686;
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
      goto LAB_00029696;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
LAB_00029682:
    uVar3 = 1;
LAB_00029686:
    uVar3 = unaff_D6w | uVar3;
    if (unaff_D2w == 0) goto LAB_00029696;
  }
  if ((short)unaff_D2w < 0) {
    uVar3 = uVar3 | 4;
  }
  else {
    uVar3 = uVar3 | 8;
  }
LAB_00029696:
  sVar4 = (uVar3 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a4 + sVar4);
  sVar4 = *(short *)(&DAT_000198a6 + sVar4);
  if ((*obj & 8) == 0) {
    sVar1 = sVar1 * 2;
    sVar4 = sVar4 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar4 * 2;
  return 0;
}

/* $297D8 */
/* WARNING: Removing unreachable block (ram,0x0002985e) */

void gigante_vermelho_estado_02(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x000297d8:
  sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar4 < 0) goto LAB_000297f0;
  }
  else if (-1 < sVar4) {
LAB_000297f0:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      *(undefined1 *)(obj + ESTADO) = 1;
      FUN_00029c58();
      return;
    }
    goto code_r0x00029c58;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002a1bc;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00029c58:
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
    gigante_vermelho_estado_04();
    sVar4 = (short)unaff_D3;
    if (-1 < sVar4) {
LAB_000298a0:
                    /* WARNING: Could not recover jumptable at 0x000298ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0298cc_00029da0 + (int)(short)(sVar4 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00029c58;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
      if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
        *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
        FUN_00029c58();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00029c58();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    gigante_vermelho_estado_04();
    if (-1 < sVar4) goto LAB_000298a0;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00029c58;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar4 = -0x30;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000295d4:
    puVar9 = puVar10;
    uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
    uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
    if ((short)uVar6 < 0) {
      uVar6 = -uVar6;
    }
    unaff_D3 = (uint)uVar6;
    if ((uVar6 < 3) && (sVar4 != 0)) {
      if (sVar4 < 0) {
        unaff_D3 = (uint)uVar3;
        if (-1 < (short)uVar3) {
LAB_00029604:
          if (0x4f < (ushort)unaff_D3) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar8 = &PTR_DAT_00029f2c;
              goto LAB_00029796;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00029604;
        }
      }
    }
  }
  else {
    sVar4 = -0x30;
    puVar10 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000295d4;
    sVar4 = 0;
    sVar1 = 2;
    sVar5 = 6;
    pcVar7 = &vaga_p1_esquerda;
    puVar9 = &objeto_jogador2;
    puVar10 = (undefined4 *)0xffffc000;
    if (*(char *)(unaff_A4 + 1) != '\x02') {
      sVar1 = 6;
      sVar5 = 2;
      pcVar7 = &vaga_p2_esquerda;
      puVar9 = (undefined4 *)0xffffc000;
      puVar10 = &objeto_jogador2;
    }
    if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
    goto LAB_000295d4;
    uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_00029cdc +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_00029cdc +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_000296ca();
      return;
    }
  }
  if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_2964C();
    if (-1 < sVar1) {
      FUN_000296ca();
      return;
    }
  }
  else {
    sVar1 = sub_2964C();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_000296ca();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar4 = -sVar4;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar8 = &PTR_DAT_00029ed8;
LAB_00029796:
  *(undefined ***)(obj + SCRIPT) = ppuVar8;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < sVar4) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x000297d8;
}

/* $29838 */
/* WARNING: Removing unreachable block (ram,0x0002985e) */

void gigante_vermelho_estado_03(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00029c58:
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
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_000294da:
    do {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x40;
      *(undefined2 *)(obj + ACEL_Z) = 0x40;
      gigante_vermelho_estado_04();
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) {
LAB_000298a0:
                    /* WARNING: Could not recover jumptable at 0x000298ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0298cc_00029da0 + (int)(short)(sVar4 << 2)))();
        return;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00029c58;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00029c58();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00029c58();
            return;
          }
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        gigante_vermelho_estado_04();
        if (-1 < sVar4) goto LAB_000298a0;
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00029c58;
        goto LAB_000294da;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar4 = -0x30;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000295d4:
        puVar9 = puVar10;
        uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00029622;
        if (-1 < sVar4) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00029604;
          }
          goto LAB_00029622;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00029622;
LAB_00029604:
        if ((ushort)unaff_D3 < 0x50) goto LAB_00029622;
        uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00029622;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar8 = &PTR_DAT_00029f2c;
      }
      else {
        sVar4 = -0x30;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000295d4;
        sVar4 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar7 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar7 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_000295d4;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00029cdc +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00029cdc +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_000296ca();
          return;
        }
LAB_00029622:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2964C();
          if (-1 < sVar1) {
            FUN_000296ca();
            return;
          }
        }
        else {
          sVar1 = sub_2964C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_000296ca();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar4 = -sVar4;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar8 = &PTR_DAT_00029ed8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar4) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar4 < 0) goto LAB_000297f0;
      }
      else if (-1 < sVar4) {
LAB_000297f0:
        if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
          *(undefined1 *)(obj + ESTADO) = 1;
          FUN_00029c58();
          return;
        }
        goto code_r0x00029c58;
      }
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002a1bc;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $2987E */
void gigante_vermelho_estado_04(void)

{
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $298AE */
void gigante_vermelho_golpe_5(void)

{
  undefined **ppuVar1;
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x16;
  ppuVar1 = (undefined **)&switchD_00029470::caseD_2b;
  if ((*(byte *)(obj + TEMPERAMENTO) & 1) != 0) {
    *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
    ppuVar1 = &PTR_DAT_00029f80;
  }
  *(undefined ***)(obj + SCRIPT) = ppuVar1;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gigante_vermelho_estado_16();
  return;
}

/* $298CC */
void gigante_vermelho_golpe_0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x15;
  *(undefined1 *)(obj + SOM_DO_GOLPE) = 0x98;
  *(undefined **)(obj + SCRIPT) = &switchD_00029470::caseD_26;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gigante_vermelho_estado_16();
  return;
}

/* $298DE */
void gigante_vermelho_golpe_6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0x17;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  *(undefined4 *)(obj + SCRIPT) = 0x2a174;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  gigante_vermelho_estado_16();
  return;
}

/* $29918 */
/* WARNING: Removing unreachable block (ram,0x0002985e) */

void gigante_vermelho_estado_23(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  sVar4 = (short)unaff_D3;
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) | 0x80;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      gigante_vermelho_estado_04();
      if (sVar4 < 0) {
        FUN_00029c58();
        return;
      }
LAB_000298a0:
                    /* WARNING: Could not recover jumptable at 0x000298ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0298cc_00029da0 + (int)(short)(sVar4 * 4)))();
      return;
    }
    while( true ) {
      sVar4 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00029c58();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00029c58();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      gigante_vermelho_estado_04();
      if (-1 < sVar4) goto LAB_000298a0;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x40;
        *(undefined2 *)(obj + ACEL_Z) = 0x40;
        gigante_vermelho_estado_04();
        sVar4 = (short)unaff_D3;
        if (-1 < sVar4) goto LAB_000298a0;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00029c58;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar4 = -0x30;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000295d4:
          puVar9 = puVar10;
          uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00029622;
          if (-1 < sVar4) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00029604;
            }
            goto LAB_00029622;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00029622;
LAB_00029604:
          if ((ushort)unaff_D3 < 0x50) goto LAB_00029622;
          uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00029622;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar8 = &PTR_DAT_00029f2c;
        }
        else {
          sVar4 = -0x30;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000295d4;
          sVar4 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar7 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar7 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
          goto LAB_000295d4;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00029cdc +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00029cdc +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000296ca();
            return;
          }
LAB_00029622:
          if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2964C();
            if (-1 < sVar1) {
              FUN_000296ca();
              return;
            }
          }
          else {
            sVar1 = sub_2964C();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000296ca();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar4 = -sVar4;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar8 = &PTR_DAT_00029ed8;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar8;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < sVar4) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if (sVar4 < 0) goto LAB_000297f0;
        }
        else if (-1 < sVar4) {
LAB_000297f0:
          if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
            *(undefined1 *)(obj + ESTADO) = 1;
            FUN_00029c58();
            return;
          }
          goto code_r0x00029c58;
        }
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002a1bc;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00029c58;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  }
code_r0x00029c58:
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

/* $2991E */
/* WARNING: Removing unreachable block (ram,0x0002985e) */

void gigante_vermelho_estado_16(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  uint unaff_D3;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  sVar4 = (short)unaff_D3;
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + DURACAO_DO_PASSO))) {
    if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
      gigante_vermelho_estado_04();
      if (sVar4 < 0) {
        FUN_00029c58();
        return;
      }
LAB_000298a0:
                    /* WARNING: Could not recover jumptable at 0x000298ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0298cc_00029da0 + (int)(short)(sVar4 * 4)))();
      return;
    }
    while( true ) {
      sVar4 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_00029dc4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_00029c58();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00029c58();
          return;
        }
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      gigante_vermelho_estado_04();
      if (-1 < sVar4) goto LAB_000298a0;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x40;
        *(undefined2 *)(obj + ACEL_Z) = 0x40;
        gigante_vermelho_estado_04();
        sVar4 = (short)unaff_D3;
        if (-1 < sVar4) goto LAB_000298a0;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00029c58;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar4 = -0x30;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_000295d4:
          puVar9 = puVar10;
          uVar3 = (sVar4 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar4 == 0)) goto LAB_00029622;
          if (-1 < sVar4) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00029604;
            }
            goto LAB_00029622;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00029622;
LAB_00029604:
          if ((ushort)unaff_D3 < 0x50) goto LAB_00029622;
          uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00029622;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar8 = &PTR_DAT_00029f2c;
        }
        else {
          sVar4 = -0x30;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar4 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_000295d4;
          sVar4 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar7 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar7 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
          goto LAB_000295d4;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00029cdc +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00029cdc +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_000296ca();
            return;
          }
LAB_00029622:
          if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2964C();
            if (-1 < sVar1) {
              FUN_000296ca();
              return;
            }
          }
          else {
            sVar1 = sub_2964C();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_000296ca();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar4 = -sVar4;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar8 = &PTR_DAT_00029ed8;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar8;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < sVar4) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -sVar1;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar4 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if (sVar4 < 0) goto LAB_000297f0;
        }
        else if (-1 < sVar4) {
LAB_000297f0:
          if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
            *(undefined1 *)(obj + ESTADO) = 1;
            FUN_00029c58();
            return;
          }
          goto code_r0x00029c58;
        }
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002a1bc;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00029c58;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  }
code_r0x00029c58:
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

/* $29942 */
void gigante_vermelho_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_0002a1d4;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 4;
      *(undefined1 *)(obj + ESTADO) = 9;
      ppuVar2 = &PTR_DAT_0002a1f8;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a228;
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

/* $29968 */
void gigante_vermelho_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 4;
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a1f8;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $299B4 */
void gigante_vermelho_estado_06(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00029472();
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

/* $299CE */
void gigante_vermelho_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a228;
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

/* $299E0 */
void sub_299E0(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a228;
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

/* $29A5C */
void gigante_vermelho_estado_10(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00029c58();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0002a2d0;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a300;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $29A6A */
void gigante_vermelho_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a270;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $29AA0 */
void gigante_vermelho_estado_12(void)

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
    FUN_00029c58();
    return;
  }
  if ((*(byte *)(obj + PASSO_DO_SCRIPT) < 4) || ((*(byte *)(obj + COLISAO) & 0x10) == 0)) {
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
    *(undefined **)(obj + SCRIPT) = &DAT_0002a2d0;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a300;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $29B5A */
void gigante_vermelho_estado_13(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00029472();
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

/* $29B74 */
void sub_29B74(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002a300;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $29BB0 */
void gigante_vermelho_estado_14(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_29BBC();
    gigante_vermelho_estado_15();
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

/* $29BBC */
void sub_29BBC(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0002a324;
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

/* $29C02 */
void gigante_vermelho_estado_15(void)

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
      obj[PALETA] = 0x97;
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
