/*
 * Golden Axe (Sega System 16B) - Troca de manipulador ao subir ou descer da montaria
 * Pseudo-C do Ghidra 12.1.3, ROM $0CBD2 a $0CCD5. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define NUMERO_DO_SLOT             0x08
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
#define PARAMETRO_DE_APARICAO      0x74
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B
#define OBJETO_ACOPLADO            0x80

/* $0CBD2 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */
/* WARNING: Removing unreachable block (ram,0x0002b732) */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void sub_0CBD2(void)

{
  byte bVar1;
  undefined2 uVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  char cVar6;
  ushort uVar7;
  uint unaff_D3;
  short sVar8;
  ushort uVar9;
  char *pcVar10;
  byte *pbVar11;
  undefined **ppuVar12;
  undefined4 *puVar13;
  int iVar14;
  undefined4 *puVar15;
  byte *obj;
  bool bVar16;
  
  sVar5 = (short)unaff_D3;
  *(undefined4 *)(obj + MANIPULADOR) =
       *(undefined4 *)(&DAT_0000ccae + (short)((obj[0xbf] & 0xf0) >> 1));
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[0xbf] & 0xf0) {
  case 0x10:
    sub_2CA38();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02cadc_0002cdba + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002c3b4;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2CC7A();
    }
LAB_0002c3b4:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002cc96();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002cc96();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_b_estado_25();
        if (-1 < sVar5) goto LAB_0002c9cc;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002c438:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_b_estado_01:
        cauda_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002c9cc;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002c3d0;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002c532:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002c586;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002c562;
            }
            goto LAB_0002c586;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002c586;
LAB_0002c562:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002c586;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002c586;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002d01a;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002c532;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002c532;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002ccf6 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002ccf6 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002c626();
            return;
          }
LAB_0002c586:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2C5AE();
            if (-1 < sVar4) {
              FUN_0002c626();
              return;
            }
          }
          else {
            sVar4 = sub_2C5AE();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002c626();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002cfd0;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_b_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002c770;
LAB_0002c790:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_b_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002c438;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002c790;
LAB_0002c770:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002c438;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
cauda_b_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002cc96();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
          FUN_0002cc96();
          return;
        }
code_r0x0002c3d0:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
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
      } while( true );
    case 1:
      goto cauda_b_estado_01;
    case 2:
      goto cauda_b_estado_02;
    case 3:
      goto cauda_b_estado_03;
    case 4:
    case 5:
      goto cauda_b_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d2ea;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_b_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002cc96();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_b_estado_13();
        return;
      }
      sub_2CA82();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002cbce:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0002cf94;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002cec4, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002d064;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002cc96();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xd1;
        obj[0x2b] = 0xfe;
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
cauda_b_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002cc96();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_0002cc96();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002c3d0();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002cbce;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002c3d0;
        cauda_b_estado_25();
        if (sVar5 < 0) {
          FUN_0002cc96();
          return;
        }
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_b_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2CA9E();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)(&DAT_0002cd06 + (short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002c3ce::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x20:
    sub_2DAF6();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02db9a_0002de80 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002d472;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2DD38();
    }
LAB_0002d472:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002dd54();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002dd54();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_c_estado_25();
        if (-1 < sVar5) goto LAB_0002da8a;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002d4f6:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_c_estado_01:
        cauda_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002da8a;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002d48e;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002d5f0:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002d644;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002d620;
            }
            goto LAB_0002d644;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002d644;
LAB_0002d620:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002d644;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002d644;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002e0e0;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002d5f0;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002d5f0;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002ddb4 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002ddb4 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002d6e4();
            return;
          }
LAB_0002d644:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2D66C();
            if (-1 < sVar4) {
              FUN_0002d6e4();
              return;
            }
          }
          else {
            sVar4 = sub_2D66C();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002d6e4();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002e096;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_c_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002d82e;
LAB_0002d84e:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_c_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002d4f6;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002d84e;
LAB_0002d82e:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002d4f6;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
cauda_c_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002dd54();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
          FUN_0002dd54();
          return;
        }
code_r0x0002d48e:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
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
      } while( true );
    case 1:
      goto cauda_c_estado_01;
    case 2:
      goto cauda_c_estado_02;
    case 3:
      goto cauda_c_estado_03;
    case 4:
    case 5:
      goto cauda_c_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e3b0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_c_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002dd54();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_c_estado_13();
        return;
      }
      sub_2DB40();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002dc8c:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0002e05a;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002df8a, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002e12a;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002dd54();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xe2;
        obj[0x2b] = 0xc4;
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
cauda_c_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002dd54();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_0002dd54();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002d48e();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002dc8c;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002d48e;
        cauda_c_estado_25();
        if (sVar5 < 0) {
          FUN_0002dd54();
          return;
        }
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_c_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2DB5C();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_01c80a_0002ddc4 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002d48c::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  }
  sub_2B982();
  monta_cavaleiro();
  restaura_posicao();
  ia_sorteia_temperamento();
  *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    if ((char)obj[VULNERABILIDADE] < '\0') {
      obj[GOLPE_RECEBIDO] = 0;
      obj[0x7a] = 0;
    }
    else {
      (**(code **)((int)&PTR_sub_02ba26_0002bd14 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
    }
  }
  if ((*obj & 8) == 0) {
    if (obj[ESTADO] == 0xc) {
      *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
    }
    if (obj[ESTADO] != 0xd) {
      if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
         (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002b2fe;
      inimigos_vivos = inimigos_vivos - 1;
      ia_perde_registro();
    }
    sub_2BBCC();
  }
LAB_0002b2fe:
  iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sVar5 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002bbe8();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002bbe8();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      cauda_a_estado_25();
      if (-1 < sVar5) goto LAB_0002b916;
      if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002b382:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x20;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x20;
cauda_a_estado_01:
      cauda_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002b916;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002b31a;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar5 = -0x30;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar13 = puVar15;
        uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) {
            unaff_D3 = (uint)(ushort)-uVar7;
            goto LAB_0002b4ac;
          }
          goto LAB_0002b4d0;
        }
        unaff_D3 = (uint)uVar7;
        if ((short)uVar7 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002b4d0;
        uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar9 << 0x10) < 0) {
          uVar9 = -uVar9;
        }
        if (0x7f < uVar9) goto LAB_0002b4d0;
        obj[0x3c] = 1;
        sVar4 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002bf74;
      }
      else {
        sVar5 = -0x30;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002b47c;
        sVar5 = 0;
        sVar4 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar4 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
        goto LAB_0002b47c;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002bc48 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_0002bc48 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002b570();
          return;
        }
LAB_0002b4d0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
          sVar4 = sub_2B4F8();
          if (-1 < sVar4) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar4 = sub_2B4F8();
          if (-1 < sVar4) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar4 = 0x20;
        sVar5 = -sVar5;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar5) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar4 = -sVar4;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
cauda_a_estado_02:
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002b6ba;
LAB_0002b6da:
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
cauda_a_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_0002b382;
      }
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002b6da;
LAB_0002b6ba:
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_0002b382;
      }
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
cauda_a_estado_04:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        uVar2 = 64000;
        if (obj[ESTADO] != 4) {
          uVar2 = 0xf800;
        }
        *(undefined2 *)(obj + VEL_Y) = uVar2;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar2 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar2 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
        FUN_0002bbe8();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
        FUN_0002bbe8();
        return;
      }
code_r0x0002b31a:
      obj[ESTADO] = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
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
    } while( true );
  case 1:
    goto cauda_a_estado_01;
  case 2:
    goto cauda_a_estado_02;
  case 3:
    goto cauda_a_estado_03;
  case 4:
  case 5:
    goto cauda_a_estado_04;
  case 6:
  case 7:
  case 8:
  case 9:
  case 10:
    if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
  case 0x20:
    if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
      obj[TEMPORIZADOR] = 6;
      obj[0x27] = 0x54;
    }
    obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
    obj[ESTADO] = 0xc;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c244;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    inimigos_vivos = inimigos_vivos - 1;
    pbVar11 = &montarias_livres;
    sVar5 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar5 = sVar5 + -1;
      if (sVar5 == -1) {
        cauda_a_estado_12();
        return;
      }
    }
    *pbVar11 = obj[NUMERO_DO_SLOT];
    pbVar11[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_0002bbe8();
        return;
      }
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
      } while (sVar5 != -1);
      cauda_a_estado_13();
      return;
    }
    sub_2B9CC();
    while( true ) {
      obj[ESTADO] = 0xd;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x80;
code_r0x0002bb16:
      uVar7 = *(ushort *)(obj + Z);
      if (-1 < (char)obj[0x5c]) {
        sub_0C0DA();
      }
      uVar3 = 8;
      uVar9 = uVar7 - *(ushort *)(obj + Z);
      if (uVar7 < *(ushort *)(obj + Z)) {
        uVar9 = -uVar9;
        uVar3 = 4;
      }
      if (uVar9 < 8) {
        uVar3 = 0;
      }
      uVar7 = uVar3 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar7 = uVar3 | 1;
      }
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar7 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar7 * 4)) * 4;
      ppuVar12 = &PTR_DAT_0002beee;
      if (((uVar7 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002be1e, (uVar7 & 8) == 0)) {
        ppuVar12 = &PTR_DAT_0002bfbe;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
      if ((uVar7 & 2) == 0) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      }
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_0002bbe8();
        return;
      }
      obj[ESTADO] = 0x18;
      obj[SCRIPT] = 0;
      obj[0x29] = 2;
      obj[0x2a] = 0xc1;
      obj[0x2b] = 0x58;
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
cauda_a_estado_24:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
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
        uVar2 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar2 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
        FUN_0002bbe8();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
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
        FUN_0002bbe8();
        return;
      }
    }
    break;
  case 0xb:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      FUN_0002b31a();
      return;
    }
    break;
  case 0xd:
    goto code_r0x0002bb16;
  case 0xe:
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  default:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
      if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002b31a;
      cauda_a_estado_25();
      if (sVar5 < 0) {
        FUN_0002bbe8();
        return;
      }
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
      return;
    }
    break;
  case 0x18:
    goto cauda_a_estado_24;
  case 0x19:
    if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
      return;
    }
    ia_escolhe_ataque();
    return;
  case 0x1a:
  case 0x1b:
  case 0x1c:
  case 0x1d:
  case 0x1e:
  case 0x1f:
    sub_2B9E8();
    bVar16 = false;
    sub_0C18E();
    if (bVar16) {
      *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
      *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
      *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
      obj[ENERGIA] = obj[0xf0];
      obj[0x7a] = obj[0x7a];
      obj[0x5b] = obj[0x5b];
      obj[VARIANTE] = obj[0xbf];
      (**(code **)((int)&PTR_sub_018ad2_0002bc58 + (int)(short)((ushort)obj[0xbf] << 2)))();
    }
    return;
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
  case 0x26:
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
  case 0x2d:
  case 0x2e:
    obj[ESTADO] = 0xf;
    *(undefined **)(obj + SCRIPT) = &switchD_0002b318::caseD_21;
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
  case 0x2f:
switchD_0003733c_caseD_a:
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
  cVar6 = sub_0ADB2();
  if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
    obj[0x25] = 1;
  }
  desenha_base_centro();
  return;
}

/* $0CBD8 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */
/* WARNING: Removing unreachable block (ram,0x00031de2) */
/* WARNING: Removing unreachable block (ram,0x000341bc) */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */
/* WARNING: Removing unreachable block (ram,0x0002b732) */
/* WARNING: Removing unreachable block (ram,0x00033144) */
/* WARNING: Removing unreachable block (ram,0x00030c52) */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void sub_0CBD8(void)

{
  byte bVar1;
  undefined2 uVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  char cVar6;
  ushort uVar7;
  uint unaff_D3;
  short sVar8;
  ushort uVar9;
  char *pcVar10;
  byte *pbVar11;
  undefined **ppuVar12;
  undefined4 *puVar13;
  int iVar14;
  undefined4 *puVar15;
  byte *obj;
  bool bVar16;
  
  sVar5 = (short)unaff_D3;
  *(undefined4 *)(obj + MANIPULADOR) =
       *(undefined4 *)(&DAT_0000cc7e + (short)((obj[0xbf] & 0xf0) >> 1));
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[0xbf] & 0xf0) {
  case 0x10:
    sub_2FDF2();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02fe96_00030174 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002f748;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_30034();
    }
LAB_0002f748:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00030050();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00030050();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        azul_b_estado_25();
        if (-1 < sVar5) goto LAB_0002fd60;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002f7cc:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
azul_b_estado_01:
        azul_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002fd60;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002f764;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x40;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0002f8c6:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002f91a;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002f8f6;
            }
            goto LAB_0002f91a;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002f91a;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002f91a;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_000303d4;
        }
        else {
          sVar5 = -0x40;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0002f8c6;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002f8c6;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000300b0 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_000300b0 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002f9ba();
            return;
          }
LAB_0002f91a:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2F942();
            if (-1 < sVar4) {
              FUN_0002f9ba();
              return;
            }
          }
          else {
            sVar4 = sub_2F942();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002f9ba();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0003038a;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
azul_b_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002fb04;
LAB_0002fb24:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
azul_b_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002f7cc;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002fb24;
LAB_0002fb04:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002f7cc;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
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
azul_b_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00030050();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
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
          FUN_00030050();
          return;
        }
code_r0x0002f764:
        obj[ESTADO] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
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
      } while( true );
    case 1:
      goto azul_b_estado_01;
    case 2:
      goto azul_b_estado_02;
    case 3:
      goto azul_b_estado_03;
    case 4:
    case 5:
      goto azul_b_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined **)(obj + SCRIPT) = &DAT_00030696;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          azul_b_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_00030050();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        azul_b_estado_13();
        return;
      }
      sub_2FE3C();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002ff88:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0003034e;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0003027e, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0003041e;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_00030050();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 3;
        obj[0x2a] = 5;
        obj[0x2b] = 0xc0;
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
azul_b_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00030050();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_00030050();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002f764();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002ff88;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    case 0x18:
      goto azul_b_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2FE58();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_02181c_000300c0 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      obj[SCRIPT] = 0;
      obj[0x29] = 3;
      obj[0x2a] = 4;
      obj[0x2b] = 0x5a;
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
    default:
      if (obj[PASSO_DO_SCRIPT] == 0) {
        if (1 < obj[DURACAO_DO_PASSO]) {
          if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002f764;
          azul_b_estado_25();
          if (sVar5 < 0) {
            FUN_00030050();
            return;
          }
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar5 * 4)))();
          return;
        }
      }
      else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
        bVar16 = false;
        sub_0C18E();
        if (bVar16) {
          inimigos_vivos = inimigos_vivos - 1;
          sub_2ECA8();
        }
        FUN_00030050();
        return;
      }
      break;
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x20:
    sub_30EC8();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_030f6c_00031252 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0003081e;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_3110A();
    }
LAB_0003081e:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00031126();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00031126();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        azul_c_estado_25();
        if (-1 < sVar5) goto LAB_00030e36;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_000308a2:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
azul_c_estado_01:
        azul_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00030e36;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0003083a;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x40;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0003099c:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_000309f0;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_000309cc;
            }
            goto LAB_000309f0;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_000309f0;
LAB_000309cc:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_000309f0;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_000309f0;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_000314b2;
        }
        else {
          sVar5 = -0x40;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0003099c;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0003099c;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00031186 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_00031186 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_00030a90();
            return;
          }
LAB_000309f0:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_30A18();
            if (-1 < sVar4) {
              FUN_00030a90();
              return;
            }
          }
          else {
            sVar4 = sub_30A18();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00030a90();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_00031468;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
azul_c_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_00030bda;
LAB_00030bfa:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
azul_c_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_000308a2;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_00030bfa;
LAB_00030bda:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_000308a2;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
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
azul_c_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00031126();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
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
          FUN_00031126();
          return;
        }
code_r0x0003083a:
        obj[ESTADO] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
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
      } while( true );
    case 1:
      goto azul_c_estado_01;
    case 2:
      goto azul_c_estado_02;
    case 3:
      goto azul_c_estado_03;
    case 4:
    case 5:
      goto azul_c_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined **)(obj + SCRIPT) = &DAT_00031774;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          azul_c_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_00031126();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        azul_c_estado_13();
        return;
      }
      sub_30F12();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0003105e:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0003142c;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0003135c, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_000314fc;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_00031126();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 3;
        obj[0x2a] = 0x16;
        obj[0x2b] = 0x9e;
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
azul_c_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00031126();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_00031126();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0003083a();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0003105e;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    case 0x18:
      goto azul_c_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_30F2E();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)(&DAT_00031196 + (short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      obj[SCRIPT] = 0;
      obj[0x29] = 3;
      obj[0x2a] = 0x15;
      obj[0x2b] = 0x38;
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
    default:
      if (obj[PASSO_DO_SCRIPT] == 0) {
        if (1 < obj[DURACAO_DO_PASSO]) {
          if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0003083a;
          azul_c_estado_25();
          if (sVar5 < 0) {
            FUN_00031126();
            return;
          }
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar5 * 4)))();
          return;
        }
      }
      else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
        bVar16 = false;
        sub_0C18E();
        if (bVar16) {
          inimigos_vivos = inimigos_vivos - 1;
          sub_2ECA8();
        }
        FUN_00031126();
        return;
      }
      break;
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x30:
    sub_3228A();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_03232e_0003261c + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_000319aa;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_324D4();
    }
LAB_000319aa:
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_000324f0();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_000324f0();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        vermelho_a_estado_25();
        if (-1 < sVar5) goto LAB_00031fc6;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_00031a2e:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
vermelho_a_estado_01:
        vermelho_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00031fc6;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x000319c6;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x40;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00031b28:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((uVar9 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar7;
              if (-1 < (short)uVar7) {
LAB_00031b58:
                if ((0xf < (ushort)unaff_D3) && (obj[ESPERA] == 0)) {
                  uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar9 << 0x10) < 0) {
                    uVar9 = -uVar9;
                  }
                  if (uVar9 < 0xa0) {
                    vermelho_a_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar7;
              if ((short)uVar7 < 0) {
                unaff_D3 = (uint)(ushort)-uVar7;
                goto LAB_00031b58;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00031b28;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_00031b28;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00032550 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_00032550 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_00031c1c();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
          sVar4 = sub_31BA4();
          if (-1 < sVar4) {
            FUN_00031c1c();
            return;
          }
        }
        else {
          sVar4 = sub_31BA4();
          if (-1 < sVar4) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00031c1c();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar4 = 0x30;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < -sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
vermelho_a_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_00031d6a;
LAB_00031d8a:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
vermelho_a_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_00031a2e;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_00031d8a;
LAB_00031d6a:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_00031a2e;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
vermelho_a_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_000324f0();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
          FUN_000324f0();
          return;
        }
code_r0x000319c6:
        obj[ESTADO] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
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
      } while( true );
    case 1:
      goto vermelho_a_estado_01;
    case 2:
      goto vermelho_a_estado_02;
    case 3:
      goto vermelho_a_estado_03;
    case 4:
    case 5:
      goto vermelho_a_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined **)(obj + SCRIPT) = &DAT_00032adc;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          vermelho_a_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_000324f0();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        vermelho_a_estado_13();
        return;
      }
      sub_322D4();
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0003241e:
        uVar7 = *(ushort *)(obj + Z);
        if (-1 < (char)obj[0x5c]) {
          sub_0C0DA();
        }
        uVar3 = 8;
        uVar9 = uVar7 - *(ushort *)(obj + Z);
        if (uVar7 < *(ushort *)(obj + Z)) {
          uVar9 = -uVar9;
          uVar3 = 4;
        }
        if (uVar9 < 8) {
          uVar3 = 0;
        }
        uVar7 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar7 = uVar3 | 1;
        }
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00032574 + (short)(uVar7 * 4)) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00032576 + (short)(uVar7 * 4)) * 4;
        ppuVar12 = &PTR_DAT_000327f6;
        if (((uVar7 & 4) == 0) && (ppuVar12 = &PTR_DAT_00032726, (uVar7 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_000328c6;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar7 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_000324f0();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 3;
        obj[0x2a] = 0x2a;
        obj[0x2b] = 6;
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
vermelho_a_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_000324f0();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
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
          FUN_000324f0();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_000319c6();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0003241e;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    case 0x18:
      goto vermelho_a_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_322F0();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_018ad2_00032560 + (int)(short)((ushort)obj[0xbf] << 2)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032918;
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
    default:
      if (obj[PASSO_DO_SCRIPT] == 0) {
        if (1 < obj[DURACAO_DO_PASSO]) {
          if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x000319c6;
          vermelho_a_estado_25();
          if (sVar5 < 0) {
            FUN_000324f0();
            return;
          }
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar5 * 4)))();
          return;
        }
      }
      else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
        bVar16 = false;
        sub_0C18E();
        if (bVar16) {
          inimigos_vivos = inimigos_vivos - 1;
          sub_3207C();
        }
        FUN_000324f0();
        return;
      }
      break;
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x40:
    sub_333BA();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_03345e_0003373c + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_00032d0c;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_335FC();
    }
LAB_00032d0c:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00033618();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00033618();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        vermelho_b_estado_25();
        if (-1 < sVar5) goto LAB_00033328;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_00032d90:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
vermelho_b_estado_01:
        vermelho_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00033328;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00032d28;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x40;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00032e8a:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((uVar9 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar7;
              if (-1 < (short)uVar7) {
LAB_00032eba:
                if ((0xf < (ushort)unaff_D3) && (obj[ESPERA] == 0)) {
                  uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar9 << 0x10) < 0) {
                    uVar9 = -uVar9;
                  }
                  if (uVar9 < 0xa0) {
                    vermelho_b_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar7;
              if ((short)uVar7 < 0) {
                unaff_D3 = (uint)(ushort)-uVar7;
                goto LAB_00032eba;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00032e8a;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_00032e8a;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00033678 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_00033678 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_00032f7e();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
          sVar4 = sub_32F06();
          if (-1 < sVar4) {
            FUN_00032f7e();
            return;
          }
        }
        else {
          sVar4 = sub_32F06();
          if (-1 < sVar4) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00032f7e();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar4 = 0x30;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < -sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
vermelho_b_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_000330cc;
LAB_000330ec:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
vermelho_b_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_00032d90;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_000330ec;
LAB_000330cc:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_00032d90;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
vermelho_b_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00033618();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
          FUN_00033618();
          return;
        }
code_r0x00032d28:
        obj[ESTADO] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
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
      } while( true );
    case 1:
      goto vermelho_b_estado_01;
    case 2:
      goto vermelho_b_estado_02;
    case 3:
      goto vermelho_b_estado_03;
    case 4:
    case 5:
      goto vermelho_b_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined **)(obj + SCRIPT) = &DAT_00033bfc;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          vermelho_b_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_00033618();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        vermelho_b_estado_13();
        return;
      }
      sub_33404();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x00033550:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00033694 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00033696 + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_00033916;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_00033846, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_000339e6;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_00033618();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 3;
        obj[0x2a] = 0x3b;
        obj[0x2b] = 0x26;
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
vermelho_b_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00033618();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_00033618();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_00032d28();
        return;
      }
      break;
    case 0xd:
      goto code_r0x00033550;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    case 0x18:
      goto vermelho_b_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_33420();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_02181c_00033688 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033a38;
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
    default:
      if (obj[PASSO_DO_SCRIPT] == 0) {
        if (1 < obj[DURACAO_DO_PASSO]) {
          if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00032d28;
          vermelho_b_estado_25();
          if (sVar5 < 0) {
            FUN_00033618();
            return;
          }
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar5 * 4)))();
          return;
        }
      }
      else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
        bVar16 = false;
        sub_0C18E();
        if (bVar16) {
          inimigos_vivos = inimigos_vivos - 1;
          sub_3207C();
        }
        FUN_00033618();
        return;
      }
      break;
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x50:
    sub_34432();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_0344d6_000347bc + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_00033d84;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_34674();
    }
LAB_00033d84:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00034690();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00034690();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        vermelho_c_estado_25();
        if (-1 < sVar5) goto LAB_000343a0;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_00033e08:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
vermelho_c_estado_01:
        vermelho_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000343a0;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00033da0;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x40;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00033f02:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((uVar9 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar7;
              if (-1 < (short)uVar7) {
LAB_00033f32:
                if ((0xf < (ushort)unaff_D3) && (obj[ESPERA] == 0)) {
                  uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar9 << 0x10) < 0) {
                    uVar9 = -uVar9;
                  }
                  if (uVar9 < 0xa0) {
                    vermelho_c_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar7;
              if ((short)uVar7 < 0) {
                unaff_D3 = (uint)(ushort)-uVar7;
                goto LAB_00033f32;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00033f02;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_00033f02;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000346f0 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_000346f0 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_00033ff6();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
          sVar4 = sub_33F7E();
          if (-1 < sVar4) {
            FUN_00033ff6();
            return;
          }
        }
        else {
          sVar4 = sub_33F7E();
          if (-1 < sVar4) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00033ff6();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar4 = 0x30;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < -sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
vermelho_c_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_00034144;
LAB_00034164:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
vermelho_c_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_00033e08;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_00034164;
LAB_00034144:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_00033e08;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
vermelho_c_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00034690();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
          FUN_00034690();
          return;
        }
code_r0x00033da0:
        obj[ESTADO] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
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
      } while( true );
    case 1:
      goto vermelho_c_estado_01;
    case 2:
      goto vermelho_c_estado_02;
    case 3:
      goto vermelho_c_estado_03;
    case 4:
    case 5:
      goto vermelho_c_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined **)(obj + SCRIPT) = &DAT_00034c7c;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          vermelho_c_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_00034690();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        vermelho_c_estado_13();
        return;
      }
      sub_3447C();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x000345c8:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00034714 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00034716 + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_00034996;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_000348c6, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_00034a66;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_00034690();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 3;
        obj[0x2a] = 0x4b;
        obj[0x2b] = 0xa6;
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
vermelho_c_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00034690();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_00034690();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_00033da0();
        return;
      }
      break;
    case 0xd:
      goto code_r0x000345c8;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    case 0x18:
      goto vermelho_c_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_34498();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_01c80a_00034700 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034ab8;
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
    default:
      if (obj[PASSO_DO_SCRIPT] == 0) {
        if (1 < obj[DURACAO_DO_PASSO]) {
          if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00033da0;
          vermelho_c_estado_25();
          if (sVar5 < 0) {
            FUN_00034690();
            return;
          }
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar5 * 4)))();
          return;
        }
      }
      else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
        bVar16 = false;
        sub_0C18E();
        if (bVar16) {
          inimigos_vivos = inimigos_vivos - 1;
          sub_3207C();
        }
        FUN_00034690();
        return;
      }
      break;
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x60:
    sub_2B982();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02ba26_0002bd14 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002b2fe;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2BBCC();
    }
LAB_0002b2fe:
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002bbe8();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002bbe8();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_a_estado_25();
        if (-1 < sVar5) goto LAB_0002b916;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002b382:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_a_estado_01:
        cauda_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002b916;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002b31a;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002b47c:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002b4d0;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002b4ac;
            }
            goto LAB_0002b4d0;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002b4d0;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002b4d0;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002bf74;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002b47c;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002b47c;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002bc48 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002bc48 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002b570();
            return;
          }
LAB_0002b4d0:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2B4F8();
            if (-1 < sVar4) {
              FUN_0002b570();
              return;
            }
          }
          else {
            sVar4 = sub_2B4F8();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002b570();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002bf2a;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_a_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002b6ba;
LAB_0002b6da:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_a_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002b382;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002b6da;
LAB_0002b6ba:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002b382;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
cauda_a_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002bbe8();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
          FUN_0002bbe8();
          return;
        }
code_r0x0002b31a:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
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
      } while( true );
    case 1:
      goto cauda_a_estado_01;
    case 2:
      goto cauda_a_estado_02;
    case 3:
      goto cauda_a_estado_03;
    case 4:
    case 5:
      goto cauda_a_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c244;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_a_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002bbe8();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_a_estado_13();
        return;
      }
      sub_2B9CC();
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002bb16:
        uVar7 = *(ushort *)(obj + Z);
        if (-1 < (char)obj[0x5c]) {
          sub_0C0DA();
        }
        uVar3 = 8;
        uVar9 = uVar7 - *(ushort *)(obj + Z);
        if (uVar7 < *(ushort *)(obj + Z)) {
          uVar9 = -uVar9;
          uVar3 = 4;
        }
        if (uVar9 < 8) {
          uVar3 = 0;
        }
        uVar7 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar7 = uVar3 | 1;
        }
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar7 * 4)) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar7 * 4)) * 4;
        ppuVar12 = &PTR_DAT_0002beee;
        if (((uVar7 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002be1e, (uVar7 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002bfbe;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar7 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002bbe8();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xc1;
        obj[0x2b] = 0x58;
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
cauda_a_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002bbe8();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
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
          FUN_0002bbe8();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002b31a();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002bb16;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002b31a;
        cauda_a_estado_25();
        if (sVar5 < 0) {
          FUN_0002bbe8();
          return;
        }
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_a_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2B9E8();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_018ad2_0002bc58 + (int)(short)((ushort)obj[0xbf] << 2)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002b318::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x70:
    sub_2CA38();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02cadc_0002cdba + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002c3b4;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2CC7A();
    }
LAB_0002c3b4:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002cc96();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002cc96();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_b_estado_25();
        if (-1 < sVar5) goto LAB_0002c9cc;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002c438:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_b_estado_01:
        cauda_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002c9cc;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002c3d0;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002c532:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002c586;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002c562;
            }
            goto LAB_0002c586;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002c586;
LAB_0002c562:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002c586;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002c586;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002d01a;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002c532;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002c532;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002ccf6 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002ccf6 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002c626();
            return;
          }
LAB_0002c586:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2C5AE();
            if (-1 < sVar4) {
              FUN_0002c626();
              return;
            }
          }
          else {
            sVar4 = sub_2C5AE();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002c626();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002cfd0;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_b_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002c770;
LAB_0002c790:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_b_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002c438;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002c790;
LAB_0002c770:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002c438;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
cauda_b_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002cc96();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
          FUN_0002cc96();
          return;
        }
code_r0x0002c3d0:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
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
      } while( true );
    case 1:
      goto cauda_b_estado_01;
    case 2:
      goto cauda_b_estado_02;
    case 3:
      goto cauda_b_estado_03;
    case 4:
    case 5:
      goto cauda_b_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d2ea;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_b_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002cc96();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_b_estado_13();
        return;
      }
      sub_2CA82();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002cbce:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0002cf94;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002cec4, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002d064;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002cc96();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xd1;
        obj[0x2b] = 0xfe;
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
cauda_b_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002cc96();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_0002cc96();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002c3d0();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002cbce;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002c3d0;
        cauda_b_estado_25();
        if (sVar5 < 0) {
          FUN_0002cc96();
          return;
        }
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_b_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2CA9E();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)(&DAT_0002cd06 + (short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002c3ce::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x80:
    sub_2DAF6();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02db9a_0002de80 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002d472;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2DD38();
    }
LAB_0002d472:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002dd54();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002dd54();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_c_estado_25();
        if (-1 < sVar5) goto LAB_0002da8a;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002d4f6:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_c_estado_01:
        cauda_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002da8a;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002d48e;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002d5f0:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002d644;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002d620;
            }
            goto LAB_0002d644;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002d644;
LAB_0002d620:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002d644;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002d644;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002e0e0;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002d5f0;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002d5f0;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002ddb4 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002ddb4 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002d6e4();
            return;
          }
LAB_0002d644:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2D66C();
            if (-1 < sVar4) {
              FUN_0002d6e4();
              return;
            }
          }
          else {
            sVar4 = sub_2D66C();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002d6e4();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002e096;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_c_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002d82e;
LAB_0002d84e:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_c_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002d4f6;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002d84e;
LAB_0002d82e:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002d4f6;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
cauda_c_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002dd54();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
          FUN_0002dd54();
          return;
        }
code_r0x0002d48e:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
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
      } while( true );
    case 1:
      goto cauda_c_estado_01;
    case 2:
      goto cauda_c_estado_02;
    case 3:
      goto cauda_c_estado_03;
    case 4:
    case 5:
      goto cauda_c_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e3b0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_c_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002dd54();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_c_estado_13();
        return;
      }
      sub_2DB40();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002dc8c:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0002e05a;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002df8a, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002e12a;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002dd54();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xe2;
        obj[0x2b] = 0xc4;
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
cauda_c_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002dd54();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_0002dd54();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002d48e();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002dc8c;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002d48e;
        cauda_c_estado_25();
        if (sVar5 < 0) {
          FUN_0002dd54();
          return;
        }
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_c_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2DB5C();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_01c80a_0002ddc4 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002d48c::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  }
  sub_2ED30();
  monta_cavaleiro();
  restaura_posicao();
  ia_sorteia_temperamento();
  *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    if ((char)obj[VULNERABILIDADE] < '\0') {
      obj[GOLPE_RECEBIDO] = 0;
      obj[0x7a] = 0;
    }
    else {
      (**(code **)((int)&PTR_sub_02edd4_0002f0c2 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
    }
  }
  if ((*obj & 8) == 0) {
    if (obj[ESTADO] == 0xc) {
      *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
    }
    if (obj[ESTADO] != 0xd) {
      if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
         (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002e5e6;
      inimigos_vivos = inimigos_vivos - 1;
      ia_perde_registro();
    }
    sub_2EF7A();
  }
LAB_0002e5e6:
  iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sVar5 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_0002ef96();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_0002ef96();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      azul_a_estado_25();
      if (-1 < sVar5) goto LAB_0002ebfe;
      if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002e66a:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x20;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x20;
azul_a_estado_01:
      azul_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002ebfe;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002e602;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar5 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0002e764:
        puVar13 = puVar15;
        uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002e7b8;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) {
            unaff_D3 = (uint)(ushort)-uVar7;
            goto LAB_0002e794;
          }
          goto LAB_0002e7b8;
        }
        unaff_D3 = (uint)uVar7;
        if ((short)uVar7 < 0) goto LAB_0002e7b8;
LAB_0002e794:
        if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002e7b8;
        uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar9 << 0x10) < 0) {
          uVar9 = -uVar9;
        }
        if (0x7f < uVar9) goto LAB_0002e7b8;
        obj[0x3c] = 1;
        sVar4 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002f322;
      }
      else {
        sVar5 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0002e764;
        sVar5 = 0;
        sVar4 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar4 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
        goto LAB_0002e764;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002eff6 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_0002eff6 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002e858();
          return;
        }
LAB_0002e7b8:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
          sVar4 = sub_2E7E0();
          if (-1 < sVar4) {
            FUN_0002e858();
            return;
          }
        }
        else {
          sVar4 = sub_2E7E0();
          if (-1 < sVar4) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002e858();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar4 = 0x20;
        sVar5 = -sVar5;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002f2d8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar5) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar4 = -sVar4;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
azul_a_estado_02:
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002e9a2;
LAB_0002e9c2:
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
azul_a_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_0002e66a;
      }
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002e9c2;
LAB_0002e9a2:
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_0002e66a;
      }
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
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
azul_a_estado_04:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        uVar2 = 64000;
        if (obj[ESTADO] != 4) {
          uVar2 = 0xf800;
        }
        *(undefined2 *)(obj + VEL_Y) = uVar2;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar2 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar2 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
        FUN_0002ef96();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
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
        FUN_0002ef96();
        return;
      }
code_r0x0002e602:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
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
    } while( true );
  case 1:
    goto azul_a_estado_01;
  case 2:
    goto azul_a_estado_02;
  case 3:
    goto azul_a_estado_03;
  case 4:
  case 5:
    goto azul_a_estado_04;
  case 6:
  case 7:
  case 8:
  case 9:
  case 10:
    if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
  case 0x20:
    if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
      obj[TEMPORIZADOR] = 6;
      obj[0x27] = 0x54;
    }
    obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
    obj[ESTADO] = 0xc;
    *(undefined **)(obj + SCRIPT) = &DAT_0002f5e4;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    inimigos_vivos = inimigos_vivos - 1;
    pbVar11 = &montarias_livres;
    sVar5 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar5 = sVar5 + -1;
      if (sVar5 == -1) {
        azul_a_estado_12();
        return;
      }
    }
    *pbVar11 = obj[NUMERO_DO_SLOT];
    pbVar11[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_0002ef96();
        return;
      }
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
      } while (sVar5 != -1);
      azul_a_estado_13();
      return;
    }
    sub_2ED7A();
    while( true ) {
      obj[ESTADO] = 0xd;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x80;
code_r0x0002eec4:
      uVar7 = *(ushort *)(obj + Z);
      if (-1 < (char)obj[0x5c]) {
        sub_0C0DA();
      }
      uVar3 = 8;
      uVar9 = uVar7 - *(ushort *)(obj + Z);
      if (uVar7 < *(ushort *)(obj + Z)) {
        uVar9 = -uVar9;
        uVar3 = 4;
      }
      if (uVar9 < 8) {
        uVar3 = 0;
      }
      uVar7 = uVar3 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar7 = uVar3 | 1;
      }
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar7 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar7 * 4)) * 4;
      ppuVar12 = &PTR_DAT_0002f29c;
      if (((uVar7 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002f1cc, (uVar7 & 8) == 0)) {
        ppuVar12 = &PTR_DAT_0002f36c;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
      if ((uVar7 & 2) == 0) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      }
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_0002ef96();
        return;
      }
      obj[ESTADO] = 0x18;
      obj[SCRIPT] = 0;
      obj[0x29] = 2;
      obj[0x2a] = 0xf5;
      obj[0x2b] = 0xe;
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
azul_a_estado_24:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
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
        uVar2 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar2 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
        FUN_0002ef96();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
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
        FUN_0002ef96();
        return;
      }
    }
    break;
  case 0xb:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      FUN_0002e602();
      return;
    }
    break;
  case 0xd:
    goto code_r0x0002eec4;
  case 0xe:
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  case 0x18:
    goto azul_a_estado_24;
  case 0x19:
    if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
      return;
    }
    ia_escolhe_ataque();
    return;
  case 0x1a:
  case 0x1b:
  case 0x1c:
  case 0x1d:
  case 0x1e:
  case 0x1f:
    sub_2ED96();
    bVar16 = false;
    sub_0C18E();
    if (bVar16) {
      *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
      *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
      *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
      obj[ENERGIA] = obj[0xf0];
      obj[0x7a] = obj[0x7a];
      obj[0x5b] = obj[0x5b];
      obj[VARIANTE] = obj[0xbf];
      (**(code **)(&DAT_0002f006 + (short)((ushort)obj[0xbf] << 2)))();
    }
    return;
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
  case 0x26:
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
  case 0x2d:
  case 0x2e:
    obj[ESTADO] = 0xf;
    obj[SCRIPT] = 0;
    obj[0x29] = 2;
    obj[0x2a] = 0xf3;
    obj[0x2b] = 0xa8;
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
  default:
    if (obj[PASSO_DO_SCRIPT] == 0) {
      if (1 < obj[DURACAO_DO_PASSO]) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002e602;
        azul_a_estado_25();
        if (sVar5 < 0) {
          FUN_0002ef96();
          return;
        }
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar5 * 4)))();
        return;
      }
    }
    else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        inimigos_vivos = inimigos_vivos - 1;
        sub_2ECA8();
      }
      FUN_0002ef96();
      return;
    }
    break;
  case 0x2f:
switchD_0003733c_caseD_a:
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
  cVar6 = sub_0ADB2();
  if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
    obj[0x25] = 1;
  }
  desenha_base_centro();
  return;
}

/* $0CBDE */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00033144) */
/* WARNING: Removing unreachable block (ram,0x0002b732) */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */
/* WARNING: Removing unreachable block (ram,0x000341bc) */
/* WARNING: Removing unreachable block (ram,0x00031de2) */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void sub_0CBDE(void)

{
  byte bVar1;
  undefined2 uVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  char cVar6;
  ushort uVar7;
  uint unaff_D3;
  short sVar8;
  ushort uVar9;
  char *pcVar10;
  byte *pbVar11;
  undefined **ppuVar12;
  undefined4 *puVar13;
  int iVar14;
  undefined4 *puVar15;
  byte *obj;
  bool bVar16;
  
  sVar5 = (short)unaff_D3;
  *(undefined4 *)(obj + MANIPULADOR) =
       *(undefined4 *)((int)&PTR_sub_0318da_0000cc96 + (int)(short)((obj[0xbf] & 0xf0) >> 1));
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[0xbf] & 0xf0) {
  case 0x10:
    sub_333BA();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_03345e_0003373c + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_00032d0c;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_335FC();
    }
LAB_00032d0c:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00033618();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00033618();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        vermelho_b_estado_25();
        if (-1 < sVar5) goto LAB_00033328;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_00032d90:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
vermelho_b_estado_01:
        vermelho_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00033328;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00032d28;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x40;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00032e8a:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((uVar9 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar7;
              if (-1 < (short)uVar7) {
LAB_00032eba:
                if ((0xf < (ushort)unaff_D3) && (obj[ESPERA] == 0)) {
                  uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar9 << 0x10) < 0) {
                    uVar9 = -uVar9;
                  }
                  if (uVar9 < 0xa0) {
                    vermelho_b_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar7;
              if ((short)uVar7 < 0) {
                unaff_D3 = (uint)(ushort)-uVar7;
                goto LAB_00032eba;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00032e8a;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_00032e8a;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00033678 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_00033678 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_00032f7e();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
          sVar4 = sub_32F06();
          if (-1 < sVar4) {
            FUN_00032f7e();
            return;
          }
        }
        else {
          sVar4 = sub_32F06();
          if (-1 < sVar4) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00032f7e();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar4 = 0x30;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < -sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
vermelho_b_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_000330cc;
LAB_000330ec:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
vermelho_b_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_00032d90;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_000330ec;
LAB_000330cc:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_00032d90;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
vermelho_b_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00033618();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
          FUN_00033618();
          return;
        }
code_r0x00032d28:
        obj[ESTADO] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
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
      } while( true );
    case 1:
      goto vermelho_b_estado_01;
    case 2:
      goto vermelho_b_estado_02;
    case 3:
      goto vermelho_b_estado_03;
    case 4:
    case 5:
      goto vermelho_b_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined **)(obj + SCRIPT) = &DAT_00033bfc;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          vermelho_b_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_00033618();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        vermelho_b_estado_13();
        return;
      }
      sub_33404();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x00033550:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00033694 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00033696 + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_00033916;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_00033846, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_000339e6;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_00033618();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 3;
        obj[0x2a] = 0x3b;
        obj[0x2b] = 0x26;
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
vermelho_b_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00033618();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_00033618();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_00032d28();
        return;
      }
      break;
    case 0xd:
      goto code_r0x00033550;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    case 0x18:
      goto vermelho_b_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_33420();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_02181c_00033688 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033a38;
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
    default:
      if (obj[PASSO_DO_SCRIPT] == 0) {
        if (1 < obj[DURACAO_DO_PASSO]) {
          if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00032d28;
          vermelho_b_estado_25();
          if (sVar5 < 0) {
            FUN_00033618();
            return;
          }
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar5 * 4)))();
          return;
        }
      }
      else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
        bVar16 = false;
        sub_0C18E();
        if (bVar16) {
          inimigos_vivos = inimigos_vivos - 1;
          sub_3207C();
        }
        FUN_00033618();
        return;
      }
      break;
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x20:
    sub_34432();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_0344d6_000347bc + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_00033d84;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_34674();
    }
LAB_00033d84:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_00034690();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_00034690();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        vermelho_c_estado_25();
        if (-1 < sVar5) goto LAB_000343a0;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_00033e08:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
vermelho_c_estado_01:
        vermelho_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000343a0;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00033da0;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x40;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00033f02:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((uVar9 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar7;
              if (-1 < (short)uVar7) {
LAB_00033f32:
                if ((0xf < (ushort)unaff_D3) && (obj[ESPERA] == 0)) {
                  uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar9 << 0x10) < 0) {
                    uVar9 = -uVar9;
                  }
                  if (uVar9 < 0xa0) {
                    vermelho_c_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar7;
              if ((short)uVar7 < 0) {
                unaff_D3 = (uint)(ushort)-uVar7;
                goto LAB_00033f32;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00033f02;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_00033f02;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000346f0 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_000346f0 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_00033ff6();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
          sVar4 = sub_33F7E();
          if (-1 < sVar4) {
            FUN_00033ff6();
            return;
          }
        }
        else {
          sVar4 = sub_33F7E();
          if (-1 < sVar4) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00033ff6();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar4 = 0x30;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < -sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
vermelho_c_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_00034144;
LAB_00034164:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
vermelho_c_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_00033e08;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_00034164;
LAB_00034144:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_00033e08;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
vermelho_c_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00034690();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
          FUN_00034690();
          return;
        }
code_r0x00033da0:
        obj[ESTADO] = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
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
      } while( true );
    case 1:
      goto vermelho_c_estado_01;
    case 2:
      goto vermelho_c_estado_02;
    case 3:
      goto vermelho_c_estado_03;
    case 4:
    case 5:
      goto vermelho_c_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined **)(obj + SCRIPT) = &DAT_00034c7c;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          vermelho_c_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_00034690();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        vermelho_c_estado_13();
        return;
      }
      sub_3447C();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x000345c8:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00034714 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00034716 + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_00034996;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_000348c6, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_00034a66;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_00034690();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 3;
        obj[0x2a] = 0x4b;
        obj[0x2b] = 0xa6;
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
vermelho_c_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_00034690();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_00034690();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_00033da0();
        return;
      }
      break;
    case 0xd:
      goto code_r0x000345c8;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    case 0x18:
      goto vermelho_c_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_34498();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_01c80a_00034700 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034ab8;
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
    default:
      if (obj[PASSO_DO_SCRIPT] == 0) {
        if (1 < obj[DURACAO_DO_PASSO]) {
          if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x00033da0;
          vermelho_c_estado_25();
          if (sVar5 < 0) {
            FUN_00034690();
            return;
          }
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar5 * 4)))();
          return;
        }
      }
      else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
        bVar16 = false;
        sub_0C18E();
        if (bVar16) {
          inimigos_vivos = inimigos_vivos - 1;
          sub_3207C();
        }
        FUN_00034690();
        return;
      }
      break;
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x30:
    sub_2B982();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02ba26_0002bd14 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002b2fe;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2BBCC();
    }
LAB_0002b2fe:
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002bbe8();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002bbe8();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_a_estado_25();
        if (-1 < sVar5) goto LAB_0002b916;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002b382:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_a_estado_01:
        cauda_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002b916;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002b31a;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002b47c:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002b4d0;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002b4ac;
            }
            goto LAB_0002b4d0;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002b4d0;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002b4d0;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002bf74;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002b47c;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002b47c;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002bc48 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002bc48 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002b570();
            return;
          }
LAB_0002b4d0:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2B4F8();
            if (-1 < sVar4) {
              FUN_0002b570();
              return;
            }
          }
          else {
            sVar4 = sub_2B4F8();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002b570();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002bf2a;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_a_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002b6ba;
LAB_0002b6da:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_a_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002b382;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002b6da;
LAB_0002b6ba:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002b382;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
cauda_a_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002bbe8();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
          FUN_0002bbe8();
          return;
        }
code_r0x0002b31a:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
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
      } while( true );
    case 1:
      goto cauda_a_estado_01;
    case 2:
      goto cauda_a_estado_02;
    case 3:
      goto cauda_a_estado_03;
    case 4:
    case 5:
      goto cauda_a_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c244;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_a_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002bbe8();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_a_estado_13();
        return;
      }
      sub_2B9CC();
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002bb16:
        uVar7 = *(ushort *)(obj + Z);
        if (-1 < (char)obj[0x5c]) {
          sub_0C0DA();
        }
        uVar3 = 8;
        uVar9 = uVar7 - *(ushort *)(obj + Z);
        if (uVar7 < *(ushort *)(obj + Z)) {
          uVar9 = -uVar9;
          uVar3 = 4;
        }
        if (uVar9 < 8) {
          uVar3 = 0;
        }
        uVar7 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar7 = uVar3 | 1;
        }
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar7 * 4)) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar7 * 4)) * 4;
        ppuVar12 = &PTR_DAT_0002beee;
        if (((uVar7 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002be1e, (uVar7 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002bfbe;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar7 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002bbe8();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xc1;
        obj[0x2b] = 0x58;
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
cauda_a_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002bbe8();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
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
          FUN_0002bbe8();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002b31a();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002bb16;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002b31a;
        cauda_a_estado_25();
        if (sVar5 < 0) {
          FUN_0002bbe8();
          return;
        }
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_a_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2B9E8();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_018ad2_0002bc58 + (int)(short)((ushort)obj[0xbf] << 2)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002b318::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x40:
    sub_2CA38();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02cadc_0002cdba + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002c3b4;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2CC7A();
    }
LAB_0002c3b4:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002cc96();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002cc96();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_b_estado_25();
        if (-1 < sVar5) goto LAB_0002c9cc;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002c438:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_b_estado_01:
        cauda_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002c9cc;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002c3d0;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002c532:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002c586;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002c562;
            }
            goto LAB_0002c586;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002c586;
LAB_0002c562:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002c586;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002c586;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002d01a;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002c532;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002c532;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002ccf6 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002ccf6 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002c626();
            return;
          }
LAB_0002c586:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2C5AE();
            if (-1 < sVar4) {
              FUN_0002c626();
              return;
            }
          }
          else {
            sVar4 = sub_2C5AE();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002c626();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002cfd0;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_b_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002c770;
LAB_0002c790:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_b_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002c438;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002c790;
LAB_0002c770:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002c438;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
cauda_b_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002cc96();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
          FUN_0002cc96();
          return;
        }
code_r0x0002c3d0:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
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
      } while( true );
    case 1:
      goto cauda_b_estado_01;
    case 2:
      goto cauda_b_estado_02;
    case 3:
      goto cauda_b_estado_03;
    case 4:
    case 5:
      goto cauda_b_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d2ea;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_b_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002cc96();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_b_estado_13();
        return;
      }
      sub_2CA82();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002cbce:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0002cf94;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002cec4, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002d064;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002cc96();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xd1;
        obj[0x2b] = 0xfe;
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
cauda_b_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002cc96();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_0002cc96();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002c3d0();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002cbce;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002c3d0;
        cauda_b_estado_25();
        if (sVar5 < 0) {
          FUN_0002cc96();
          return;
        }
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_b_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2CA9E();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)(&DAT_0002cd06 + (short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002c3ce::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  case 0x50:
    sub_2DAF6();
    monta_cavaleiro();
    restaura_posicao();
    ia_sorteia_temperamento();
    *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
    obj[0xd] = obj[0xd] & 0x7f;
    if (obj[GOLPE_RECEBIDO] != 0) {
      if ((char)obj[VULNERABILIDADE] < '\0') {
        obj[GOLPE_RECEBIDO] = 0;
        obj[0x7a] = 0;
      }
      else {
        (**(code **)((int)&PTR_sub_02db9a_0002de80 + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
      }
    }
    if ((*obj & 8) == 0) {
      if (obj[ESTADO] == 0xc) {
        *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
      }
      if (obj[ESTADO] != 0xd) {
        if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
           (*(ushort *)(obj + Y) < 0x1400)) goto LAB_0002d472;
        inimigos_vivos = inimigos_vivos - 1;
        ia_perde_registro();
      }
      sub_2DD38();
    }
LAB_0002d472:
    uVar7 = 0;
    uVar9 = 0;
    iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
    switch(obj[ESTADO]) {
    case 0:
      do {
        sVar5 = (short)unaff_D3;
        if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
          if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
            *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
            FUN_0002dd54();
            return;
          }
          if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
            FUN_0002dd54();
            return;
          }
          obj[PARAMETRO_DE_APARICAO] = 0;
          obj[0x75] = 0;
        }
        cauda_c_estado_25();
        if (-1 < sVar5) goto LAB_0002da8a;
        if (*(char *)(iVar14 + 1) == '\0') break;
LAB_0002d4f6:
        obj[ESTADO] = 1;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x20;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x20;
cauda_c_estado_01:
        cauda_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002da8a;
        if (obj[DURACAO_DO_PASSO] != 1) break;
        if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002d48e;
        bVar1 = obj[NUMERO_DO_SLOT];
        sVar5 = -0x30;
        puVar15 = (undefined4 *)0xffffc000;
        if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002d5f0:
          puVar13 = puVar15;
          uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
          uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar9 < 0) {
            uVar9 = -uVar9;
          }
          unaff_D3 = (uint)uVar9;
          if ((2 < uVar9) || (sVar5 == 0)) goto LAB_0002d644;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_0002d620;
            }
            goto LAB_0002d644;
          }
          unaff_D3 = (uint)uVar7;
          if ((short)uVar7 < 0) goto LAB_0002d644;
LAB_0002d620:
          if (((ushort)unaff_D3 < 0x50) || (obj[ESPERA] != 0)) goto LAB_0002d644;
          uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar9 << 0x10) < 0) {
            uVar9 = -uVar9;
          }
          if (0x7f < uVar9) goto LAB_0002d644;
          obj[0x3c] = 1;
          sVar4 = -0x60;
          obj[ALVO_VEL_X] = 4;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002e0e0;
        }
        else {
          sVar5 = -0x30;
          puVar15 = &objeto_jogador2;
          if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002d5f0;
          sVar5 = 0;
          sVar4 = 2;
          sVar8 = 6;
          pcVar10 = (char *)&vaga_p1_esquerda;
          puVar13 = &objeto_jogador2;
          puVar15 = (undefined4 *)0xffffc000;
          if (*(char *)(iVar14 + 1) != '\x02') {
            sVar4 = 6;
            sVar8 = 2;
            pcVar10 = (char *)&vaga_p2_esquerda;
            puVar13 = (undefined4 *)0xffffc000;
            puVar15 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
          goto LAB_0002d5f0;
          uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002ddb4 +
                            (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                     *(uint *)(iVar14 + sVar8);
          if ((*(uint *)(iVar14 + sVar8) <=
               (uint)*(ushort *)
                      (&DAT_0002ddb4 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe))
              ) && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
            obj[ALVO_VEL_Z] = 0;
            obj[0x4b] = 0;
            FUN_0002d6e4();
            return;
          }
LAB_0002d644:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
            sVar4 = sub_2D66C();
            if (-1 < sVar4) {
              FUN_0002d6e4();
              return;
            }
          }
          else {
            sVar4 = sub_2D66C();
            if (-1 < sVar4) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002d6e4();
              return;
            }
          }
          obj[0x3c] = 0;
          sVar4 = 0x20;
          sVar5 = -sVar5;
          obj[ALVO_VEL_X] = 3;
          obj[0x45] = 0;
          ppuVar12 = &PTR_DAT_0002e096;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        if (-1 < sVar5) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar4 = -sVar4;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
        obj[ESTADO] = 2;
        obj[VEL_Z] = 0;
        obj[0x47] = 0;
        obj[ALVO_VEL_Z] = 0;
        obj[0x4b] = 0;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
cauda_c_estado_02:
        if (*(short *)(obj + ALVO_VEL_X) < 0) {
          if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
          goto LAB_0002d82e;
LAB_0002d84e:
          if (obj[0x3c] != 0) {
            obj[ESTADO] = 3;
            obj[VEL_Y] = 0xfd;
            obj[0x4d] = 0;
            obj[PASSO_DO_SCRIPT] = 0;
            obj[DURACAO_DO_PASSO] = 1;
            *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
            obj[COLISAO] = obj[COLISAO] & 0xef;
            obj[0x25] = 0;
cauda_c_estado_03:
            if ((obj[COLISAO] & 0x10) == 0) {
              if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
              obj[VEL_X] = 0;
              obj[0x41] = 0;
              obj[ALVO_VEL_X] = 0;
              obj[0x45] = 0;
            }
          }
          goto LAB_0002d4f6;
        }
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_0002d84e;
LAB_0002d82e:
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          obj[ESPERA] = 0x1e;
          goto LAB_0002d4f6;
        }
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
cauda_c_estado_04:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
          uVar2 = 64000;
          if (obj[ESTADO] != 4) {
            uVar2 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar2;
          obj[COLISAO] = obj[COLISAO] & 0xef;
        }
        if ((obj[COLISAO] & 0x10) == 0) {
          obj[DURACAO_DO_PASSO] = 0xff;
          obj[PASSO_DO_SCRIPT] = 2;
          if (-1 < (char)obj[VEL_Y]) {
            obj[PASSO_DO_SCRIPT] = 3;
          }
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002dd54();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[ESTADO] = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
          FUN_0002dd54();
          return;
        }
code_r0x0002d48e:
        obj[ESTADO] = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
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
      } while( true );
    case 1:
      goto cauda_c_estado_01;
    case 2:
      goto cauda_c_estado_02;
    case 3:
      goto cauda_c_estado_03;
    case 4:
    case 5:
      goto cauda_c_estado_04;
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
      if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
    case 0x20:
      if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
        obj[TEMPORIZADOR] = 6;
        obj[0x27] = 0x54;
      }
      obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
      obj[ESTADO] = 0xc;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e3b0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      inimigos_vivos = inimigos_vivos - 1;
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      while (*pbVar11 != 0) {
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
        if (sVar5 == -1) {
          cauda_c_estado_12();
          return;
        }
      }
      *pbVar11 = obj[NUMERO_DO_SLOT];
      pbVar11[1] = 0;
    case 0xc:
      if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
        bVar16 = false;
        sub_0C9BC();
        if (!bVar16) {
          FUN_0002dd54();
          return;
        }
        pbVar11 = &montarias_livres;
        sVar5 = 0xf;
        do {
          if (obj[NUMERO_DO_SLOT] == *pbVar11) {
            pbVar11[0] = 0;
            pbVar11[1] = 0;
            return;
          }
          pbVar11 = pbVar11 + 2;
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
        cauda_c_estado_13();
        return;
      }
      sub_2DB40();
      uVar9 = uVar7;
      while( true ) {
        obj[ESTADO] = 0xd;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[DURACAO_DO_PASSO] = 1;
        obj[ACEL_X] = 0;
        obj[0x43] = 0x80;
        obj[ACEL_Z] = 0;
        obj[0x49] = 0x80;
code_r0x0002dc8c:
        sub_0C0DA();
        uVar3 = 8;
        uVar7 = uVar9 - *(ushort *)(obj + Z);
        if (uVar9 < *(ushort *)(obj + Z)) {
          uVar7 = -uVar7;
          uVar3 = 4;
        }
        if (uVar7 < 8) {
          uVar3 = 0;
        }
        uVar9 = uVar3 | 2;
        if ((camera_x < 0x1200) ||
           ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))
            ))) {
          uVar9 = uVar3 | 1;
        }
        uVar7 = uVar9 * 4;
        *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)uVar7) * 4;
        *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)uVar7) * 4;
        ppuVar12 = &PTR_DAT_0002e05a;
        if (((uVar9 & 4) == 0) && (ppuVar12 = &PTR_DAT_0002df8a, (uVar9 & 8) == 0)) {
          ppuVar12 = &PTR_DAT_0002e12a;
        }
        *(undefined ***)(obj + SCRIPT) = ppuVar12;
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        if ((uVar9 & 2) == 0) {
          obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
        }
        if ((obj[COLISAO] & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          FUN_0002dd54();
          return;
        }
        obj[ESTADO] = 0x18;
        obj[SCRIPT] = 0;
        obj[0x29] = 2;
        obj[0x2a] = 0xe2;
        obj[0x2b] = 0xc4;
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
cauda_c_estado_24:
        if (obj[PASSO_DO_SCRIPT] == 0) break;
        if (obj[PASSO_DO_SCRIPT] == 1) {
          if (obj[DURACAO_DO_PASSO] != 1) break;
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
          uVar2 = 0xff00;
          if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
            uVar2 = 0x100;
          }
          *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
          FUN_0002dd54();
          return;
        }
        if (obj[PASSO_DO_SCRIPT] != 4) {
          obj[PASSO_DO_SCRIPT] = 4;
          obj[DURACAO_DO_PASSO] = 7;
          obj[VEL_X] = 0;
          obj[0x41] = 0;
          obj[ACEL_X] = 0;
          obj[0x43] = 0;
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
        }
        uVar9 = uVar7;
        if (obj[DURACAO_DO_PASSO] != 1) {
          FUN_0002dd54();
          return;
        }
      }
      break;
    case 0xb:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
        FUN_0002d48e();
        return;
      }
      break;
    case 0xd:
      goto code_r0x0002dc8c;
    case 0xe:
      obj[VULNERABILIDADE] = 0;
      obj[FLAGS] = 0;
      obj[1] = 0;
      libera_paleta();
      oculta_sprite();
      return;
    default:
      if ((obj[PASSO_DO_SCRIPT] == 0) && (1 < obj[DURACAO_DO_PASSO])) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x0002d48e;
        cauda_c_estado_25();
        if (sVar5 < 0) {
          FUN_0002dd54();
          return;
        }
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
        return;
      }
      break;
    case 0x18:
      goto cauda_c_estado_24;
    case 0x19:
      if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
        return;
      }
      ia_escolhe_ataque();
      return;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
    case 0x1f:
      sub_2DB5C();
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
        *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
        *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
        obj[ENERGIA] = obj[0xf0];
        obj[0x7a] = obj[0x7a];
        obj[0x5b] = obj[0x5b];
        obj[VARIANTE] = obj[0xbf];
        (**(code **)((int)&PTR_sub_01c80a_0002ddc4 + (int)(short)((obj[0xbf] & 0xf) * 4)))();
      }
      return;
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0x28:
    case 0x29:
    case 0x2a:
    case 0x2b:
    case 0x2c:
    case 0x2d:
    case 0x2e:
      obj[ESTADO] = 0xf;
      *(undefined **)(obj + SCRIPT) = &switchD_0002d48c::caseD_21;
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
    case 0x2f:
      goto switchD_0003733c_caseD_a;
    }
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar6 = sub_0ADB2();
    if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
      obj[0x25] = 1;
    }
    desenha_base_centro();
    return;
  }
  sub_3228A();
  monta_cavaleiro();
  restaura_posicao();
  ia_sorteia_temperamento();
  *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 1;
  obj[0xd] = obj[0xd] & 0x7f;
  if (obj[GOLPE_RECEBIDO] != 0) {
    if ((char)obj[VULNERABILIDADE] < '\0') {
      obj[GOLPE_RECEBIDO] = 0;
      obj[0x7a] = 0;
    }
    else {
      (**(code **)((int)&PTR_sub_03232e_0003261c + (int)(short)((obj[GOLPE_RECEBIDO] - 1) * 4)))();
    }
  }
  if ((*obj & 8) == 0) {
    if (obj[ESTADO] == 0xc) {
      *(short *)(obj + TEMPORIZADOR) = *(short *)(obj + TEMPORIZADOR) + 8;
    }
    if (obj[ESTADO] != 0xd) {
      if (((obj[ESTADO] == 0xe) || (*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500)) ||
         (*(ushort *)(obj + Y) < 0x1400)) goto LAB_000319aa;
      inimigos_vivos = inimigos_vivos - 1;
      ia_perde_registro();
    }
    sub_324D4();
  }
LAB_000319aa:
  iVar14 = (int)*(short *)(obj + REGISTRO_DE_IA);
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(obj[ESTADO]) {
  case 0:
    do {
      sVar5 = (short)unaff_D3;
      if (*(short *)(obj + PARAMETRO_DE_APARICAO) != 0) {
        if (*(ushort *)(obj + PARAMETRO_DE_APARICAO) < 0x1000) {
          *(short *)(obj + PARAMETRO_DE_APARICAO) = *(short *)(obj + PARAMETRO_DE_APARICAO) + -1;
          FUN_000324f0();
          return;
        }
        if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
          FUN_000324f0();
          return;
        }
        obj[PARAMETRO_DE_APARICAO] = 0;
        obj[0x75] = 0;
      }
      vermelho_a_estado_25();
      if (-1 < sVar5) goto LAB_00031fc6;
      if (*(char *)(iVar14 + 1) == '\0') break;
LAB_00031a2e:
      obj[ESTADO] = 1;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x20;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x20;
vermelho_a_estado_01:
      vermelho_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00031fc6;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x000319c6;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar5 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00031b28:
        puVar13 = puVar15;
        uVar7 = (sVar5 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((uVar9 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar7;
            if (-1 < (short)uVar7) {
LAB_00031b58:
              if ((0xf < (ushort)unaff_D3) && (obj[ESPERA] == 0)) {
                uVar9 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar9 << 0x10) < 0) {
                  uVar9 = -uVar9;
                }
                if (uVar9 < 0xa0) {
                  vermelho_a_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar7;
            if ((short)uVar7 < 0) {
              unaff_D3 = (uint)(ushort)-uVar7;
              goto LAB_00031b58;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar5 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00031b28;
        sVar5 = 0;
        sVar4 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar4 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar4)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
        goto LAB_00031b28;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00032550 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_00032550 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00031c1c();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar7 < 0)))) {
        sVar4 = sub_31BA4();
        if (-1 < sVar4) {
          FUN_00031c1c();
          return;
        }
      }
      else {
        sVar4 = sub_31BA4();
        if (-1 < sVar4) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00031c1c();
          return;
        }
      }
      obj[0x3c] = 0;
      sVar4 = 0x30;
      obj[ALVO_VEL_X] = 3;
      obj[0x45] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < -sVar5) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar4 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar4;
      obj[ESTADO] = 2;
      obj[VEL_Z] = 0;
      obj[0x47] = 0;
      obj[ALVO_VEL_Z] = 0;
      obj[0x4b] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
vermelho_a_estado_02:
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0)
        goto LAB_00031d6a;
LAB_00031d8a:
        if (obj[0x3c] != 0) {
          obj[ESTADO] = 3;
          obj[VEL_Y] = 0xfd;
          obj[0x4d] = 0;
          obj[PASSO_DO_SCRIPT] = 0;
          obj[DURACAO_DO_PASSO] = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
          obj[COLISAO] = obj[COLISAO] & 0xef;
          obj[0x25] = 0;
vermelho_a_estado_03:
          if ((obj[COLISAO] & 0x10) == 0) {
            if ((obj[0x25] == 0) && ((obj[COLISAO] & 0xc0) == 0)) break;
            obj[VEL_X] = 0;
            obj[0x41] = 0;
            obj[ALVO_VEL_X] = 0;
            obj[0x45] = 0;
          }
        }
        goto LAB_00031a2e;
      }
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_00031d8a;
LAB_00031d6a:
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        obj[ESPERA] = 0x1e;
        goto LAB_00031a2e;
      }
      obj[ESTADO] = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
vermelho_a_estado_04:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
        uVar2 = 64000;
        if (obj[ESTADO] != 4) {
          uVar2 = 0xf800;
        }
        *(undefined2 *)(obj + VEL_Y) = uVar2;
        obj[COLISAO] = obj[COLISAO] & 0xef;
      }
      if ((obj[COLISAO] & 0x10) == 0) {
        obj[DURACAO_DO_PASSO] = 0xff;
        obj[PASSO_DO_SCRIPT] = 2;
        if (-1 < (char)obj[VEL_Y]) {
          obj[PASSO_DO_SCRIPT] = 3;
        }
        uVar2 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar2 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
        FUN_000324f0();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
        obj[ESTADO] = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
        FUN_000324f0();
        return;
      }
code_r0x000319c6:
      obj[ESTADO] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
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
    } while( true );
  case 1:
    goto vermelho_a_estado_01;
  case 2:
    goto vermelho_a_estado_02;
  case 3:
    goto vermelho_a_estado_03;
  case 4:
  case 5:
    goto vermelho_a_estado_04;
  case 6:
  case 7:
  case 8:
  case 9:
  case 10:
    if ((obj[PASSO_DO_SCRIPT] != 0) || (obj[DURACAO_DO_PASSO] != 2)) break;
  case 0x20:
    if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
      obj[TEMPORIZADOR] = 6;
      obj[0x27] = 0x54;
    }
    obj[OBJETO_ACOPLADO] = obj[OBJETO_ACOPLADO] | 4;
    obj[ESTADO] = 0xc;
    *(undefined **)(obj + SCRIPT) = &DAT_00032adc;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[DURACAO_DO_PASSO] = 1;
    inimigos_vivos = inimigos_vivos - 1;
    pbVar11 = &montarias_livres;
    sVar5 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar5 = sVar5 + -1;
      if (sVar5 == -1) {
        vermelho_a_estado_12();
        return;
      }
    }
    *pbVar11 = obj[NUMERO_DO_SLOT];
    pbVar11[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_000324f0();
        return;
      }
      pbVar11 = &montarias_livres;
      sVar5 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar5 = sVar5 + -1;
      } while (sVar5 != -1);
      vermelho_a_estado_13();
      return;
    }
    sub_322D4();
    while( true ) {
      obj[ESTADO] = 0xd;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 1;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      obj[ACEL_Z] = 0;
      obj[0x49] = 0x80;
code_r0x0003241e:
      uVar7 = *(ushort *)(obj + Z);
      if (-1 < (char)obj[0x5c]) {
        sub_0C0DA();
      }
      uVar3 = 8;
      uVar9 = uVar7 - *(ushort *)(obj + Z);
      if (uVar7 < *(ushort *)(obj + Z)) {
        uVar9 = -uVar9;
        uVar3 = 4;
      }
      if (uVar9 < 8) {
        uVar3 = 0;
      }
      uVar7 = uVar3 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar7 = uVar3 | 1;
      }
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00032574 + (short)(uVar7 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00032576 + (short)(uVar7 * 4)) * 4;
      ppuVar12 = &PTR_DAT_000327f6;
      if (((uVar7 & 4) == 0) && (ppuVar12 = &PTR_DAT_00032726, (uVar7 & 8) == 0)) {
        ppuVar12 = &PTR_DAT_000328c6;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
      if ((uVar7 & 2) == 0) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      }
      if ((obj[COLISAO] & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_000324f0();
        return;
      }
      obj[ESTADO] = 0x18;
      obj[SCRIPT] = 0;
      obj[0x29] = 3;
      obj[0x2a] = 0x2a;
      obj[0x2b] = 6;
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
vermelho_a_estado_24:
      if (obj[PASSO_DO_SCRIPT] == 0) break;
      if (obj[PASSO_DO_SCRIPT] == 1) {
        if (obj[DURACAO_DO_PASSO] != 1) break;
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
        uVar2 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar2 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar2;
        FUN_000324f0();
        return;
      }
      if (obj[PASSO_DO_SCRIPT] != 4) {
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
        FUN_000324f0();
        return;
      }
    }
    break;
  case 0xb:
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) {
      FUN_000319c6();
      return;
    }
    break;
  case 0xd:
    goto code_r0x0003241e;
  case 0xe:
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  case 0x18:
    goto vermelho_a_estado_24;
  case 0x19:
    if (((byte)contador_de_quadros & 7) != obj[FASE_DE_DECISAO]) {
      return;
    }
    ia_escolhe_ataque();
    return;
  case 0x1a:
  case 0x1b:
  case 0x1c:
  case 0x1d:
  case 0x1e:
  case 0x1f:
    sub_322F0();
    bVar16 = false;
    sub_0C18E();
    if (bVar16) {
      *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
      *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
      *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4];
      obj[ENERGIA] = obj[0xf0];
      obj[0x7a] = obj[0x7a];
      obj[0x5b] = obj[0x5b];
      obj[VARIANTE] = obj[0xbf];
      (**(code **)((int)&PTR_sub_018ad2_00032560 + (int)(short)((ushort)obj[0xbf] << 2)))();
    }
    return;
  case 0x21:
  case 0x22:
  case 0x23:
  case 0x24:
  case 0x25:
  case 0x26:
  case 0x27:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x28:
  case 0x29:
  case 0x2a:
  case 0x2b:
  case 0x2c:
  case 0x2d:
  case 0x2e:
    obj[ESTADO] = 0xf;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032918;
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
  default:
    if (obj[PASSO_DO_SCRIPT] == 0) {
      if (1 < obj[DURACAO_DO_PASSO]) {
        if (obj[DURACAO_DO_PASSO] == 2) goto code_r0x000319c6;
        vermelho_a_estado_25();
        if (sVar5 < 0) {
          FUN_000324f0();
          return;
        }
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar5 * 4)))();
        return;
      }
    }
    else if ((obj[PASSO_DO_SCRIPT] == 3) && (obj[DURACAO_DO_PASSO] == 1)) {
      bVar16 = false;
      sub_0C18E();
      if (bVar16) {
        inimigos_vivos = inimigos_vivos - 1;
        sub_3207C();
      }
      FUN_000324f0();
      return;
    }
    break;
  case 0x2f:
switchD_0003733c_caseD_a:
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
  cVar6 = sub_0ADB2();
  if ((cVar6 != '\0') && (obj[ESTADO] == 3)) {
    obj[0x25] = 1;
  }
  desenha_base_centro();
  return;
}
