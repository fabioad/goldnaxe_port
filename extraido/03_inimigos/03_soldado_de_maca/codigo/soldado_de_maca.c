/*
 * Golden Axe (Sega System 16B) - Soldado de maca, todas as cores
 * Pseudo-C do Ghidra 12.1.3, ROM $1C846 a $21853. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define NUMERO_DO_SLOT             0x08
#define PALETA                     0x0B
#define DIRECAO_B7_COSTAS_B4       0x0C
#define FASE_DE_DECISAO            0x0F
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define TEMPORIZADOR               0x26
#define SCRIPT                     0x28
#define X_BASE                     0x2C
#define Z_BASE                     0x30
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
#define ESPERA                     0x64
#define ALTURA_DO_DEGRAU           0x66
#define ENERGIA                    0x70
#define GOLPES_QUE_RECEBE          0x72
#define GOLPES_QUE_DA              0x73
#define PARAMETRO_DE_APARICAO      0x74
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B

/* $1C846 */
void cria_objeto_1C846(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 8;
  *(undefined1 *)(obj + PALETA) = 0x79;
  sub_1C88A();
  *(undefined1 *)(obj + VARIANTE) = 0x20;
  sub_0C174();
  cria_arma();
  return;
}

/* $1C868 */
void cria_objeto_1C868(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x78;
  sub_1C88A();
  *(undefined1 *)(obj + VARIANTE) = 0x21;
  sub_0C174();
  cria_arma();
  return;
}

/* $1C88A */
void sub_1C88A(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = soldado_de_maca_1;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001d522;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $1C8BE  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void soldado_de_maca_1(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  char cVar4;
  ushort uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined *puVar11;
  byte *unaff_A3;
  int iVar12;
  byte *a5;
  byte *obj;
  bool bVar13;
  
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
    (**(code **)((int)&PTR_sub_01d060_0001d4b6 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_1D2AE();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0001d392();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0001d392();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      maca_1_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar13 = false;
        if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar13)) break;
LAB_0001c9f4:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
maca_1_estado_01_perseguindo:
        maca_1_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
        bVar13 = false;
        if (*(char *)(iVar12 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar13) goto code_r0x0001c980;
          sVar8 = 0;
          a5 = unaff_A3;
          if ((((*(ushort *)(obj + X_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - *(ushort *)(obj + X_BASE)) < 8)) &&
              (*(ushort *)(obj + Z_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - *(ushort *)(obj + Z_BASE)) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = obj[ENERGIA];
            unaff_A3[0xbf] = obj[VARIANTE];
            unaff_A3[0x8b] = obj[PALETA];
            obj[VULNERABILIDADE] = 0;
            obj[FLAGS] = 0;
            obj[1] = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001cb52:
          uVar5 = (sVar8 + *(short *)(a5 + 0x2c)) - *(short *)(obj + X_BASE);
          sVar2 = *(short *)(a5 + 0x30);
          if (sVar8 == 0) {
            obj[0xd] = obj[0xd] | 0x80;
          }
          uVar7 = sVar2 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar8 == 0)) goto LAB_0001cbb0;
          if (-1 < sVar8) {
            unaff_D3 = (uint)uVar5;
            if ((short)uVar5 < 0) {
              unaff_D3 = (uint)(ushort)-uVar5;
              goto LAB_0001cb8c;
            }
            goto LAB_0001cbb0;
          }
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
          if (((ushort)unaff_D3 < 0x60) || (obj[ESPERA] != 0)) goto LAB_0001cbb0;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0001cbb0;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001d6ea;
        }
        else {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          bVar1 = obj[NUMERO_DO_SLOT];
          a5 = (byte *)&objetos;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) goto LAB_0001cb52;
          a5 = (byte *)&objeto_jogador2;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_0001cb52;
          sVar8 = 0;
          sVar2 = 2;
          sVar6 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar6 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_0001cb52;
          uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001d43a +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar6);
          a5 = unaff_A3;
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0001d43a + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0001cc6c();
            return;
          }
LAB_0001cbb0:
          if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar5 < 0)))) {
            sVar2 = sub_1CBDA();
            if (-1 < sVar2) {
              FUN_0001cc6c();
              return;
            }
          }
          else {
            sVar2 = sub_1CBDA();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0001cc6c();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x40;
          sVar8 = -sVar8;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001d696;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar10;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar8) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -sVar2;
        }
        *(short *)(obj + 0x3a) = *(short *)(a5 + 0x2c) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
maca_1_estado_02_investida:
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
          goto LAB_0001cdb6;
LAB_0001cdd6:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0001d9a6;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
maca_1_estado_03_salto_da_investida:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0001c9f4;
        }
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_0001cdd6;
LAB_0001cdb6:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0001c9f4;
        }
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0001d9be;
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
maca_1_estado_04_salto_de_degrau:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar3 = 64000;
          if (obj[ESTADO] != 4) {
            uVar3 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar3;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar3 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar3 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
          FUN_0001d392();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0001d9be;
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
          FUN_0001d392();
          return;
        }
      }
      else {
LAB_0001cfb2:
        if (((obj[TEMPERAMENTO] & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        obj[ESTADO] = 0x19;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001da06;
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
maca_1_estado_25_pulo_contra_montado:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          FUN_0001d392();
          return;
        }
      }
code_r0x0001c980:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001d522;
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
    goto maca_1_estado_01_perseguindo;
  case 2:
    goto maca_1_estado_02_investida;
  case 3:
    goto maca_1_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto maca_1_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001c980();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0001d392();
      return;
    }
LAB_0001d24a:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001dbf4;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0001dbac;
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
      uVar3 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar3 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar3;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_0001d392();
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
      goto LAB_0001d24a;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001c980();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_1D2F6();
      maca_1_estado_15_sumindo();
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
    goto maca_1_estado_16_ataque_1;
  case 0x19:
    goto maca_1_estado_25_pulo_contra_montado;
  case 0x1a:
    if (((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto maca_1_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_0001da80;
      goto LAB_0001d0b4;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0001dab0;
LAB_0001d0b4:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0001dae0;
    goto LAB_0001d0b4;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0001dae0;
    goto LAB_0001d0b4;
  case 0x1f:
  case 0x20:
maca_1_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001db04;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    uVar3 = 0xfd00;
    if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
      uVar3 = 0x300;
    }
    obj[VEL_Y] = 0xfc;
    obj[0x4d] = 0;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001db4c;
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
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto maca_1_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_0001c97e::caseD_26;
    goto LAB_0001d00e;
  case 0x2e:
maca_1_golpe_1:
    obj[ESTADO] = 0x12;
    puVar11 = (undefined *)0x1d8a2;
    goto LAB_0001d00e;
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    puVar11 = &switchD_0001c97e::caseD_28;
LAB_0001d00e:
    *(undefined **)(obj + SCRIPT) = puVar11;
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
    obj[SOM_DO_GOLPE] = 0x98;
maca_1_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0001c980;
      maca_1_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
      FUN_0001d392();
      return;
    }
    break;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar4 = sub_0ADB2();
    if (cVar4 == '\0') goto LAB_0001d400;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1C9AC */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_estado_00_parado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001d392();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001d392();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_1_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) break;
LAB_0001cfb2:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001d392();
      return;
    }
FUN_0001c980:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
  }
  bVar10 = false;
  if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) {
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_1_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) break;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001c980;
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
LAB_0001cb52:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001cb8c;
          }
          goto LAB_0001cbb0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001cbb0;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001d6ea;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001cb52;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001d43a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001d43a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001cc6c();
          return;
        }
LAB_0001cbb0:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            FUN_0001cc6c();
            return;
          }
        }
        else {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001cc6c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001d696;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001d392;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001d9be;
          *(undefined1 *)(obj + 0x12) = 7;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          obj[0x21] = 0x10;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
            uVar4 = 64000;
            if (*(char *)(obj + 0x11) != '\x04') {
              uVar4 = 0xf800;
            }
            obj[TEMPORIZADOR] = uVar4;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            *(undefined1 *)(obj + 0x12) = 0xff;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
            if (-1 < *(char *)(obj + TEMPORIZADOR)) {
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
            }
            uVar4 = 0xff00;
            if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
              uVar4 = 0x100;
            }
            obj[ESTADO] = uVar4;
            FUN_0001d392();
            return;
          }
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001d9be;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + 0x12) = 7;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
          }
          if (*(char *)(obj + 0x12) != '\x01') {
            FUN_0001d392();
            return;
          }
          goto FUN_0001c980;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0001d9a6;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001d392;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
    }
    goto LAB_0001cfb2;
  }
code_r0x0001d392:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1CA0E */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_estado_01_perseguindo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    maca_1_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (bVar10) {
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
        goto LAB_0001cb52;
      }
FUN_0001c980:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001d392();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001d392();
            return;
          }
          obj[0x3a] = 0;
        }
        maca_1_estado_26_sem_uso();
        if ((short)unaff_D3 < 0) break;
LAB_0001cfb2:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001d392();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') break;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001cb52:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001cb8c;
          }
          goto LAB_0001cbb0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001cbb0;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001d6ea;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001cb52;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001d43a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001d43a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001cc6c();
          return;
        }
LAB_0001cbb0:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            FUN_0001cc6c();
            return;
          }
        }
        else {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001cc6c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001d696;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_0001cdb6;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_0001cdb6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001c9f4;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001d392();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001d9be;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001d392();
          return;
        }
        goto FUN_0001c980;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001d9a6;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
LAB_0001c9f4:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
code_r0x0001d392:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1CBDA */
undefined4 sub_1CBDA(void)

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
      uVar1 = sub_1CC24();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x0001cc24;
      uVar4 = unaff_D6w | 2;
      goto LAB_0001cc28;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_0001cc28;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_0001cc38;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0001cc24:
    uVar4 = unaff_D6w | 1;
LAB_0001cc28:
    if (unaff_D2w == 0) goto LAB_0001cc38;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0001cc38:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 4;
    sVar5 = sVar5 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5;
  return 0;
}

/* $1CC24 */
undefined4 sub_1CC24(void)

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
    sVar1 = sVar1 * 4;
    sVar3 = sVar3 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1;
  *(short *)(obj + ALVO_VEL_Z) = sVar3;
  return 0;
}

/* $1CD9E */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_estado_02_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    sVar6 = (short)unaff_D3;
    if (-1 < (short)obj[ESTADO]) break;
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001d392;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001d9be;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_0001cec0:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001d9be;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_0001c980;
            FUN_0001d392();
            return;
          }
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001d392();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_0001cec0;
        }
      }
      goto code_r0x0001d392;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_0001c9f4:
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_1_estado_26_sem_uso();
      if (-1 < sVar6) goto LAB_0001cfb2;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
        a5 = (byte *)&objeto_jogador2;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
        sVar6 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001cb52;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001d43a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001d43a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001cc6c();
          return;
        }
        goto LAB_0001cbb0;
      }
      ia_montaria_livre();
      if (bVar10) break;
FUN_0001c980:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001d392();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001d392();
            return;
          }
          obj[0x3a] = 0;
        }
        maca_1_estado_26_sem_uso();
        if (sVar6 < 0) break;
LAB_0001cfb2:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)(sVar6 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001d392();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001d392;
    }
    sVar6 = 0;
    a5 = unaff_A3;
    if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
         ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
        ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
       ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
      *unaff_A3 = *unaff_A3 | 4;
      unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
      unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
      unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
      *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
      *obj = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
LAB_0001cb52:
    uVar3 = (sVar6 + *(short *)(a5 + 0x2c)) - obj[0x16];
    sVar1 = *(short *)(a5 + 0x30);
    if (sVar6 == 0) {
      *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
    }
    uVar7 = sVar1 - obj[Y];
    if ((short)uVar7 < 0) {
      uVar7 = -uVar7;
    }
    unaff_D3 = (uint)uVar7;
    if ((uVar7 < 3) && (sVar6 != 0)) {
      if (-1 < sVar6) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001cb8c;
        }
        goto LAB_0001cbb0;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0001cbb0;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001d6ea;
    }
    else {
LAB_0001cbb0:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1CBDA();
        if (-1 < sVar1) {
          FUN_0001cc6c();
          return;
        }
      }
      else {
        sVar1 = sub_1CBDA();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001cc6c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001d696;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  }
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_0001c9f4;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_0001d9a6;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_0001c9f4;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_0001c9f4;
  }
code_r0x0001d392:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1CE08 */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_estado_03_salto_da_investida(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      if ((*(char *)((int)obj + 0x25) == '\0') && ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) {
code_r0x0001d392:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        ia_montaria_livre();
        script_com_caixa_salvando();
        toca_som_do_golpe();
        if (*(char *)(obj + 0x11) != '\x17') {
          cVar2 = sub_0ADB2();
          if (cVar2 == '\0') goto LAB_0001d400;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &DAT_0001d808;
            goto LAB_0001d400;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_0001d400:
        desenha_base_centro();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_0001c9f4:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_1_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
        ia_montaria_livre();
        if (bVar10) {
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
          goto LAB_0001cb52;
        }
FUN_0001c980:
        while( true ) {
          *(undefined1 *)(obj + 0x11) = 0;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
          *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
          *(undefined1 *)(obj + 0x12) = 1;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          if (obj[0x3a] != 0) {
            if ((ushort)obj[0x3a] < 0x1000) {
              obj[0x3a] = obj[0x3a] + -1;
              FUN_0001d392();
              return;
            }
            if ((obj[0x3a] & 0xf) < inimigos_vivos) {
              FUN_0001d392();
              return;
            }
            obj[0x3a] = 0;
          }
          maca_1_estado_26_sem_uso();
          if ((short)unaff_D3 < 0) break;
LAB_0001cfb2:
          if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
            return;
          }
          *(undefined1 *)(obj + 0x11) = 0x19;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 0;
          obj[0x25] = 0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
            obj[TEMPORIZADOR] = 0xfc00;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            FUN_0001d392();
            return;
          }
        }
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001d392;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001cb52:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001cb8c;
          }
          goto LAB_0001cbb0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001cbb0;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001d6ea;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001cb52;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001d43a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001d43a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001cc6c();
          return;
        }
LAB_0001cbb0:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            FUN_0001cc6c();
            return;
          }
        }
        else {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001cc6c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001d696;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) {
LAB_0001cdb6:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001d392;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001d9be;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
              uVar4 = 64000;
              if (*(char *)(obj + 0x11) != '\x04') {
                uVar4 = 0xf800;
              }
              obj[TEMPORIZADOR] = uVar4;
              *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            }
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              *(undefined1 *)(obj + 0x12) = 0xff;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + TEMPORIZADOR)) {
                *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              obj[ESTADO] = uVar4;
              FUN_0001d392();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001d9be;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0001d392();
              return;
            }
            goto FUN_0001c980;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001c9f4;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_0001d9a6;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $1CE4E */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void sub_1CE4E(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 5;
LAB_0001ce5c:
  *(undefined **)(obj + Z) = &DAT_0001d9be;
  *(undefined1 *)(obj + 0x12) = 7;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[0x25] = 0;
  obj[0x21] = 0x10;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_0001d392();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001d9be;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001d392();
      return;
    }
FUN_0001c980:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001d392();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001d392();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_1_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001c9f4;
  }
code_r0x0001d392:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
LAB_0001c9f4:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_1_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001c980;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0001cb52:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001cb8c;
        }
        goto LAB_0001cbb0;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001cbb0;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001d6ea;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0001cb52;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001d43a +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001d43a +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001cc6c();
        return;
      }
LAB_0001cbb0:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1CBDA();
        if (-1 < sVar1) {
          FUN_0001cc6c();
          return;
        }
      }
      else {
        sVar1 = sub_1CBDA();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001cc6c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001d696;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001d392;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        goto LAB_0001ce5c;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001d9a6;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001d392;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001cfb2:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001d392();
    return;
  }
  goto FUN_0001c980;
}

/* $1CE90 */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_estado_04_salto_de_degrau(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
code_r0x0001ce90:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_0001d392();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001d9be;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001d392();
      return;
    }
FUN_0001c980:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001d392();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001d392();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_1_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001c9f4;
  }
code_r0x0001d392:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
LAB_0001c9f4:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_1_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001c980;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0001cb52:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001cb8c;
        }
        goto LAB_0001cbb0;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001cbb0;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001d6ea;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0001cb52;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001d43a +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001d43a +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001cc6c();
        return;
      }
LAB_0001cbb0:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1CBDA();
        if (-1 < sVar1) {
          FUN_0001cc6c();
          return;
        }
      }
      else {
        sVar1 = sub_1CBDA();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001cc6c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001d696;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001d392;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        goto code_r0x0001ce90;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001d9a6;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001d392;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001cfb2:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001d392;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001d392;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001d392();
    return;
  }
  goto FUN_0001c980;
}

/* $1CF66 */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_estado_25_pulo_contra_montado(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') break;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001d392();
      return;
    }
FUN_0001c980:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001d392();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001d392();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_1_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001c9f4:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_1_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001c980;
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
LAB_0001cb52:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001cb8c;
          }
          goto LAB_0001cbb0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001cbb0;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001d6ea;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001cb52;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001d43a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001d43a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001cc6c();
          return;
        }
LAB_0001cbb0:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            FUN_0001cc6c();
            return;
          }
        }
        else {
          sVar1 = sub_1CBDA();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001cc6c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001d696;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0001d9a6;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_0001c9f4;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_0001c9f4;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001d9be;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        uVar4 = 64000;
        if (*(char *)(obj + 0x11) != '\x04') {
          uVar4 = 0xf800;
        }
        obj[TEMPORIZADOR] = uVar4;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        *(undefined1 *)(obj + 0x12) = 0xff;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + TEMPORIZADOR)) {
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        obj[ESTADO] = uVar4;
        FUN_0001d392();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0001d392();
        return;
      }
      goto FUN_0001c980;
    }
LAB_0001cfb2:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1CF96 */
void maca_1_estado_26_sem_uso(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $1CFD2 */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_golpe_0(void)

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
  undefined *puVar10;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar11;
  
  if (*(char *)(obj + 0x11) == '\x11') {
    *(undefined1 *)(obj + 0x11) = 0x12;
    puVar10 = (undefined *)0x1d8a2;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_0001c97e::caseD_26;
  }
  *(undefined **)(obj + Z) = puVar10;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001c980;
    maca_1_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001d392();
      return;
    }
LAB_0001cfb2:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001d392();
        return;
      }
FUN_0001c980:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001d392();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001d392();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_1_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_0001c9f4:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_1_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto FUN_0001c980;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001cb52:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001cb8c;
            }
            goto LAB_0001cbb0;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001cbb0;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001d6ea;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001cb52;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001d43a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001d43a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001cc6c();
            return;
          }
LAB_0001cbb0:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              FUN_0001cc6c();
              return;
            }
          }
          else {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001cc6c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001d696;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001d9a6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001c9f4;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001c9f4;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001d392();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001d9be;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001d392();
          return;
        }
        goto FUN_0001c980;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1CFE6 */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_golpe_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x12;
  *(undefined4 *)(obj + Z) = 0x1d8a2;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001c980;
    maca_1_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001d392();
      return;
    }
LAB_0001cfb2:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001d392();
        return;
      }
FUN_0001c980:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001d392();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001d392();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_1_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001c9f4:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_1_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001c980;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001cb52:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001cb8c;
            }
            goto LAB_0001cbb0;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001cbb0;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001d6ea;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001cb52;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001d43a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001d43a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001cc6c();
            return;
          }
LAB_0001cbb0:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              FUN_0001cc6c();
              return;
            }
          }
          else {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001cc6c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001d696;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001d9a6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001c9f4;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001c9f4;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001d392();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001d9be;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001d392();
          return;
        }
        goto FUN_0001c980;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1CFF2 */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_golpe_2(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x15;
  *(undefined **)(obj + Z) = &switchD_0001c97e::caseD_28;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001c980;
    maca_1_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001d392();
      return;
    }
LAB_0001cfb2:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001d392();
        return;
      }
FUN_0001c980:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001d392();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001d392();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_1_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001c9f4:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_1_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001c980;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001cb52:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001cb8c;
            }
            goto LAB_0001cbb0;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001cbb0;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001d6ea;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001cb52;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001d43a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001d43a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001cc6c();
            return;
          }
LAB_0001cbb0:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              FUN_0001cc6c();
              return;
            }
          }
          else {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001cc6c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001d696;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001d9a6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001c9f4;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001c9f4;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001d392();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001d9be;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001d392();
          return;
        }
        goto FUN_0001c980;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1CFFE */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void sub_1CFFE(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x18;
  *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
  *(undefined **)(obj + Z) = &DAT_0001d99e;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001c980;
    maca_1_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001d392();
      return;
    }
LAB_0001cfb2:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001d392();
        return;
      }
FUN_0001c980:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001d392();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001d392();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_1_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001c9f4:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_1_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001c980;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001cb52:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001cb8c;
            }
            goto LAB_0001cbb0;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001cbb0;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001d6ea;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001cb52;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001d43a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001d43a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001cc6c();
            return;
          }
LAB_0001cbb0:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              FUN_0001cc6c();
              return;
            }
          }
          else {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001cc6c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001d696;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001d9a6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001c9f4;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001c9f4;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001d392();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001d9be;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001d392();
          return;
        }
        goto FUN_0001c980;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1D03C */
/* WARNING: Removing unreachable block (ram,0x0001ce2e) */

void maca_1_estado_16_ataque_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001c980;
    maca_1_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001d392();
      return;
    }
LAB_0001cfb2:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001cfd0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01cfd2_0001d4fe + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001da06;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001d392();
        return;
      }
FUN_0001c980:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001d522;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001d392();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001d392();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_1_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001c9f4:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_1_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001cfb2;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001c980;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001cb52:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001cbb0;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001cb8c;
            }
            goto LAB_0001cbb0;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001cbb0;
LAB_0001cb8c:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001cbb0;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001cbb0;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001d6ea;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001cb52;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001cb52;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001cb52;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001d43a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001d43a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001cc6c();
            return;
          }
LAB_0001cbb0:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              FUN_0001cc6c();
              return;
            }
          }
          else {
            sVar1 = sub_1CBDA();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001cc6c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001d696;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdb6;
LAB_0001cdd6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001d9a6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001c9f4;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001cdd6;
LAB_0001cdb6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001c9f4;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001d9be;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001d392();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001d9be;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001d392();
          return;
        }
        goto FUN_0001c980;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1D060 */
void maca_1_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_0001da80;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0001dab0;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001db04;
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

/* $1D086 */
void maca_1_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001dab0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1D09A */
void maca_1_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001dae0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1D0A8 */
void maca_1_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001dae0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1D0EE */
void maca_1_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001c980();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1D108 */
void maca_1_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001db04;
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

/* $1D11A */
void sub_1D11A(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001db04;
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

/* $1D196 */
void maca_1_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0001d392();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0001dbac;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001dbf4;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1D1A4 */
void maca_1_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001db4c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $1D1DA */
void maca_1_estado_12_arremessado(void)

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
    FUN_0001d392();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0001dbac;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001dbf4;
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1D294 */
void maca_1_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001c980();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1D2AE */
void sub_1D2AE(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001dbf4;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1D2EA */
void maca_1_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_1D2F6();
    maca_1_estado_15_sumindo();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001d400;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1D2F6 */
void sub_1D2F6(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0001dc18;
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

/* $1D33C */
void maca_1_estado_15_sumindo(void)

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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001d400;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001d808;
      goto LAB_0001d400;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001d400:
  desenha_base_centro();
  return;
}

/* $1D406 */
void sub_1D406(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1DC2C */
void sub_1DC2C(void)

{
  int obj;
  
  sub_1DC54();
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $1DC3E */
void cria_objeto_1DC3E(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  sub_1DC54();
  sub_0C174();
  cria_arma();
  return;
}

/* $1DC54 */
void sub_1DC54(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x77;
  *(undefined1 *)(obj + VARIANTE) = 0x22;
  *(code **)(obj + MANIPULADOR) = soldado_de_maca_2;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001e8fc;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $1DC94  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void soldado_de_maca_2(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  char cVar4;
  ushort uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined *puVar11;
  byte *unaff_A3;
  int iVar12;
  byte *a5;
  byte *obj;
  bool bVar13;
  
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
    (**(code **)((int)&PTR_sub_01e43a_0001e890 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_1E688();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0001e76c();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0001e76c();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      maca_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar13 = false;
        if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar13)) break;
LAB_0001ddca:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
maca_2_estado_01_perseguindo:
        maca_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001e38c;
        bVar13 = false;
        if (*(char *)(iVar12 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar13) goto code_r0x0001dd56;
          sVar8 = 0;
          a5 = unaff_A3;
          if ((((*(ushort *)(obj + X_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - *(ushort *)(obj + X_BASE)) < 8)) &&
              (*(ushort *)(obj + Z_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - *(ushort *)(obj + Z_BASE)) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = obj[ENERGIA];
            unaff_A3[0xbf] = obj[VARIANTE];
            unaff_A3[0x8b] = obj[PALETA];
            obj[VULNERABILIDADE] = 0;
            obj[FLAGS] = 0;
            obj[1] = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001df28:
          uVar5 = (sVar8 + *(short *)(a5 + 0x2c)) - *(short *)(obj + X_BASE);
          sVar2 = *(short *)(a5 + 0x30);
          if (sVar8 == 0) {
            obj[0xd] = obj[0xd] | 0x80;
          }
          uVar7 = sVar2 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar8 == 0)) goto LAB_0001df86;
          if (-1 < sVar8) {
            unaff_D3 = (uint)uVar5;
            if ((short)uVar5 < 0) {
              unaff_D3 = (uint)(ushort)-uVar5;
              goto LAB_0001df62;
            }
            goto LAB_0001df86;
          }
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) goto LAB_0001df86;
LAB_0001df62:
          if (((ushort)unaff_D3 < 0x60) || (obj[ESPERA] != 0)) goto LAB_0001df86;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0001df86;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001eac4;
        }
        else {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          bVar1 = obj[NUMERO_DO_SLOT];
          a5 = (byte *)&objetos;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) goto LAB_0001df28;
          a5 = (byte *)&objeto_jogador2;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_0001df28;
          sVar8 = 0;
          sVar2 = 2;
          sVar6 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar6 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_0001df28;
          uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001e814 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar6);
          a5 = unaff_A3;
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0001e814 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0001e046();
            return;
          }
LAB_0001df86:
          if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar5 < 0)))) {
            sVar2 = sub_1DFB0();
            if (-1 < sVar2) {
              FUN_0001e046();
              return;
            }
          }
          else {
            sVar2 = sub_1DFB0();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0001e046();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x40;
          sVar8 = -sVar8;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001ea70;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar10;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar8) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -sVar2;
        }
        *(short *)(obj + 0x3a) = *(short *)(a5 + 0x2c) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
maca_2_estado_02_investida:
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
          goto LAB_0001e190;
LAB_0001e1b0:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0001ed80;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
maca_2_estado_03_salto_da_investida:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0001ddca;
        }
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_0001e1b0;
LAB_0001e190:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0001ddca;
        }
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0001ed98;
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
maca_2_estado_04_salto_de_degrau:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar3 = 64000;
          if (obj[ESTADO] != 4) {
            uVar3 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar3;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar3 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar3 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
          FUN_0001e76c();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0001ed98;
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
          FUN_0001e76c();
          return;
        }
      }
      else {
LAB_0001e38c:
        if (((obj[TEMPERAMENTO] & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        obj[ESTADO] = 0x19;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001ede0;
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
maca_2_estado_25_pulo_contra_montado:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          FUN_0001e76c();
          return;
        }
      }
code_r0x0001dd56:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001e8fc;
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
    goto maca_2_estado_01_perseguindo;
  case 2:
    goto maca_2_estado_02_investida;
  case 3:
    goto maca_2_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto maca_2_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001dd56();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0001e76c();
      return;
    }
LAB_0001e624:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001efce;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0001ef86;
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
      uVar3 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar3 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar3;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_0001e76c();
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
      goto LAB_0001e624;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001dd56();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_1E6D0();
      maca_2_estado_15_sumindo();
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
    goto maca_2_estado_16_ataque_1;
  case 0x19:
    goto maca_2_estado_25_pulo_contra_montado;
  case 0x1a:
    if (((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto maca_2_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_0001ee5a;
      goto LAB_0001e48e;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0001ee8a;
LAB_0001e48e:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0001eeba;
    goto LAB_0001e48e;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0001eeba;
    goto LAB_0001e48e;
  case 0x1f:
  case 0x20:
maca_2_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001eede;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    uVar3 = 0xfd00;
    if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
      uVar3 = 0x300;
    }
    obj[VEL_Y] = 0xfc;
    obj[0x4d] = 0;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001ef26;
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
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto maca_2_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_0001dd54::caseD_26;
    goto LAB_0001e3e8;
  case 0x2e:
maca_2_golpe_1:
    obj[ESTADO] = 0x12;
    puVar11 = (undefined *)0x1ec7c;
    goto LAB_0001e3e8;
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    puVar11 = &switchD_0001dd54::caseD_28;
LAB_0001e3e8:
    *(undefined **)(obj + SCRIPT) = puVar11;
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
    obj[SOM_DO_GOLPE] = 0x98;
maca_2_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0001dd56;
      maca_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001e38c;
      FUN_0001e76c();
      return;
    }
    break;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar4 = sub_0ADB2();
    if (cVar4 == '\0') goto LAB_0001e7da;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1DD82 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_estado_00_parado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001e76c();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001e76c();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) break;
LAB_0001e38c:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001e76c();
      return;
    }
FUN_0001dd56:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
  }
  bVar10 = false;
  if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) {
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) break;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001dd56;
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
LAB_0001df28:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001df62;
          }
          goto LAB_0001df86;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001df86;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001eac4;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001df28;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001e814 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001e814 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001e046();
          return;
        }
LAB_0001df86:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            FUN_0001e046();
            return;
          }
        }
        else {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001e046();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001ea70;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001e76c;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001ed98;
          *(undefined1 *)(obj + 0x12) = 7;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          obj[0x21] = 0x10;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
            uVar4 = 64000;
            if (*(char *)(obj + 0x11) != '\x04') {
              uVar4 = 0xf800;
            }
            obj[TEMPORIZADOR] = uVar4;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            *(undefined1 *)(obj + 0x12) = 0xff;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
            if (-1 < *(char *)(obj + TEMPORIZADOR)) {
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
            }
            uVar4 = 0xff00;
            if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
              uVar4 = 0x100;
            }
            obj[ESTADO] = uVar4;
            FUN_0001e76c();
            return;
          }
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001ed98;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + 0x12) = 7;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
          }
          if (*(char *)(obj + 0x12) != '\x01') {
            FUN_0001e76c();
            return;
          }
          goto FUN_0001dd56;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0001ed80;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001e76c;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
    }
    goto LAB_0001e38c;
  }
code_r0x0001e76c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1DDE4 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_estado_01_perseguindo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    maca_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001e38c;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (bVar10) {
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
        goto LAB_0001df28;
      }
FUN_0001dd56:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001e76c();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001e76c();
            return;
          }
          obj[0x3a] = 0;
        }
        maca_2_estado_26_sem_uso();
        if ((short)unaff_D3 < 0) break;
LAB_0001e38c:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001e76c();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') break;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001df28:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001df62;
          }
          goto LAB_0001df86;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001df86;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001eac4;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001df28;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001e814 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001e814 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001e046();
          return;
        }
LAB_0001df86:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            FUN_0001e046();
            return;
          }
        }
        else {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001e046();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001ea70;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_0001e190;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_0001e190:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001ddca;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001e76c();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001ed98;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001e76c();
          return;
        }
        goto FUN_0001dd56;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001ed80;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
LAB_0001ddca:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
code_r0x0001e76c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1DFB0 */
undefined4 sub_1DFB0(void)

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
      uVar1 = sub_1DFFA();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x0001dffa;
      uVar4 = unaff_D6w | 2;
      goto LAB_0001dffe;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_0001dffe;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_0001e00e;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0001dffa:
    uVar4 = unaff_D6w | 1;
LAB_0001dffe:
    if (unaff_D2w == 0) goto LAB_0001e00e;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0001e00e:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 4;
    sVar5 = sVar5 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5 * 2;
  return 0;
}

/* $1DFFA */
undefined4 sub_1DFFA(void)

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
    sVar1 = sVar1 * 4;
    sVar3 = sVar3 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar3 * 2;
  return 0;
}

/* $1E178 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_estado_02_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    sVar6 = (short)unaff_D3;
    if (-1 < (short)obj[ESTADO]) break;
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001e76c;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001ed98;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_0001e29a:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001ed98;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_0001dd56;
            FUN_0001e76c();
            return;
          }
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001e76c();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_0001e29a;
        }
      }
      goto code_r0x0001e76c;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_0001ddca:
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_2_estado_26_sem_uso();
      if (-1 < sVar6) goto LAB_0001e38c;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
        a5 = (byte *)&objeto_jogador2;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
        sVar6 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001df28;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001e814 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001e814 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001e046();
          return;
        }
        goto LAB_0001df86;
      }
      ia_montaria_livre();
      if (bVar10) break;
FUN_0001dd56:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001e76c();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001e76c();
            return;
          }
          obj[0x3a] = 0;
        }
        maca_2_estado_26_sem_uso();
        if (sVar6 < 0) break;
LAB_0001e38c:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)(sVar6 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001e76c();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001e76c;
    }
    sVar6 = 0;
    a5 = unaff_A3;
    if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
         ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
        ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
       ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
      *unaff_A3 = *unaff_A3 | 4;
      unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
      unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
      unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
      *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
      *obj = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
LAB_0001df28:
    uVar3 = (sVar6 + *(short *)(a5 + 0x2c)) - obj[0x16];
    sVar1 = *(short *)(a5 + 0x30);
    if (sVar6 == 0) {
      *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
    }
    uVar7 = sVar1 - obj[Y];
    if ((short)uVar7 < 0) {
      uVar7 = -uVar7;
    }
    unaff_D3 = (uint)uVar7;
    if ((uVar7 < 3) && (sVar6 != 0)) {
      if (-1 < sVar6) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001df62;
        }
        goto LAB_0001df86;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0001df86;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001eac4;
    }
    else {
LAB_0001df86:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1DFB0();
        if (-1 < sVar1) {
          FUN_0001e046();
          return;
        }
      }
      else {
        sVar1 = sub_1DFB0();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001e046();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001ea70;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  }
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_0001ddca;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_0001ed80;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_0001ddca;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_0001ddca;
  }
code_r0x0001e76c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E1E2 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_estado_03_salto_da_investida(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      if ((*(char *)((int)obj + 0x25) == '\0') && ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) {
code_r0x0001e76c:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        ia_montaria_livre();
        script_com_caixa_salvando();
        toca_som_do_golpe();
        if (*(char *)(obj + 0x11) != '\x17') {
          cVar2 = sub_0ADB2();
          if (cVar2 == '\0') goto LAB_0001e7da;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &DAT_0001ebe2;
            goto LAB_0001e7da;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_0001e7da:
        desenha_base_centro();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_0001ddca:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001e38c;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
        ia_montaria_livre();
        if (bVar10) {
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
          goto LAB_0001df28;
        }
FUN_0001dd56:
        while( true ) {
          *(undefined1 *)(obj + 0x11) = 0;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
          *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
          *(undefined1 *)(obj + 0x12) = 1;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          if (obj[0x3a] != 0) {
            if ((ushort)obj[0x3a] < 0x1000) {
              obj[0x3a] = obj[0x3a] + -1;
              FUN_0001e76c();
              return;
            }
            if ((obj[0x3a] & 0xf) < inimigos_vivos) {
              FUN_0001e76c();
              return;
            }
            obj[0x3a] = 0;
          }
          maca_2_estado_26_sem_uso();
          if ((short)unaff_D3 < 0) break;
LAB_0001e38c:
          if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
            return;
          }
          *(undefined1 *)(obj + 0x11) = 0x19;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 0;
          obj[0x25] = 0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
            obj[TEMPORIZADOR] = 0xfc00;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            FUN_0001e76c();
            return;
          }
        }
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001e76c;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001df28:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001df62;
          }
          goto LAB_0001df86;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001df86;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001eac4;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001df28;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001e814 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001e814 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001e046();
          return;
        }
LAB_0001df86:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            FUN_0001e046();
            return;
          }
        }
        else {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001e046();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001ea70;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) {
LAB_0001e190:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001e76c;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001ed98;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
              uVar4 = 64000;
              if (*(char *)(obj + 0x11) != '\x04') {
                uVar4 = 0xf800;
              }
              obj[TEMPORIZADOR] = uVar4;
              *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            }
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              *(undefined1 *)(obj + 0x12) = 0xff;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + TEMPORIZADOR)) {
                *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              obj[ESTADO] = uVar4;
              FUN_0001e76c();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001ed98;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0001e76c();
              return;
            }
            goto FUN_0001dd56;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001ddca;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_0001ed80;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $1E228 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void sub_1E228(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 5;
LAB_0001e236:
  *(undefined **)(obj + Z) = &DAT_0001ed98;
  *(undefined1 *)(obj + 0x12) = 7;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[0x25] = 0;
  obj[0x21] = 0x10;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_0001e76c();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001ed98;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001e76c();
      return;
    }
FUN_0001dd56:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001e76c();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001e76c();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001e38c;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001ddca;
  }
code_r0x0001e76c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
LAB_0001ddca:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001dd56;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0001df28:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001df62;
        }
        goto LAB_0001df86;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001df86;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001eac4;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0001df28;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001e814 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001e814 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001e046();
        return;
      }
LAB_0001df86:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1DFB0();
        if (-1 < sVar1) {
          FUN_0001e046();
          return;
        }
      }
      else {
        sVar1 = sub_1DFB0();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001e046();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001ea70;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001e76c;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        goto LAB_0001e236;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001ed80;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001e76c;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001e38c:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001e76c();
    return;
  }
  goto FUN_0001dd56;
}

/* $1E26A */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_estado_04_salto_de_degrau(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
code_r0x0001e26a:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_0001e76c();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001ed98;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001e76c();
      return;
    }
FUN_0001dd56:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001e76c();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001e76c();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001e38c;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001ddca;
  }
code_r0x0001e76c:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
LAB_0001ddca:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001dd56;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0001df28:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001df62;
        }
        goto LAB_0001df86;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001df86;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001eac4;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0001df28;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001e814 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001e814 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001e046();
        return;
      }
LAB_0001df86:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1DFB0();
        if (-1 < sVar1) {
          FUN_0001e046();
          return;
        }
      }
      else {
        sVar1 = sub_1DFB0();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001e046();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001ea70;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001e76c;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        goto code_r0x0001e26a;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001ed80;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001e76c;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001e38c:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001e76c;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001e76c;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001e76c();
    return;
  }
  goto FUN_0001dd56;
}

/* $1E340 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_estado_25_pulo_contra_montado(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') break;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001e76c();
      return;
    }
FUN_0001dd56:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001e76c();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001e76c();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001ddca:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001e38c;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001dd56;
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
LAB_0001df28:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001df62;
          }
          goto LAB_0001df86;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001df86;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001eac4;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001df28;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001e814 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001e814 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001e046();
          return;
        }
LAB_0001df86:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            FUN_0001e046();
            return;
          }
        }
        else {
          sVar1 = sub_1DFB0();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001e046();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001ea70;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0001ed80;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_0001ddca;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_0001ddca;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001ed98;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        uVar4 = 64000;
        if (*(char *)(obj + 0x11) != '\x04') {
          uVar4 = 0xf800;
        }
        obj[TEMPORIZADOR] = uVar4;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        *(undefined1 *)(obj + 0x12) = 0xff;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + TEMPORIZADOR)) {
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        obj[ESTADO] = uVar4;
        FUN_0001e76c();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0001e76c();
        return;
      }
      goto FUN_0001dd56;
    }
LAB_0001e38c:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E370 */
void maca_2_estado_26_sem_uso(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $1E3AC */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_golpe_0(void)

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
  undefined *puVar10;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar11;
  
  if (*(char *)(obj + 0x11) == '\x11') {
    *(undefined1 *)(obj + 0x11) = 0x12;
    puVar10 = (undefined *)0x1ec7c;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_0001dd54::caseD_26;
  }
  *(undefined **)(obj + Z) = puVar10;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001dd56;
    maca_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001e76c();
      return;
    }
LAB_0001e38c:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001e76c();
        return;
      }
FUN_0001dd56:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001e76c();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001e76c();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_0001ddca:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001e38c;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto FUN_0001dd56;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001df28:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001df62;
            }
            goto LAB_0001df86;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001df86;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001eac4;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001df28;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001e814 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001e814 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001e046();
            return;
          }
LAB_0001df86:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              FUN_0001e046();
              return;
            }
          }
          else {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001e046();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001ea70;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001ed80;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001ddca;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001ddca;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001e76c();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001ed98;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001e76c();
          return;
        }
        goto FUN_0001dd56;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E3C0 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_golpe_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x12;
  *(undefined4 *)(obj + Z) = 0x1ec7c;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001dd56;
    maca_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001e76c();
      return;
    }
LAB_0001e38c:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001e76c();
        return;
      }
FUN_0001dd56:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001e76c();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001e76c();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001ddca:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001e38c;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001dd56;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001df28:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001df62;
            }
            goto LAB_0001df86;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001df86;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001eac4;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001df28;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001e814 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001e814 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001e046();
            return;
          }
LAB_0001df86:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              FUN_0001e046();
              return;
            }
          }
          else {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001e046();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001ea70;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001ed80;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001ddca;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001ddca;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001e76c();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001ed98;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001e76c();
          return;
        }
        goto FUN_0001dd56;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E3CC */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_golpe_2(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x15;
  *(undefined **)(obj + Z) = &switchD_0001dd54::caseD_28;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001dd56;
    maca_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001e76c();
      return;
    }
LAB_0001e38c:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001e76c();
        return;
      }
FUN_0001dd56:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001e76c();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001e76c();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001ddca:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001e38c;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001dd56;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001df28:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001df62;
            }
            goto LAB_0001df86;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001df86;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001eac4;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001df28;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001e814 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001e814 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001e046();
            return;
          }
LAB_0001df86:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              FUN_0001e046();
              return;
            }
          }
          else {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001e046();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001ea70;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001ed80;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001ddca;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001ddca;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001e76c();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001ed98;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001e76c();
          return;
        }
        goto FUN_0001dd56;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E3D8 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void sub_1E3D8(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x18;
  *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
  *(undefined **)(obj + Z) = &DAT_0001ed78;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001dd56;
    maca_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001e76c();
      return;
    }
LAB_0001e38c:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001e76c();
        return;
      }
FUN_0001dd56:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001e76c();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001e76c();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001ddca:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001e38c;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001dd56;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001df28:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001df62;
            }
            goto LAB_0001df86;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001df86;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001eac4;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001df28;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001e814 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001e814 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001e046();
            return;
          }
LAB_0001df86:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              FUN_0001e046();
              return;
            }
          }
          else {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001e046();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001ea70;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001ed80;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001ddca;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001ddca;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001e76c();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001ed98;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001e76c();
          return;
        }
        goto FUN_0001dd56;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E416 */
/* WARNING: Removing unreachable block (ram,0x0001e208) */

void maca_2_estado_16_ataque_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001dd56;
    maca_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001e76c();
      return;
    }
LAB_0001e38c:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001e3aa. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01e3ac_0001e8d8 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ede0;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001e76c();
        return;
      }
FUN_0001dd56:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001e8fc;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001e76c();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001e76c();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001ddca:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001e38c;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001dd56;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001df28:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001df86;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001df62;
            }
            goto LAB_0001df86;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001df86;
LAB_0001df62:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001df86;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001df86;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001eac4;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001df28;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001df28;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001df28;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001e814 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001e814 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001e046();
            return;
          }
LAB_0001df86:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              FUN_0001e046();
              return;
            }
          }
          else {
            sVar1 = sub_1DFB0();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001e046();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001ea70;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e190;
LAB_0001e1b0:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001ed80;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001ddca;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001e1b0;
LAB_0001e190:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001ddca;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001ed98;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001e76c();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001ed98;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001e76c();
          return;
        }
        goto FUN_0001dd56;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E43A */
void maca_2_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_0001ee5a;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0001ee8a;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001eede;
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

/* $1E460 */
void maca_2_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001ee8a;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1E474 */
void maca_2_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001eeba;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1E482 */
void maca_2_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001eeba;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1E4C8 */
void maca_2_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001dd56();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E4E2 */
void maca_2_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001eede;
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

/* $1E4F4 */
void sub_1E4F4(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001eede;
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

/* $1E570 */
void maca_2_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0001e76c();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0001ef86;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001efce;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1E57E */
void maca_2_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001ef26;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $1E5B4 */
void maca_2_estado_12_arremessado(void)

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
    FUN_0001e76c();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0001ef86;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001efce;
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E66E */
void maca_2_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001dd56();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E688 */
void sub_1E688(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001efce;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1E6C4 */
void maca_2_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_1E6D0();
    maca_2_estado_15_sumindo();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001e7da;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E6D0 */
void sub_1E6D0(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0001eff2;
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

/* $1E716 */
void maca_2_estado_15_sumindo(void)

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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001e7da;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ebe2;
      goto LAB_0001e7da;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001e7da:
  desenha_base_centro();
  return;
}

/* $1E7E0 */
void sub_1E7E0(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1F006 */
void sub_1F006(void)

{
  int obj;
  
  sub_1F02C();
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $1F016 */
void cria_objeto_1F016(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  sub_1F02C();
  sub_0C174();
  cria_arma();
  return;
}

/* $1F02C */
void sub_1F02C(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x7b;
  *(undefined1 *)(obj + VARIANTE) = 0x23;
  *(code **)(obj + MANIPULADOR) = soldado_de_maca_3;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001fcf0;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $1F06C  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void soldado_de_maca_3(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  char cVar4;
  ushort uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined *puVar11;
  byte *unaff_A3;
  int iVar12;
  byte *a5;
  byte *obj;
  bool bVar13;
  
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
    (**(code **)((int)&PTR_sub_01f82e_0001fc84 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_1FA7C();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0001fb60();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0001fb60();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      maca_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar13 = false;
        if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar13)) break;
LAB_0001f1be:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
maca_3_estado_01_perseguindo:
        maca_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001f780;
        bVar13 = false;
        if (*(char *)(iVar12 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar13) goto code_r0x0001f14a;
          sVar8 = 0;
          a5 = unaff_A3;
          if ((((*(ushort *)(obj + X_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - *(ushort *)(obj + X_BASE)) < 8)) &&
              (*(ushort *)(obj + Z_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - *(ushort *)(obj + Z_BASE)) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = obj[ENERGIA];
            unaff_A3[0xbf] = obj[VARIANTE];
            unaff_A3[0x8b] = obj[PALETA];
            obj[VULNERABILIDADE] = 0;
            obj[FLAGS] = 0;
            obj[1] = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001f31c:
          uVar5 = (sVar8 + *(short *)(a5 + 0x2c)) - *(short *)(obj + X_BASE);
          sVar2 = *(short *)(a5 + 0x30);
          if (sVar8 == 0) {
            obj[0xd] = obj[0xd] | 0x80;
          }
          uVar7 = sVar2 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar8 == 0)) goto LAB_0001f37a;
          if (-1 < sVar8) {
            unaff_D3 = (uint)uVar5;
            if ((short)uVar5 < 0) {
              unaff_D3 = (uint)(ushort)-uVar5;
              goto LAB_0001f356;
            }
            goto LAB_0001f37a;
          }
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) goto LAB_0001f37a;
LAB_0001f356:
          if (((ushort)unaff_D3 < 0x60) || (obj[ESPERA] != 0)) goto LAB_0001f37a;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0001f37a;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001feb8;
        }
        else {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          bVar1 = obj[NUMERO_DO_SLOT];
          a5 = (byte *)&objetos;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) goto LAB_0001f31c;
          a5 = (byte *)&objeto_jogador2;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_0001f31c;
          sVar8 = 0;
          sVar2 = 2;
          sVar6 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar6 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_0001f31c;
          uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001fc08 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar6);
          a5 = unaff_A3;
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0001fc08 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0001f43a();
            return;
          }
LAB_0001f37a:
          if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar5 < 0)))) {
            sVar2 = sub_1F3A4();
            if (-1 < sVar2) {
              FUN_0001f43a();
              return;
            }
          }
          else {
            sVar2 = sub_1F3A4();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0001f43a();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x40;
          sVar8 = -sVar8;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001fe64;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar10;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar8) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -sVar2;
        }
        *(short *)(obj + 0x3a) = *(short *)(a5 + 0x2c) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
maca_3_estado_02_investida:
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
          goto LAB_0001f584;
LAB_0001f5a4:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00020174;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
maca_3_estado_03_salto_da_investida:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0001f1be;
        }
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_0001f5a4;
LAB_0001f584:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0001f1be;
        }
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0002018c;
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
maca_3_estado_04_salto_de_degrau:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar3 = 64000;
          if (obj[ESTADO] != 4) {
            uVar3 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar3;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar3 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar3 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
          FUN_0001fb60();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0002018c;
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
          FUN_0001fb60();
          return;
        }
      }
      else {
LAB_0001f780:
        if (((obj[TEMPERAMENTO] & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        obj[ESTADO] = 0x19;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000201d4;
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
maca_3_estado_25_pulo_contra_montado:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          FUN_0001fb60();
          return;
        }
      }
code_r0x0001f14a:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001fcf0;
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
    goto maca_3_estado_01_perseguindo;
  case 2:
    goto maca_3_estado_02_investida;
  case 3:
    goto maca_3_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto maca_3_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001f14a();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0001fb60();
      return;
    }
LAB_0001fa18:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000203c2;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0002037a;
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
      uVar3 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar3 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar3;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_0001fb60();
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
      goto LAB_0001fa18;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001f14a();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_1FAC4();
      maca_3_estado_15_sumindo();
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
    goto maca_3_estado_16_ataque_1;
  case 0x19:
    goto maca_3_estado_25_pulo_contra_montado;
  case 0x1a:
    if (((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto maca_3_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_0002024e;
      goto LAB_0001f882;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0002027e;
LAB_0001f882:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_000202ae;
    goto LAB_0001f882;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_000202ae;
    goto LAB_0001f882;
  case 0x1f:
  case 0x20:
maca_3_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000202d2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    uVar3 = 0xfd00;
    if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
      uVar3 = 0x300;
    }
    obj[VEL_Y] = 0xfc;
    obj[0x4d] = 0;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002031a;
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
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto maca_3_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_0001f148::caseD_26;
    goto LAB_0001f7dc;
  case 0x2e:
maca_3_golpe_1:
    obj[ESTADO] = 0x12;
    puVar11 = (undefined *)0x20070;
    goto LAB_0001f7dc;
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    puVar11 = &switchD_0001f148::caseD_28;
LAB_0001f7dc:
    *(undefined **)(obj + SCRIPT) = puVar11;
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
    obj[SOM_DO_GOLPE] = 0x98;
maca_3_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0001f14a;
      maca_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001f780;
      FUN_0001fb60();
      return;
    }
    break;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar4 = sub_0ADB2();
    if (cVar4 == '\0') goto LAB_0001fbce;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F176 */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_estado_00_parado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001fb60();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001fb60();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) break;
LAB_0001f780:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001fb60();
      return;
    }
FUN_0001f14a:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
  }
  bVar10 = false;
  if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) {
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) break;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001f14a;
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
LAB_0001f31c:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001f356;
          }
          goto LAB_0001f37a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001f37a;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001feb8;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001f31c;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001fc08 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001fc08 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001f43a();
          return;
        }
LAB_0001f37a:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            FUN_0001f43a();
            return;
          }
        }
        else {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001f43a();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001fe64;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001fb60;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0002018c;
          *(undefined1 *)(obj + 0x12) = 7;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          obj[0x21] = 0x10;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
            uVar4 = 64000;
            if (*(char *)(obj + 0x11) != '\x04') {
              uVar4 = 0xf800;
            }
            obj[TEMPORIZADOR] = uVar4;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            *(undefined1 *)(obj + 0x12) = 0xff;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
            if (-1 < *(char *)(obj + TEMPORIZADOR)) {
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
            }
            uVar4 = 0xff00;
            if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
              uVar4 = 0x100;
            }
            obj[ESTADO] = uVar4;
            FUN_0001fb60();
            return;
          }
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0002018c;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + 0x12) = 7;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
          }
          if (*(char *)(obj + 0x12) != '\x01') {
            FUN_0001fb60();
            return;
          }
          goto FUN_0001f14a;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_00020174;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001fb60;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
    }
    goto LAB_0001f780;
  }
code_r0x0001fb60:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F1D8 */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_estado_01_perseguindo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    maca_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001f780;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (bVar10) {
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
        goto LAB_0001f31c;
      }
FUN_0001f14a:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001fb60();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001fb60();
            return;
          }
          obj[0x3a] = 0;
        }
        maca_3_estado_26_sem_uso();
        if ((short)unaff_D3 < 0) break;
LAB_0001f780:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001fb60();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') break;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001f31c:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001f356;
          }
          goto LAB_0001f37a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001f37a;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001feb8;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001f31c;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001fc08 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001fc08 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001f43a();
          return;
        }
LAB_0001f37a:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            FUN_0001f43a();
            return;
          }
        }
        else {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001f43a();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001fe64;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_0001f584;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_0001f584:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001f1be;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001fb60();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0002018c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001fb60();
          return;
        }
        goto FUN_0001f14a;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00020174;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
LAB_0001f1be:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
code_r0x0001fb60:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F3A4 */
undefined4 sub_1F3A4(void)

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
      uVar1 = sub_1F3EE();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x0001f3ee;
      uVar4 = unaff_D6w | 2;
      goto LAB_0001f3f2;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_0001f3f2;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_0001f402;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0001f3ee:
    uVar4 = unaff_D6w | 1;
LAB_0001f3f2:
    if (unaff_D2w == 0) goto LAB_0001f402;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0001f402:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 4;
    sVar5 = sVar5 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5 * 2;
  return 0;
}

/* $1F3EE */
undefined4 sub_1F3EE(void)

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
    sVar1 = sVar1 * 4;
    sVar3 = sVar3 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar3 * 2;
  return 0;
}

/* $1F56C */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_estado_02_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    sVar6 = (short)unaff_D3;
    if (-1 < (short)obj[ESTADO]) break;
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001fb60;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0002018c;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_0001f68e:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0002018c;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_0001f14a;
            FUN_0001fb60();
            return;
          }
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001fb60();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_0001f68e;
        }
      }
      goto code_r0x0001fb60;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_0001f1be:
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_3_estado_26_sem_uso();
      if (-1 < sVar6) goto LAB_0001f780;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
        a5 = (byte *)&objeto_jogador2;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
        sVar6 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001f31c;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001fc08 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001fc08 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001f43a();
          return;
        }
        goto LAB_0001f37a;
      }
      ia_montaria_livre();
      if (bVar10) break;
FUN_0001f14a:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001fb60();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001fb60();
            return;
          }
          obj[0x3a] = 0;
        }
        maca_3_estado_26_sem_uso();
        if (sVar6 < 0) break;
LAB_0001f780:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)(sVar6 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001fb60();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001fb60;
    }
    sVar6 = 0;
    a5 = unaff_A3;
    if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
         ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
        ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
       ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
      *unaff_A3 = *unaff_A3 | 4;
      unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
      unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
      unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
      *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
      *obj = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
LAB_0001f31c:
    uVar3 = (sVar6 + *(short *)(a5 + 0x2c)) - obj[0x16];
    sVar1 = *(short *)(a5 + 0x30);
    if (sVar6 == 0) {
      *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
    }
    uVar7 = sVar1 - obj[Y];
    if ((short)uVar7 < 0) {
      uVar7 = -uVar7;
    }
    unaff_D3 = (uint)uVar7;
    if ((uVar7 < 3) && (sVar6 != 0)) {
      if (-1 < sVar6) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001f356;
        }
        goto LAB_0001f37a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0001f37a;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001feb8;
    }
    else {
LAB_0001f37a:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1F3A4();
        if (-1 < sVar1) {
          FUN_0001f43a();
          return;
        }
      }
      else {
        sVar1 = sub_1F3A4();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001f43a();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001fe64;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  }
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_0001f1be;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_00020174;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_0001f1be;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_0001f1be;
  }
code_r0x0001fb60:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F5D6 */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_estado_03_salto_da_investida(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      if ((*(char *)((int)obj + 0x25) == '\0') && ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) {
code_r0x0001fb60:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        ia_montaria_livre();
        script_com_caixa_salvando();
        toca_som_do_golpe();
        if (*(char *)(obj + 0x11) != '\x17') {
          cVar2 = sub_0ADB2();
          if (cVar2 == '\0') goto LAB_0001fbce;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &DAT_0001ffd6;
            goto LAB_0001fbce;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_0001fbce:
        desenha_base_centro();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_0001f1be:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001f780;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
        ia_montaria_livre();
        if (bVar10) {
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
          goto LAB_0001f31c;
        }
FUN_0001f14a:
        while( true ) {
          *(undefined1 *)(obj + 0x11) = 0;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
          *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
          *(undefined1 *)(obj + 0x12) = 1;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          if (obj[0x3a] != 0) {
            if ((ushort)obj[0x3a] < 0x1000) {
              obj[0x3a] = obj[0x3a] + -1;
              FUN_0001fb60();
              return;
            }
            if ((obj[0x3a] & 0xf) < inimigos_vivos) {
              FUN_0001fb60();
              return;
            }
            obj[0x3a] = 0;
          }
          maca_3_estado_26_sem_uso();
          if ((short)unaff_D3 < 0) break;
LAB_0001f780:
          if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
            return;
          }
          *(undefined1 *)(obj + 0x11) = 0x19;
          *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 0;
          obj[0x25] = 0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
            obj[TEMPORIZADOR] = 0xfc00;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            FUN_0001fb60();
            return;
          }
        }
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001fb60;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001f31c:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001f356;
          }
          goto LAB_0001f37a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001f37a;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001feb8;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001f31c;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001fc08 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001fc08 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001f43a();
          return;
        }
LAB_0001f37a:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            FUN_0001f43a();
            return;
          }
        }
        else {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001f43a();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001fe64;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) {
LAB_0001f584:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001fb60;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0002018c;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
              uVar4 = 64000;
              if (*(char *)(obj + 0x11) != '\x04') {
                uVar4 = 0xf800;
              }
              obj[TEMPORIZADOR] = uVar4;
              *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            }
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              *(undefined1 *)(obj + 0x12) = 0xff;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + TEMPORIZADOR)) {
                *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              obj[ESTADO] = uVar4;
              FUN_0001fb60();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0002018c;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0001fb60();
              return;
            }
            goto FUN_0001f14a;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001f1be;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_00020174;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $1F61C */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void sub_1F61C(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 5;
LAB_0001f62a:
  *(undefined **)(obj + Z) = &DAT_0002018c;
  *(undefined1 *)(obj + 0x12) = 7;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[0x25] = 0;
  obj[0x21] = 0x10;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_0001fb60();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0002018c;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001fb60();
      return;
    }
FUN_0001f14a:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001fb60();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001fb60();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001f780;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001f1be;
  }
code_r0x0001fb60:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
LAB_0001f1be:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001f14a;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0001f31c:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001f356;
        }
        goto LAB_0001f37a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001f37a;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001feb8;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0001f31c;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001fc08 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001fc08 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001f43a();
        return;
      }
LAB_0001f37a:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1F3A4();
        if (-1 < sVar1) {
          FUN_0001f43a();
          return;
        }
      }
      else {
        sVar1 = sub_1F3A4();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001f43a();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001fe64;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001fb60;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        goto LAB_0001f62a;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00020174;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001fb60;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001f780:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001fb60();
    return;
  }
  goto FUN_0001f14a;
}

/* $1F65E */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_estado_04_salto_de_degrau(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
code_r0x0001f65e:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_0001fb60();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0002018c;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001fb60();
      return;
    }
FUN_0001f14a:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001fb60();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001fb60();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001f780;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001f1be;
  }
code_r0x0001fb60:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
LAB_0001f1be:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001f14a;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0001f31c:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001f356;
        }
        goto LAB_0001f37a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001f37a;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001feb8;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0001f31c;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001fc08 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001fc08 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001f43a();
        return;
      }
LAB_0001f37a:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1F3A4();
        if (-1 < sVar1) {
          FUN_0001f43a();
          return;
        }
      }
      else {
        sVar1 = sub_1F3A4();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001f43a();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001fe64;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001fb60;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        goto code_r0x0001f65e;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00020174;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001fb60;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001f780:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001fb60;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001fb60;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001fb60();
    return;
  }
  goto FUN_0001f14a;
}

/* $1F734 */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_estado_25_pulo_contra_montado(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') break;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001fb60();
      return;
    }
FUN_0001f14a:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001fb60();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001fb60();
        return;
      }
      obj[0x3a] = 0;
    }
    maca_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001f1be:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001f780;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001f14a;
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
LAB_0001f31c:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001f356;
          }
          goto LAB_0001f37a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001f37a;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001feb8;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0001f31c;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001fc08 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001fc08 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001f43a();
          return;
        }
LAB_0001f37a:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            FUN_0001f43a();
            return;
          }
        }
        else {
          sVar1 = sub_1F3A4();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001f43a();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001fe64;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_00020174;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_0001f1be;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_0001f1be;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0002018c;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        uVar4 = 64000;
        if (*(char *)(obj + 0x11) != '\x04') {
          uVar4 = 0xf800;
        }
        obj[TEMPORIZADOR] = uVar4;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        *(undefined1 *)(obj + 0x12) = 0xff;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + TEMPORIZADOR)) {
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        obj[ESTADO] = uVar4;
        FUN_0001fb60();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0001fb60();
        return;
      }
      goto FUN_0001f14a;
    }
LAB_0001f780:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F764 */
void maca_3_estado_26_sem_uso(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $1F7A0 */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_golpe_0(void)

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
  undefined *puVar10;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar11;
  
  if (*(char *)(obj + 0x11) == '\x11') {
    *(undefined1 *)(obj + 0x11) = 0x12;
    puVar10 = (undefined *)0x20070;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_0001f148::caseD_26;
  }
  *(undefined **)(obj + Z) = puVar10;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001f14a;
    maca_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001fb60();
      return;
    }
LAB_0001f780:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001fb60();
        return;
      }
FUN_0001f14a:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001fb60();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001fb60();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_0001f1be:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001f780;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto FUN_0001f14a;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001f31c:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001f356;
            }
            goto LAB_0001f37a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001f37a;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001feb8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001f31c;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001fc08 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001fc08 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001f43a();
            return;
          }
LAB_0001f37a:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              FUN_0001f43a();
              return;
            }
          }
          else {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001f43a();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001fe64;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00020174;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001f1be;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001f1be;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001fb60();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0002018c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001fb60();
          return;
        }
        goto FUN_0001f14a;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F7B4 */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_golpe_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x12;
  *(undefined4 *)(obj + Z) = 0x20070;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001f14a;
    maca_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001fb60();
      return;
    }
LAB_0001f780:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001fb60();
        return;
      }
FUN_0001f14a:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001fb60();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001fb60();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001f1be:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001f780;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001f14a;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001f31c:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001f356;
            }
            goto LAB_0001f37a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001f37a;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001feb8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001f31c;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001fc08 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001fc08 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001f43a();
            return;
          }
LAB_0001f37a:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              FUN_0001f43a();
              return;
            }
          }
          else {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001f43a();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001fe64;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00020174;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001f1be;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001f1be;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001fb60();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0002018c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001fb60();
          return;
        }
        goto FUN_0001f14a;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F7C0 */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_golpe_2(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x15;
  *(undefined **)(obj + Z) = &switchD_0001f148::caseD_28;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001f14a;
    maca_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001fb60();
      return;
    }
LAB_0001f780:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001fb60();
        return;
      }
FUN_0001f14a:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001fb60();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001fb60();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001f1be:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001f780;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001f14a;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001f31c:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001f356;
            }
            goto LAB_0001f37a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001f37a;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001feb8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001f31c;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001fc08 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001fc08 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001f43a();
            return;
          }
LAB_0001f37a:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              FUN_0001f43a();
              return;
            }
          }
          else {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001f43a();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001fe64;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00020174;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001f1be;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001f1be;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001fb60();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0002018c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001fb60();
          return;
        }
        goto FUN_0001f14a;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F7CC */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void sub_1F7CC(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x18;
  *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
  *(undefined **)(obj + Z) = &DAT_0002016c;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001f14a;
    maca_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001fb60();
      return;
    }
LAB_0001f780:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001fb60();
        return;
      }
FUN_0001f14a:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001fb60();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001fb60();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001f1be:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001f780;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001f14a;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001f31c:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001f356;
            }
            goto LAB_0001f37a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001f37a;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001feb8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001f31c;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001fc08 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001fc08 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001f43a();
            return;
          }
LAB_0001f37a:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              FUN_0001f43a();
              return;
            }
          }
          else {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001f43a();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001fe64;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00020174;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001f1be;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001f1be;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001fb60();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0002018c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001fb60();
          return;
        }
        goto FUN_0001f14a;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F80A */
/* WARNING: Removing unreachable block (ram,0x0001f5fc) */

void maca_3_estado_16_ataque_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001f14a;
    maca_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001fb60();
      return;
    }
LAB_0001f780:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001f79e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01f7a0_0001fccc + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000201d4;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_0001fb60();
        return;
      }
FUN_0001f14a:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001fcf0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001fb60();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001fb60();
          return;
        }
        obj[0x3a] = 0;
      }
      maca_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001f1be:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001f780;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001f14a;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0001f31c:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001f37a;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001f356;
            }
            goto LAB_0001f37a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001f37a;
LAB_0001f356:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001f37a;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001f37a;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001feb8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001f31c;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001f31c;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0001f31c;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001fc08 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001fc08 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001f43a();
            return;
          }
LAB_0001f37a:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              FUN_0001f43a();
              return;
            }
          }
          else {
            sVar1 = sub_1F3A4();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001f43a();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001fe64;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f584;
LAB_0001f5a4:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00020174;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001f1be;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001f5a4;
LAB_0001f584:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001f1be;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0002018c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_0001fb60();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0002018c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001fb60();
          return;
        }
        goto FUN_0001f14a;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F82E */
void maca_3_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_0002024e;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0002027e;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000202d2;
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

/* $1F854 */
void maca_3_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002027e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1F868 */
void maca_3_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000202ae;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1F876 */
void maca_3_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000202ae;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1F8BC */
void maca_3_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001f14a();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1F8D6 */
void maca_3_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000202d2;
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

/* $1F8E8 */
void sub_1F8E8(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000202d2;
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

/* $1F964 */
void maca_3_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0001fb60();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0002037a;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000203c2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1F972 */
void maca_3_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002031a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $1F9A8 */
void maca_3_estado_12_arremessado(void)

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
    FUN_0001fb60();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0002037a;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000203c2;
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1FA62 */
void maca_3_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001f14a();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1FA7C */
void sub_1FA7C(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000203c2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1FAB8 */
void maca_3_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_1FAC4();
    maca_3_estado_15_sumindo();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_0001fbce;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1FAC4 */
void sub_1FAC4(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_000203e6;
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

/* $1FB0A */
void maca_3_estado_15_sumindo(void)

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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_0001fbce;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_0001ffd6;
      goto LAB_0001fbce;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001fbce:
  desenha_base_centro();
  return;
}

/* $1FBD4 */
void sub_1FBD4(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $203FA */
void sub_203FA(void)

{
  int obj;
  
  sub_20436();
  *(undefined1 *)(obj + 0x5c) = 0;
  *(undefined1 *)(obj + 0x5d) = *(undefined1 *)(obj + 10);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $20414 */
void cria_objeto_20414(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x18;
  sub_20436();
  *(undefined1 *)(obj + 0x5c) = 0x3c;
  *(undefined1 *)(obj + 0x5d) = *(undefined1 *)(obj + 10);
  sub_0C174();
  cria_arma();
  return;
}

/* $20436 */
void sub_20436(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x7d;
  *(undefined1 *)(obj + VARIANTE) = 0x24;
  *(code **)(obj + MANIPULADOR) = soldado_de_maca_4;
  *(undefined **)(obj + SCRIPT) = &DAT_0002111e;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $20476  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void soldado_de_maca_4(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  char cVar4;
  ushort uVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  short sVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined *puVar11;
  byte *unaff_A3;
  int iVar12;
  byte *a5;
  byte *obj;
  bool bVar13;
  
  if (magia_em_curso != '\0') {
    if ((obj[ESTADO] != 0xe) && (obj[ESTADO] != 0xf)) {
      sub_0A8A0();
      return;
    }
    desenha_base_centro();
    return;
  }
  obj[10] = obj[0x5d];
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  restaura_posicao();
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_020c40_0002108e + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_20E8E();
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
          FUN_00020f7a();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_00020f7a();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      if (obj[0x5c] != 0) break;
      maca_4_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar13 = false;
        if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar13)) goto code_r0x00020f7a;
LAB_000205d0:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
maca_4_estado_01_perseguindo:
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_00020b92;
        bVar13 = false;
        if (*(char *)(iVar12 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar13) goto code_r0x0002053e;
          sVar8 = 0;
          a5 = unaff_A3;
          if ((((*(ushort *)(obj + X_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - *(ushort *)(obj + X_BASE)) < 8)) &&
              (*(ushort *)(obj + Z_BASE) <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - *(ushort *)(obj + Z_BASE)) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = obj[ENERGIA];
            unaff_A3[0xbf] = obj[VARIANTE];
            unaff_A3[0x8b] = obj[PALETA];
            obj[VULNERABILIDADE] = 0;
            obj[FLAGS] = 0;
            obj[1] = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0002072e:
          uVar5 = (sVar8 + *(short *)(a5 + 0x2c)) - *(short *)(obj + X_BASE);
          sVar2 = *(short *)(a5 + 0x30);
          if (sVar8 == 0) {
            obj[0xd] = obj[0xd] | 0x80;
          }
          uVar7 = sVar2 - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar8 == 0)) goto LAB_0002078c;
          if (-1 < sVar8) {
            unaff_D3 = (uint)uVar5;
            if ((short)uVar5 < 0) {
              unaff_D3 = (uint)(ushort)-uVar5;
              goto LAB_00020768;
            }
            goto LAB_0002078c;
          }
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) goto LAB_0002078c;
LAB_00020768:
          if (((ushort)unaff_D3 < 0x60) || (obj[ESPERA] != 0)) goto LAB_0002078c;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0002078c;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_000212da;
        }
        else {
          if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00020f7a;
          bVar1 = obj[NUMERO_DO_SLOT];
          a5 = (byte *)&objetos;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) goto LAB_0002072e;
          a5 = (byte *)&objeto_jogador2;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_0002072e;
          sVar8 = 0;
          sVar2 = 2;
          sVar6 = 6;
          pcVar9 = (char *)&vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(iVar12 + 1) != '\x02') {
            sVar2 = 6;
            sVar6 = 2;
            pcVar9 = (char *)&vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
          goto LAB_0002072e;
          uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00021012 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar6);
          a5 = unaff_A3;
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00021012 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002084c();
            return;
          }
LAB_0002078c:
          if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar5 < 0)))) {
            sVar2 = sub_207B6();
            if (-1 < sVar2) {
              FUN_0002084c();
              return;
            }
          }
          else {
            sVar2 = sub_207B6();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002084c();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x20;
          sVar8 = -sVar8;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00021286;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar10;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar8) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar2 = -sVar2;
        }
        *(short *)(obj + 0x3a) = *(short *)(a5 + 0x2c) + sVar2;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
maca_4_estado_02_investida:
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
          goto LAB_00020996;
LAB_000209b6:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00021596;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
maca_4_estado_03_salto_da_investida:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) goto code_r0x00020f7a;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_000205d0;
        }
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_000209b6;
LAB_00020996:
        if ((obj[COLISAO] & 0xc0) == 0) goto code_r0x00020f7a;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_000205d0;
        }
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_000215ae;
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
maca_4_estado_04_salto_de_degrau:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x00020f7a;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00020f7a;
          uVar3 = 64000;
          if (obj[ESTADO] != 4) {
            uVar3 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar3;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar3 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar3 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
          FUN_00020f7a();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_000215ae;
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
          FUN_00020f7a();
          return;
        }
      }
      else {
LAB_00020b92:
        if (((obj[TEMPERAMENTO] & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        obj[ESTADO] = 0x19;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000215f6;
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
maca_4_estado_25_pulo_contra_montado:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x00020f7a;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x00020f7a;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          FUN_00020f7a();
          return;
        }
      }
code_r0x0002053e:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000210fa;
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
      FUN_00020f7a();
      return;
    }
    break;
  case 1:
    goto maca_4_estado_01_perseguindo;
  case 2:
    goto maca_4_estado_02_investida;
  case 3:
    goto maca_4_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto maca_4_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0002053e();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_00020f7a();
      return;
    }
LAB_00020e2a:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000217e4;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0002179c;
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
      uVar3 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar8 = 0x20;
        uVar3 = 0x300;
      }
      *(short *)(obj + X) = sVar8 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar3;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_00020f7a();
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
      goto LAB_00020e2a;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0002053e();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_20ED6();
      maca_4_estado_15_sumindo();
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
      if (bVar1 != 0) {
        obj[PALETA] = obj[VARIANTE];
        if ((obj[TEMPORIZADOR] & 1) == 0) {
          obj[PALETA] = 0;
        }
        libera_paleta();
                    /* WARNING: Subroutine does not return */
        aloca_paleta();
      }
      obj[PALETA] = 0x97;
      sub_20F56();
      obj[0x5d] = obj[10];
      return;
    }
    break;
  default:
    goto maca_4_estado_16_ataque_1;
  case 0x19:
    goto maca_4_estado_25_pulo_contra_montado;
  case 0x1a:
    if (((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto maca_4_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_00021670;
      goto LAB_00020c94;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_000216a0;
LAB_00020c94:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_000216d0;
    goto LAB_00020c94;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_000216d0;
    goto LAB_00020c94;
  case 0x1f:
  case 0x20:
maca_4_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000216f4;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    uVar3 = 0xfd00;
    if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
      uVar3 = 0x300;
    }
    obj[VEL_Y] = 0xfc;
    obj[0x4d] = 0;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002173c;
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
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto maca_4_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_0002053c::caseD_26;
    goto LAB_00020bee;
  case 0x2e:
maca_4_golpe_1:
    obj[ESTADO] = 0x12;
    puVar11 = (undefined *)0x21492;
    goto LAB_00020bee;
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    puVar11 = &switchD_0002053c::caseD_28;
LAB_00020bee:
    *(undefined **)(obj + SCRIPT) = puVar11;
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
    obj[SOM_DO_GOLPE] = 0x98;
maca_4_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002053e;
      maca_4_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00020b92;
      FUN_00020f7a();
      return;
    }
    break;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x00020f7a:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar4 = sub_0ADB2();
    if (cVar4 == '\0') goto LAB_00020fe8;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00020fe8:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $2056A */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_estado_00_parado(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_00020f7a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_00020f7a();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) != '\0') break;
    maca_4_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x00020f7a;
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) break;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0002053e;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0002072e:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00020768;
            }
            goto LAB_0002078c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0002078c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_000212da;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0002072e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00021012 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00021012 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0002084c();
            return;
          }
LAB_0002078c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              FUN_0002084c();
              return;
            }
          }
          else {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0002084c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00021286;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if ((short)obj[ESTADO] < 0) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x00020f7a;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_000215ae;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
              uVar4 = 64000;
              if (*(char *)(obj + 0x11) != '\x04') {
                uVar4 = 0xf800;
              }
              obj[TEMPORIZADOR] = uVar4;
              *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            }
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              *(undefined1 *)(obj + 0x12) = 0xff;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + TEMPORIZADOR)) {
                *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              obj[ESTADO] = uVar4;
              FUN_00020f7a();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_000215ae;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_00020f7a();
              return;
            }
            goto FUN_0002053e;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
        }
        else {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00021596;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x00020f7a;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
        }
      }
    }
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_00020f7a();
      return;
    }
FUN_0002053e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
  }
  *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
  if ((*(byte *)(obj + 0x2e) & 1) == 0) {
    *(undefined1 *)(obj + 5) = 0x3f;
    FUN_00020f7a();
    return;
  }
code_r0x00020f7a:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $205EA */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_estado_01_perseguindo(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  uint unaff_D3;
  short sVar5;
  ushort uVar6;
  short sVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    maca_4_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_00020b92;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (bVar10) {
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
        goto LAB_0002072e;
      }
FUN_0002053e:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_00020f7a();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_00020f7a();
            return;
          }
          obj[0x3a] = 0;
        }
        if (*(char *)(obj + 0x2e) != '\0') {
          *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
          if ((*(byte *)(obj + 0x2e) & 1) == 0) {
            *(undefined1 *)(obj + 5) = 0x3f;
            FUN_00020f7a();
            return;
          }
          goto code_r0x00020f7a;
        }
        maca_4_estado_26_sem_uso();
        if ((short)unaff_D3 < 0) break;
LAB_00020b92:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_00020f7a();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') break;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0002072e:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00020768;
          }
          goto LAB_0002078c;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0002078c;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000212da;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0002072e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00021012 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00021012 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0002084c();
          return;
        }
LAB_0002078c:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_207B6();
          if (-1 < sVar1) {
            FUN_0002084c();
            return;
          }
        }
        else {
          sVar1 = sub_207B6();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0002084c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_00021286;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_00020996;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_00020996:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_000205d0;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_00020f7a();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000215ae;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_00020f7a();
          return;
        }
        goto FUN_0002053e;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00021596;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
LAB_000205d0:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
code_r0x00020f7a:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $207B6 */
undefined4 sub_207B6(void)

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
      uVar1 = sub_20800();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x00020800;
      uVar4 = unaff_D6w | 2;
      goto LAB_00020804;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_00020804;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_00020814;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00020800:
    uVar4 = unaff_D6w | 1;
LAB_00020804:
    if (unaff_D2w == 0) goto LAB_00020814;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00020814:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 4;
    sVar5 = sVar5 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5 * 2;
  return 0;
}

/* $20800 */
undefined4 sub_20800(void)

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
    sVar1 = sVar1 * 4;
    sVar3 = sVar3 * 4;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar1 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar3 * 2;
  return 0;
}

/* $2097E */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_estado_02_investida(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  char *pcVar8;
  undefined **ppuVar9;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while( true ) {
    sVar6 = (short)unaff_D3;
    if (-1 < (short)obj[ESTADO]) break;
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x00020f7a;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000215ae;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x01') {
LAB_00020aa0:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_000215ae;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_0002053e;
            FUN_00020f7a();
            return;
          }
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_00020f7a();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_00020aa0;
        }
      }
      goto code_r0x00020f7a;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_000205d0:
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_4_estado_26_sem_uso();
      if (-1 < sVar6) goto LAB_00020b92;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
        a5 = (byte *)&objeto_jogador2;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
        sVar6 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0002072e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00021012 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00021012 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0002084c();
          return;
        }
        goto LAB_0002078c;
      }
      ia_montaria_livre();
      if (bVar10) break;
FUN_0002053e:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_00020f7a();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_00020f7a();
            return;
          }
          obj[0x3a] = 0;
        }
        if (*(char *)(obj + 0x2e) != '\0') {
          *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
          if ((*(byte *)(obj + 0x2e) & 1) == 0) {
            *(undefined1 *)(obj + 5) = 0x3f;
            FUN_00020f7a();
            return;
          }
          goto code_r0x00020f7a;
        }
        maca_4_estado_26_sem_uso();
        if (sVar6 < 0) break;
LAB_00020b92:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)(sVar6 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_00020f7a();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x00020f7a;
    }
    sVar6 = 0;
    a5 = unaff_A3;
    if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
         ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
        ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
       ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
      *unaff_A3 = *unaff_A3 | 4;
      unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
      unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
      unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
      *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
      *obj = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
LAB_0002072e:
    uVar3 = (sVar6 + *(short *)(a5 + 0x2c)) - obj[0x16];
    sVar1 = *(short *)(a5 + 0x30);
    if (sVar6 == 0) {
      *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
    }
    uVar7 = sVar1 - obj[Y];
    if ((short)uVar7 < 0) {
      uVar7 = -uVar7;
    }
    unaff_D3 = (uint)uVar7;
    if ((uVar7 < 3) && (sVar6 != 0)) {
      if (-1 < sVar6) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00020768;
        }
        goto LAB_0002078c;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0002078c;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_000212da;
    }
    else {
LAB_0002078c:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_207B6();
        if (-1 < sVar1) {
          FUN_0002084c();
          return;
        }
      }
      else {
        sVar1 = sub_207B6();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0002084c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_00021286;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  }
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_000205d0;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_00021596;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_000205d0;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_000205d0;
  }
code_r0x00020f7a:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $209E8 */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_estado_03_salto_da_investida(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  do {
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      if ((*(char *)((int)obj + 0x25) == '\0') && ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) {
code_r0x00020f7a:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        ia_montaria_livre();
        script_com_caixa_salvando();
        toca_som_do_golpe();
        if (*(char *)(obj + 0x11) != '\x17') {
          cVar2 = sub_0ADB2();
          if (cVar2 == '\0') goto LAB_00020fe8;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &DAT_000213f8;
            goto LAB_00020fe8;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_00020fe8:
        if (obj[0x3a] == 0) {
          desenha_base_centro();
          return;
        }
        oculta_sprite();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_000205d0:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_00020b92;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
        ia_montaria_livre();
        if (bVar10) {
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
          goto LAB_0002072e;
        }
FUN_0002053e:
        while( true ) {
          *(undefined1 *)(obj + 0x11) = 0;
          *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
          *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
          *(undefined1 *)(obj + 0x12) = 1;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          if (obj[0x3a] != 0) {
            if ((ushort)obj[0x3a] < 0x1000) {
              obj[0x3a] = obj[0x3a] + -1;
              FUN_00020f7a();
              return;
            }
            if ((obj[0x3a] & 0xf) < inimigos_vivos) {
              FUN_00020f7a();
              return;
            }
            obj[0x3a] = 0;
          }
          if (*(char *)(obj + 0x2e) != '\0') {
            *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
            if ((*(byte *)(obj + 0x2e) & 1) == 0) {
              *(undefined1 *)(obj + 5) = 0x3f;
              FUN_00020f7a();
              return;
            }
            goto code_r0x00020f7a;
          }
          maca_4_estado_26_sem_uso();
          if ((short)unaff_D3 < 0) break;
LAB_00020b92:
          if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
            return;
          }
          *(undefined1 *)(obj + 0x11) = 0x19;
          *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 0;
          obj[0x25] = 0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
            obj[TEMPORIZADOR] = 0xfc00;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            FUN_00020f7a();
            return;
          }
        }
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x00020f7a;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0002072e:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00020768;
          }
          goto LAB_0002078c;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0002078c;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000212da;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0002072e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00021012 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00021012 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0002084c();
          return;
        }
LAB_0002078c:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_207B6();
          if (-1 < sVar1) {
            FUN_0002084c();
            return;
          }
        }
        else {
          sVar1 = sub_207B6();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0002084c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_00021286;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) {
LAB_00020996:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x00020f7a;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_000215ae;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
              uVar4 = 64000;
              if (*(char *)(obj + 0x11) != '\x04') {
                uVar4 = 0xf800;
              }
              obj[TEMPORIZADOR] = uVar4;
              *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            }
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              *(undefined1 *)(obj + 0x12) = 0xff;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
              if (-1 < *(char *)(obj + TEMPORIZADOR)) {
                *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
              }
              uVar4 = 0xff00;
              if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
                uVar4 = 0x100;
              }
              obj[ESTADO] = uVar4;
              FUN_00020f7a();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_000215ae;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_00020f7a();
              return;
            }
            goto FUN_0002053e;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_000205d0;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_00021596;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $20A2E */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void sub_20A2E(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 5;
LAB_00020a3c:
  *(undefined **)(obj + Z) = &DAT_000215ae;
  *(undefined1 *)(obj + 0x12) = 7;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[0x25] = 0;
  obj[0x21] = 0x10;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_00020f7a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000215ae;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_00020f7a();
      return;
    }
FUN_0002053e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_00020f7a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_00020f7a();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) == '\0') {
      maca_4_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00020b92;
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_000205d0;
    }
    else {
      *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
      if ((*(byte *)(obj + 0x2e) & 1) == 0) {
        *(undefined1 *)(obj + 5) = 0x3f;
        FUN_00020f7a();
        return;
      }
    }
  }
code_r0x00020f7a:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
LAB_000205d0:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_4_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0002053e;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0002072e:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00020768;
        }
        goto LAB_0002078c;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0002078c;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_000212da;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0002072e;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00021012 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_00021012 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0002084c();
        return;
      }
LAB_0002078c:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_207B6();
        if (-1 < sVar1) {
          FUN_0002084c();
          return;
        }
      }
      else {
        sVar1 = sub_207B6();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0002084c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_00021286;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x00020f7a;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        goto LAB_00020a3c;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00021596;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x00020f7a;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_00020b92:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_00020f7a();
    return;
  }
  goto FUN_0002053e;
}

/* $20A70 */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_estado_04_salto_de_degrau(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
code_r0x00020a70:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
      uVar4 = 64000;
      if (*(char *)(obj + 0x11) != '\x04') {
        uVar4 = 0xf800;
      }
      obj[TEMPORIZADOR] = uVar4;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      *(undefined1 *)(obj + 0x12) = 0xff;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + TEMPORIZADOR)) {
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar4 = 0xff00;
      if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
        uVar4 = 0x100;
      }
      obj[ESTADO] = uVar4;
      FUN_00020f7a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000215ae;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_00020f7a();
      return;
    }
FUN_0002053e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_00020f7a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_00020f7a();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) == '\0') {
      maca_4_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00020b92;
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_000205d0;
    }
    else {
      *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
      if ((*(byte *)(obj + 0x2e) & 1) == 0) {
        *(undefined1 *)(obj + 5) = 0x3f;
        FUN_00020f7a();
        return;
      }
    }
  }
code_r0x00020f7a:
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
LAB_000205d0:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    maca_4_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0002053e;
      sVar7 = 0;
      a5 = unaff_A3;
      if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
           ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
          ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
         ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
        *unaff_A3 = *unaff_A3 | 4;
        unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
        unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
        unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
        *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
        *obj = 0;
        libera_paleta();
        oculta_sprite();
        return;
      }
LAB_0002072e:
      uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(a5 + 0x30);
      if (sVar7 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar6 = sVar1 - obj[Y];
      if ((short)uVar6 < 0) {
        uVar6 = -uVar6;
      }
      unaff_D3 = (uint)uVar6;
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00020768;
        }
        goto LAB_0002078c;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0002078c;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_000212da;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      a5 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        a5 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_0002072e;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00021012 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_00021012 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0002084c();
        return;
      }
LAB_0002078c:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_207B6();
        if (-1 < sVar1) {
          FUN_0002084c();
          return;
        }
      }
      else {
        sVar1 = sub_207B6();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0002084c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_00021286;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar7) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x00020f7a;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        goto code_r0x00020a70;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00021596;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x00020f7a;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_00020b92:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00020f7a;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x00020f7a;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_00020f7a();
    return;
  }
  goto FUN_0002053e;
}

/* $20B46 */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_estado_25_pulo_contra_montado(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  while (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') break;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_00020f7a();
      return;
    }
FUN_0002053e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_00020f7a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_00020f7a();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) != '\0') {
      *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
      if ((*(byte *)(obj + 0x2e) & 1) == 0) {
        *(undefined1 *)(obj + 5) = 0x3f;
        FUN_00020f7a();
        return;
      }
      break;
    }
    maca_4_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_000205d0:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      maca_4_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_00020b92;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0002053e;
        sVar7 = 0;
        a5 = unaff_A3;
        if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
             ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
            ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
           ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
          *unaff_A3 = *unaff_A3 | 4;
          unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
          unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
          unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
          *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
          *obj = 0;
          libera_paleta();
          oculta_sprite();
          return;
        }
LAB_0002072e:
        uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(a5 + 0x30);
        if (sVar7 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar6 = sVar1 - obj[Y];
        if ((short)uVar6 < 0) {
          uVar6 = -uVar6;
        }
        unaff_D3 = (uint)uVar6;
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00020768;
          }
          goto LAB_0002078c;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0002078c;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000212da;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
        sVar7 = 0;
        sVar1 = 2;
        sVar5 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        a5 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar5 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          a5 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_0002072e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00021012 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00021012 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0002084c();
          return;
        }
LAB_0002078c:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_207B6();
          if (-1 < sVar1) {
            FUN_0002084c();
            return;
          }
        }
        else {
          sVar1 = sub_207B6();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0002084c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_00021286;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar7) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_00021596;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_000205d0;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_000205d0;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000215ae;
      *(undefined1 *)(obj + 0x12) = 7;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      obj[0x21] = 0x10;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        uVar4 = 64000;
        if (*(char *)(obj + 0x11) != '\x04') {
          uVar4 = 0xf800;
        }
        obj[TEMPORIZADOR] = uVar4;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        *(undefined1 *)(obj + 0x12) = 0xff;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + TEMPORIZADOR)) {
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar4 = 0xff00;
        if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
          uVar4 = 0x100;
        }
        obj[ESTADO] = uVar4;
        FUN_00020f7a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_00020f7a();
        return;
      }
      goto FUN_0002053e;
    }
LAB_00020b92:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $20B76 */
void maca_4_estado_26_sem_uso(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $20BB2 */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_golpe_0(void)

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
  undefined *puVar10;
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar11;
  
  if (*(char *)(obj + 0x11) == '\x11') {
    *(undefined1 *)(obj + 0x11) = 0x12;
    puVar10 = (undefined *)0x21492;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_0002053c::caseD_26;
  }
  *(undefined **)(obj + Z) = puVar10;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0002053e;
    maca_4_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_00020f7a();
      return;
    }
LAB_00020b92:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_00020f7a();
        return;
      }
FUN_0002053e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_00020f7a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_00020f7a();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_00020f7a();
          return;
        }
        break;
      }
      maca_4_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_000205d0:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_00020b92;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto FUN_0002053e;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0002072e:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00020768;
            }
            goto LAB_0002078c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0002078c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_000212da;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0002072e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00021012 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00021012 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0002084c();
            return;
          }
LAB_0002078c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              FUN_0002084c();
              return;
            }
          }
          else {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0002084c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00021286;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00021596;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_000205d0;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_000205d0;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_00020f7a();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000215ae;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_00020f7a();
          return;
        }
        goto FUN_0002053e;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $20BC6 */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_golpe_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x12;
  *(undefined4 *)(obj + Z) = 0x21492;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0002053e;
    maca_4_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_00020f7a();
      return;
    }
LAB_00020b92:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_00020f7a();
        return;
      }
FUN_0002053e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_00020f7a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_00020f7a();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_00020f7a();
          return;
        }
        break;
      }
      maca_4_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_000205d0:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_00020b92;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0002053e;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0002072e:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00020768;
            }
            goto LAB_0002078c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0002078c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_000212da;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0002072e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00021012 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00021012 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0002084c();
            return;
          }
LAB_0002078c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              FUN_0002084c();
              return;
            }
          }
          else {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0002084c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00021286;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00021596;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_000205d0;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_000205d0;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_00020f7a();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000215ae;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_00020f7a();
          return;
        }
        goto FUN_0002053e;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $20BD2 */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_golpe_2(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x15;
  *(undefined **)(obj + Z) = &switchD_0002053c::caseD_28;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0002053e;
    maca_4_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_00020f7a();
      return;
    }
LAB_00020b92:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_00020f7a();
        return;
      }
FUN_0002053e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_00020f7a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_00020f7a();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_00020f7a();
          return;
        }
        break;
      }
      maca_4_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_000205d0:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_00020b92;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0002053e;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0002072e:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00020768;
            }
            goto LAB_0002078c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0002078c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_000212da;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0002072e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00021012 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00021012 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0002084c();
            return;
          }
LAB_0002078c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              FUN_0002084c();
              return;
            }
          }
          else {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0002084c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00021286;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00021596;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_000205d0;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_000205d0;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_00020f7a();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000215ae;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_00020f7a();
          return;
        }
        goto FUN_0002053e;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $20BDE */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void sub_20BDE(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  *(undefined1 *)(obj + 0x11) = 0x18;
  *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
  *(undefined **)(obj + Z) = &DAT_0002158e;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  *(undefined1 *)(obj + 0x1f) = 0x98;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0002053e;
    maca_4_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_00020f7a();
      return;
    }
LAB_00020b92:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_00020f7a();
        return;
      }
FUN_0002053e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_00020f7a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_00020f7a();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_00020f7a();
          return;
        }
        break;
      }
      maca_4_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_000205d0:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_00020b92;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0002053e;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0002072e:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00020768;
            }
            goto LAB_0002078c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0002078c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_000212da;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0002072e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00021012 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00021012 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0002084c();
            return;
          }
LAB_0002078c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              FUN_0002084c();
              return;
            }
          }
          else {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0002084c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00021286;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00021596;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_000205d0;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_000205d0;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_00020f7a();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000215ae;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_00020f7a();
          return;
        }
        goto FUN_0002053e;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $20C1C */
/* WARNING: Removing unreachable block (ram,0x00020a0e) */

void maca_4_estado_16_ataque_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *a5;
  undefined2 *obj;
  bool bVar10;
  
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0002053e;
    maca_4_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_00020f7a();
      return;
    }
LAB_00020b92:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x00020bb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_020bb2_000210d6 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_000215f6;
      *(undefined1 *)(obj + 0x12) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[0x25] = 0;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
        if (*(char *)(obj + 0x12) != '\x01') break;
        obj[TEMPORIZADOR] = 0xfc00;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
      }
      if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
        FUN_00020f7a();
        return;
      }
FUN_0002053e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000210fa;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_00020f7a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_00020f7a();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_00020f7a();
          return;
        }
        break;
      }
      maca_4_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_000205d0:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        maca_4_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_00020b92;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0002053e;
          sVar7 = 0;
          a5 = unaff_A3;
          if (((((ushort)obj[0x16] <= (ushort)(*(short *)(unaff_A3 + 0x2c) + 4U)) &&
               ((ushort)((*(short *)(unaff_A3 + 0x2c) + 4U) - obj[0x16]) < 8)) &&
              ((ushort)obj[Y] <= (ushort)(*(short *)(unaff_A3 + 0x30) + 2U))) &&
             ((ushort)((*(short *)(unaff_A3 + 0x30) + 2U) - obj[Y]) < 4)) {
            *unaff_A3 = *unaff_A3 | 4;
            unaff_A3[0xf0] = *(byte *)(obj + REGISTRO_DE_IA);
            unaff_A3[0xbf] = *(byte *)((int)obj + VARIANTE);
            unaff_A3[0x8b] = *(byte *)((int)obj + PALETA);
            *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
            *obj = 0;
            libera_paleta();
            oculta_sprite();
            return;
          }
LAB_0002072e:
          uVar3 = (sVar7 + *(short *)(a5 + 0x2c)) - obj[0x16];
          sVar1 = *(short *)(a5 + 0x30);
          if (sVar7 == 0) {
            *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
          }
          uVar6 = sVar1 - obj[Y];
          if ((short)uVar6 < 0) {
            uVar6 = -uVar6;
          }
          unaff_D3 = (uint)uVar6;
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0002078c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00020768;
            }
            goto LAB_0002078c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002078c;
LAB_00020768:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0002078c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0002078c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_000212da;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0002072e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0002072e;
          sVar7 = 0;
          sVar1 = 2;
          sVar5 = 6;
          pcVar8 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          a5 = (byte *)&objetos;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar5 = 2;
            pcVar8 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            a5 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_0002072e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00021012 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00021012 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0002084c();
            return;
          }
LAB_0002078c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              FUN_0002084c();
              return;
            }
          }
          else {
            sVar1 = sub_207B6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0002084c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00021286;
        }
        *(undefined ***)(obj + Z) = ppuVar9;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar7) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar1 = -sVar1;
        }
        obj[0x1d] = *(short *)(a5 + 0x2c) + sVar1;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        if (-1 < (short)obj[ESTADO]) {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00020996;
LAB_000209b6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00021596;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_000205d0;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000209b6;
LAB_00020996:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_000205d0;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000215ae;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') break;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') break;
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          *(undefined1 *)(obj + 0x12) = 0xff;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 2;
          if (-1 < *(char *)(obj + TEMPORIZADOR)) {
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 3;
          }
          uVar4 = 0xff00;
          if ((*(byte *)(obj + QUADRO) & 0x80) == 0) {
            uVar4 = 0x100;
          }
          obj[ESTADO] = uVar4;
          FUN_00020f7a();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000215ae;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_00020f7a();
          return;
        }
        goto FUN_0002053e;
      }
    } while( true );
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $20C40 */
void maca_4_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_00021670;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_000216a0;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000216f4;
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

/* $20C66 */
void maca_4_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000216a0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $20C7A */
void maca_4_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000216d0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $20C88 */
void maca_4_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000216d0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $20CCE */
void maca_4_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0002053e();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $20CE8 */
void maca_4_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000216f4;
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

/* $20CFA */
void sub_20CFA(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000216f4;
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

/* $20D76 */
void maca_4_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_00020f7a();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0002179c;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000217e4;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $20D84 */
void maca_4_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002173c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $20DBA */
void maca_4_estado_12_arremessado(void)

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
    FUN_00020f7a();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0002179c;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000217e4;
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $20E74 */
void maca_4_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0002053e();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $20E8E */
void sub_20E8E(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000217e4;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $20ECA */
void maca_4_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_20ED6();
    maca_4_estado_15_sumindo();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + ESTADO) != '\x17') {
    cVar1 = sub_0ADB2();
    if (cVar1 == '\0') goto LAB_00020fe8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00020fe8:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $20ED6 */
void sub_20ED6(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_00021808;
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

/* $20F1C */
void maca_4_estado_15_sumindo(void)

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
      sub_20F56();
      obj[0x5d] = obj[10];
      return;
    }
    obj[PALETA] = obj[VARIANTE];
    if ((obj[TEMPORIZADOR] & 1) == 0) {
      obj[PALETA] = 0;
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (obj[ESTADO] != 0x17) {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00020fe8;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &DAT_000213f8;
      goto LAB_00020fe8;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00020fe8:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $20F56 */
void sub_20F56(void)

{
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2181C */
void sub_2181C(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 99;
  sub_21898();
  *(undefined1 *)(obj + VARIANTE) = 0x10;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $21838 */
void sub_21838(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 100;
  sub_21898();
  *(undefined1 *)(obj + VARIANTE) = 0x11;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}
