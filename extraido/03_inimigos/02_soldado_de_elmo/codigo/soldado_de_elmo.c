/*
 * Golden Axe (Sega System 16B) - Soldado de elmo e clava, todas as cores
 * Pseudo-C do Ghidra 12.1.3, ROM $18B28 a $1C845. Serve para leitura: nao compila.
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

/* $18B28 */
void cria_objeto_18B28(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 8;
  *(undefined1 *)(obj + PALETA) = 0x1b;
  *(undefined1 *)(obj + VARIANTE) = 0;
  sub_18B72();
  sub_0C174();
  cria_arma();
  return;
}

/* $18B3C */
void cria_objeto_18B3C(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x18;
  *(undefined1 *)(obj + VARIANTE) = 1;
  sub_18B72();
  sub_0C174();
  cria_arma();
  return;
}

/* $18B50 */
void cria_objeto_18B50(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x1d;
  *(undefined1 *)(obj + VARIANTE) = 2;
  sub_18B72();
  sub_0C174();
  cria_arma();
  return;
}

/* $18B72 */
void sub_18B72(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = soldado_de_elmo;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000199e0;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $18BA6 */
void cria_objeto_18BA6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x18;
  *(undefined1 *)(obj + VARIANTE) = 1;
  sub_18B72();
  *(short *)(obj + X) = *(short *)(obj + X) + 0x1c;
  *(code **)(obj + MANIPULADOR) = soldado_de_elmo_de_costas;
  *(undefined **)(obj + SCRIPT) = &DAT_000199bc;
  *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = 0x80;
  *(undefined2 *)(obj + TEMPORIZADOR) = 0x1e0;
  (&ram_ECA8)[(short)(*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 7)] = 0xff;
  sub_0C174();
  cria_arma();
  return;
}

/* $18BFC  Manipulador de objeto. */
void soldado_de_elmo_de_costas(void)

{
  char cVar1;
  int obj;
  
  if (magia_em_curso != '\0') {
    sub_0A8A0();
    return;
  }
  restaura_posicao();
  ia_sorteia_temperamento();
  *(byte *)(obj + 0xd) = *(byte *)(obj + 0xd) & 0x7f;
  *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + -1;
  if ((*(char *)(obj + GOLPE_RECEBIDO) != '\0') ||
     ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0' &&
      ((*(short *)(obj + TEMPORIZADOR) < 0 ||
       (*(ushort *)(obj + X) <= (ushort)(camera_x + 0xbcU))))))) {
    (&ram_ECA8)[(short)(*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 7)] = 0;
    *(code **)(obj + MANIPULADOR) = soldado_de_elmo;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000199e0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    soldado_de_elmo();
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
    if (cVar1 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $18C76  A cada 128 quadros troca +$3D. */
void ia_sorteia_temperamento(void)

{
  int obj;
  
  if ((byte)((byte)contador_de_quadros & 0x7f) == (byte)((*(byte *)(obj + NUMERO_DO_SLOT) & 0xe) << 3)) {
    *(char *)(obj + TEMPERAMENTO) = (char)(contador_de_quadros >> 7);
  }
  return;
}

/* $18C98  Manipulador: dano, estado e IA. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void soldado_de_elmo(void)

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
    (**(code **)((int)&PTR_sub_019472_00019950 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    soldado_morre();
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
          FUN_000197ec();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_000197ec();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      ia_pode_atacar();
      if ((short)unaff_D3 < 0) {
        bVar13 = false;
        if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar13)) break;
LAB_00018dea:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
elmo_1_estado_01_perseguindo:
        ia_pode_atacar();
        if (-1 < (short)unaff_D3) goto LAB_000193c4;
        bVar13 = false;
        if (*(char *)(iVar12 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar13) goto code_r0x00018d76;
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
LAB_00018f48:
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
          if ((2 < uVar7) || (sVar8 == 0)) goto LAB_00018fa6;
          if (-1 < sVar8) {
            unaff_D3 = (uint)uVar5;
            if ((short)uVar5 < 0) {
              unaff_D3 = (uint)(ushort)-uVar5;
              goto LAB_00018f82;
            }
            goto LAB_00018fa6;
          }
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) goto LAB_00018fa6;
LAB_00018f82:
          if (((ushort)unaff_D3 < 0x60) || (obj[ESPERA] != 0)) goto LAB_00018fa6;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_00018fa6;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00019ba8;
        }
        else {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          bVar1 = obj[NUMERO_DO_SLOT];
          a5 = (byte *)&objetos;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) goto LAB_00018f48;
          a5 = (byte *)&objeto_jogador2;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_00018f48;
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
          goto LAB_00018f48;
          uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00019894 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar6);
          a5 = unaff_A3;
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00019894 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_00019062();
            return;
          }
LAB_00018fa6:
          if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar5 < 0)))) {
            sVar2 = ia_direcao();
            if (-1 < sVar2) {
              FUN_00019062();
              return;
            }
          }
          else {
            sVar2 = ia_direcao();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00019062();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x40;
          sVar8 = -sVar8;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_00019b54;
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
elmo_1_estado_02_investida:
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
          goto LAB_000191ac;
LAB_000191cc:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_00019e24;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
elmo_1_estado_03_salto_da_investida:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_00018dea;
        }
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_000191cc;
LAB_000191ac:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_00018dea;
        }
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00019e3c;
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
elmo_1_estado_04_salto_de_degrau:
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
          FUN_000197ec();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_00019e3c;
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
          FUN_000197ec();
          return;
        }
      }
      else {
LAB_000193c4:
        if (((obj[TEMPERAMENTO] & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        obj[ESTADO] = 0x19;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019e84;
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
elmo_1_estado_25_pulo_contra_montado:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          FUN_000197ec();
          return;
        }
      }
code_r0x00018d76:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000199e0;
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
    goto elmo_1_estado_01_perseguindo;
  case 2:
    goto elmo_1_estado_02_investida;
  case 3:
    goto elmo_1_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto elmo_1_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00018d76();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_000197ec();
      return;
    }
LAB_000196a4:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001a05a;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0001a02a;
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
      FUN_000197ec();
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
      goto LAB_000196a4;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00018d76();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_19750();
      elmo_1_estado_15_sumindo();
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
    goto elmo_1_estado_16_ataque_1;
  case 0x19:
    goto elmo_1_estado_25_pulo_contra_montado;
  case 0x1a:
    if ((((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) &&
       ((((bVar1 = obj[NUMERO_DO_SLOT], bVar1 == vaga_p1_esquerda || (bVar1 == vaga_p1_direita)) ||
         (bVar1 == vaga_p2_esquerda)) || (bVar1 == vaga_p2_direita)))) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto elmo_1_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_00019efe;
      goto LAB_000194c6;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_00019f2e;
LAB_000194c6:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_00019f5e;
    goto LAB_000194c6;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_00019f5e;
    goto LAB_000194c6;
  case 0x1f:
  case 0x20:
elmo_1_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019f82;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    obj[VEL_Z] = 0;
    obj[0x47] = 0;
    obj[ALVO_VEL_Z] = 0;
    obj[0x4b] = 0;
    uVar3 = 0xfe80;
    if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
      uVar3 = 0x180;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019fca;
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
    if (obj[ESTADO] == 0x11) goto elmo_1_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_00018d74::caseD_26;
    goto LAB_00019420;
  case 0x2e:
elmo_1_golpe_1:
    obj[ESTADO] = 0x12;
    puVar11 = (undefined *)0x19d20;
    goto LAB_00019420;
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    puVar11 = &switchD_00018d74::caseD_28;
LAB_00019420:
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
elmo_1_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00018d76;
      ia_pode_atacar();
      if (-1 < (short)unaff_D3) goto LAB_000193c4;
      FUN_000197ec();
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
    if (cVar4 == '\0') goto LAB_0001985a;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $18DA2 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_estado_00_parado(void)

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
        FUN_000197ec();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_000197ec();
        return;
      }
      obj[0x3a] = 0;
    }
    ia_pode_atacar();
    if ((short)unaff_D3 < 0) break;
LAB_000193c4:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_000197ec();
      return;
    }
FUN_00018d76:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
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
      ia_pode_atacar();
      if (-1 < (short)unaff_D3) break;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00018f82;
          }
          goto LAB_00018fa6;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00018fa6;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00019ba8;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
        goto LAB_00018f48;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00019894 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00019894 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00019062();
          return;
        }
LAB_00018fa6:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            FUN_00019062();
            return;
          }
        }
        else {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00019062();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_00019b54;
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
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x000197ec;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00019e3c;
          *(undefined1 *)(obj + 0x12) = 7;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          obj[0x21] = 0x10;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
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
            FUN_000197ec();
            return;
          }
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_00019e3c;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + 0x12) = 7;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
          }
          if (*(char *)(obj + 0x12) != '\x01') {
            FUN_000197ec();
            return;
          }
          goto FUN_00018d76;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_00019e24;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x000197ec;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
    }
    goto LAB_000193c4;
  }
code_r0x000197ec:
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $18E04 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_estado_01_perseguindo(void)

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
    ia_pode_atacar();
    if (-1 < (short)unaff_D3) goto LAB_000193c4;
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
        goto LAB_00018f48;
      }
FUN_00018d76:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_000197ec();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_000197ec();
            return;
          }
          obj[0x3a] = 0;
        }
        ia_pode_atacar();
        if ((short)unaff_D3 < 0) break;
LAB_000193c4:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_000197ec();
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
LAB_00018f48:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00018f82;
          }
          goto LAB_00018fa6;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00018fa6;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00019ba8;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
        goto LAB_00018f48;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00019894 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00019894 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00019062();
          return;
        }
LAB_00018fa6:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            FUN_00019062();
            return;
          }
        }
        else {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00019062();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_00019b54;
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
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_000191ac;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_000191ac:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00018dea;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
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
          FUN_000197ec();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00019e3c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_000197ec();
          return;
        }
        goto FUN_00018d76;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00019e24;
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
LAB_00018dea:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
code_r0x000197ec:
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $18FD0  Direcao de perseguicao em 16 combinacoes ($198A4). */
undefined4 ia_direcao(void)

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
      uVar1 = sub_1901A();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x0001901a;
      uVar4 = unaff_D6w | 2;
      goto LAB_0001901e;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_0001901e;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_0001902e;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0001901a:
    uVar4 = unaff_D6w | 1;
LAB_0001901e:
    if (unaff_D2w == 0) goto LAB_0001902e;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0001902e:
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

/* $1901A */
undefined4 sub_1901A(void)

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

/* $19194 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_estado_02_investida(void)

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
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x000197ec;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00019e3c;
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
LAB_000192b6:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_00019e3c;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_00018d76;
            FUN_000197ec();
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
          FUN_000197ec();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_000192b6;
        }
      }
      goto code_r0x000197ec;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_00018dea:
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      ia_pode_atacar();
      if (-1 < sVar6) goto LAB_000193c4;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
        a5 = (byte *)&objeto_jogador2;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
        goto LAB_00018f48;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00019894 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00019894 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00019062();
          return;
        }
        goto LAB_00018fa6;
      }
      ia_montaria_livre();
      if (bVar10) break;
FUN_00018d76:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_000197ec();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_000197ec();
            return;
          }
          obj[0x3a] = 0;
        }
        ia_pode_atacar();
        if (sVar6 < 0) break;
LAB_000193c4:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)(sVar6 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_000197ec();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x000197ec;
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
LAB_00018f48:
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
          goto LAB_00018f82;
        }
        goto LAB_00018fa6;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00018fa6;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_00019ba8;
    }
    else {
LAB_00018fa6:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = ia_direcao();
        if (-1 < sVar1) {
          FUN_00019062();
          return;
        }
      }
      else {
        sVar1 = ia_direcao();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00019062();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_00019b54;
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
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_00018dea;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_00019e24;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_00018dea;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_00018dea;
  }
code_r0x000197ec:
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $191FE */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_estado_03_salto_da_investida(void)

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
code_r0x000197ec:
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
          if (cVar2 == '\0') goto LAB_0001985a;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
            goto LAB_0001985a;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_0001985a:
        desenha_base_centro();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_00018dea:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        ia_pode_atacar();
        if (-1 < (short)unaff_D3) goto LAB_000193c4;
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
          goto LAB_00018f48;
        }
FUN_00018d76:
        while( true ) {
          *(undefined1 *)(obj + 0x11) = 0;
          *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
          *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
          *(undefined1 *)(obj + 0x12) = 1;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          if (obj[0x3a] != 0) {
            if ((ushort)obj[0x3a] < 0x1000) {
              obj[0x3a] = obj[0x3a] + -1;
              FUN_000197ec();
              return;
            }
            if ((obj[0x3a] & 0xf) < inimigos_vivos) {
              FUN_000197ec();
              return;
            }
            obj[0x3a] = 0;
          }
          ia_pode_atacar();
          if ((short)unaff_D3 < 0) break;
LAB_000193c4:
          if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
            return;
          }
          *(undefined1 *)(obj + 0x11) = 0x19;
          *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 0;
          obj[0x25] = 0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
            obj[TEMPORIZADOR] = 0xfc00;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            FUN_000197ec();
            return;
          }
        }
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x000197ec;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_00018f48:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00018f82;
          }
          goto LAB_00018fa6;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00018fa6;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00019ba8;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
        goto LAB_00018f48;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00019894 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00019894 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00019062();
          return;
        }
LAB_00018fa6:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            FUN_00019062();
            return;
          }
        }
        else {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00019062();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_00019b54;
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
LAB_000191ac:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x000197ec;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_00019e3c;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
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
              FUN_000197ec();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_00019e3c;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_000197ec();
              return;
            }
            goto FUN_00018d76;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00018dea;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_00019e24;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $19244 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void sub_19244(void)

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
LAB_00019252:
  *(undefined **)(obj + Z) = &DAT_00019e3c;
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
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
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
      FUN_000197ec();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00019e3c;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_000197ec();
      return;
    }
FUN_00018d76:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_000197ec();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_000197ec();
        return;
      }
      obj[0x3a] = 0;
    }
    ia_pode_atacar();
    if (-1 < (short)unaff_D3) goto LAB_000193c4;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_00018dea;
  }
code_r0x000197ec:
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
LAB_00018dea:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    ia_pode_atacar();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00018f82;
        }
        goto LAB_00018fa6;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_00018fa6;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_00019ba8;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
      goto LAB_00018f48;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00019894 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_00019894 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_00019062();
        return;
      }
LAB_00018fa6:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = ia_direcao();
        if (-1 < sVar1) {
          FUN_00019062();
          return;
        }
      }
      else {
        sVar1 = ia_direcao();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00019062();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_00019b54;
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
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x000197ec;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        goto LAB_00019252;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00019e24;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x000197ec;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_000193c4:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_000197ec();
    return;
  }
  goto FUN_00018d76;
}

/* $19286 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_estado_04_salto_de_degrau(void)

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
  
code_r0x00019286:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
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
      FUN_000197ec();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00019e3c;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_000197ec();
      return;
    }
FUN_00018d76:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_000197ec();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_000197ec();
        return;
      }
      obj[0x3a] = 0;
    }
    ia_pode_atacar();
    if (-1 < (short)unaff_D3) goto LAB_000193c4;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_00018dea;
  }
code_r0x000197ec:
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
LAB_00018dea:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    ia_pode_atacar();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00018f82;
        }
        goto LAB_00018fa6;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_00018fa6;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_00019ba8;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
      goto LAB_00018f48;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00019894 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_00019894 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_00019062();
        return;
      }
LAB_00018fa6:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = ia_direcao();
        if (-1 < sVar1) {
          FUN_00019062();
          return;
        }
      }
      else {
        sVar1 = ia_direcao();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00019062();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x40;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_00019b54;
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
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x000197ec;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        goto code_r0x00019286;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_00019e24;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x000197ec;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_000193c4:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000197ec;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000197ec;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_000197ec();
    return;
  }
  goto FUN_00018d76;
}

/* $1935C */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_estado_25_pulo_contra_montado(void)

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
      FUN_000197ec();
      return;
    }
FUN_00018d76:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_000197ec();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_000197ec();
        return;
      }
      obj[0x3a] = 0;
    }
    ia_pode_atacar();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_00018dea:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      ia_pode_atacar();
      if (-1 < (short)unaff_D3) goto LAB_000193c4;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00018f82;
          }
          goto LAB_00018fa6;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_00018fa6;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00019ba8;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
        goto LAB_00018f48;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00019894 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00019894 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00019062();
          return;
        }
LAB_00018fa6:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            FUN_00019062();
            return;
          }
        }
        else {
          sVar1 = ia_direcao();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00019062();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x40;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_00019b54;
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
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_00019e24;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00018dea;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00018dea;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00019e3c;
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
        FUN_000197ec();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_000197ec();
        return;
      }
      goto FUN_00018d76;
    }
LAB_000193c4:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $1938C  So no quadro (contador & 7) = +$0F e para dono de vaga. */
void ia_pode_atacar(void)

{
  char cVar1;
  int obj;
  
  if ((((byte)contador_de_quadros & 7) == *(byte *)(obj + FASE_DE_DECISAO)) &&
     ((((cVar1 = *(char *)(obj + NUMERO_DO_SLOT), cVar1 == vaga_p1_esquerda || (cVar1 == vaga_p1_direita)) ||
       (cVar1 == vaga_p2_esquerda)) || (cVar1 == vaga_p2_direita)))) {
    ia_escolhe_ataque();
    return;
  }
  return;
}

/* $193E4 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_golpe_0(void)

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
    puVar10 = (undefined *)0x19d20;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_00018d74::caseD_26;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_00018d76;
    ia_pode_atacar();
    if ((short)unaff_D3 < 0) {
      FUN_000197ec();
      return;
    }
LAB_000193c4:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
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
        FUN_000197ec();
        return;
      }
FUN_00018d76:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_000197ec();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_000197ec();
          return;
        }
        obj[0x3a] = 0;
      }
      ia_pode_atacar();
      if ((short)unaff_D3 < 0) {
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_00018dea:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        ia_pode_atacar();
        if (-1 < (short)unaff_D3) goto LAB_000193c4;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto FUN_00018d76;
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
LAB_00018f48:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00018f82;
            }
            goto LAB_00018fa6;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00018fa6;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_00019ba8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
          goto LAB_00018f48;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00019894 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00019894 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_00019062();
            return;
          }
LAB_00018fa6:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              FUN_00019062();
              return;
            }
          }
          else {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_00019062();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00019b54;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00019e24;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_00018dea;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00018dea;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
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
          FUN_000197ec();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00019e3c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_000197ec();
          return;
        }
        goto FUN_00018d76;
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $193F8 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_golpe_1(void)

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
  *(undefined4 *)(obj + Z) = 0x19d20;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_00018d76;
    ia_pode_atacar();
    if ((short)unaff_D3 < 0) {
      FUN_000197ec();
      return;
    }
LAB_000193c4:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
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
        FUN_000197ec();
        return;
      }
FUN_00018d76:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_000197ec();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_000197ec();
          return;
        }
        obj[0x3a] = 0;
      }
      ia_pode_atacar();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_00018dea:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        ia_pode_atacar();
        if (-1 < (short)unaff_D3) goto LAB_000193c4;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00018f82;
            }
            goto LAB_00018fa6;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00018fa6;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_00019ba8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
          goto LAB_00018f48;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00019894 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00019894 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_00019062();
            return;
          }
LAB_00018fa6:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              FUN_00019062();
              return;
            }
          }
          else {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_00019062();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00019b54;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00019e24;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_00018dea;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00018dea;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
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
          FUN_000197ec();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00019e3c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_000197ec();
          return;
        }
        goto FUN_00018d76;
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $19404 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_golpe_2(void)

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
  *(undefined **)(obj + Z) = &switchD_00018d74::caseD_28;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_00018d76;
    ia_pode_atacar();
    if ((short)unaff_D3 < 0) {
      FUN_000197ec();
      return;
    }
LAB_000193c4:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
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
        FUN_000197ec();
        return;
      }
FUN_00018d76:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_000197ec();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_000197ec();
          return;
        }
        obj[0x3a] = 0;
      }
      ia_pode_atacar();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_00018dea:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        ia_pode_atacar();
        if (-1 < (short)unaff_D3) goto LAB_000193c4;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00018f82;
            }
            goto LAB_00018fa6;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00018fa6;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_00019ba8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
          goto LAB_00018f48;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00019894 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00019894 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_00019062();
            return;
          }
LAB_00018fa6:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              FUN_00019062();
              return;
            }
          }
          else {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_00019062();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00019b54;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00019e24;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_00018dea;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00018dea;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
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
          FUN_000197ec();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00019e3c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_000197ec();
          return;
        }
        goto FUN_00018d76;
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $19410 */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void sub_19410(void)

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
  *(undefined **)(obj + Z) = &DAT_00019e1c;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_00018d76;
    ia_pode_atacar();
    if ((short)unaff_D3 < 0) {
      FUN_000197ec();
      return;
    }
LAB_000193c4:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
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
        FUN_000197ec();
        return;
      }
FUN_00018d76:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_000197ec();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_000197ec();
          return;
        }
        obj[0x3a] = 0;
      }
      ia_pode_atacar();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_00018dea:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        ia_pode_atacar();
        if (-1 < (short)unaff_D3) goto LAB_000193c4;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00018f82;
            }
            goto LAB_00018fa6;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00018fa6;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_00019ba8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
          goto LAB_00018f48;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00019894 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00019894 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_00019062();
            return;
          }
LAB_00018fa6:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              FUN_00019062();
              return;
            }
          }
          else {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_00019062();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00019b54;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00019e24;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_00018dea;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00018dea;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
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
          FUN_000197ec();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00019e3c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_000197ec();
          return;
        }
        goto FUN_00018d76;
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $1944E */
/* WARNING: Removing unreachable block (ram,0x00019224) */

void elmo_1_estado_16_ataque_1(void)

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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_00018d76;
    ia_pode_atacar();
    if ((short)unaff_D3 < 0) {
      FUN_000197ec();
      return;
    }
LAB_000193c4:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x000193e2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0193e4_00019998 + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019e84;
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
        FUN_000197ec();
        return;
      }
FUN_00018d76:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_000199e0;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_000197ec();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_000197ec();
          return;
        }
        obj[0x3a] = 0;
      }
      ia_pode_atacar();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_00018dea:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        ia_pode_atacar();
        if (-1 < (short)unaff_D3) goto LAB_000193c4;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_00018d76;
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
LAB_00018f48:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_00018fa6;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00018f82;
            }
            goto LAB_00018fa6;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00018fa6;
LAB_00018f82:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00018fa6;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_00018fa6;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_00019ba8;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_00018f48;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_00018f48;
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
          goto LAB_00018f48;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00019894 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_00019894 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_00019062();
            return;
          }
LAB_00018fa6:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              FUN_00019062();
              return;
            }
          }
          else {
            sVar1 = ia_direcao();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_00019062();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x40;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_00019b54;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191ac;
LAB_000191cc:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_00019e24;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_00018dea;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_000191cc;
LAB_000191ac:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00018dea;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00019e3c;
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
          FUN_000197ec();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00019e3c;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_000197ec();
          return;
        }
        goto FUN_00018d76;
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $19472 */
void elmo_1_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_00019efe;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_00019f2e;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019f82;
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

/* $19498 */
void elmo_1_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019f2e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $194AC */
void elmo_1_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00019f5e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $194BA */
void elmo_1_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00019f5e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $19500 */
void elmo_1_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00018d76();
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
    if (cVar1 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $1951A */
void elmo_1_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019f82;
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

/* $1952C */
void sub_1952C(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019f82;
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

/* $195A4 */
void elmo_1_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_000197ec();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0001a02a;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001a05a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $195B2  Libera o registro e conta a derrota. */
void ia_perde_registro(void)

{
  char in_D1b;
  char extraout_D1b;
  int iVar1;
  undefined *puVar2;
  int obj;
  
  iVar1 = (int)*(short *)(obj + REGISTRO_DE_IA);
  *(undefined1 *)(iVar1 + 1) = 0;
  *(undefined4 *)(iVar1 + 2) = 0xffffffff;
  *(undefined4 *)(iVar1 + 6) = 0xffffffff;
  *(undefined1 *)(obj + 0x5b) = 0;
  if (ram_EC28 == '\x01') {
    sub_195E2();
    in_D1b = extraout_D1b;
  }
  *(undefined1 *)(obj + 0x5b) = 1;
  if (ram_EC29 != '\x01') {
    return;
  }
  puVar2 = &ram_E03A;
  if (*(char *)(obj + 0x5b) != '\0') {
    puVar2 = &ram_E0BA;
  }
  puVar2[(short)((ushort)fase * 2)] = in_D1b + puVar2[(short)((ushort)fase * 2)];
  return;
}

/* $195E2 */
void sub_195E2(void)

{
  char in_D1b;
  undefined *puVar1;
  int obj;
  
  puVar1 = &ram_E03A;
  if (*(char *)(obj + 0x5b) != '\0') {
    puVar1 = &ram_E0BA;
  }
  puVar1[(short)((ushort)fase * 2)] = in_D1b + puVar1[(short)((ushort)fase * 2)];
  return;
}

/* $195FE */
void elmo_1_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019fca;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $19634 */
void elmo_1_estado_12_arremessado(void)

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
    FUN_000197ec();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0001a02a;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001a05a;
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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $196EE */
void elmo_1_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00018d76();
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
    if (cVar1 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $19708  Estado de morte. */
void soldado_morre(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001a05a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $19744 */
void elmo_1_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_19750();
    elmo_1_estado_15_sumindo();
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
    if (cVar1 == '\0') goto LAB_0001985a;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $19750 */
void sub_19750(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0001a07e;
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

/* $19796 */
void elmo_1_estado_15_sumindo(void)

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
    if (cVar2 == '\0') goto LAB_0001985a;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00019ca6;
      goto LAB_0001985a;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001985a:
  desenha_base_centro();
  return;
}

/* $19860 */
void sub_19860(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1A092 */
void sub_1A092(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x1a;
  sub_1A0C4();
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $1A0A8 */
void cria_objeto_1A0A8(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x1a;
  sub_1A0C4();
  sub_0C174();
  cria_arma();
  return;
}

/* $1A0C4 */
void sub_1A0C4(void)

{
  int obj;
  
  *(undefined1 *)(obj + VARIANTE) = 3;
  *(code **)(obj + MANIPULADOR) = soldado_de_elmo_2;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001ad82;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $1A0FE  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void soldado_de_elmo_2(void)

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
    (**(code **)((int)&PTR_sub_01a8c0_0001ad16 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if (((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) && (obj[ESTADO] != 0xf)) &&
     ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))) {
    ia_perde_registro();
    sub_1AB0E();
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
          FUN_0001abf2();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0001abf2();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      elmo_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar13 = false;
        if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar13)) break;
LAB_0001a250:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
elmo_2_estado_01_perseguindo:
        elmo_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001a812;
        bVar13 = false;
        if (*(char *)(iVar12 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar13) goto code_r0x0001a1dc;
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
LAB_0001a3ae:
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
          if ((2 < uVar7) || (sVar8 == 0)) goto LAB_0001a40c;
          if (-1 < sVar8) {
            unaff_D3 = (uint)uVar5;
            if ((short)uVar5 < 0) {
              unaff_D3 = (uint)(ushort)-uVar5;
              goto LAB_0001a3e8;
            }
            goto LAB_0001a40c;
          }
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
          if (((ushort)unaff_D3 < 0x60) || (obj[ESPERA] != 0)) goto LAB_0001a40c;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0001a40c;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001af4a;
        }
        else {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          bVar1 = obj[NUMERO_DO_SLOT];
          a5 = (byte *)&objetos;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) goto LAB_0001a3ae;
          a5 = (byte *)&objeto_jogador2;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_0001a3ae;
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
          goto LAB_0001a3ae;
          uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001ac9a +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar6);
          a5 = unaff_A3;
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0001ac9a + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0001a4cc();
            return;
          }
LAB_0001a40c:
          if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar5 < 0)))) {
            sVar2 = sub_1A436();
            if (-1 < sVar2) {
              FUN_0001a4cc();
              return;
            }
          }
          else {
            sVar2 = sub_1A436();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0001a4cc();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x20;
          sVar8 = -sVar8;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001aef6;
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
elmo_2_estado_02_investida:
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
          goto LAB_0001a616;
LAB_0001a636:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0001b1c6;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
elmo_2_estado_03_salto_da_investida:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0001a250;
        }
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_0001a636;
LAB_0001a616:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0001a250;
        }
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0001b1de;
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
elmo_2_estado_04_salto_de_degrau:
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
          FUN_0001abf2();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0001b1de;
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
          FUN_0001abf2();
          return;
        }
      }
      else {
LAB_0001a812:
        if (((obj[TEMPERAMENTO] & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        obj[ESTADO] = 0x19;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b226;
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
elmo_2_estado_25_pulo_contra_montado:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          FUN_0001abf2();
          return;
        }
      }
code_r0x0001a1dc:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001ad82;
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
    goto elmo_2_estado_01_perseguindo;
  case 2:
    goto elmo_2_estado_02_investida;
  case 3:
    goto elmo_2_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto elmo_2_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001a1dc();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0001abf2();
      return;
    }
LAB_0001aaaa:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b3fc;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0001b3cc;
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
      FUN_0001abf2();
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
      goto LAB_0001aaaa;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001a1dc();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_1AB56();
      elmo_2_estado_15_sumindo();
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
    goto elmo_2_estado_16_ataque_1;
  case 0x19:
    goto elmo_2_estado_25_pulo_contra_montado;
  case 0x1a:
    if (((byte)contador_de_quadros & 7) == obj[FASE_DE_DECISAO]) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto elmo_2_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_0001b2a0;
      goto LAB_0001a914;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0001b2d0;
LAB_0001a914:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0001b300;
    goto LAB_0001a914;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0001b300;
    goto LAB_0001a914;
  case 0x1f:
  case 0x20:
elmo_2_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b324;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b36c;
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
    if (obj[ESTADO] == 0x11) goto elmo_2_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_0001a1da::caseD_26;
    goto LAB_0001a86e;
  case 0x2e:
elmo_2_golpe_1:
    obj[ESTADO] = 0x12;
    puVar11 = (undefined *)0x1b0c2;
    goto LAB_0001a86e;
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    puVar11 = &switchD_0001a1da::caseD_28;
LAB_0001a86e:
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
elmo_2_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0001a1dc;
      elmo_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001a812;
      FUN_0001abf2();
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
    if (cVar4 == '\0') goto LAB_0001ac60;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A208 */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_estado_00_parado(void)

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
        FUN_0001abf2();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001abf2();
        return;
      }
      obj[0x3a] = 0;
    }
    elmo_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) break;
LAB_0001a812:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001abf2();
      return;
    }
FUN_0001a1dc:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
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
      elmo_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) break;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001a3e8;
          }
          goto LAB_0001a40c;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001a40c;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001af4a;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
        goto LAB_0001a3ae;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001ac9a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001ac9a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001a4cc();
          return;
        }
LAB_0001a40c:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            FUN_0001a4cc();
            return;
          }
        }
        else {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001a4cc();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001aef6;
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
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001abf2;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001b1de;
          *(undefined1 *)(obj + 0x12) = 7;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          obj[0x21] = 0x10;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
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
            FUN_0001abf2();
            return;
          }
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001b1de;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + 0x12) = 7;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
          }
          if (*(char *)(obj + 0x12) != '\x01') {
            FUN_0001abf2();
            return;
          }
          goto FUN_0001a1dc;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0001b1c6;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001abf2;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
    }
    goto LAB_0001a812;
  }
code_r0x0001abf2:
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A26A */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_estado_01_perseguindo(void)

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
    elmo_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001a812;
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
        goto LAB_0001a3ae;
      }
FUN_0001a1dc:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001abf2();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001abf2();
            return;
          }
          obj[0x3a] = 0;
        }
        elmo_2_estado_26_sem_uso();
        if ((short)unaff_D3 < 0) break;
LAB_0001a812:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001abf2();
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
LAB_0001a3ae:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001a3e8;
          }
          goto LAB_0001a40c;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001a40c;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001af4a;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
        goto LAB_0001a3ae;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001ac9a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001ac9a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001a4cc();
          return;
        }
LAB_0001a40c:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            FUN_0001a4cc();
            return;
          }
        }
        else {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001a4cc();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001aef6;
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
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_0001a616;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_0001a616:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001a250;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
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
          FUN_0001abf2();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001b1de;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001abf2();
          return;
        }
        goto FUN_0001a1dc;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001b1c6;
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
LAB_0001a250:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
code_r0x0001abf2:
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A436 */
undefined4 sub_1A436(void)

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
      uVar1 = sub_1A480();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x0001a480;
      uVar4 = unaff_D6w | 2;
      goto LAB_0001a484;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_0001a484;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_0001a494;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0001a480:
    uVar4 = unaff_D6w | 1;
LAB_0001a484:
    if (unaff_D2w == 0) goto LAB_0001a494;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0001a494:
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

/* $1A480 */
undefined4 sub_1A480(void)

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

/* $1A5FE */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_estado_02_investida(void)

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
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001abf2;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001b1de;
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
LAB_0001a720:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001b1de;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_0001a1dc;
            FUN_0001abf2();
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
          FUN_0001abf2();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_0001a720;
        }
      }
      goto code_r0x0001abf2;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_0001a250:
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      elmo_2_estado_26_sem_uso();
      if (-1 < sVar6) goto LAB_0001a812;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
        a5 = (byte *)&objeto_jogador2;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
        goto LAB_0001a3ae;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001ac9a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001ac9a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001a4cc();
          return;
        }
        goto LAB_0001a40c;
      }
      ia_montaria_livre();
      if (bVar10) break;
FUN_0001a1dc:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001abf2();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001abf2();
            return;
          }
          obj[0x3a] = 0;
        }
        elmo_2_estado_26_sem_uso();
        if (sVar6 < 0) break;
LAB_0001a812:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)(sVar6 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001abf2();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001abf2;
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
LAB_0001a3ae:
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
          goto LAB_0001a3e8;
        }
        goto LAB_0001a40c;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0001a40c;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001af4a;
    }
    else {
LAB_0001a40c:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1A436();
        if (-1 < sVar1) {
          FUN_0001a4cc();
          return;
        }
      }
      else {
        sVar1 = sub_1A436();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001a4cc();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001aef6;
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
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_0001a250;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_0001b1c6;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_0001a250;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_0001a250;
  }
code_r0x0001abf2:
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A668 */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_estado_03_salto_da_investida(void)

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
code_r0x0001abf2:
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
          if (cVar2 == '\0') goto LAB_0001ac60;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
            goto LAB_0001ac60;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_0001ac60:
        desenha_base_centro();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_0001a250:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001a812;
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
          goto LAB_0001a3ae;
        }
FUN_0001a1dc:
        while( true ) {
          *(undefined1 *)(obj + 0x11) = 0;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
          *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
          *(undefined1 *)(obj + 0x12) = 1;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          if (obj[0x3a] != 0) {
            if ((ushort)obj[0x3a] < 0x1000) {
              obj[0x3a] = obj[0x3a] + -1;
              FUN_0001abf2();
              return;
            }
            if ((obj[0x3a] & 0xf) < inimigos_vivos) {
              FUN_0001abf2();
              return;
            }
            obj[0x3a] = 0;
          }
          elmo_2_estado_26_sem_uso();
          if ((short)unaff_D3 < 0) break;
LAB_0001a812:
          if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
            return;
          }
          *(undefined1 *)(obj + 0x11) = 0x19;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 0;
          obj[0x25] = 0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
            obj[TEMPORIZADOR] = 0xfc00;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            FUN_0001abf2();
            return;
          }
        }
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001abf2;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001a3ae:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001a3e8;
          }
          goto LAB_0001a40c;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001a40c;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001af4a;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
        goto LAB_0001a3ae;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001ac9a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001ac9a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001a4cc();
          return;
        }
LAB_0001a40c:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            FUN_0001a4cc();
            return;
          }
        }
        else {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001a4cc();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001aef6;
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
LAB_0001a616:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001abf2;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001b1de;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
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
              FUN_0001abf2();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001b1de;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0001abf2();
              return;
            }
            goto FUN_0001a1dc;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001a250;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_0001b1c6;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $1A6AE */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void sub_1A6AE(void)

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
LAB_0001a6bc:
  *(undefined **)(obj + Z) = &DAT_0001b1de;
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
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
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
      FUN_0001abf2();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001b1de;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001abf2();
      return;
    }
FUN_0001a1dc:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001abf2();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001abf2();
        return;
      }
      obj[0x3a] = 0;
    }
    elmo_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001a812;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001a250;
  }
code_r0x0001abf2:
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
LAB_0001a250:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    elmo_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001a3e8;
        }
        goto LAB_0001a40c;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001a40c;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001af4a;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
      goto LAB_0001a3ae;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001ac9a +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001ac9a +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001a4cc();
        return;
      }
LAB_0001a40c:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1A436();
        if (-1 < sVar1) {
          FUN_0001a4cc();
          return;
        }
      }
      else {
        sVar1 = sub_1A436();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001a4cc();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001aef6;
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
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001abf2;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        goto LAB_0001a6bc;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001b1c6;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001abf2;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001a812:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001abf2();
    return;
  }
  goto FUN_0001a1dc;
}

/* $1A6F0 */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_estado_04_salto_de_degrau(void)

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
  
code_r0x0001a6f0:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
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
      FUN_0001abf2();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001b1de;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001abf2();
      return;
    }
FUN_0001a1dc:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001abf2();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001abf2();
        return;
      }
      obj[0x3a] = 0;
    }
    elmo_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001a812;
    bVar10 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001a250;
  }
code_r0x0001abf2:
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
LAB_0001a250:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    elmo_2_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001a3e8;
        }
        goto LAB_0001a40c;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001a40c;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001af4a;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
      goto LAB_0001a3ae;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001ac9a +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001ac9a +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001a4cc();
        return;
      }
LAB_0001a40c:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1A436();
        if (-1 < sVar1) {
          FUN_0001a4cc();
          return;
        }
      }
      else {
        sVar1 = sub_1A436();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001a4cc();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001aef6;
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
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001abf2;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        goto code_r0x0001a6f0;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001b1c6;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001abf2;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001a812:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001abf2;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001abf2;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001abf2();
    return;
  }
  goto FUN_0001a1dc;
}

/* $1A7C6 */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_estado_25_pulo_contra_montado(void)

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
      FUN_0001abf2();
      return;
    }
FUN_0001a1dc:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001abf2();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001abf2();
        return;
      }
      obj[0x3a] = 0;
    }
    elmo_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001a250:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      elmo_2_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001a812;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001a3e8;
          }
          goto LAB_0001a40c;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001a40c;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001af4a;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
        goto LAB_0001a3ae;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001ac9a +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001ac9a +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001a4cc();
          return;
        }
LAB_0001a40c:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            FUN_0001a4cc();
            return;
          }
        }
        else {
          sVar1 = sub_1A436();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001a4cc();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001aef6;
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
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0001b1c6;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_0001a250;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_0001a250;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001b1de;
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
        FUN_0001abf2();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0001abf2();
        return;
      }
      goto FUN_0001a1dc;
    }
LAB_0001a812:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A7F6 */
void elmo_2_estado_26_sem_uso(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $1A832 */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_golpe_0(void)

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
    puVar10 = (undefined *)0x1b0c2;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_0001a1da::caseD_26;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001a1dc;
    elmo_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001abf2();
      return;
    }
LAB_0001a812:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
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
        FUN_0001abf2();
        return;
      }
FUN_0001a1dc:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001abf2();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001abf2();
          return;
        }
        obj[0x3a] = 0;
      }
      elmo_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_0001a250:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001a812;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001a3e8;
            }
            goto LAB_0001a40c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001a40c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001af4a;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
          goto LAB_0001a3ae;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001ac9a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001ac9a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001a4cc();
            return;
          }
LAB_0001a40c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              FUN_0001a4cc();
              return;
            }
          }
          else {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001a4cc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001aef6;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001b1c6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001a250;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001a250;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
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
          FUN_0001abf2();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001b1de;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001abf2();
          return;
        }
        goto FUN_0001a1dc;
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A846 */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_golpe_1(void)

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
  *(undefined4 *)(obj + Z) = 0x1b0c2;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001a1dc;
    elmo_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001abf2();
      return;
    }
LAB_0001a812:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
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
        FUN_0001abf2();
        return;
      }
FUN_0001a1dc:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001abf2();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001abf2();
          return;
        }
        obj[0x3a] = 0;
      }
      elmo_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001a250:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001a812;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001a3e8;
            }
            goto LAB_0001a40c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001a40c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001af4a;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
          goto LAB_0001a3ae;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001ac9a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001ac9a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001a4cc();
            return;
          }
LAB_0001a40c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              FUN_0001a4cc();
              return;
            }
          }
          else {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001a4cc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001aef6;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001b1c6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001a250;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001a250;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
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
          FUN_0001abf2();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001b1de;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001abf2();
          return;
        }
        goto FUN_0001a1dc;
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A852 */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_golpe_2(void)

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
  *(undefined **)(obj + Z) = &switchD_0001a1da::caseD_28;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001a1dc;
    elmo_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001abf2();
      return;
    }
LAB_0001a812:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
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
        FUN_0001abf2();
        return;
      }
FUN_0001a1dc:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001abf2();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001abf2();
          return;
        }
        obj[0x3a] = 0;
      }
      elmo_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001a250:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001a812;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001a3e8;
            }
            goto LAB_0001a40c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001a40c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001af4a;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
          goto LAB_0001a3ae;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001ac9a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001ac9a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001a4cc();
            return;
          }
LAB_0001a40c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              FUN_0001a4cc();
              return;
            }
          }
          else {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001a4cc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001aef6;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001b1c6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001a250;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001a250;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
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
          FUN_0001abf2();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001b1de;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001abf2();
          return;
        }
        goto FUN_0001a1dc;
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A85E */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void sub_1A85E(void)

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
  *(undefined **)(obj + Z) = &DAT_0001b1be;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001a1dc;
    elmo_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001abf2();
      return;
    }
LAB_0001a812:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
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
        FUN_0001abf2();
        return;
      }
FUN_0001a1dc:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001abf2();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001abf2();
          return;
        }
        obj[0x3a] = 0;
      }
      elmo_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001a250:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001a812;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001a3e8;
            }
            goto LAB_0001a40c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001a40c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001af4a;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
          goto LAB_0001a3ae;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001ac9a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001ac9a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001a4cc();
            return;
          }
LAB_0001a40c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              FUN_0001a4cc();
              return;
            }
          }
          else {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001a4cc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001aef6;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001b1c6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001a250;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001a250;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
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
          FUN_0001abf2();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001b1de;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001abf2();
          return;
        }
        goto FUN_0001a1dc;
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A89C */
/* WARNING: Removing unreachable block (ram,0x0001a68e) */

void elmo_2_estado_16_ataque_1(void)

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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001a1dc;
    elmo_2_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001abf2();
      return;
    }
LAB_0001a812:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001a830. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01a832_0001ad5e + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b226;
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
        FUN_0001abf2();
        return;
      }
FUN_0001a1dc:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001ad82;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001abf2();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001abf2();
          return;
        }
        obj[0x3a] = 0;
      }
      elmo_2_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001a250:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_2_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001a812;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001a1dc;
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
LAB_0001a3ae:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001a40c;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001a3e8;
            }
            goto LAB_0001a40c;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001a40c;
LAB_0001a3e8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001a40c;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001a40c;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001af4a;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001a3ae;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001a3ae;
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
          goto LAB_0001a3ae;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001ac9a +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001ac9a +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001a4cc();
            return;
          }
LAB_0001a40c:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              FUN_0001a4cc();
              return;
            }
          }
          else {
            sVar1 = sub_1A436();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001a4cc();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001aef6;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a616;
LAB_0001a636:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001b1c6;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001a250;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001a636;
LAB_0001a616:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001a250;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001b1de;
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
          FUN_0001abf2();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001b1de;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001abf2();
          return;
        }
        goto FUN_0001a1dc;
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A8C0 */
void elmo_2_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_0001b2a0;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0001b2d0;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b324;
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

/* $1A8E6 */
void elmo_2_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b2d0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1A8FA */
void elmo_2_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001b300;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1A908 */
void elmo_2_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001b300;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1A94E */
void elmo_2_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001a1dc();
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
    if (cVar1 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1A968 */
void elmo_2_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b324;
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

/* $1A97A */
void sub_1A97A(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b324;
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

/* $1A9F6 */
void elmo_2_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0001abf2();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0001b3cc;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b3fc;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1AA04 */
void elmo_2_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b36c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $1AA3A */
void elmo_2_estado_12_arremessado(void)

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
    FUN_0001abf2();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0001b3cc;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b3fc;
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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1AAF4 */
void elmo_2_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001a1dc();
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
    if (cVar1 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1AB0E */
void sub_1AB0E(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b3fc;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1AB4A */
void elmo_2_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_1AB56();
    elmo_2_estado_15_sumindo();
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
    if (cVar1 == '\0') goto LAB_0001ac60;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1AB56 */
void sub_1AB56(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0001b420;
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

/* $1AB9C */
void elmo_2_estado_15_sumindo(void)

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
    if (cVar2 == '\0') goto LAB_0001ac60;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001b048;
      goto LAB_0001ac60;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001ac60:
  desenha_base_centro();
  return;
}

/* $1AC66 */
void sub_1AC66(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1B434 */
void sub_1B434(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x1f;
  sub_1B47C();
  *(undefined1 *)(obj + 0x5c) = 0;
  *(undefined1 *)(obj + 0x5d) = *(undefined1 *)(obj + 10);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $1B454 */
void cria_objeto_1B454(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x18;
  *(undefined1 *)(obj + PALETA) = 0x1f;
  sub_1B47C();
  *(undefined1 *)(obj + 0x5c) = 0x3c;
  *(undefined1 *)(obj + 0x5d) = *(undefined1 *)(obj + 10);
  sub_0C174();
  cria_arma();
  return;
}

/* $1B47C */
void sub_1B47C(void)

{
  int obj;
  
  *(undefined1 *)(obj + VARIANTE) = 4;
  *(code **)(obj + MANIPULADOR) = soldado_de_elmo_3;
  *(undefined **)(obj + SCRIPT) = &DAT_0001c164;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $1B4B6  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void soldado_de_elmo_3(void)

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
  obj[10] = obj[0x5d];
  ia_sorteia_temperamento();
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    (**(code **)((int)&PTR_sub_01bc86_0001c0d4 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_1BED4();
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
          FUN_0001bfc0();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0001bfc0();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      if (obj[0x5c] != 0) break;
      elmo_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar13 = false;
        if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar13)) goto code_r0x0001bfc0;
LAB_0001b610:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
elmo_3_estado_01_perseguindo:
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
        bVar13 = false;
        if (*(char *)(iVar12 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar13) goto code_r0x0001b57e;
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
LAB_0001b76e:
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
          if ((2 < uVar7) || (sVar8 == 0)) goto LAB_0001b7cc;
          if (-1 < sVar8) {
            unaff_D3 = (uint)uVar5;
            if ((short)uVar5 < 0) {
              unaff_D3 = (uint)(ushort)-uVar5;
              goto LAB_0001b7a8;
            }
            goto LAB_0001b7cc;
          }
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
          if (((ushort)unaff_D3 < 0x60) || (obj[ESPERA] != 0)) goto LAB_0001b7cc;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0001b7cc;
          obj[0x3c] = 1;
          sVar2 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001c320;
        }
        else {
          if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x0001bfc0;
          bVar1 = obj[NUMERO_DO_SLOT];
          a5 = (byte *)&objetos;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p1_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p1_direita)) goto LAB_0001b76e;
          a5 = (byte *)&objeto_jogador2;
          sVar8 = -0x28;
          if ((bVar1 == vaga_p2_esquerda) || (sVar8 = 0x28, bVar1 == vaga_p2_direita)) goto LAB_0001b76e;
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
          goto LAB_0001b76e;
          uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001c058 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar12 + sVar6);
          a5 = unaff_A3;
          if ((*(uint *)(iVar12 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0001c058 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0001b88c();
            return;
          }
LAB_0001b7cc:
          if ((sVar8 < 0) || ((sVar8 == 0 && ((short)uVar5 < 0)))) {
            sVar2 = sub_1B7F6();
            if (-1 < sVar2) {
              FUN_0001b88c();
              return;
            }
          }
          else {
            sVar2 = sub_1B7F6();
            if (-1 < sVar2) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0001b88c();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar2 = 0x20;
          sVar8 = -sVar8;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar10 = &PTR_DAT_0001c2cc;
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
elmo_3_estado_02_investida:
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
          goto LAB_0001b9d6;
LAB_0001b9f6:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0001c59c;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
elmo_3_estado_03_salto_da_investida:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) goto code_r0x0001bfc0;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0001b610;
        }
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_0001b9f6;
LAB_0001b9d6:
        if ((obj[COLISAO] & 0xc0) == 0) goto code_r0x0001bfc0;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0001b610;
        }
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_0001c5b4;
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
elmo_3_estado_04_salto_de_degrau:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x0001bfc0;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x0001bfc0;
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
          FUN_0001bfc0();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined **)(obj + SCRIPT) = &DAT_0001c5b4;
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
          FUN_0001bfc0();
          return;
        }
      }
      else {
LAB_0001bbd8:
        if (((obj[TEMPERAMENTO] & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        obj[ESTADO] = 0x19;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c5fc;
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
elmo_3_estado_25_pulo_contra_montado:
        if (obj[PASSO_DO_SCRIPT] == 0) goto code_r0x0001bfc0;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) goto code_r0x0001bfc0;
          obj[VEL_Y] = 0xfc;
          obj[0x4d] = 0;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          FUN_0001bfc0();
          return;
        }
      }
code_r0x0001b57e:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c140;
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
      FUN_0001bfc0();
      return;
    }
    break;
  case 1:
    goto elmo_3_estado_01_perseguindo;
  case 2:
    goto elmo_3_estado_02_investida;
  case 3:
    goto elmo_3_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto elmo_3_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001b57e();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0001bfc0();
      return;
    }
LAB_0001be70:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c7d2;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0001c7a2;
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
      FUN_0001bfc0();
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
      goto LAB_0001be70;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_0001b57e();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_1BF1C();
      elmo_3_estado_15_sumindo();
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
      sub_1BF9C();
      obj[0x5d] = obj[10];
      return;
    }
    break;
  default:
    goto elmo_3_estado_16_ataque_1;
  case 0x19:
    goto elmo_3_estado_25_pulo_contra_montado;
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) == ((byte)contador_de_quadros & 3)) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto elmo_3_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = &PTR_DAT_0001c676;
      goto LAB_0001bcda;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0001c6a6;
LAB_0001bcda:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0001c6d6;
    goto LAB_0001bcda;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0001c6d6;
    goto LAB_0001bcda;
  case 0x1f:
  case 0x20:
elmo_3_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c6fa;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c742;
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
    if (obj[ESTADO] == 0x11) goto elmo_3_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_0001b57c::caseD_26;
    goto LAB_0001bc34;
  case 0x2e:
elmo_3_golpe_1:
    obj[ESTADO] = 0x12;
    puVar11 = (undefined *)0x1c498;
    goto LAB_0001bc34;
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
    obj[ESTADO] = 0x15;
    puVar11 = &switchD_0001b57c::caseD_28;
LAB_0001bc34:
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
elmo_3_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0001b57e;
      elmo_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
      FUN_0001bfc0();
      return;
    }
    break;
  case 0x34:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x0001bfc0:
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
    if (cVar4 == '\0') goto LAB_0001c02e;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001c02e:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1B5AA */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_estado_00_parado(void)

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
        FUN_0001bfc0();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001bfc0();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) != '\0') break;
    elmo_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001bfc0;
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) break;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001b7a8;
            }
            goto LAB_0001b7cc;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001b7cc;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001c320;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
          goto LAB_0001b76e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001c058 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001c058 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001b88c();
            return;
          }
LAB_0001b7cc:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              FUN_0001b88c();
              return;
            }
          }
          else {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001b88c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001c2cc;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001bfc0;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001c5b4;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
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
              FUN_0001bfc0();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001c5b4;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0001bfc0();
              return;
            }
            goto FUN_0001b57e;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
        }
        else {
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001c59c;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001bfc0;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
        }
      }
    }
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 0;
    obj[0x25] = 0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
      obj[TEMPORIZADOR] = 0xfc00;
      *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    }
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      FUN_0001bfc0();
      return;
    }
FUN_0001b57e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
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
    FUN_0001bfc0();
    return;
  }
code_r0x0001bfc0:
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1B62A */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_estado_01_perseguindo(void)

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
    elmo_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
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
        goto LAB_0001b76e;
      }
FUN_0001b57e:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001bfc0();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001bfc0();
            return;
          }
          obj[0x3a] = 0;
        }
        if (*(char *)(obj + 0x2e) != '\0') {
          *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
          if ((*(byte *)(obj + 0x2e) & 1) == 0) {
            *(undefined1 *)(obj + 5) = 0x3f;
            FUN_0001bfc0();
            return;
          }
          goto code_r0x0001bfc0;
        }
        elmo_3_estado_26_sem_uso();
        if ((short)unaff_D3 < 0) break;
LAB_0001bbd8:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001bfc0();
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
LAB_0001b76e:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001b7a8;
          }
          goto LAB_0001b7cc;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001b7cc;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001c320;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
        goto LAB_0001b76e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001c058 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001c058 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001b88c();
          return;
        }
LAB_0001b7cc:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1B7F6();
          if (-1 < sVar1) {
            FUN_0001b88c();
            return;
          }
        }
        else {
          sVar1 = sub_1B7F6();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001b88c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001c2cc;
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
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_0001b9d6;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_0001b9d6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001b610;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
          FUN_0001bfc0();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001c5b4;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001bfc0();
          return;
        }
        goto FUN_0001b57e;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001c59c;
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
LAB_0001b610:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
code_r0x0001bfc0:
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1B7F6 */
undefined4 sub_1B7F6(void)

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
      uVar1 = sub_1B840();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x0001b840;
      uVar4 = unaff_D6w | 2;
      goto LAB_0001b844;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_0001b844;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_0001b854;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0001b840:
    uVar4 = unaff_D6w | 1;
LAB_0001b844:
    if (unaff_D2w == 0) goto LAB_0001b854;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0001b854:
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

/* $1B840 */
undefined4 sub_1B840(void)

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

/* $1B9BE */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_estado_02_investida(void)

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
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001bfc0;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
LAB_0001bae0:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001c5b4;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_0001b57e;
            FUN_0001bfc0();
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
          FUN_0001bfc0();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_0001bae0;
        }
      }
      goto code_r0x0001bfc0;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_0001b610:
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      elmo_3_estado_26_sem_uso();
      if (-1 < sVar6) goto LAB_0001bbd8;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
        a5 = (byte *)&objeto_jogador2;
        sVar6 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
        goto LAB_0001b76e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001c058 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001c058 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001b88c();
          return;
        }
        goto LAB_0001b7cc;
      }
      ia_montaria_livre();
      if (bVar10) break;
FUN_0001b57e:
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0001bfc0();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0001bfc0();
            return;
          }
          obj[0x3a] = 0;
        }
        if (*(char *)(obj + 0x2e) != '\0') {
          *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
          if ((*(byte *)(obj + 0x2e) & 1) == 0) {
            *(undefined1 *)(obj + 5) = 0x3f;
            FUN_0001bfc0();
            return;
          }
          goto code_r0x0001bfc0;
        }
        elmo_3_estado_26_sem_uso();
        if (sVar6 < 0) break;
LAB_0001bbd8:
        if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)(sVar6 << 2)))();
          return;
        }
        *(undefined1 *)(obj + 0x11) = 0x19;
        *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 0;
        obj[0x25] = 0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
          if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
          obj[TEMPORIZADOR] = 0xfc00;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        }
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          FUN_0001bfc0();
          return;
        }
      }
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001bfc0;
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
LAB_0001b76e:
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
          goto LAB_0001b7a8;
        }
        goto LAB_0001b7cc;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0001b7cc;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001c320;
    }
    else {
LAB_0001b7cc:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1B7F6();
        if (-1 < sVar1) {
          FUN_0001b88c();
          return;
        }
      }
      else {
        sVar1 = sub_1B7F6();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001b88c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001c2cc;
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
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_0001b610;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_0001c59c;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_0001b610;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_0001b610;
  }
code_r0x0001bfc0:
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1BA28 */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_estado_03_salto_da_investida(void)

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
code_r0x0001bfc0:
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
          if (cVar2 == '\0') goto LAB_0001c02e;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
            goto LAB_0001c02e;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_0001c02e:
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
LAB_0001b610:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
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
          goto LAB_0001b76e;
        }
FUN_0001b57e:
        while( true ) {
          *(undefined1 *)(obj + 0x11) = 0;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
          *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
          *(undefined1 *)(obj + 0x12) = 1;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          if (obj[0x3a] != 0) {
            if ((ushort)obj[0x3a] < 0x1000) {
              obj[0x3a] = obj[0x3a] + -1;
              FUN_0001bfc0();
              return;
            }
            if ((obj[0x3a] & 0xf) < inimigos_vivos) {
              FUN_0001bfc0();
              return;
            }
            obj[0x3a] = 0;
          }
          if (*(char *)(obj + 0x2e) != '\0') {
            *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
            if ((*(byte *)(obj + 0x2e) & 1) == 0) {
              *(undefined1 *)(obj + 5) = 0x3f;
              FUN_0001bfc0();
              return;
            }
            goto code_r0x0001bfc0;
          }
          elmo_3_estado_26_sem_uso();
          if ((short)unaff_D3 < 0) break;
LAB_0001bbd8:
          if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
            return;
          }
          *(undefined1 *)(obj + 0x11) = 0x19;
          *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 0;
          obj[0x25] = 0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
          if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
            obj[TEMPORIZADOR] = 0xfc00;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          }
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            FUN_0001bfc0();
            return;
          }
        }
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) goto code_r0x0001bfc0;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) {
LAB_0001b76e:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001b7a8;
          }
          goto LAB_0001b7cc;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001b7cc;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001c320;
      }
      else {
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
        goto LAB_0001b76e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001c058 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001c058 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001b88c();
          return;
        }
LAB_0001b7cc:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1B7F6();
          if (-1 < sVar1) {
            FUN_0001b88c();
            return;
          }
        }
        else {
          sVar1 = sub_1B7F6();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001b88c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001c2cc;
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
LAB_0001b9d6:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001bfc0;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_0001c5b4;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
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
              FUN_0001bfc0();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_0001c5b4;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0001bfc0();
              return;
            }
            goto FUN_0001b57e;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001b610;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_0001c59c;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $1BA6E */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void sub_1BA6E(void)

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
LAB_0001ba7c:
  *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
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
      FUN_0001bfc0();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001c5b4;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001bfc0();
      return;
    }
FUN_0001b57e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001bfc0();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001bfc0();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) == '\0') {
      elmo_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001b610;
    }
    else {
      *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
      if ((*(byte *)(obj + 0x2e) & 1) == 0) {
        *(undefined1 *)(obj + 5) = 0x3f;
        FUN_0001bfc0();
        return;
      }
    }
  }
code_r0x0001bfc0:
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
LAB_0001b610:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    elmo_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001b7a8;
        }
        goto LAB_0001b7cc;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001b7cc;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001c320;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
      goto LAB_0001b76e;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001c058 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001c058 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001b88c();
        return;
      }
LAB_0001b7cc:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1B7F6();
        if (-1 < sVar1) {
          FUN_0001b88c();
          return;
        }
      }
      else {
        sVar1 = sub_1B7F6();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001b88c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001c2cc;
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
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001bfc0;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        goto LAB_0001ba7c;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001c59c;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001bfc0;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001bbd8:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001bfc0();
    return;
  }
  goto FUN_0001b57e;
}

/* $1BAB0 */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_estado_04_salto_de_degrau(void)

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
  
code_r0x0001bab0:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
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
      FUN_0001bfc0();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001c5b4;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0001bfc0();
      return;
    }
FUN_0001b57e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001bfc0();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001bfc0();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) == '\0') {
      elmo_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar10)) goto LAB_0001b610;
    }
    else {
      *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
      if ((*(byte *)(obj + 0x2e) & 1) == 0) {
        *(undefined1 *)(obj + 5) = 0x3f;
        FUN_0001bfc0();
        return;
      }
    }
  }
code_r0x0001bfc0:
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
LAB_0001b610:
  while( true ) {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    elmo_3_estado_26_sem_uso();
    if (-1 < (short)unaff_D3) break;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
      if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
      if (-1 < sVar7) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0001b7a8;
        }
        goto LAB_0001b7cc;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
      if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
      uVar6 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (0x7f < uVar6) goto LAB_0001b7cc;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_0001c320;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
      cVar2 = *(char *)(obj + 4);
      a5 = (byte *)&objetos;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
      a5 = (byte *)&objeto_jogador2;
      sVar7 = -0x28;
      if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
      goto LAB_0001b76e;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0001c058 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      a5 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_0001c058 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_0001b88c();
        return;
      }
LAB_0001b7cc:
      if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_1B7F6();
        if (-1 < sVar1) {
          FUN_0001b88c();
          return;
        }
      }
      else {
        sVar1 = sub_1B7F6();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_0001b88c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar7 = -sVar7;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0001c2cc;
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
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0001bfc0;
      if ((ushort)obj[0x33] < 0x41) {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
        *(undefined1 *)(obj + 0x12) = 7;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        obj[0x21] = 0x10;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        goto code_r0x0001bab0;
      }
      *(undefined1 *)(obj + 0x32) = 0x1e;
    }
    else {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0001c59c;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0001bfc0;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
  }
LAB_0001bbd8:
  if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
    return;
  }
  *(undefined1 *)(obj + 0x11) = 0x19;
  *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  obj[0x20] = 0;
  obj[0x21] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[DURACAO_DO_PASSO] = 0;
  obj[0x25] = 0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0001bfc0;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0001bfc0;
    obj[TEMPORIZADOR] = 0xfc00;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  }
  if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
    FUN_0001bfc0();
    return;
  }
  goto FUN_0001b57e;
}

/* $1BB86 */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_estado_25_pulo_contra_montado(void)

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
      FUN_0001bfc0();
      return;
    }
FUN_0001b57e:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0001bfc0();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0001bfc0();
        return;
      }
      obj[0x3a] = 0;
    }
    if (*(char *)(obj + 0x2e) != '\0') {
      *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
      if ((*(byte *)(obj + 0x2e) & 1) == 0) {
        *(undefined1 *)(obj + 5) = 0x3f;
        FUN_0001bfc0();
        return;
      }
      break;
    }
    elmo_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      bVar10 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001b610:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      elmo_3_estado_26_sem_uso();
      if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
        if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
        if (-1 < sVar7) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0001b7a8;
          }
          goto LAB_0001b7cc;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
        if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
        uVar6 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar6 << 0x10) < 0) {
          uVar6 = -uVar6;
        }
        if (0x7f < uVar6) goto LAB_0001b7cc;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_0001c320;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        a5 = (byte *)&objetos;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
        a5 = (byte *)&objeto_jogador2;
        sVar7 = -0x28;
        if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
        goto LAB_0001b76e;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0001c058 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        a5 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_0001c058 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_0001b88c();
          return;
        }
LAB_0001b7cc:
        if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_1B7F6();
          if (-1 < sVar1) {
            FUN_0001b88c();
            return;
          }
        }
        else {
          sVar1 = sub_1B7F6();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_0001b88c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar7 = -sVar7;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0001c2cc;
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
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0001c59c;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_0001b610;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_0001b610;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
        FUN_0001bfc0();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0001bfc0();
        return;
      }
      goto FUN_0001b57e;
    }
LAB_0001bbd8:
    if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
      return;
    }
    *(undefined1 *)(obj + 0x11) = 0x19;
    *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1BBB6 */
void elmo_3_estado_26_sem_uso(void)

{
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $1BBF8 */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_golpe_0(void)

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
    puVar10 = (undefined *)0x1c498;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_0001b57c::caseD_26;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001b57e;
    elmo_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001bfc0();
      return;
    }
LAB_0001bbd8:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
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
        FUN_0001bfc0();
        return;
      }
FUN_0001b57e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001bfc0();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001bfc0();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_0001bfc0();
          return;
        }
        break;
      }
      elmo_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_0001b610:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto FUN_0001b57e;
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
LAB_0001b76e:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001b7a8;
            }
            goto LAB_0001b7cc;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001b7cc;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001c320;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
          goto LAB_0001b76e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001c058 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001c058 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001b88c();
            return;
          }
LAB_0001b7cc:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              FUN_0001b88c();
              return;
            }
          }
          else {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001b88c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001c2cc;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001c59c;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001b610;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001b610;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
          FUN_0001bfc0();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001c5b4;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001bfc0();
          return;
        }
        goto FUN_0001b57e;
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1BC0C */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_golpe_1(void)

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
  *(undefined4 *)(obj + Z) = 0x1c498;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001b57e;
    elmo_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001bfc0();
      return;
    }
LAB_0001bbd8:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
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
        FUN_0001bfc0();
        return;
      }
FUN_0001b57e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001bfc0();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001bfc0();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_0001bfc0();
          return;
        }
        break;
      }
      elmo_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001b610:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001b7a8;
            }
            goto LAB_0001b7cc;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001b7cc;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001c320;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
          goto LAB_0001b76e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001c058 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001c058 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001b88c();
            return;
          }
LAB_0001b7cc:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              FUN_0001b88c();
              return;
            }
          }
          else {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001b88c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001c2cc;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001c59c;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001b610;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001b610;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
          FUN_0001bfc0();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001c5b4;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001bfc0();
          return;
        }
        goto FUN_0001b57e;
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1BC18 */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_golpe_2(void)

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
  *(undefined **)(obj + Z) = &switchD_0001b57c::caseD_28;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001b57e;
    elmo_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001bfc0();
      return;
    }
LAB_0001bbd8:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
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
        FUN_0001bfc0();
        return;
      }
FUN_0001b57e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001bfc0();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001bfc0();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_0001bfc0();
          return;
        }
        break;
      }
      elmo_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001b610:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001b7a8;
            }
            goto LAB_0001b7cc;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001b7cc;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001c320;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
          goto LAB_0001b76e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001c058 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001c058 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001b88c();
            return;
          }
LAB_0001b7cc:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              FUN_0001b88c();
              return;
            }
          }
          else {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001b88c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001c2cc;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001c59c;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001b610;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001b610;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
          FUN_0001bfc0();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001c5b4;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001bfc0();
          return;
        }
        goto FUN_0001b57e;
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1BC24 */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void sub_1BC24(void)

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
  *(undefined **)(obj + Z) = &DAT_0001c594;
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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001b57e;
    elmo_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001bfc0();
      return;
    }
LAB_0001bbd8:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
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
        FUN_0001bfc0();
        return;
      }
FUN_0001b57e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001bfc0();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001bfc0();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_0001bfc0();
          return;
        }
        break;
      }
      elmo_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001b610:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001b7a8;
            }
            goto LAB_0001b7cc;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001b7cc;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001c320;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
          goto LAB_0001b76e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001c058 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001c058 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001b88c();
            return;
          }
LAB_0001b7cc:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              FUN_0001b88c();
              return;
            }
          }
          else {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001b88c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001c2cc;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001c59c;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001b610;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001b610;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
          FUN_0001bfc0();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001c5b4;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001bfc0();
          return;
        }
        goto FUN_0001b57e;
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1BC62 */
/* WARNING: Removing unreachable block (ram,0x0001ba4e) */

void elmo_3_estado_16_ataque_1(void)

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
    if (*(byte *)(obj + 0x12) == 2) goto FUN_0001b57e;
    elmo_3_estado_26_sem_uso();
    if ((short)unaff_D3 < 0) {
      FUN_0001bfc0();
      return;
    }
LAB_0001bbd8:
    do {
      if (((*(byte *)((int)obj + TEMPERAMENTO) & 3) != 0) || (a5[1] == 0)) {
                    /* WARNING: Could not recover jumptable at 0x0001bbf6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_01bbf8_0001c11c + (int)(short)((short)unaff_D3 << 2)))();
        return;
      }
      *(undefined1 *)(obj + 0x11) = 0x19;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c5fc;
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
        FUN_0001bfc0();
        return;
      }
FUN_0001b57e:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c140;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0001bfc0();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0001bfc0();
          return;
        }
        obj[0x3a] = 0;
      }
      if (*(char *)(obj + 0x2e) != '\0') {
        *(char *)(obj + 0x2e) = *(char *)(obj + 0x2e) + -1;
        if ((*(byte *)(obj + 0x2e) & 1) == 0) {
          *(undefined1 *)(obj + 5) = 0x3f;
          FUN_0001bfc0();
          return;
        }
        break;
      }
      elmo_3_estado_26_sem_uso();
      if ((short)unaff_D3 < 0) {
        bVar10 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar10)) break;
LAB_0001b610:
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        elmo_3_estado_26_sem_uso();
        if (-1 < (short)unaff_D3) goto LAB_0001bbd8;
        bVar10 = false;
        if (*(char *)(unaff_A4 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar10) goto FUN_0001b57e;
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
LAB_0001b76e:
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
          if ((2 < uVar6) || (sVar7 == 0)) goto LAB_0001b7cc;
          if (-1 < sVar7) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0001b7a8;
            }
            goto LAB_0001b7cc;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0001b7cc;
LAB_0001b7a8:
          if (((ushort)unaff_D3 < 0x60) || (*(char *)(obj + 0x32) != '\0')) goto LAB_0001b7cc;
          uVar6 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar6 << 0x10) < 0) {
            uVar6 = -uVar6;
          }
          if (0x7f < uVar6) goto LAB_0001b7cc;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar1 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar9 = &PTR_DAT_0001c320;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar2 = *(char *)(obj + 4);
          a5 = (byte *)&objetos;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p1_direita)) goto LAB_0001b76e;
          a5 = (byte *)&objeto_jogador2;
          sVar7 = -0x28;
          if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x28, cVar2 == vaga_p2_direita)) goto LAB_0001b76e;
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
          goto LAB_0001b76e;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0001c058 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar5);
          a5 = unaff_A3;
          if ((*(uint *)(unaff_A4 + sVar5) <=
               (uint)*(ushort *)
                      (&DAT_0001c058 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_0001b88c();
            return;
          }
LAB_0001b7cc:
          if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              FUN_0001b88c();
              return;
            }
          }
          else {
            sVar1 = sub_1B7F6();
            if (-1 < sVar1) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_0001b88c();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar1 = 0x20;
          sVar7 = -sVar7;
          obj[ESTADO] = 0x300;
          ppuVar9 = &PTR_DAT_0001c2cc;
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
          if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9d6;
LAB_0001b9f6:
          if (*(char *)(obj + 0x1e) != '\0') {
            *(undefined1 *)(obj + 0x11) = 3;
            obj[TEMPORIZADOR] = 0xfd00;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + 0x12) = 1;
            *(undefined **)(obj + Z) = &DAT_0001c59c;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            *(undefined1 *)((int)obj + 0x25) = 0;
            if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
              if ((*(char *)((int)obj + 0x25) == '\0') &&
                 ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
              obj[0x20] = 0;
              obj[ESTADO] = 0;
            }
          }
          goto LAB_0001b610;
        }
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_0001b9f6;
LAB_0001b9d6:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
        if (0x40 < (ushort)obj[0x33]) {
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_0001b610;
        }
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_0001c5b4;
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
          FUN_0001bfc0();
          return;
        }
        if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_0001c5b4;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + 0x12) = 7;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
        }
        if (*(char *)(obj + 0x12) != '\x01') {
          FUN_0001bfc0();
          return;
        }
        goto FUN_0001b57e;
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined ***)(obj + Z) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (obj[0x3a] == 0) {
    desenha_base_centro();
    return;
  }
  oculta_sprite();
  return;
}

/* $1BC86 */
void elmo_3_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = &PTR_DAT_0001c676;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0001c6a6;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c6fa;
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

/* $1BCAC */
void elmo_3_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c6a6;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1BCC0 */
void elmo_3_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001c6d6;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1BCCE */
void elmo_3_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0001c6d6;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1BD14 */
void elmo_3_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001b57e();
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
    if (cVar1 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1BD2E */
void elmo_3_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c6fa;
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

/* $1BD40 */
void sub_1BD40(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c6fa;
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

/* $1BDBC */
void elmo_3_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0001bfc0();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0001c7a2;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c7d2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1BDCA */
void elmo_3_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c742;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $1BE00 */
void elmo_3_estado_12_arremessado(void)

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
    FUN_0001bfc0();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0001c7a2;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c7d2;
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1BEBA */
void elmo_3_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0001b57e();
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
    if (cVar1 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1BED4 */
void sub_1BED4(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c7d2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $1BF10 */
void elmo_3_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_1BF1C();
    elmo_3_estado_15_sumindo();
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
    if (cVar1 == '\0') goto LAB_0001c02e;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_0001c02e:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1BF1C */
void sub_1BF1C(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0001c7f6;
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

/* $1BF62 */
void elmo_3_estado_15_sumindo(void)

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
      sub_1BF9C();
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
    if (cVar2 == '\0') goto LAB_0001c02e;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0001c41e;
      goto LAB_0001c02e;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_0001c02e:
  if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $1BF9C */
void sub_1BF9C(void)

{
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $1C80A */
void sub_1C80A(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x79;
  sub_1C88A();
  *(undefined1 *)(obj + VARIANTE) = 0x20;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $1C828 */
void sub_1C828(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x78;
  sub_1C88A();
  *(undefined1 *)(obj + VARIANTE) = 0x21;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}
