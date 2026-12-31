/*
 * Golden Axe (Sega System 16B) - Amazona, todas as cores
 * Pseudo-C do Ghidra 12.1.3, ROM $21854 a $23B01. Serve para leitura: nao compila.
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

/* $21854 */
void cria_objeto_21854(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 99;
  sub_21898();
  *(undefined1 *)(obj + VARIANTE) = 0x10;
  sub_0C174();
  cria_arma();
  return;
}

/* $21876 */
void cria_objeto_21876(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 100;
  sub_21898();
  *(undefined1 *)(obj + VARIANTE) = 0x11;
  sub_0C174();
  cria_arma();
  return;
}

/* $21898 */
void sub_21898(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = amazona_1;
  *(undefined **)(obj + SCRIPT) = &DAT_000224ba;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $218CC  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  char cVar4;
  ushort uVar5;
  uint unaff_D3;
  short sVar6;
  short sVar7;
  ushort uVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined *puVar11;
  byte *unaff_A3;
  int iVar12;
  byte *pbVar13;
  byte *obj;
  bool bVar14;
  
  sVar6 = (short)unaff_D3;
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
    obj[PARAMETRO_DE_APARICAO] = 0;
    obj[0x75] = 0;
    (**(code **)((int)&PTR_sub_021ff8_0002244e + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_22246();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sVar6 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002232a();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002232a();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      amazona_1_estado_25_pulo_contra_montado();
      if (-1 < sVar6) goto LAB_00021f68;
      bVar14 = false;
      if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar14)) break;
LAB_00021a06:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x20;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x20;
amazona_1_estado_01_perseguindo:
      amazona_1_estado_25_pulo_contra_montado();
      sVar6 = (short)unaff_D3;
      if (-1 < sVar6) goto LAB_00021f68;
      bVar14 = false;
      if (*(char *)(iVar12 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar14) goto code_r0x00021992;
        sVar6 = 0;
        pbVar13 = unaff_A3;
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
LAB_00021b64:
        uVar5 = (sVar6 + *(short *)(pbVar13 + 0x2c)) - *(short *)(obj + X_BASE);
        sVar2 = *(short *)(pbVar13 + 0x30);
        if (sVar6 == 0) {
          obj[0xd] = obj[0xd] | 0x80;
        }
        uVar8 = sVar2 - *(short *)(obj + Z_BASE);
        if ((short)uVar8 < 0) {
          uVar8 = -uVar8;
        }
        unaff_D3 = (uint)uVar8;
        if ((2 < uVar8) || (sVar6 == 0)) goto LAB_00021bc2;
        if (-1 < sVar6) {
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) {
            unaff_D3 = (uint)(ushort)-uVar5;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar5;
        if ((short)uVar5 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_00021bc2;
        uVar8 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar8 << 0x10) < 0) {
          uVar8 = -uVar8;
        }
        if (0x7f < uVar8) goto LAB_00021bc2;
        obj[0x3c] = 1;
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_00022682;
      }
      else {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        bVar1 = obj[NUMERO_DO_SLOT];
        pbVar13 = (byte *)&objetos;
        sVar6 = -0x30;
        if ((bVar1 == vaga_p1_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p1_direita)) goto LAB_00021b64;
        pbVar13 = (byte *)&objeto_jogador2;
        sVar6 = -0x30;
        if ((bVar1 == vaga_p2_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_00021b64;
        sVar6 = 0;
        sVar2 = 2;
        sVar7 = 6;
        pcVar9 = (char *)&vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar13 = (byte *)&objetos;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar7 = 2;
          pcVar9 = (char *)&vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar13 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
        goto LAB_00021b64;
        uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar12 + sVar7);
        pbVar13 = unaff_A3;
        if ((*(uint *)(iVar12 + sVar7) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar5 < 0)))) {
          sVar2 = sub_21BEC();
          if (-1 < sVar2) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar2 = sub_21BEC();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00021c7e();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar6 = -sVar6;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_0002262e;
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
      *(short *)(obj + 0x3a) = *(short *)(pbVar13 + 0x2c) + sVar2;
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
amazona_1_estado_02_investida:
      if (-1 < *(short *)(obj + ALVO_VEL_X)) {
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_00021dc8;
LAB_00021de8:
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_000227ca;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
amazona_1_estado_03_salto_da_investida:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_00021a06;
      }
      if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
      goto LAB_00021de8;
LAB_00021dc8:
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_00021a06;
      }
      obj[ESTADO] = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_000227e2;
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
amazona_1_estado_04_salto_de_degrau:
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
        FUN_0002232a();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_000227e2;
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
        FUN_0002232a();
        return;
      }
code_r0x00021992:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_000224ba;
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
    goto amazona_1_estado_01_perseguindo;
  case 2:
    goto amazona_1_estado_02_investida;
  case 3:
    goto amazona_1_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto amazona_1_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00021992();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0002232a();
      return;
    }
LAB_000221e2:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002297a;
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
    *(undefined **)(obj + SCRIPT) = &DAT_0002294a;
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
      sVar6 = -0x30;
      uVar3 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar6 = 0x30;
        uVar3 = 0x300;
      }
      *(short *)(obj + X) = sVar6 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar3;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_0002232a();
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
      goto LAB_000221e2;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00021992();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_2228E();
      amazona_1_estado_15_sumindo();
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
        obj[PALETA] = 0x66;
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
    goto amazona_1_estado_16_ataque_1;
  case 0x19:
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) == ((byte)contador_de_quadros & 3)) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto amazona_1_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_0002282a;
      goto LAB_0002204c;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0002284e;
LAB_0002204c:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_0002287e;
    goto LAB_0002204c;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_0002287e;
    goto LAB_0002204c;
  case 0x1f:
  case 0x20:
amazona_1_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000228a2;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000228ea;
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
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto amazona_1_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_00021990::caseD_26;
    goto LAB_00021fa6;
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
amazona_1_golpe_1:
    obj[ESTADO] = 0x15;
    puVar11 = (undefined *)0x22760;
LAB_00021fa6:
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
amazona_1_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00021992;
      amazona_1_estado_25_pulo_contra_montado();
      if (sVar6 < 0) {
        FUN_0002232a();
        return;
      }
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar6 * 4)))();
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
    if (cVar4 == '\0') goto LAB_00022398;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $219BE */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_estado_00_parado(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  do {
    sVar5 = (short)unaff_D3;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0002232a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0002232a();
        return;
      }
      obj[0x3a] = 0;
    }
    amazona_1_estado_25_pulo_contra_montado();
    if (-1 < sVar5) {
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
      return;
    }
    bVar11 = false;
    if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) {
code_r0x0002232a:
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
        if (cVar2 == '\0') goto LAB_00022398;
        if (*(char *)(obj + 0x11) == '\x10') {
          *(undefined1 *)(obj + 0x11) = 0x11;
          *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
          goto LAB_00022398;
        }
      }
      if (*(char *)(obj + 0x11) == '\x03') {
        *(undefined1 *)((int)obj + 0x25) = 1;
      }
LAB_00022398:
      desenha_base_centro();
      return;
    }
LAB_00021a06:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    amazona_1_estado_25_pulo_contra_montado();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_00021f68;
    bVar11 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar11) goto FUN_00021992;
      sVar5 = 0;
      pbVar10 = unaff_A3;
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
LAB_00021b64:
      uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(pbVar10 + 0x30);
      if (sVar5 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar7 = sVar1 - obj[Y];
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00021b9e;
        }
        goto LAB_00021bc2;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00021bc2;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_00022682;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
      pbVar10 = (byte *)&objeto_jogador2;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      pbVar10 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        pbVar10 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00021b64;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000223d2 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar6);
      pbVar10 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000223d2 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_00021c7e();
        return;
      }
LAB_00021bc2:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_21BEC();
        if (-1 < sVar1) {
          FUN_00021c7e();
          return;
        }
      }
      else {
        sVar1 = sub_21BEC();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00021c7e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0002262e;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar5) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if (-1 < (short)obj[ESTADO]) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_000227ca;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002232a;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
      goto LAB_00021a06;
    }
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002232a;
    if (0x40 < (ushort)obj[0x33]) {
      *(undefined1 *)(obj + 0x32) = 0x1e;
      goto LAB_00021a06;
    }
    *(undefined1 *)(obj + 0x11) = 4;
    *(undefined **)(obj + Z) = &DAT_000227e2;
    *(undefined1 *)(obj + 0x12) = 7;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    obj[0x21] = 0x10;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002232a;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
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
      FUN_0002232a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0002232a();
      return;
    }
FUN_00021992:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined **)(obj + Z) = &DAT_000224ba;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
  } while( true );
}

/* $21A20 */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_estado_01_perseguindo(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  while( true ) {
    amazona_1_estado_25_pulo_contra_montado();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    bVar11 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (bVar11) {
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
        goto LAB_00021b64;
      }
FUN_00021992:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_000224ba;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002232a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002232a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_1_estado_25_pulo_contra_montado();
      if (-1 < sVar5) break;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) {
code_r0x0002232a:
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
          if (cVar2 == '\0') goto LAB_00022398;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
            goto LAB_00022398;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_00022398:
        desenha_base_centro();
        return;
      }
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_00021dc8;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_00021dc8:
        if ((*(byte *)(obj + X_BASE) & 0xc0) != 0) {
          if (0x40 < (ushort)obj[0x33]) {
            *(undefined1 *)(obj + 0x32) = 0x1e;
            goto LAB_00021a06;
          }
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000227e2;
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
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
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
              FUN_0002232a();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_000227e2;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0002232a();
              return;
            }
            goto FUN_00021992;
          }
        }
        goto code_r0x0002232a;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_000227ca;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002232a;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
LAB_00021a06:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
  return;
}

/* $21BEC */
undefined4 sub_21BEC(void)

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
      uVar1 = sub_21C36();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar1;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x00021c36;
      uVar4 = unaff_D6w | 2;
      goto LAB_00021c3a;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_00021c3a;
    if (0xf < uVar3) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_00021c4a;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00021c36:
    uVar4 = unaff_D6w | 1;
LAB_00021c3a:
    if (unaff_D2w == 0) goto LAB_00021c4a;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00021c4a:
  sVar5 = (uVar4 & 0xf) * 4;
  sVar2 = *(short *)(&DAT_000198a4 + sVar5);
  sVar5 = *(short *)(&DAT_000198a6 + sVar5);
  if ((*obj & 8) == 0) {
    sVar2 = sVar2 * 2;
    sVar5 = sVar5 * 2;
  }
  *(short *)(obj + ALVO_VEL_X) = sVar2 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar5 * 2;
  return 0;
}

/* $21C36 */
undefined4 sub_21C36(void)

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
  *(short *)(obj + ALVO_VEL_X) = sVar1 * 2;
  *(short *)(obj + ALVO_VEL_Z) = sVar3 * 2;
  return 0;
}

/* $21DB0 */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_estado_02_investida(void)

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
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  while( true ) {
    sVar6 = (short)unaff_D3;
    if (-1 < (short)obj[ESTADO]) break;
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002232a;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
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
LAB_00021ed2:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_000227e2;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_00021992;
            FUN_0002232a();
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
          FUN_0002232a();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_00021ed2;
        }
      }
      goto code_r0x0002232a;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_00021a06:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    amazona_1_estado_25_pulo_contra_montado();
    if (-1 < sVar6) {
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar6 << 2)))();
      return;
    }
    bVar11 = false;
    if (*(char *)(unaff_A4 + 1) != '\0') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar6 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
      pbVar10 = (byte *)&objeto_jogador2;
      sVar6 = -0x30;
      if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
      sVar6 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      pbVar10 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        pbVar10 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00021b64;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000223d2 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      pbVar10 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_000223d2 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_00021c7e();
        return;
      }
      goto LAB_00021bc2;
    }
    ia_montaria_livre();
    if (!bVar11) {
FUN_00021992:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_000224ba;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002232a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002232a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_1_estado_25_pulo_contra_montado();
      if (-1 < sVar6) goto LAB_00021f68;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) goto code_r0x0002232a;
      goto LAB_00021a06;
    }
    sVar6 = 0;
    pbVar10 = unaff_A3;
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
LAB_00021b64:
    uVar3 = (sVar6 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
    sVar1 = *(short *)(pbVar10 + 0x30);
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
          goto LAB_00021b9e;
        }
        goto LAB_00021bc2;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00021bc2;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_00022682;
    }
    else {
LAB_00021bc2:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_21BEC();
        if (-1 < sVar1) {
          FUN_00021c7e();
          return;
        }
      }
      else {
        sVar1 = sub_21BEC();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00021c7e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0002262e;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  }
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_00021a06;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_000227ca;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_00021a06;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_00021a06;
  }
code_r0x0002232a:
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
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $21E1A */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_estado_03_salto_da_investida(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  do {
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      if ((*(char *)((int)obj + 0x25) == '\0') && ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) {
code_r0x0002232a:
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
          if (cVar2 == '\0') goto LAB_00022398;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
            goto LAB_00022398;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_00022398:
        desenha_base_centro();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_00021a06:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        amazona_1_estado_25_pulo_contra_montado();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00021f68;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
        ia_montaria_livre();
        if (bVar11) {
          sVar5 = 0;
          pbVar10 = unaff_A3;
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
          goto LAB_00021b64;
        }
FUN_00021992:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined **)(obj + Z) = &DAT_000224ba;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0002232a();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0002232a();
            return;
          }
          obj[0x3a] = 0;
        }
        amazona_1_estado_25_pulo_contra_montado();
        if (-1 < sVar5) {
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
          return;
        }
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) goto code_r0x0002232a;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) {
LAB_00021dc8:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002232a;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_000227e2;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002232a;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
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
              FUN_0002232a();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_000227e2;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0002232a();
              return;
            }
            goto FUN_00021992;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00021a06;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_000227ca;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $21E60 */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void sub_21E60(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  *(undefined1 *)(obj + 0x11) = 5;
LAB_00021e6e:
  *(undefined **)(obj + Z) = &DAT_000227e2;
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
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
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
      FUN_0002232a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0002232a();
      return;
    }
FUN_00021992:
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined **)(obj + Z) = &DAT_000224ba;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0002232a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0002232a();
        return;
      }
      obj[0x3a] = 0;
    }
    amazona_1_estado_25_pulo_contra_montado();
    if (-1 < sVar5) {
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
      return;
    }
    bVar11 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar11)) {
LAB_00021a06:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_1_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00021992;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002232a;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          goto LAB_00021e6e;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_000227ca;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002232a;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
      goto LAB_00021a06;
    }
  }
code_r0x0002232a:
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
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $21EA2 */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_estado_04_salto_de_degrau(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
code_r0x00021ea2:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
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
      FUN_0002232a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0002232a();
      return;
    }
FUN_00021992:
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined **)(obj + Z) = &DAT_000224ba;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0002232a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0002232a();
        return;
      }
      obj[0x3a] = 0;
    }
    amazona_1_estado_25_pulo_contra_montado();
    if (-1 < sVar5) {
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
      return;
    }
    bVar11 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar11)) {
LAB_00021a06:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_1_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00021992;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002232a;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002232a;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_000227e2;
          *(undefined1 *)(obj + 0x12) = 7;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          obj[0x21] = 0x10;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto code_r0x00021ea2;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_000227ca;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002232a;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
      goto LAB_00021a06;
    }
  }
code_r0x0002232a:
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
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $21F46 */
void amazona_1_estado_25_pulo_contra_montado(void)

{
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $21F76 */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_golpe_0(void)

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
  undefined *puVar10;
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar11;
  undefined2 *obj;
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + 0x11) == '\x11') {
    *(undefined1 *)(obj + 0x11) = 0x15;
    puVar10 = (undefined *)0x22760;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_00021990::caseD_26;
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
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_1_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002232a();
        return;
      }
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00021992:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_000224ba;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002232a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002232a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_1_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_00021f68;
      bVar12 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar12)) break;
LAB_00021a06:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_1_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00021f68;
      bVar12 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar12) goto FUN_00021992;
        sVar5 = 0;
        pbVar11 = unaff_A3;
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
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar11 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar11 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar11 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
        pbVar11 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar11 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar11 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar11 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar11 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_000227ca;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00021a06;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00021a06;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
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
        FUN_0002232a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000227e2;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002232a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $21F8A */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_golpe_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + 0x11) = 0x15;
  *(undefined4 *)(obj + Z) = 0x22760;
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
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_1_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002232a();
        return;
      }
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00021992:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_000224ba;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002232a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002232a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_1_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_00021a06:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_1_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00021992;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_000227ca;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00021a06;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00021a06;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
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
        FUN_0002232a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000227e2;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002232a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $21F96 */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void sub_21F96(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + 0x11) = 0x18;
  *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
  *(undefined **)(obj + Z) = &DAT_000227c2;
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
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_1_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002232a();
        return;
      }
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00021992:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_000224ba;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002232a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002232a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_1_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_00021a06:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_1_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00021992;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_000227ca;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00021a06;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00021a06;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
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
        FUN_0002232a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000227e2;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002232a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $21FD4 */
/* WARNING: Removing unreachable block (ram,0x00021e40) */

void amazona_1_estado_16_ataque_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_1_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002232a();
        return;
      }
LAB_00021f68:
                    /* WARNING: Could not recover jumptable at 0x00021f74. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_021f76_00022496 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00021992:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_000224ba;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002232a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002232a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_1_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_00021a06:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_1_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00021f68;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00021992;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00021b64:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00021bc2;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00021b9e;
          }
          goto LAB_00021bc2;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00021bc2;
LAB_00021b9e:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00021bc2;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00021bc2;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_00022682;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00021b64;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00021b64;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00021b64;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000223d2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000223d2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00021c7e();
          return;
        }
LAB_00021bc2:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            FUN_00021c7e();
            return;
          }
        }
        else {
          sVar1 = sub_21BEC();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00021c7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002262e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021dc8;
LAB_00021de8:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_000227ca;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00021a06;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00021de8;
LAB_00021dc8:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00021a06;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_000227e2;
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
        FUN_0002232a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_000227e2;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002232a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $21FF8 */
void amazona_1_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_0002282a;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0002284e;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000228a2;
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

/* $2201E */
void amazona_1_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002284e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $22032 */
void amazona_1_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002287e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $22040 */
void amazona_1_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002287e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $22086 */
void amazona_1_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00021992();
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
    if (cVar1 == '\0') goto LAB_00022398;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $220A0 */
void amazona_1_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000228a2;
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

/* $220B2 */
void sub_220B2(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000228a2;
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

/* $2212E */
void amazona_1_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0002232a();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_0002294a;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002297a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2213C */
void amazona_1_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000228ea;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $22172 */
void amazona_1_estado_12_arremessado(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 4) {
    sVar1 = -0x30;
    uVar3 = 0xfd00;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x30;
      uVar3 = 0x300;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
    *(undefined2 *)(obj + VEL_Y) = 0xfe00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_0002232a();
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
      *(undefined **)(obj + SCRIPT) = &DAT_0002294a;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002297a;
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
    if (cVar2 == '\0') goto LAB_00022398;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $2222C */
void amazona_1_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00021992();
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
    if (cVar1 == '\0') goto LAB_00022398;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $22246 */
void sub_22246(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002297a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $22282 */
void amazona_1_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_2228E();
    amazona_1_estado_15_sumindo();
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
    if (cVar1 == '\0') goto LAB_00022398;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $2228E */
void sub_2228E(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_0002299e;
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

/* $222D4 */
void amazona_1_estado_15_sumindo(void)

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
      obj[PALETA] = 0x66;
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
    if (cVar2 == '\0') goto LAB_00022398;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00021990::caseD_26;
      goto LAB_00022398;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_00022398:
  desenha_base_centro();
  return;
}

/* $2239E */
void sub_2239E(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}

/* $229B2 */
void sub_229B2(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x65;
  sub_229E4();
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 5;
  cria_arma();
  return;
}

/* $229C8 */
void cria_objeto_229C8(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x65;
  sub_229E4();
  sub_0C174();
  cria_arma();
  return;
}

/* $229E4 */
void sub_229E4(void)

{
  int obj;
  
  *(undefined1 *)(obj + VARIANTE) = 0x12;
  *(code **)(obj + MANIPULADOR) = amazona_2;
  *(undefined **)(obj + SCRIPT) = &DAT_0002360a;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + 0x71) = 0xff;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x13;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $22A1E  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  char cVar4;
  ushort uVar5;
  uint unaff_D3;
  short sVar6;
  short sVar7;
  ushort uVar8;
  char *pcVar9;
  undefined **ppuVar10;
  undefined *puVar11;
  byte *unaff_A3;
  int iVar12;
  byte *pbVar13;
  byte *obj;
  bool bVar14;
  
  sVar6 = (short)unaff_D3;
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
    obj[PARAMETRO_DE_APARICAO] = 0;
    obj[0x75] = 0;
    (**(code **)((int)&PTR_sub_023148_0002359e + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
  }
  if ((((*obj & 8) == 0) && (obj[ESTADO] != 0xe)) &&
     ((obj[ESTADO] != 0xf &&
      ((0x14ff < *(ushort *)(obj + ALTURA_DO_CHAO) && (0x13ff < *(ushort *)(obj + Y))))))) {
    ia_perde_registro();
    sub_23396();
  }
  iVar12 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sVar6 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002347a();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002347a();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      amazona_2_estado_25_pulo_contra_montado();
      if (-1 < sVar6) goto LAB_000230b8;
      bVar14 = false;
      if ((*(char *)(iVar12 + 1) == '\0') && (ia_montaria_livre(), !bVar14)) break;
LAB_00022b58:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x20;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x20;
amazona_2_estado_01_perseguindo:
      amazona_2_estado_25_pulo_contra_montado();
      sVar6 = (short)unaff_D3;
      if (-1 < sVar6) goto LAB_000230b8;
      bVar14 = false;
      if (*(char *)(iVar12 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar14) goto code_r0x00022ae4;
        sVar6 = 0;
        pbVar13 = unaff_A3;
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
LAB_00022cb6:
        uVar5 = (sVar6 + *(short *)(pbVar13 + 0x2c)) - *(short *)(obj + X_BASE);
        sVar2 = *(short *)(pbVar13 + 0x30);
        if (sVar6 == 0) {
          obj[0xd] = obj[0xd] | 0x80;
        }
        uVar8 = sVar2 - *(short *)(obj + Z_BASE);
        if ((short)uVar8 < 0) {
          uVar8 = -uVar8;
        }
        unaff_D3 = (uint)uVar8;
        if ((2 < uVar8) || (sVar6 == 0)) goto LAB_00022d14;
        if (-1 < sVar6) {
          unaff_D3 = (uint)uVar5;
          if ((short)uVar5 < 0) {
            unaff_D3 = (uint)(ushort)-uVar5;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar5;
        if ((short)uVar5 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_00022d14;
        uVar8 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar8 << 0x10) < 0) {
          uVar8 = -uVar8;
        }
        if (0x7f < uVar8) goto LAB_00022d14;
        obj[0x3c] = 1;
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_000237d2;
      }
      else {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        bVar1 = obj[NUMERO_DO_SLOT];
        pbVar13 = (byte *)&objetos;
        sVar6 = -0x30;
        if ((bVar1 == vaga_p1_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p1_direita)) goto LAB_00022cb6;
        pbVar13 = (byte *)&objeto_jogador2;
        sVar6 = -0x30;
        if ((bVar1 == vaga_p2_esquerda) || (sVar6 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar6 = 0;
        sVar2 = 2;
        sVar7 = 6;
        pcVar9 = (char *)&vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar13 = (byte *)&objetos;
        if (*(char *)(iVar12 + 1) != '\x02') {
          sVar2 = 6;
          sVar7 = 2;
          pcVar9 = (char *)&vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar13 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar12 + sVar2)) && ((*pcVar9 == '\0' || (pcVar9[1] == '\0'))))
        goto LAB_00022cb6;
        uVar5 = *(short *)(unaff_A3 + 0x2c) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar12 + sVar7);
        pbVar13 = unaff_A3;
        if ((*(uint *)(iVar12 + sVar7) <=
             (uint)*(ushort *)
                    (&DAT_00023522 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar5 = -uVar5, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar5 < 0)))) {
          sVar2 = sub_22D3E();
          if (-1 < sVar2) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar2 = sub_22D3E();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00022dce();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar6 = -sVar6;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar10 = &PTR_DAT_0002377e;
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
      *(short *)(obj + 0x3a) = *(short *)(pbVar13 + 0x2c) + sVar2;
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
amazona_2_estado_02_investida:
      if (-1 < *(short *)(obj + ALVO_VEL_X)) {
        if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
        goto LAB_00022f18;
LAB_00022f38:
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002391a;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
amazona_2_estado_03_salto_da_investida:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_00022b58;
      }
      if (-1 < (short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)))
      goto LAB_00022f38;
LAB_00022f18:
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_00022b58;
      }
      obj[ESTADO] = 4;
      *(undefined **)(obj + SCRIPT) = &DAT_00023932;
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
amazona_2_estado_04_salto_de_degrau:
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
        FUN_0002347a();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined **)(obj + SCRIPT) = &DAT_00023932;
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
        FUN_0002347a();
        return;
      }
code_r0x00022ae4:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002360a;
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
    goto amazona_2_estado_01_perseguindo;
  case 2:
    goto amazona_2_estado_02_investida;
  case 3:
    goto amazona_2_estado_03_salto_da_investida;
  case 4:
  case 5:
    goto amazona_2_estado_04_salto_de_degrau;
  case 6:
  case 7:
  case 8:
  case 9:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00022ae4();
      return;
    }
    break;
  case 10:
  case 0xb:
    if ((obj[COLISAO] & 0x10) == 0) {
      FUN_0002347a();
      return;
    }
LAB_00023332:
    ram_ECA5 = 1;
    if (obj[ENERGIA] == 0) {
      obj[VULNERABILIDADE] = 0xff;
      obj[GOLPE_RECEBIDO] = 0;
      obj[ESTADO] = 0xe;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00023aca;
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
    *(undefined **)(obj + SCRIPT) = &DAT_00023a9a;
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
      sVar6 = -0x30;
      uVar3 = 0xfd00;
      if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
        sVar6 = 0x30;
        uVar3 = 0x300;
      }
      *(short *)(obj + X) = sVar6 + *(short *)(obj + X);
      *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
      obj[VEL_Y] = 0xfe;
      obj[0x4d] = 0;
      *(undefined2 *)(obj + VEL_X) = uVar3;
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_0002347a();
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
      goto LAB_00023332;
    }
    break;
  case 0xd:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      obj[VULNERABILIDADE] = 0;
      FUN_00022ae4();
      return;
    }
    break;
  case 0xe:
    if (obj[PASSO_DO_SCRIPT] != 0) {
      sub_233DE();
      amazona_2_estado_15_sumindo();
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
        obj[PALETA] = 0x66;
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
    goto amazona_2_estado_16_ataque_1;
  case 0x19:
  case 0x1a:
    if ((obj[FASE_DE_DECISAO] & 3) == ((byte)contador_de_quadros & 3)) {
      ia_escolhe_ataque();
      return;
    }
    return;
  case 0x1b:
    if ((1 < obj[VULNERABILIDADE]) || (obj[ENERGIA] == 0)) goto amazona_2_reacao_04;
    if (obj[VULNERABILIDADE] == 0) {
      obj[ESTADO] = 6;
      ppuVar10 = (undefined **)&DAT_0002397a;
      goto LAB_0002319c;
    }
  case 0x1c:
    obj[GOLPE_RECEBIDO] = 2;
    obj[ESTADO] = 7;
    ppuVar10 = &PTR_DAT_0002399e;
LAB_0002319c:
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = ppuVar10;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 0x1d:
    obj[ESTADO] = 8;
    ppuVar10 = (undefined **)&DAT_000239ce;
    goto LAB_0002319c;
  case 0x1e:
    obj[ESTADO] = 9;
    ppuVar10 = (undefined **)&DAT_000239ce;
    goto LAB_0002319c;
  case 0x1f:
  case 0x20:
amazona_2_reacao_04:
    obj[GOLPE_RECEBIDO] = 0xff;
    obj[ESTADO] = 10;
    obj[VULNERABILIDADE] = obj[GOLPE_RECEBIDO];
    obj[GOLPE_RECEBIDO] = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000239f2;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00023a3a;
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
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x2d:
    if (obj[ESTADO] == 0x11) goto amazona_2_golpe_1;
    obj[ESTADO] = 0x10;
    puVar11 = &switchD_00022ae2::caseD_26;
    goto LAB_000230f6;
  case 0x2e:
  case 0x2f:
  case 0x30:
  case 0x31:
  case 0x32:
  case 0x33:
amazona_2_golpe_1:
    obj[ESTADO] = 0x15;
    puVar11 = (undefined *)0x238b0;
LAB_000230f6:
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
amazona_2_estado_16_ataque_1:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00022ae4;
      amazona_2_estado_25_pulo_contra_montado();
      if (sVar6 < 0) {
        FUN_0002347a();
        return;
      }
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar6 * 4)))();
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
    if (cVar4 == '\0') goto LAB_000234e8;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $22B10 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_estado_00_parado(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  do {
    sVar5 = (short)unaff_D3;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0002347a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0002347a();
        return;
      }
      obj[0x3a] = 0;
    }
    amazona_2_estado_25_pulo_contra_montado();
    if (-1 < sVar5) {
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
      return;
    }
    bVar11 = false;
    if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) {
code_r0x0002347a:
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
        if (cVar2 == '\0') goto LAB_000234e8;
        if (*(char *)(obj + 0x11) == '\x10') {
          *(undefined1 *)(obj + 0x11) = 0x11;
          *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
          goto LAB_000234e8;
        }
      }
      if (*(char *)(obj + 0x11) == '\x03') {
        *(undefined1 *)((int)obj + 0x25) = 1;
      }
LAB_000234e8:
      desenha_base_centro();
      return;
    }
LAB_00022b58:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    amazona_2_estado_25_pulo_contra_montado();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_000230b8;
    bVar11 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar11) goto FUN_00022ae4;
      sVar5 = 0;
      pbVar10 = unaff_A3;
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
LAB_00022cb6:
      uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
      sVar1 = *(short *)(pbVar10 + 0x30);
      if (sVar5 == 0) {
        *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
      }
      uVar7 = sVar1 - obj[Y];
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00022cf0;
        }
        goto LAB_00022d14;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00022d14;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_000237d2;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
      pbVar10 = (byte *)&objeto_jogador2;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      pbVar10 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        pbVar10 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00022cb6;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00023522 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar6);
      pbVar10 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_00023522 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_00022dce();
        return;
      }
LAB_00022d14:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_22D3E();
        if (-1 < sVar1) {
          FUN_00022dce();
          return;
        }
      }
      else {
        sVar1 = sub_22D3E();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00022dce();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0002377e;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar5) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if (-1 < (short)obj[ESTADO]) {
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0002391a;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002347a;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
      goto LAB_00022b58;
    }
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002347a;
    if (0x40 < (ushort)obj[0x33]) {
      *(undefined1 *)(obj + 0x32) = 0x1e;
      goto LAB_00022b58;
    }
    *(undefined1 *)(obj + 0x11) = 4;
    *(undefined **)(obj + Z) = &DAT_00023932;
    *(undefined1 *)(obj + 0x12) = 7;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    obj[0x20] = 0;
    obj[0x21] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    obj[0x21] = 0x10;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002347a;
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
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
      FUN_0002347a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0002347a();
      return;
    }
FUN_00022ae4:
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined **)(obj + Z) = &DAT_0002360a;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
  } while( true );
}

/* $22B72 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_estado_01_perseguindo(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  while( true ) {
    amazona_2_estado_25_pulo_contra_montado();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    bVar11 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (bVar11) {
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
        goto LAB_00022cb6;
      }
FUN_00022ae4:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_0002360a;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002347a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002347a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_2_estado_25_pulo_contra_montado();
      if (-1 < sVar5) break;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) {
code_r0x0002347a:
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
          if (cVar2 == '\0') goto LAB_000234e8;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
            goto LAB_000234e8;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_000234e8:
        desenha_base_centro();
        return;
      }
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_00022f18;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_00022f18:
        if ((*(byte *)(obj + X_BASE) & 0xc0) != 0) {
          if (0x40 < (ushort)obj[0x33]) {
            *(undefined1 *)(obj + 0x32) = 0x1e;
            goto LAB_00022b58;
          }
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00023932;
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
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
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
              FUN_0002347a();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_00023932;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0002347a();
              return;
            }
            goto FUN_00022ae4;
          }
        }
        goto code_r0x0002347a;
      }
      if (*(char *)(obj + 0x1e) != '\0') {
        *(undefined1 *)(obj + 0x11) = 3;
        obj[TEMPORIZADOR] = 0xfd00;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        *(undefined **)(obj + Z) = &DAT_0002391a;
        *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
        *(undefined1 *)((int)obj + 0x25) = 0;
        if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
          if ((*(char *)((int)obj + 0x25) == '\0') &&
             ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002347a;
          obj[0x20] = 0;
          obj[ESTADO] = 0;
        }
      }
    }
LAB_00022b58:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
  return;
}

/* $22D3E */
undefined4 sub_22D3E(void)

{
  short sVar1;
  short sVar2;
  undefined4 uVar3;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar4;
  ushort unaff_D6w;
  ushort uVar5;
  short unaff_D7w;
  int obj;
  
  if (in_D1w < 0) {
    if (*(char *)(obj + ESPERA) != '\0') {
      uVar3 = sub_22D88();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar3;
    }
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto code_r0x00022d88;
      uVar5 = unaff_D6w | 2;
      goto LAB_00022d8c;
    }
    uVar5 = unaff_D6w | 2;
    uVar4 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar4 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_00022d8c;
    if (0xf < uVar4) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_00022d9c;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00022d88:
    uVar5 = unaff_D6w | 1;
LAB_00022d8c:
    if (unaff_D2w == 0) goto LAB_00022d9c;
  }
  if ((short)unaff_D2w < 0) {
    uVar5 = uVar5 | 4;
  }
  else {
    uVar5 = uVar5 | 8;
  }
LAB_00022d9c:
  sVar2 = (uVar5 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a6 + sVar2);
  *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000198a4 + sVar2) * 4;
  *(short *)(obj + ALVO_VEL_Z) = sVar1 * 4;
  return 0;
}

/* $22D88 */
undefined4 sub_22D88(void)

{
  short sVar1;
  short sVar2;
  short unaff_D2w;
  ushort unaff_D6w;
  ushort uVar3;
  int obj;
  
  uVar3 = unaff_D6w | 1;
  if (unaff_D2w != 0) {
    if (unaff_D2w < 0) {
      uVar3 = unaff_D6w | 5;
    }
    else {
      uVar3 = unaff_D6w | 9;
    }
  }
  sVar2 = (uVar3 & 0xf) * 4;
  sVar1 = *(short *)(&DAT_000198a6 + sVar2);
  *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000198a4 + sVar2) * 4;
  *(short *)(obj + ALVO_VEL_Z) = sVar1 * 4;
  return 0;
}

/* $22F00 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_estado_02_investida(void)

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
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  while( true ) {
    sVar6 = (short)unaff_D3;
    if (-1 < (short)obj[ESTADO]) break;
    if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
    if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002347a;
    if ((ushort)obj[0x33] < 0x41) {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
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
LAB_00023022:
          if ((*(byte *)(obj + X_BASE) & 0x10) != 0) {
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_00023932;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) == '\x01') goto FUN_00022ae4;
            FUN_0002347a();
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
          FUN_0002347a();
          return;
        }
        if (*(char *)(obj + 0x12) == '\x01') {
          uVar4 = 64000;
          if (*(char *)(obj + 0x11) != '\x04') {
            uVar4 = 0xf800;
          }
          obj[TEMPORIZADOR] = uVar4;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto LAB_00023022;
        }
      }
      goto code_r0x0002347a;
    }
    *(undefined1 *)(obj + 0x32) = 0x1e;
LAB_00022b58:
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    amazona_2_estado_25_pulo_contra_montado();
    if (-1 < sVar6) {
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar6 << 2)))();
      return;
    }
    bVar11 = false;
    if (*(char *)(unaff_A4 + 1) != '\0') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar6 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar6 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
      pbVar10 = (byte *)&objeto_jogador2;
      sVar6 = -0x30;
      if ((cVar2 == vaga_p2_esquerda) || (sVar6 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
      sVar6 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      pbVar10 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        pbVar10 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00022cb6;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00023522 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar5);
      pbVar10 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar5) <=
           (uint)*(ushort *)
                  (&DAT_00023522 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_00022dce();
        return;
      }
      goto LAB_00022d14;
    }
    ia_montaria_livre();
    if (!bVar11) {
FUN_00022ae4:
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_0002360a;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002347a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002347a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_2_estado_25_pulo_contra_montado();
      if (-1 < sVar6) goto LAB_000230b8;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) goto code_r0x0002347a;
      goto LAB_00022b58;
    }
    sVar6 = 0;
    pbVar10 = unaff_A3;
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
LAB_00022cb6:
    uVar3 = (sVar6 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
    sVar1 = *(short *)(pbVar10 + 0x30);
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
          goto LAB_00022cf0;
        }
        goto LAB_00022d14;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
      uVar7 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_00022d14;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar1 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar9 = &PTR_DAT_000237d2;
    }
    else {
LAB_00022d14:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_22D3E();
        if (-1 < sVar1) {
          FUN_00022dce();
          return;
        }
      }
      else {
        sVar1 = sub_22D3E();
        if (-1 < sVar1) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00022dce();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar1 = 0x20;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar9 = &PTR_DAT_0002377e;
    }
    *(undefined ***)(obj + Z) = ppuVar9;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar1 = -sVar1;
    }
    obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  }
  if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
  if (*(char *)(obj + 0x1e) == '\0') goto LAB_00022b58;
  *(undefined1 *)(obj + 0x11) = 3;
  obj[TEMPORIZADOR] = 0xfd00;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined **)(obj + Z) = &DAT_0002391a;
  *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
  *(undefined1 *)((int)obj + 0x25) = 0;
  if ((*(byte *)(obj + X_BASE) & 0x10) != 0) goto LAB_00022b58;
  if ((*(char *)((int)obj + 0x25) != '\0') || ((*(byte *)(obj + X_BASE) & 0xc0) != 0)) {
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    goto LAB_00022b58;
  }
code_r0x0002347a:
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
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $22F6A */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_estado_03_salto_da_investida(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  do {
    if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
      if ((*(char *)((int)obj + 0x25) == '\0') && ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) {
code_r0x0002347a:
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
          if (cVar2 == '\0') goto LAB_000234e8;
          if (*(char *)(obj + 0x11) == '\x10') {
            *(undefined1 *)(obj + 0x11) = 0x11;
            *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
            goto LAB_000234e8;
          }
        }
        if (*(char *)(obj + 0x11) == '\x03') {
          *(undefined1 *)((int)obj + 0x25) = 1;
        }
LAB_000234e8:
        desenha_base_centro();
        return;
      }
      obj[0x20] = 0;
      obj[ESTADO] = 0;
    }
LAB_00022b58:
    do {
      while( true ) {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
        amazona_2_estado_25_pulo_contra_montado();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000230b8;
        bVar11 = false;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
        ia_montaria_livre();
        if (bVar11) {
          sVar5 = 0;
          pbVar10 = unaff_A3;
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
          goto LAB_00022cb6;
        }
FUN_00022ae4:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + 0x11) = 0;
        *(undefined **)(obj + Z) = &DAT_0002360a;
        *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x20] = 0;
        obj[ESTADO] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        if (obj[0x3a] != 0) {
          if ((ushort)obj[0x3a] < 0x1000) {
            obj[0x3a] = obj[0x3a] + -1;
            FUN_0002347a();
            return;
          }
          if ((obj[0x3a] & 0xf) < inimigos_vivos) {
            FUN_0002347a();
            return;
          }
          obj[0x3a] = 0;
        }
        amazona_2_estado_25_pulo_contra_montado();
        if (-1 < sVar5) {
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
          return;
        }
        bVar11 = false;
        if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) goto code_r0x0002347a;
      }
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
      cVar2 = *(char *)(obj + 4);
      pbVar10 = (byte *)&objetos;
      sVar5 = -0x30;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) {
LAB_00022f18:
          if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002347a;
          if ((ushort)obj[0x33] < 0x41) {
            *(undefined1 *)(obj + 0x11) = 4;
            *(undefined **)(obj + Z) = &DAT_00023932;
            *(undefined1 *)(obj + 0x12) = 7;
            *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
            obj[0x20] = 0;
            obj[0x21] = 0;
            obj[ESTADO] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[0x25] = 0;
            obj[0x21] = 0x10;
            *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002347a;
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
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
              FUN_0002347a();
              return;
            }
            if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + 0x11) = 4;
              *(undefined **)(obj + Z) = &DAT_00023932;
              *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + 0x12) = 7;
              obj[0x20] = 0;
              obj[0x21] = 0;
              obj[ESTADO] = 0;
            }
            if (*(char *)(obj + 0x12) != '\x01') {
              FUN_0002347a();
              return;
            }
            goto FUN_00022ae4;
          }
          *(undefined1 *)(obj + 0x32) = 0x1e;
          goto LAB_00022b58;
        }
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
    } while (*(char *)(obj + 0x1e) == '\0');
    *(undefined1 *)(obj + 0x11) = 3;
    obj[TEMPORIZADOR] = 0xfd00;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    *(undefined **)(obj + Z) = &DAT_0002391a;
    *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
    *(undefined1 *)((int)obj + 0x25) = 0;
  } while( true );
}

/* $22FB0 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void sub_22FB0(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  *(undefined1 *)(obj + 0x11) = 5;
LAB_00022fbe:
  *(undefined **)(obj + Z) = &DAT_00023932;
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
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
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
      FUN_0002347a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0002347a();
      return;
    }
FUN_00022ae4:
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined **)(obj + Z) = &DAT_0002360a;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0002347a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0002347a();
        return;
      }
      obj[0x3a] = 0;
    }
    amazona_2_estado_25_pulo_contra_montado();
    if (-1 < sVar5) {
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
      return;
    }
    bVar11 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar11)) {
LAB_00022b58:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_2_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00022ae4;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002347a;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          goto LAB_00022fbe;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0002391a;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002347a;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
      goto LAB_00022b58;
    }
  }
code_r0x0002347a:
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
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $22FF2 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_estado_04_salto_de_degrau(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
code_r0x00022ff2:
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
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
      FUN_0002347a();
      return;
    }
    if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + 0x12) = 7;
      obj[0x20] = 0;
      obj[0x21] = 0;
      obj[ESTADO] = 0;
    }
    if (*(char *)(obj + 0x12) != '\x01') {
      FUN_0002347a();
      return;
    }
FUN_00022ae4:
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + 0x11) = 0;
    *(undefined **)(obj + Z) = &DAT_0002360a;
    *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x20] = 0;
    obj[ESTADO] = 0;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        FUN_0002347a();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        FUN_0002347a();
        return;
      }
      obj[0x3a] = 0;
    }
    amazona_2_estado_25_pulo_contra_montado();
    if (-1 < sVar5) {
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
      return;
    }
    bVar11 = false;
    if ((*(char *)(unaff_A4 + 1) != '\0') || (ia_montaria_livre(), bVar11)) {
LAB_00022b58:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_2_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00022ae4;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x0002347a;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
        if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) goto code_r0x0002347a;
        if ((ushort)obj[0x33] < 0x41) {
          *(undefined1 *)(obj + 0x11) = 4;
          *(undefined **)(obj + Z) = &DAT_00023932;
          *(undefined1 *)(obj + 0x12) = 7;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          obj[0x20] = 0;
          obj[0x21] = 0;
          obj[ESTADO] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[0x25] = 0;
          obj[0x21] = 0x10;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          goto code_r0x00022ff2;
        }
        *(undefined1 *)(obj + 0x32) = 0x1e;
      }
      else {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0002391a;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) goto code_r0x0002347a;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
      }
      goto LAB_00022b58;
    }
  }
code_r0x0002347a:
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
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $23096 */
void amazona_2_estado_25_pulo_contra_montado(void)

{
  int obj;
  
  if ((*(byte *)(obj + FASE_DE_DECISAO) & 3) != ((byte)contador_de_quadros & 3)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $230C6 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_golpe_0(void)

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
  undefined *puVar10;
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar11;
  undefined2 *obj;
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + 0x11) == '\x11') {
    *(undefined1 *)(obj + 0x11) = 0x15;
    puVar10 = (undefined *)0x238b0;
  }
  else {
    *(undefined1 *)(obj + 0x11) = 0x10;
    puVar10 = &switchD_00022ae2::caseD_26;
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
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_2_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002347a();
        return;
      }
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00022ae4:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_0002360a;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002347a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002347a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_2_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_000230b8;
      bVar12 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar12)) break;
LAB_00022b58:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_2_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000230b8;
      bVar12 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar12) goto FUN_00022ae4;
        sVar5 = 0;
        pbVar11 = unaff_A3;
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
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar11 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar11 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar11 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
        pbVar11 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar11 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar11 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar11 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar11 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0002391a;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00022b58;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00022b58;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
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
        FUN_0002347a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00023932;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002347a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $230DA */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_golpe_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + 0x11) = 0x15;
  *(undefined4 *)(obj + Z) = 0x238b0;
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
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_2_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002347a();
        return;
      }
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00022ae4:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_0002360a;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002347a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002347a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_2_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_00022b58:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_2_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00022ae4;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0002391a;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00022b58;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00022b58;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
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
        FUN_0002347a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00023932;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002347a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $230E6 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void sub_230E6(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + 0x11) = 0x18;
  *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) ^ 0x80;
  *(undefined **)(obj + Z) = &DAT_00023912;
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
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_2_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002347a();
        return;
      }
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00022ae4:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_0002360a;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002347a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002347a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_2_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_00022b58:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_2_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00022ae4;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0002391a;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00022b58;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00022b58;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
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
        FUN_0002347a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00023932;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002347a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $23124 */
/* WARNING: Removing unreachable block (ram,0x00022f90) */

void amazona_2_estado_16_ataque_1(void)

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
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (1 < *(byte *)(obj + 0x12))) {
    if (*(byte *)(obj + 0x12) != 2) {
      amazona_2_estado_25_pulo_contra_montado();
      if (sVar5 < 0) {
        FUN_0002347a();
        return;
      }
LAB_000230b8:
                    /* WARNING: Could not recover jumptable at 0x000230c4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0230c6_000235e6 + (int)(short)(sVar5 * 4)))();
      return;
    }
FUN_00022ae4:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_0002360a;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          FUN_0002347a();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          FUN_0002347a();
          return;
        }
        obj[0x3a] = 0;
      }
      amazona_2_estado_25_pulo_contra_montado();
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if ((*(char *)(unaff_A4 + 1) == '\0') && (ia_montaria_livre(), !bVar11)) break;
LAB_00022b58:
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      amazona_2_estado_25_pulo_contra_montado();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000230b8;
      bVar11 = false;
      if (*(char *)(unaff_A4 + 1) == '\0') {
        ia_montaria_livre();
        if (!bVar11) goto FUN_00022ae4;
        sVar5 = 0;
        pbVar10 = unaff_A3;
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
LAB_00022cb6:
        uVar3 = (sVar5 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
        sVar1 = *(short *)(pbVar10 + 0x30);
        if (sVar5 == 0) {
          *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
        }
        uVar7 = sVar1 - obj[Y];
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_00022d14;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00022cf0;
          }
          goto LAB_00022d14;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00022d14;
LAB_00022cf0:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + 0x32) != '\0')) goto LAB_00022d14;
        uVar7 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_00022d14;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar1 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar9 = &PTR_DAT_000237d2;
      }
      else {
        if (*(char *)(obj + 0x12) != '\x01') break;
        cVar2 = *(char *)(obj + 4);
        pbVar10 = (byte *)&objetos;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) goto LAB_00022cb6;
        pbVar10 = (byte *)&objeto_jogador2;
        sVar5 = -0x30;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_00022cb6;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar10 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar10 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00022cb6;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00023522 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        pbVar10 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00023522 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00022dce();
          return;
        }
LAB_00022d14:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            FUN_00022dce();
            return;
          }
        }
        else {
          sVar1 = sub_22D3E();
          if (-1 < sVar1) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00022dce();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        obj[ESTADO] = 0x300;
        ppuVar9 = &PTR_DAT_0002377e;
      }
      *(undefined ***)(obj + Z) = ppuVar9;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar1 = -sVar1;
      }
      obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar1;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if (-1 < (short)obj[ESTADO]) {
        if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f18;
LAB_00022f38:
        if (*(char *)(obj + 0x1e) != '\0') {
          *(undefined1 *)(obj + 0x11) = 3;
          obj[TEMPORIZADOR] = 0xfd00;
          *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + 0x12) = 1;
          *(undefined **)(obj + Z) = &DAT_0002391a;
          *(byte *)(obj + X_BASE) = *(byte *)(obj + X_BASE) & 0xef;
          *(undefined1 *)((int)obj + 0x25) = 0;
          if ((*(byte *)(obj + X_BASE) & 0x10) == 0) {
            if ((*(char *)((int)obj + 0x25) == '\0') &&
               ((*(byte *)(obj + X_BASE) & 0xc0) == 0)) break;
            obj[0x20] = 0;
            obj[ESTADO] = 0;
          }
        }
        goto LAB_00022b58;
      }
      if (-1 < (short)(obj[0x1d] - obj[0x16])) goto LAB_00022f38;
LAB_00022f18:
      if ((*(byte *)(obj + X_BASE) & 0xc0) == 0) break;
      if (0x40 < (ushort)obj[0x33]) {
        *(undefined1 *)(obj + 0x32) = 0x1e;
        goto LAB_00022b58;
      }
      *(undefined1 *)(obj + 0x11) = 4;
      *(undefined **)(obj + Z) = &DAT_00023932;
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
        FUN_0002347a();
        return;
      }
      if (*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + 0x11) = 4;
        *(undefined **)(obj + Z) = &DAT_00023932;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + 0x12) = 7;
        obj[0x20] = 0;
        obj[0x21] = 0;
        obj[ESTADO] = 0;
      }
      if (*(char *)(obj + 0x12) != '\x01') {
        FUN_0002347a();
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
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  if (*(char *)(obj + 0x11) != '\x17') {
    cVar2 = sub_0ADB2();
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + 0x11) == '\x10') {
      *(undefined1 *)(obj + 0x11) = 0x11;
      *(undefined **)(obj + Z) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + 0x11) == '\x03') {
    *(undefined1 *)((int)obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $23148 */
void amazona_2_reacao_00(void)

{
  undefined2 uVar1;
  undefined **ppuVar2;
  int obj;
  
  if ((*(byte *)(obj + VULNERABILIDADE) < 2) && (*(char *)(obj + ENERGIA) != '\0')) {
    if (*(char *)(obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + ESTADO) = 6;
      ppuVar2 = (undefined **)&DAT_0002397a;
    }
    else {
      *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
      *(undefined1 *)(obj + ESTADO) = 7;
      ppuVar2 = &PTR_DAT_0002399e;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000239f2;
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

/* $2316E */
void amazona_2_reacao_01(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002399e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $23182 */
void amazona_2_reacao_02(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 8;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000239ce;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $23190 */
void amazona_2_reacao_03(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 9;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_000239ce;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $231D6 */
void amazona_2_estado_06_atingido_1(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00022ae4();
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
    if (cVar1 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $231F0 */
void amazona_2_reacao_04(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 10;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000239f2;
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

/* $23202 */
void sub_23202(void)

{
  undefined2 uVar1;
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000239f2;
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

/* $2327E */
void amazona_2_estado_10_derrubado_1(void)

{
  int obj;
  
  if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
    FUN_0002347a();
    return;
  }
  ram_ECA5 = 1;
  if (*(char *)(obj + ENERGIA) != '\0') {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined **)(obj + SCRIPT) = &DAT_00023a9a;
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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00023aca;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2328C */
void amazona_2_reacao_06(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00023a3a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xd;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  return;
}

/* $232C2 */
void amazona_2_estado_12_arremessado(void)

{
  short sVar1;
  char cVar2;
  undefined2 uVar3;
  int obj;
  
  if (*(byte *)(obj + PASSO_DO_SCRIPT) == 4) {
    sVar1 = -0x30;
    uVar3 = 0xfd00;
    if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) != 0) {
      sVar1 = 0x30;
      uVar3 = 0x300;
    }
    *(short *)(obj + X) = sVar1 + *(short *)(obj + X);
    *(short *)(obj + Y) = *(short *)(obj + Y) + -0x30;
    *(undefined2 *)(obj + VEL_Y) = 0xfe00;
    *(undefined2 *)(obj + VEL_X) = uVar3;
    *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
    FUN_0002347a();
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
      *(undefined **)(obj + SCRIPT) = &DAT_00023a9a;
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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00023aca;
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
    if (cVar2 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $2337C */
void amazona_2_estado_13_levantando(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_00022ae4();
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
    if (cVar1 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $23396 */
void sub_23396(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xe;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00023aca;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $233D2 */
void amazona_2_estado_14_morrendo(void)

{
  char cVar1;
  int obj;
  
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    sub_233DE();
    amazona_2_estado_15_sumindo();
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
    if (cVar1 == '\0') goto LAB_000234e8;
    if (*(char *)(obj + ESTADO) == '\x10') {
      *(undefined1 *)(obj + ESTADO) = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (*(char *)(obj + ESTADO) == '\x03') {
    *(undefined1 *)(obj + 0x25) = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $233DE */
void sub_233DE(void)

{
  int obj;
  
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &DAT_00023aee;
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

/* $23424 */
void amazona_2_estado_15_sumindo(void)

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
      obj[PALETA] = 0x66;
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
    if (cVar2 == '\0') goto LAB_000234e8;
    if (obj[ESTADO] == 0x10) {
      obj[ESTADO] = 0x11;
      *(undefined **)(obj + SCRIPT) = &switchD_00022ae2::caseD_26;
      goto LAB_000234e8;
    }
  }
  if (obj[ESTADO] == 3) {
    obj[0x25] = 1;
  }
LAB_000234e8:
  desenha_base_centro();
  return;
}

/* $234EE */
void sub_234EE(void)

{
  int obj;
  
  if ((*(char *)(obj + ESTADO) == '\x0e') && ((*(byte *)(obj + DURACAO_DO_PASSO) & 1) != 0)) {
    oculta_sprite();
    return;
  }
  desenha_base_centro();
  return;
}
