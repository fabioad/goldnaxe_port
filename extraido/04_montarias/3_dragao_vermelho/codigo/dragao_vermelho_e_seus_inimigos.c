/*
 * Golden Axe (Sega System 16B) - Dragao vermelho (bola de fogo): livre e com cada inimigo montado
 * Pseudo-C do Ghidra 12.1.3, ROM $31788 a $34C8F. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define NUMERO_DO_SLOT             0x08
#define ORDEM_DE_DESENHO           0x09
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
#define OBJETO_ACOPLADO            0x80

/* $31788 */
void sub_31788(void)

{
  int obj;
  
  cria_objeto_317B8();
  *(undefined1 *)(obj + 0x5c) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(short *)(obj + TEMPORIZADOR) = 0x708 - *(short *)(obj + PARAMETRO_DE_APARICAO);
  *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
  *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
  *(undefined **)(obj + SCRIPT) = &DAT_00032adc;
  return;
}

/* $317B8 */
void cria_objeto_317B8(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 8;
  sub_31812();
  *(undefined1 *)(obj + 0xbf) = 0;
  return;
}

/* $317CA */
void sub_317CA(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_31812();
  *(undefined1 *)(obj + 0xbf) = 1;
  return;
}

/* $317DC */
void sub_317DC(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_31812();
  *(undefined1 *)(obj + 0xbf) = 2;
  return;
}

/* $317EE */
void sub_317EE(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_31812();
  *(undefined1 *)(obj + 0xbf) = 3;
  return;
}

/* $31800 */
void sub_31800(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x18;
  sub_31812();
  *(undefined1 *)(obj + 0xbf) = 4;
  return;
}

/* $31812 */
void sub_31812(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = dragao_vermelho_a;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x44;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $3185C */
void sub_3185C(void)

{
  int obj;
  bool bVar1;
  
  bVar1 = false;
  sub_0C18E();
  if (bVar1) {
    *(code **)(obj + MANIPULADOR) = dragao_vermelho_a;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
    *(undefined2 *)(obj + 0x52) = 0xf40c;
    *(undefined1 *)(obj + PALETA) = 0x44;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined1 *)(obj + ENERGIA) = 0x20;
    *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
    *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
    *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
    *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
    *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
    *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
    *(undefined1 *)(obj + 0x65) = *(undefined1 *)(obj + 0x65);
    *(char *)(obj + 0x65) = *(char *)(obj + 0x65) + '\x01';
    *(undefined2 *)(obj + TEMPORIZADOR) = 0x690;
    sub_322F0();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  return;
}

/* $318DA  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void dragao_vermelho_a(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  short sVar4;
  ushort uVar5;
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
  
  sVar4 = (short)unaff_D3;
  if (magia_em_curso != '\0') {
    sub_0A8A0();
    return;
  }
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  bVar1 = *obj;
  *obj = bVar1 & 0xfb;
  if ((bVar1 & 4) != 0) {
    sub_0CBDE();
    return;
  }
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_00031fc6;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_00031fc6;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x000319c6;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00031b28:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((uVar9 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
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
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00031b28;
        sVar4 = 0;
        sVar2 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar2 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar2)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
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
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
        sVar2 = sub_31BA4();
        if (-1 < sVar2) {
          FUN_00031c1c();
          return;
        }
      }
      else {
        sVar2 = sub_31BA4();
        if (-1 < sVar2) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00031c1c();
          return;
        }
      }
      obj[0x3c] = 0;
      sVar2 = 0x30;
      obj[ALVO_VEL_X] = 3;
      obj[0x45] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < -sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto vermelho_a_estado_32;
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
  case 0x20:
vermelho_a_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      uVar5 = 8;
      uVar9 = uVar7 - *(ushort *)(obj + Z);
      if (uVar7 < *(ushort *)(obj + Z)) {
        uVar9 = -uVar9;
        uVar5 = 4;
      }
      if (uVar9 < 8) {
        uVar5 = 0;
      }
      uVar7 = uVar5 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar7 = uVar5 | 1;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_000324f0();
          return;
        }
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar4 * 4)))();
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

/* $31916 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void sub_31916(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  short sVar4;
  ushort uVar5;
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
  
  sVar4 = (short)unaff_D3;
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_00031fc6;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_00031fc6;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x000319c6;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00031b28:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((uVar9 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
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
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00031b28;
        sVar4 = 0;
        sVar2 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar2 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar2)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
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
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
        sVar2 = sub_31BA4();
        if (-1 < sVar2) {
          FUN_00031c1c();
          return;
        }
      }
      else {
        sVar2 = sub_31BA4();
        if (-1 < sVar2) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00031c1c();
          return;
        }
      }
      obj[0x3c] = 0;
      sVar2 = 0x30;
      obj[ALVO_VEL_X] = 3;
      obj[0x45] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < -sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto vermelho_a_estado_32;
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
  case 0x20:
vermelho_a_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      uVar5 = 8;
      uVar9 = uVar7 - *(ushort *)(obj + Z);
      if (uVar7 < *(ushort *)(obj + Z)) {
        uVar9 = -uVar9;
        uVar5 = 4;
      }
      if (uVar9 < 8) {
        uVar5 = 0;
      }
      uVar7 = uVar5 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar7 = uVar5 | 1;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_000324f0();
          return;
        }
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar4 * 4)))();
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

/* $319F0 */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void vermelho_a_estado_00(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_a_estado_25();
    if (-1 < sVar5) {
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x000324f0:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      ia_distancias();
      script_com_caixa_salvando();
      cVar2 = sub_0ADB2();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
LAB_00031a2e:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_a_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_00031fc6;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_000319c6;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x40;
    puVar10 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00031b28:
      puVar9 = puVar10;
      uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((uVar7 < 3) && (sVar5 != 0)) {
        if (sVar5 < 0) {
          unaff_D3 = (uint)uVar3;
          if (-1 < (short)uVar3) {
LAB_00031b58:
            if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
              uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
              if ((int)((uint)uVar7 << 0x10) < 0) {
                uVar7 = -uVar7;
              }
              if (uVar7 < 0xa0) {
                vermelho_a_estado_40();
                return;
              }
            }
          }
        }
        else {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00031b58;
          }
        }
      }
    }
    else {
      sVar5 = -0x40;
      puVar10 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00031b28;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar9 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar9 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00031b28;
      uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00032550 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_00032550 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00031c1c();
        return;
      }
    }
    if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
      sVar1 = sub_31BA4();
      if (-1 < sVar1) {
        FUN_00031c1c();
        return;
      }
    }
    else {
      sVar1 = sub_31BA4();
      if (-1 < sVar1) {
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        FUN_00031c1c();
        return;
      }
    }
    *(undefined1 *)(obj + 0x3c) = 0;
    sVar1 = 0x30;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    if (-1 < -sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -0x30;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + ALVO_VEL_X)) {
      if (-1 < sVar5) goto LAB_00031d6a;
LAB_00031d8a:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x000324f0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_00031a2e;
    }
    if (-1 < sVar5) goto LAB_00031d8a;
LAB_00031d6a:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x000324f0;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00031a2e;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000324f0;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
      uVar4 = 64000;
      if (*(char *)(obj + ESTADO) != '\x04') {
        uVar4 = 0xf800;
      }
      *(undefined2 *)(obj + VEL_Y) = uVar4;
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
      FUN_000324f0();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_000324f0();
      return;
    }
FUN_000319c6:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $31A48 */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void vermelho_a_estado_01(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  while( true ) {
    vermelho_a_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_000319c6:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      vermelho_a_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x000324f0;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00031b28:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00031b58:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_a_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00031b58;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00031b28;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00031b28;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00032550 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00032550 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00031c1c();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          FUN_00031c1c();
          return;
        }
      }
      else {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00031c1c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) goto LAB_00031d6a;
      }
      else if (-1 < sVar5) {
LAB_00031d6a:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x000324f0;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000324f0;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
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
            FUN_000324f0();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_000324f0();
            return;
          }
          goto FUN_000319c6;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_00031a2e;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x000324f0:
            acelera_x();
            acelera_z();
            gravidade();
            integra_posicao();
            colisao_cenario();
            ia_distancias();
            script_com_caixa_salvando();
            cVar2 = sub_0ADB2();
            if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
              *(undefined1 *)(obj + 0x25) = 1;
            }
            desenha_base_centro();
            return;
          }
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
    }
LAB_00031a2e:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar5 * 4)))();
  return;
}

/* $31BA4 */
undefined4 sub_31BA4(void)

{
  short sVar1;
  undefined4 uVar2;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  char unaff_D7b;
  int obj;
  
  if (in_D1w < 0) {
    if (*(char *)(obj + ESPERA) != '\0') {
      uVar2 = sub_31BEA();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x00031bea;
      uVar4 = 2;
      goto LAB_00031bee;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if (0xf < uVar3) {
      if ((unaff_D7b != '\0') && (0x4f < (ushort)-in_D1w)) {
        return 0xffffffff;
      }
      goto LAB_00031bfe;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00031bea:
    uVar4 = 1;
LAB_00031bee:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_00031bfe;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00031bfe:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_00032574 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_00032576 + sVar1);
  return 0;
}

/* $31BEA */
undefined4 sub_31BEA(void)

{
  short sVar1;
  short unaff_D2w;
  ushort unaff_D6w;
  ushort uVar2;
  int obj;
  
  uVar2 = unaff_D6w | 1;
  if (unaff_D2w != 0) {
    if (unaff_D2w < 0) {
      uVar2 = unaff_D6w | 5;
    }
    else {
      uVar2 = unaff_D6w | 9;
    }
  }
  sVar1 = (uVar2 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_00032574 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_00032576 + sVar1);
  return 0;
}

/* $31CFC */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void sub_31CFC(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  short unaff_D7w;
  char *pcVar8;
  undefined **ppuVar9;
  int unaff_A4;
  undefined4 *puVar10;
  undefined4 *a5;
  int obj;
  
  *(undefined1 *)(obj + 0x3c) = 1;
  sVar1 = -0x60;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
  ppuVar9 = &PTR_DAT_0003287c;
LAB_00031d10:
  *(undefined ***)(obj + SCRIPT) = ppuVar9;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < unaff_D7w) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  sVar1 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar6 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar1 < 0) goto LAB_00031d6a;
  }
  else if (-1 < sVar1) {
LAB_00031d6a:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_000319c6;
            FUN_000324f0();
            return;
          }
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
          FUN_000324f0();
          return;
        }
        goto code_r0x000324f0;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00031a2e;
    }
    goto code_r0x000324f0;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x000324f0:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
LAB_00031a2e:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_a_estado_25();
    if (-1 < sVar6) {
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar6 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_000319c6:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_a_estado_25();
    if (-1 < sVar6) goto LAB_00031fc6;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x000324f0;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar6 = -0x40;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 != vaga_p1_esquerda) && (sVar6 = 0x40, cVar2 != vaga_p1_direita)) {
    sVar6 = -0x40;
    puVar10 = &objeto_jogador2;
    if ((cVar2 != vaga_p2_esquerda) && (sVar6 = 0x40, cVar2 != vaga_p2_direita)) {
      sVar6 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      a5 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        a5 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar1) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
        uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00032550 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00032550 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00031c1c();
          return;
        }
        goto LAB_00031b7c;
      }
    }
  }
  a5 = puVar10;
  uVar3 = (sVar6 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
  uVar7 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
  if ((short)uVar7 < 0) {
    uVar7 = -uVar7;
  }
  unaff_D3 = (uint)uVar7;
  if ((uVar7 < 3) && (sVar6 != 0)) {
    if (sVar6 < 0) {
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00031b7c;
    }
    else {
      unaff_D3 = (uint)uVar3;
      if (-1 < (short)uVar3) goto LAB_00031b7c;
      unaff_D3 = (uint)(ushort)-uVar3;
    }
    if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (uVar7 < 0xa0) {
        vermelho_a_estado_40();
        return;
      }
    }
  }
LAB_00031b7c:
  if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_31BA4();
    if (-1 < sVar1) {
      FUN_00031c1c();
      return;
    }
  }
  else {
    sVar1 = sub_31BA4();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_00031c1c();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x30;
  unaff_D7w = -sVar6;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_00032832;
  goto LAB_00031d10;
}

/* $31D52 */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void vermelho_a_estado_02(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x00031d52:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_00031d6a;
  }
  else if (-1 < sVar7) {
LAB_00031d6a:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_000319c6;
            FUN_000324f0();
            return;
          }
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
          FUN_000324f0();
          return;
        }
        goto code_r0x000324f0;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00031a2e;
    }
    goto code_r0x000324f0;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x000324f0:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
LAB_00031a2e:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_a_estado_25();
    if (-1 < sVar1) {
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_000319c6:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_a_estado_25();
    if (-1 < sVar1) goto LAB_00031fc6;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x000324f0;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x40;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 != vaga_p1_esquerda) && (sVar7 = 0x40, cVar2 != vaga_p1_direita)) {
    sVar7 = -0x40;
    puVar10 = &objeto_jogador2;
    if ((cVar2 != vaga_p2_esquerda) && (sVar7 = 0x40, cVar2 != vaga_p2_direita)) {
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar9 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar9 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar1) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00032550 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00032550 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00031c1c();
          return;
        }
        goto LAB_00031b7c;
      }
    }
  }
  puVar9 = puVar10;
  uVar3 = (sVar7 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
  uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
  if ((short)uVar6 < 0) {
    uVar6 = -uVar6;
  }
  unaff_D3 = (uint)uVar6;
  if ((uVar6 < 3) && (sVar7 != 0)) {
    if (sVar7 < 0) {
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00031b7c;
    }
    else {
      unaff_D3 = (uint)uVar3;
      if (-1 < (short)uVar3) goto LAB_00031b7c;
      unaff_D3 = (uint)(ushort)-uVar3;
    }
    if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
      uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 0xa0) {
        vermelho_a_estado_40();
        return;
      }
    }
  }
LAB_00031b7c:
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_31BA4();
    if (-1 < sVar1) {
      FUN_00031c1c();
      return;
    }
  }
  else {
    sVar1 = sub_31BA4();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_00031c1c();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x30;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < -sVar7) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -0x30;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x00031d52;
}

/* $31DBC */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void vermelho_a_estado_03(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x000324f0:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_00031a2e:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00031fc6;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_000319c6:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_a_estado_25();
        if (-1 < sVar5) {
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x000324f0;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00031b28:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00031b58:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_a_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00031b58;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00031b28;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00031b28;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00032550 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00032550 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00031c1c();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          FUN_00031c1c();
          return;
        }
      }
      else {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00031c1c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) {
LAB_00031d6a:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x000324f0;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x000324f0;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
              uVar4 = 64000;
              if (*(char *)(obj + ESTADO) != '\x04') {
                uVar4 = 0xf800;
              }
              *(undefined2 *)(obj + VEL_Y) = uVar4;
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
              FUN_000324f0();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_000324f0();
              return;
            }
            goto FUN_000319c6;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00031a2e;
        }
      }
      else if (-1 < sVar5) goto LAB_00031d6a;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $31E02 */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void sub_31E02(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 5;
LAB_00031e10:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0x10;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x000324f0:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar2 = sub_0ADB2();
    if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
    uVar4 = 64000;
    if (*(char *)(obj + ESTADO) != '\x04') {
      uVar4 = 0xf800;
    }
    *(undefined2 *)(obj + VEL_Y) = uVar4;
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
    FUN_000324f0();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_000324f0();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_a_estado_25();
    if (-1 < sVar5) {
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x000324f0;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      vermelho_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00031fc6;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00031b28:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00031b58:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_a_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00031b58;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00031b28;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00031b28;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00032550 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00032550 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00031c1c();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          FUN_00031c1c();
          return;
        }
      }
      else {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00031c1c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_00031d8a;
LAB_00031d6a:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x000324f0;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_00031e10;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_00031d6a;
LAB_00031d8a:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x000324f0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $31E44 */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void vermelho_a_estado_04(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x00031e44:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x000324f0:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar2 = sub_0ADB2();
    if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
    uVar4 = 64000;
    if (*(char *)(obj + ESTADO) != '\x04') {
      uVar4 = 0xf800;
    }
    *(undefined2 *)(obj + VEL_Y) = uVar4;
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
    FUN_000324f0();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_000324f0();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_a_estado_25();
    if (-1 < sVar5) {
LAB_00031fc6:
                    /* WARNING: Could not recover jumptable at 0x00031fd2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_031fd4_00032654 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x000324f0;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      vermelho_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00031fc6;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x000324f0;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00031b28:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00031b58:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_a_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00031b58;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00031b28;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00031b28;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00032550 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00032550 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00031c1c();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          FUN_00031c1c();
          return;
        }
      }
      else {
        sVar1 = sub_31BA4();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00031c1c();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_00031d8a;
LAB_00031d6a:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x000324f0;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x00031e44;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_00031d6a;
LAB_00031d8a:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x000324f0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $31F22 */
void vermelho_a_estado_24(void)

{
  ushort uVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort uVar5;
  undefined **ppuVar6;
  int obj;
  
  while (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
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
      FUN_000324f0();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_000324f0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    uVar2 = *(ushort *)(obj + Z);
    if (-1 < *(char *)(obj + 0x5c)) {
      sub_0C0DA();
    }
    uVar1 = 8;
    uVar5 = uVar2 - *(ushort *)(obj + Z);
    if (uVar2 < *(ushort *)(obj + Z)) {
      uVar5 = -uVar5;
      uVar1 = 4;
    }
    if (uVar5 < 8) {
      uVar1 = 0;
    }
    uVar2 = uVar1 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar2 = uVar1 | 1;
    }
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00032574 + (short)(uVar2 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00032576 + (short)(uVar2 * 4)) * 4;
    ppuVar6 = &PTR_DAT_000327f6;
    if (((uVar2 & 4) == 0) && (ppuVar6 = &PTR_DAT_00032726, (uVar2 & 8) == 0)) {
      ppuVar6 = &PTR_DAT_000328c6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar6;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar2 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_000324f0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x32a06;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $31FAA */
void vermelho_a_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $31FD4 */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void vermelho_a_estado_40(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032918;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_000319c6:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_a_estado_25();
        if (-1 < sVar5) goto LAB_00031fc6;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00031a2e:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00031fc6;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_000319c6;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00031b28:
          puVar9 = puVar10;
          uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((uVar7 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_00031b58:
                if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                  uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar7 << 0x10) < 0) {
                    uVar7 = -uVar7;
                  }
                  if (uVar7 < 0xa0) {
                    vermelho_a_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_00031b58;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00031b28;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00031b28;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00032550 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00032550 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00031c1c();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_31BA4();
          if (-1 < sVar1) {
            FUN_00031c1c();
            return;
          }
        }
        else {
          sVar1 = sub_31BA4();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00031c1c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x30;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < sVar5) goto LAB_00031d6a;
LAB_00031d8a:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00031a2e;
        }
        if (-1 < sVar5) goto LAB_00031d8a;
LAB_00031d6a:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00031a2e;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
          uVar4 = 64000;
          if (*(char *)(obj + ESTADO) != '\x04') {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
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
          FUN_000324f0();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_000324f0();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar11 = false;
    sub_0C18E();
    if (bVar11) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_3207C();
    }
    FUN_000324f0();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $32006 */
/* WARNING: Removing unreachable block (ram,0x00031de2) */

void vermelho_a_estado_15(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_000319c6:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032678;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_a_estado_25();
        if (-1 < sVar5) goto LAB_00031fc6;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00031a2e:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00031fc6;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_000319c6;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00031b28:
          puVar9 = puVar10;
          uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((uVar7 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_00031b58:
                if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                  uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar7 << 0x10) < 0) {
                    uVar7 = -uVar7;
                  }
                  if (uVar7 < 0xa0) {
                    vermelho_a_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_00031b58;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00031b28;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00031b28;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00032550 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00032550 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00031c1c();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_31BA4();
          if (-1 < sVar1) {
            FUN_00031c1c();
            return;
          }
        }
        else {
          sVar1 = sub_31BA4();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00031c1c();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x30;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032832;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < sVar5) goto LAB_00031d6a;
LAB_00031d8a:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032992;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00031a2e;
        }
        if (-1 < sVar5) goto LAB_00031d8a;
LAB_00031d6a:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00031a2e;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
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
          uVar4 = 64000;
          if (*(char *)(obj + ESTADO) != '\x04') {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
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
          FUN_000324f0();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000329ac;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_000324f0();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar11 = false;
    sub_0C18E();
    if (bVar11) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_3207C();
    }
    FUN_000324f0();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $32058 */
void sub_32058(void)

{
  int obj;
  
  if (*(short *)(obj + 0x100) == 0) {
    sub_3207C();
    return;
  }
  return;
}

/* $3207C */
void sub_3207C(void)

{
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $32140 */
void sub_32140(void)

{
  undefined1 uVar1;
  undefined1 uVar2;
  short sVar3;
  undefined4 *puVar4;
  undefined4 *obj;
  
  sVar3 = 0x3f;
  uVar1 = *(undefined1 *)(obj + MANIPULADOR);
  uVar2 = *(undefined1 *)(obj + ESTADO);
  puVar4 = obj;
  do {
    *puVar4 = 0;
    sVar3 = sVar3 + -1;
    puVar4 = puVar4 + 1;
  } while (sVar3 != -1);
  *(undefined1 *)(obj + MANIPULADOR) = uVar1;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
  *(undefined1 *)((int)obj + 0xd) = 1;
  *(undefined1 *)(obj + ESTADO) = uVar2;
  *(undefined1 *)((int)obj + 0x89) = 2;
  *(undefined1 *)((int)obj + 0x8d) = 1;
  return;
}

/* $32178  Manipulador de objeto. */
void bola_de_fogo(void)

{
  ushort uVar1;
  char cVar2;
  code *pcVar3;
  int obj;
  
  restaura_posicao();
  uVar1 = (camera_x + 0xa0) - *(short *)(obj + X);
  if ((short)uVar1 < 0) {
    uVar1 = -uVar1;
  }
  if (0xbf < uVar1) {
    *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
    vermelho_a_estado_14();
    return;
  }
  if (((*(byte *)(obj + COLISAO) & 0xc0) == 0) && (magia_em_curso == '\0')) {
    integra_x();
    colisao_cenario();
    if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') {
      uVar1 = *(byte *)(obj + PASSO_DO_SCRIPT) + 1;
      if (2 < uVar1) {
        uVar1 = 0;
      }
      *(undefined4 *)(obj + SCRIPT) =
           *(undefined4 *)((int)&PTR_PTR_00032aec + (int)(short)(uVar1 << 2));
    }
    script_com_caixa_salvando();
    pcVar3 = sub_0ADB2;
    if (ram_ED09 < 8) {
      pcVar3 = aplica_golpe;
    }
    cVar2 = (*pcVar3)();
    if (cVar2 == '\0') {
      desenha_base_centro();
      return;
    }
  }
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $32230  Manipulador de objeto. */
void bola_de_fogo_impacto(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
    *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  script_com_caixa_salvando();
  desenha_base_centro();
  return;
}

/* $32252  Manipulador de objeto. */
void bola_de_fogo_sombra(void)

{
  byte *obj;
  
  if ((*obj & 4) != 0) {
    obj[VULNERABILIDADE] = 0;
    obj[FLAGS] = 0;
    obj[1] = 0;
    oculta_sprite();
    return;
  }
  *(undefined2 *)(obj + QUADRO) = *(undefined2 *)(obj + -0x7a);
  *(undefined2 *)(obj + X) = *(undefined2 *)(obj + -0x70);
  *(short *)(obj + Z) = *(short *)(obj + -0x50) + 8;
  *(undefined2 *)(obj + Y) = *(undefined2 *)(obj + -0x2c);
  desenha_base_centro();
  return;
}

/* $3228A */
void sub_3228A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00032aa2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_322D4();
  return;
}

/* $322BE */
void vermelho_a_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_000319c6();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar1 = sub_0ADB2();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $322D4 */
void sub_322D4(void)

{
  short sVar1;
  char *pcVar2;
  int obj;
  
  pcVar2 = &montarias_livres;
  sVar1 = 0xf;
  do {
    if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar2) {
      pcVar2[0] = '\0';
      pcVar2[1] = '\0';
      return;
    }
    pcVar2 = pcVar2 + 2;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  vermelho_a_estado_13();
  return;
}

/* $322F0 */
void sub_322F0(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00032a4e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $3232E */
void vermelho_a_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_322F0();
  bVar1 = false;
  sub_0C18E();
  if (bVar1) {
    *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
    *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
    *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
    *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
    *(undefined1 *)(obj + ENERGIA) = *(undefined1 *)(obj + 0xf0);
    *(undefined1 *)(obj + 0x7a) = *(undefined1 *)(obj + 0x7a);
    *(undefined1 *)(obj + 0x5b) = *(undefined1 *)(obj + 0x5b);
    *(byte *)(obj + VARIANTE) = *(byte *)(obj + 0xbf);
    (**(code **)((int)&PTR_sub_018ad2_00032560 +
                (int)(short)((ushort)*(byte *)(obj + 0xbf) << 2)))();
  }
  return;
}

/* $32382 */
void vermelho_a_estado_06(void)

{
  short sVar1;
  ushort uVar2;
  ushort uVar3;
  char cVar4;
  undefined2 uVar5;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  int obj;
  bool bVar9;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
      *(undefined2 *)(obj + TEMPORIZADOR) = 0x654;
    }
    *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
    *(undefined1 *)(obj + ESTADO) = 0xc;
    *(undefined **)(obj + SCRIPT) = &DAT_00032adc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar7 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar7 != '\0') {
      pcVar7 = pcVar7 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        vermelho_a_estado_12();
        return;
      }
    }
    *pcVar7 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar7[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar9 = false;
      sub_0C9BC();
      if (!bVar9) {
        FUN_000324f0();
        return;
      }
      pcVar7 = &montarias_livres;
      sVar1 = 0xf;
      do {
        if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar7) {
          pcVar7[0] = '\0';
          pcVar7[1] = '\0';
          return;
        }
        pcVar7 = pcVar7 + 2;
        sVar1 = sVar1 + -1;
      } while (sVar1 != -1);
      vermelho_a_estado_13();
      return;
    }
    sub_322D4();
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      uVar3 = *(ushort *)(obj + Z);
      if (-1 < *(char *)(obj + 0x5c)) {
        sub_0C0DA();
      }
      uVar2 = 8;
      uVar6 = uVar3 - *(ushort *)(obj + Z);
      if (uVar3 < *(ushort *)(obj + Z)) {
        uVar6 = -uVar6;
        uVar2 = 4;
      }
      if (uVar6 < 8) {
        uVar2 = 0;
      }
      uVar3 = uVar2 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar3 = uVar2 | 1;
      }
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00032574 + (short)(uVar3 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00032576 + (short)(uVar3 * 4)) * 4;
      ppuVar8 = &PTR_DAT_000327f6;
      if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_00032726, (uVar3 & 8) == 0)) {
        ppuVar8 = &PTR_DAT_000328c6;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar3 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_000324f0();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x32a06;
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
        *(undefined2 *)(obj + VEL_Y) = 64000;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
      }
      if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
        if (-1 < *(char *)(obj + VEL_Y)) {
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
        }
        uVar5 = 0xff00;
        if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
          uVar5 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
        FUN_000324f0();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_000324f0();
        return;
      }
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar4 = sub_0ADB2();
  if ((cVar4 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $32394 */
void vermelho_a_estado_32(void)

{
  short sVar1;
  ushort uVar2;
  ushort uVar3;
  char cVar4;
  undefined2 uVar5;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  int obj;
  bool bVar9;
  
  if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
    *(undefined2 *)(obj + TEMPORIZADOR) = 0x654;
  }
  *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined **)(obj + SCRIPT) = &DAT_00032adc;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar7 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar7 != '\0') {
    pcVar7 = pcVar7 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      vermelho_a_estado_12();
      return;
    }
  }
  *pcVar7 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar7[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar9 = false;
    sub_0C9BC();
    if (!bVar9) {
      FUN_000324f0();
      return;
    }
    pcVar7 = &montarias_livres;
    sVar1 = 0xf;
    do {
      if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar7) {
        pcVar7[0] = '\0';
        pcVar7[1] = '\0';
        return;
      }
      pcVar7 = pcVar7 + 2;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    vermelho_a_estado_13();
    return;
  }
  sub_322D4();
  while( true ) {
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    uVar3 = *(ushort *)(obj + Z);
    if (-1 < *(char *)(obj + 0x5c)) {
      sub_0C0DA();
    }
    uVar2 = 8;
    uVar6 = uVar3 - *(ushort *)(obj + Z);
    if (uVar3 < *(ushort *)(obj + Z)) {
      uVar6 = -uVar6;
      uVar2 = 4;
    }
    if (uVar6 < 8) {
      uVar2 = 0;
    }
    uVar3 = uVar2 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar3 = uVar2 | 1;
    }
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00032574 + (short)(uVar3 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00032576 + (short)(uVar3 * 4)) * 4;
    ppuVar8 = &PTR_DAT_000327f6;
    if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_00032726, (uVar3 & 8) == 0)) {
      ppuVar8 = &PTR_DAT_000328c6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar8;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar3 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_000324f0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x32a06;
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
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar5 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar5 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_000324f0();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_000324f0();
      return;
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar4 = sub_0ADB2();
  if ((cVar4 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $323DE */
void vermelho_a_estado_12(void)

{
  short sVar1;
  ushort uVar2;
  ushort uVar3;
  char cVar4;
  undefined2 uVar5;
  ushort uVar6;
  char *pcVar7;
  undefined **ppuVar8;
  int obj;
  bool bVar9;
  
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar9 = false;
    sub_0C9BC();
    if (!bVar9) {
      FUN_000324f0();
      return;
    }
    pcVar7 = &montarias_livres;
    sVar1 = 0xf;
    do {
      if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar7) {
        pcVar7[0] = '\0';
        pcVar7[1] = '\0';
        return;
      }
      pcVar7 = pcVar7 + 2;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    vermelho_a_estado_13();
    return;
  }
  sub_322D4();
  while( true ) {
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    uVar3 = *(ushort *)(obj + Z);
    if (-1 < *(char *)(obj + 0x5c)) {
      sub_0C0DA();
    }
    uVar2 = 8;
    uVar6 = uVar3 - *(ushort *)(obj + Z);
    if (uVar3 < *(ushort *)(obj + Z)) {
      uVar6 = -uVar6;
      uVar2 = 4;
    }
    if (uVar6 < 8) {
      uVar2 = 0;
    }
    uVar3 = uVar2 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar3 = uVar2 | 1;
    }
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00032574 + (short)(uVar3 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00032576 + (short)(uVar3 * 4)) * 4;
    ppuVar8 = &PTR_DAT_000327f6;
    if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_00032726, (uVar3 & 8) == 0)) {
      ppuVar8 = &PTR_DAT_000328c6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar8;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar3 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_000324f0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x32a06;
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
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar5 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar5 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar5;
      FUN_000324f0();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_000324f0();
      return;
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar4 = sub_0ADB2();
  if ((cVar4 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $3241E */
void vermelho_a_estado_13(void)

{
  ushort uVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort uVar5;
  undefined **ppuVar6;
  int obj;
  
  while( true ) {
    uVar2 = *(ushort *)(obj + Z);
    if (-1 < *(char *)(obj + 0x5c)) {
      sub_0C0DA();
    }
    uVar1 = 8;
    uVar5 = uVar2 - *(ushort *)(obj + Z);
    if (uVar2 < *(ushort *)(obj + Z)) {
      uVar5 = -uVar5;
      uVar1 = 4;
    }
    if (uVar5 < 8) {
      uVar1 = 0;
    }
    uVar2 = uVar1 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar2 = uVar1 | 1;
    }
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00032574 + (short)(uVar2 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00032576 + (short)(uVar2 * 4)) * 4;
    ppuVar6 = &PTR_DAT_000327f6;
    if (((uVar2 & 4) == 0) && (ppuVar6 = &PTR_DAT_00032726, (uVar2 & 8) == 0)) {
      ppuVar6 = &PTR_DAT_000328c6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar6;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar2 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_000324f0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x32a06;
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
      FUN_000324f0();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_000324f0();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $324D4 */
void sub_324D4(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $324DC */
void vermelho_a_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $32902 */
/* WARNING: Control flow encountered bad instruction data */

void vermelho_a_estado_33(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

/* $32BCE */
void sub_32BCE(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_32BF2();
  *(undefined1 *)(obj + 0xbf) = 0x11;
  return;
}

/* $32BE0 */
void sub_32BE0(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_32BF2();
  *(undefined1 *)(obj + 0xbf) = 0x12;
  return;
}

/* $32BF2 */
void sub_32BF2(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = dragao_vermelho_b;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x44;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $32C3C  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void dragao_vermelho_b(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  short sVar4;
  ushort uVar5;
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
  
  sVar4 = (short)unaff_D3;
  if (magia_em_curso != '\0') {
    sub_0A8A0();
    return;
  }
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  bVar1 = *obj;
  *obj = bVar1 & 0xfb;
  if ((bVar1 & 4) != 0) {
    sub_0CBDE();
    return;
  }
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_00033328;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_00033328;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00032d28;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00032e8a:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((uVar9 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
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
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00032e8a;
        sVar4 = 0;
        sVar2 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar2 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar2)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
        goto LAB_00032e8a;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_00033678 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00032f7e();
          return;
        }
      }
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
        sVar2 = sub_32F06();
        if (-1 < sVar2) {
          FUN_00032f7e();
          return;
        }
      }
      else {
        sVar2 = sub_32F06();
        if (-1 < sVar2) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00032f7e();
          return;
        }
      }
      obj[0x3c] = 0;
      sVar2 = 0x30;
      obj[ALVO_VEL_X] = 3;
      obj[0x45] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < -sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_000330ec;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto vermelho_b_estado_32;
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
  case 0x20:
vermelho_b_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      uVar5 = 8;
      uVar7 = uVar9 - *(ushort *)(obj + Z);
      if (uVar9 < *(ushort *)(obj + Z)) {
        uVar7 = -uVar7;
        uVar5 = 4;
      }
      if (uVar7 < 8) {
        uVar5 = 0;
      }
      uVar9 = uVar5 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar9 = uVar5 | 1;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00033618();
          return;
        }
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar4 * 4)))();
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

/* $32C78 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void sub_32C78(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  short sVar4;
  ushort uVar5;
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
  
  sVar4 = (short)unaff_D3;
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_00033328;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_00033328;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00032d28;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00032e8a:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((uVar9 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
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
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00032e8a;
        sVar4 = 0;
        sVar2 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar2 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar2)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
        goto LAB_00032e8a;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_00033678 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00032f7e();
          return;
        }
      }
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
        sVar2 = sub_32F06();
        if (-1 < sVar2) {
          FUN_00032f7e();
          return;
        }
      }
      else {
        sVar2 = sub_32F06();
        if (-1 < sVar2) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00032f7e();
          return;
        }
      }
      obj[0x3c] = 0;
      sVar2 = 0x30;
      obj[ALVO_VEL_X] = 3;
      obj[0x45] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < -sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_000330ec;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto vermelho_b_estado_32;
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
  case 0x20:
vermelho_b_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      uVar5 = 8;
      uVar7 = uVar9 - *(ushort *)(obj + Z);
      if (uVar9 < *(ushort *)(obj + Z)) {
        uVar7 = -uVar7;
        uVar5 = 4;
      }
      if (uVar7 < 8) {
        uVar5 = 0;
      }
      uVar9 = uVar5 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar9 = uVar5 | 1;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00033618();
          return;
        }
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar4 * 4)))();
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

/* $32D52 */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void vermelho_b_estado_00(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_b_estado_25();
    if (-1 < sVar5) {
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00033618:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      ia_distancias();
      script_com_caixa_salvando();
      cVar2 = sub_0ADB2();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
LAB_00032d90:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_b_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_00033328;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00032d28;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x40;
    puVar10 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00032e8a:
      puVar9 = puVar10;
      uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((uVar7 < 3) && (sVar5 != 0)) {
        if (sVar5 < 0) {
          unaff_D3 = (uint)uVar3;
          if (-1 < (short)uVar3) {
LAB_00032eba:
            if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
              uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
              if ((int)((uint)uVar7 << 0x10) < 0) {
                uVar7 = -uVar7;
              }
              if (uVar7 < 0xa0) {
                vermelho_b_estado_40();
                return;
              }
            }
          }
        }
        else {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00032eba;
          }
        }
      }
    }
    else {
      sVar5 = -0x40;
      puVar10 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00032e8a;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar9 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar9 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00032e8a;
      uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00033678 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_00033678 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00032f7e();
        return;
      }
    }
    if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
      sVar1 = sub_32F06();
      if (-1 < sVar1) {
        FUN_00032f7e();
        return;
      }
    }
    else {
      sVar1 = sub_32F06();
      if (-1 < sVar1) {
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        FUN_00032f7e();
        return;
      }
    }
    *(undefined1 *)(obj + 0x3c) = 0;
    sVar1 = 0x30;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    if (-1 < -sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -0x30;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + ALVO_VEL_X)) {
      if (-1 < sVar5) goto LAB_000330cc;
LAB_000330ec:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00033618;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_00032d90;
    }
    if (-1 < sVar5) goto LAB_000330ec;
LAB_000330cc:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00033618;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00032d90;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00033618;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
      uVar4 = 64000;
      if (*(char *)(obj + ESTADO) != '\x04') {
        uVar4 = 0xf800;
      }
      *(undefined2 *)(obj + VEL_Y) = uVar4;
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
      FUN_00033618();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00033618();
      return;
    }
FUN_00032d28:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $32DAA */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void vermelho_b_estado_01(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  while( true ) {
    vermelho_b_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_00032d28:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      vermelho_b_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00033618;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00032e8a:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00032eba:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_b_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00032eba;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00032e8a;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00032e8a;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00033678 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00032f7e();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          FUN_00032f7e();
          return;
        }
      }
      else {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00032f7e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) goto LAB_000330cc;
      }
      else if (-1 < sVar5) {
LAB_000330cc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00033618;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00033618;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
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
            FUN_00033618();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_00033618();
            return;
          }
          goto FUN_00032d28;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_00032d90;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00033618:
            acelera_x();
            acelera_z();
            gravidade();
            integra_posicao();
            colisao_cenario();
            ia_distancias();
            script_com_caixa_salvando();
            cVar2 = sub_0ADB2();
            if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
              *(undefined1 *)(obj + 0x25) = 1;
            }
            desenha_base_centro();
            return;
          }
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
    }
LAB_00032d90:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar5 * 4)))();
  return;
}

/* $32F06 */
undefined4 sub_32F06(void)

{
  short sVar1;
  undefined4 uVar2;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  char unaff_D7b;
  int obj;
  
  if (in_D1w < 0) {
    if (*(char *)(obj + ESPERA) != '\0') {
      uVar2 = sub_32F4C();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x00032f4c;
      uVar4 = 2;
      goto LAB_00032f50;
    }
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if (0xf < uVar3) {
      if ((unaff_D7b != '\0') && (0x4f < (ushort)-in_D1w)) {
        return 0xffffffff;
      }
      goto LAB_00032f60;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00032f4c:
    uVar4 = 1;
LAB_00032f50:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_00032f60;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00032f60:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_00033694 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_00033696 + sVar1);
  return 0;
}

/* $32F4C */
undefined4 sub_32F4C(void)

{
  short sVar1;
  short unaff_D2w;
  ushort unaff_D6w;
  ushort uVar2;
  int obj;
  
  uVar2 = unaff_D6w | 1;
  if (unaff_D2w != 0) {
    if (unaff_D2w < 0) {
      uVar2 = unaff_D6w | 5;
    }
    else {
      uVar2 = unaff_D6w | 9;
    }
  }
  sVar1 = (uVar2 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_00033694 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_00033696 + sVar1);
  return 0;
}

/* $3305E */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void sub_3305E(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  short unaff_D7w;
  char *pcVar8;
  undefined **ppuVar9;
  int unaff_A4;
  undefined4 *puVar10;
  undefined4 *a5;
  int obj;
  
  *(undefined1 *)(obj + 0x3c) = 1;
  sVar1 = -0x60;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
  ppuVar9 = &PTR_DAT_0003399c;
LAB_00033072:
  *(undefined ***)(obj + SCRIPT) = ppuVar9;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < unaff_D7w) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  sVar1 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar6 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar1 < 0) goto LAB_000330cc;
  }
  else if (-1 < sVar1) {
LAB_000330cc:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_00032d28;
            FUN_00033618();
            return;
          }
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
          FUN_00033618();
          return;
        }
        goto code_r0x00033618;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00032d90;
    }
    goto code_r0x00033618;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00033618:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
LAB_00032d90:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_b_estado_25();
    if (-1 < sVar6) {
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar6 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00032d28:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_b_estado_25();
    if (-1 < sVar6) goto LAB_00033328;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00033618;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar6 = -0x40;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 != vaga_p1_esquerda) && (sVar6 = 0x40, cVar2 != vaga_p1_direita)) {
    sVar6 = -0x40;
    puVar10 = &objeto_jogador2;
    if ((cVar2 != vaga_p2_esquerda) && (sVar6 = 0x40, cVar2 != vaga_p2_direita)) {
      sVar6 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      a5 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        a5 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar1) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
        uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00033678 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00032f7e();
          return;
        }
        goto LAB_00032ede;
      }
    }
  }
  a5 = puVar10;
  uVar3 = (sVar6 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
  uVar7 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
  if ((short)uVar7 < 0) {
    uVar7 = -uVar7;
  }
  unaff_D3 = (uint)uVar7;
  if ((uVar7 < 3) && (sVar6 != 0)) {
    if (sVar6 < 0) {
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00032ede;
    }
    else {
      unaff_D3 = (uint)uVar3;
      if (-1 < (short)uVar3) goto LAB_00032ede;
      unaff_D3 = (uint)(ushort)-uVar3;
    }
    if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (uVar7 < 0xa0) {
        vermelho_b_estado_40();
        return;
      }
    }
  }
LAB_00032ede:
  if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_32F06();
    if (-1 < sVar1) {
      FUN_00032f7e();
      return;
    }
  }
  else {
    sVar1 = sub_32F06();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_00032f7e();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x30;
  unaff_D7w = -sVar6;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_00033952;
  goto LAB_00033072;
}

/* $330B4 */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void vermelho_b_estado_02(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x000330b4:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_000330cc;
  }
  else if (-1 < sVar7) {
LAB_000330cc:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_00032d28;
            FUN_00033618();
            return;
          }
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
          FUN_00033618();
          return;
        }
        goto code_r0x00033618;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00032d90;
    }
    goto code_r0x00033618;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00033618:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
LAB_00032d90:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_b_estado_25();
    if (-1 < sVar1) {
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00032d28:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_b_estado_25();
    if (-1 < sVar1) goto LAB_00033328;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00033618;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x40;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 != vaga_p1_esquerda) && (sVar7 = 0x40, cVar2 != vaga_p1_direita)) {
    sVar7 = -0x40;
    puVar10 = &objeto_jogador2;
    if ((cVar2 != vaga_p2_esquerda) && (sVar7 = 0x40, cVar2 != vaga_p2_direita)) {
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar9 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar9 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar1) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_00033678 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00032f7e();
          return;
        }
        goto LAB_00032ede;
      }
    }
  }
  puVar9 = puVar10;
  uVar3 = (sVar7 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
  uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
  if ((short)uVar6 < 0) {
    uVar6 = -uVar6;
  }
  unaff_D3 = (uint)uVar6;
  if ((uVar6 < 3) && (sVar7 != 0)) {
    if (sVar7 < 0) {
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00032ede;
    }
    else {
      unaff_D3 = (uint)uVar3;
      if (-1 < (short)uVar3) goto LAB_00032ede;
      unaff_D3 = (uint)(ushort)-uVar3;
    }
    if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
      uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 0xa0) {
        vermelho_b_estado_40();
        return;
      }
    }
  }
LAB_00032ede:
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_32F06();
    if (-1 < sVar1) {
      FUN_00032f7e();
      return;
    }
  }
  else {
    sVar1 = sub_32F06();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_00032f7e();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x30;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < -sVar7) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -0x30;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x000330b4;
}

/* $3311E */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void vermelho_b_estado_03(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00033618:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_00032d90:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00033328;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00032d28:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_b_estado_25();
        if (-1 < sVar5) {
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00033618;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00032e8a:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00032eba:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_b_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00032eba;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00032e8a;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00032e8a;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00033678 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00032f7e();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          FUN_00032f7e();
          return;
        }
      }
      else {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00032f7e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) {
LAB_000330cc:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00033618;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00033618;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
              uVar4 = 64000;
              if (*(char *)(obj + ESTADO) != '\x04') {
                uVar4 = 0xf800;
              }
              *(undefined2 *)(obj + VEL_Y) = uVar4;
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
              FUN_00033618();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00033618();
              return;
            }
            goto FUN_00032d28;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00032d90;
        }
      }
      else if (-1 < sVar5) goto LAB_000330cc;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $33164 */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void sub_33164(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 5;
LAB_00033172:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0x10;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x00033618:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar2 = sub_0ADB2();
    if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
    uVar4 = 64000;
    if (*(char *)(obj + ESTADO) != '\x04') {
      uVar4 = 0xf800;
    }
    *(undefined2 *)(obj + VEL_Y) = uVar4;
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
    FUN_00033618();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00033618();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_b_estado_25();
    if (-1 < sVar5) {
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00033618;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      vermelho_b_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00033328;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00032e8a:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00032eba:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_b_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00032eba;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00032e8a;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00032e8a;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00033678 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00032f7e();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          FUN_00032f7e();
          return;
        }
      }
      else {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00032f7e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_000330ec;
LAB_000330cc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00033618;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_00033172;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_000330cc;
LAB_000330ec:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00033618;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $331A6 */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void vermelho_b_estado_04(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x000331a6:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x00033618:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar2 = sub_0ADB2();
    if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
    uVar4 = 64000;
    if (*(char *)(obj + ESTADO) != '\x04') {
      uVar4 = 0xf800;
    }
    *(undefined2 *)(obj + VEL_Y) = uVar4;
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
    FUN_00033618();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00033618();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_b_estado_25();
    if (-1 < sVar5) {
LAB_00033328:
                    /* WARNING: Could not recover jumptable at 0x00033334. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_033336_00033774 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00033618;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      vermelho_b_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00033328;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00033618;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00032e8a:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00032eba:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_b_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00032eba;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00032e8a;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00032e8a;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00033678 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00033678 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00032f7e();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          FUN_00032f7e();
          return;
        }
      }
      else {
        sVar1 = sub_32F06();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00032f7e();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_000330ec;
LAB_000330cc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00033618;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x000331a6;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_000330cc;
LAB_000330ec:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00033618;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $33284 */
void vermelho_b_estado_24(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  undefined **ppuVar5;
  int obj;
  
  while (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar3 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar3 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_00033618();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00033618();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_0C0DA();
    uVar1 = 8;
    uVar4 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar4 = -uVar4;
      uVar1 = 4;
    }
    if (uVar4 < 8) {
      uVar1 = 0;
    }
    uVar4 = uVar1 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar4 = uVar1 | 1;
    }
    unaff_D6w = uVar4 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00033694 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00033696 + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_00033916;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_00033846, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_000339e6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00033618();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x33b26;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $3330C */
void vermelho_b_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $33336 */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void vermelho_b_estado_40(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033a38;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_00032d28:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_b_estado_25();
        if (-1 < sVar5) goto LAB_00033328;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00032d90:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00033328;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00032d28;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00032e8a:
          puVar9 = puVar10;
          uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((uVar7 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_00032eba:
                if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                  uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar7 << 0x10) < 0) {
                    uVar7 = -uVar7;
                  }
                  if (uVar7 < 0xa0) {
                    vermelho_b_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_00032eba;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00032e8a;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00032e8a;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00033678 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00033678 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00032f7e();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_32F06();
          if (-1 < sVar1) {
            FUN_00032f7e();
            return;
          }
        }
        else {
          sVar1 = sub_32F06();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00032f7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x30;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < sVar5) goto LAB_000330cc;
LAB_000330ec:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00032d90;
        }
        if (-1 < sVar5) goto LAB_000330ec;
LAB_000330cc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00032d90;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
          uVar4 = 64000;
          if (*(char *)(obj + ESTADO) != '\x04') {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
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
          FUN_00033618();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00033618();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar11 = false;
    sub_0C18E();
    if (bVar11) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_3207C();
    }
    FUN_00033618();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $33368 */
/* WARNING: Removing unreachable block (ram,0x00033144) */

void vermelho_b_estado_15(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_00032d28:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033798;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_b_estado_25();
        if (-1 < sVar5) goto LAB_00033328;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00032d90:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00033328;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00032d28;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00032e8a:
          puVar9 = puVar10;
          uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((uVar7 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_00032eba:
                if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                  uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar7 << 0x10) < 0) {
                    uVar7 = -uVar7;
                  }
                  if (uVar7 < 0xa0) {
                    vermelho_b_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_00032eba;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00032e8a;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00032e8a;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00033678 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00033678 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00032f7e();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_32F06();
          if (-1 < sVar1) {
            FUN_00032f7e();
            return;
          }
        }
        else {
          sVar1 = sub_32F06();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00032f7e();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x30;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033952;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < sVar5) goto LAB_000330cc;
LAB_000330ec:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033ab2;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00032d90;
        }
        if (-1 < sVar5) goto LAB_000330ec;
LAB_000330cc:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00032d90;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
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
          uVar4 = 64000;
          if (*(char *)(obj + ESTADO) != '\x04') {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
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
          FUN_00033618();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033acc;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00033618();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar11 = false;
    sub_0C18E();
    if (bVar11) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_3207C();
    }
    FUN_00033618();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $333BA */
void sub_333BA(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00033bc2;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_33404();
  return;
}

/* $333EE */
void vermelho_b_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_00032d28();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar1 = sub_0ADB2();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $33404 */
void sub_33404(void)

{
  short sVar1;
  char *pcVar2;
  int obj;
  
  pcVar2 = &montarias_livres;
  sVar1 = 0xf;
  do {
    if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar2) {
      pcVar2[0] = '\0';
      pcVar2[1] = '\0';
      return;
    }
    pcVar2 = pcVar2 + 2;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  vermelho_b_estado_13();
  return;
}

/* $33420 */
void sub_33420(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00033b6e;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $3345E */
void vermelho_b_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_33420();
  bVar1 = false;
  sub_0C18E();
  if (bVar1) {
    *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
    *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
    *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
    *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
    *(undefined1 *)(obj + ENERGIA) = *(undefined1 *)(obj + 0xf0);
    *(undefined1 *)(obj + 0x7a) = *(undefined1 *)(obj + 0x7a);
    *(undefined1 *)(obj + 0x5b) = *(undefined1 *)(obj + 0x5b);
    *(byte *)(obj + VARIANTE) = *(byte *)(obj + 0xbf);
    (**(code **)((int)&PTR_sub_02181c_00033688 +
                (int)(short)((*(byte *)(obj + 0xbf) & 0xf) * 4)))();
  }
  return;
}

/* $334B4 */
void vermelho_b_estado_06(void)

{
  short sVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar5;
  char *pcVar6;
  undefined **ppuVar7;
  int obj;
  bool bVar8;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
      *(undefined2 *)(obj + TEMPORIZADOR) = 0x654;
    }
    *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
    *(undefined1 *)(obj + ESTADO) = 0xc;
    *(undefined **)(obj + SCRIPT) = &DAT_00033bfc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar6 != '\0') {
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        vermelho_b_estado_12();
        return;
      }
    }
    *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar6[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar8 = false;
      sub_0C9BC();
      if (!bVar8) {
        FUN_00033618();
        return;
      }
      pcVar6 = &montarias_livres;
      sVar1 = 0xf;
      do {
        if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar6) {
          pcVar6[0] = '\0';
          pcVar6[1] = '\0';
          return;
        }
        pcVar6 = pcVar6 + 2;
        sVar1 = sVar1 + -1;
      } while (sVar1 != -1);
      vermelho_b_estado_13();
      return;
    }
    sub_33404();
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      sub_0C0DA();
      uVar2 = 8;
      uVar5 = unaff_D6w - *(ushort *)(obj + Z);
      if (unaff_D6w < *(ushort *)(obj + Z)) {
        uVar5 = -uVar5;
        uVar2 = 4;
      }
      if (uVar5 < 8) {
        uVar2 = 0;
      }
      uVar5 = uVar2 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar5 = uVar2 | 1;
      }
      unaff_D6w = uVar5 * 4;
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00033694 + (short)unaff_D6w) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00033696 + (short)unaff_D6w) * 4;
      ppuVar7 = &PTR_DAT_00033916;
      if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_00033846, (uVar5 & 8) == 0)) {
        ppuVar7 = &PTR_DAT_000339e6;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar5 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_00033618();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x33b26;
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
        FUN_00033618();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00033618();
        return;
      }
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $334C6 */
void vermelho_b_estado_32(void)

{
  short sVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar5;
  char *pcVar6;
  undefined **ppuVar7;
  int obj;
  bool bVar8;
  
  if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
    *(undefined2 *)(obj + TEMPORIZADOR) = 0x654;
  }
  *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined **)(obj + SCRIPT) = &DAT_00033bfc;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar6 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar6 != '\0') {
    pcVar6 = pcVar6 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      vermelho_b_estado_12();
      return;
    }
  }
  *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar6[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_00033618();
      return;
    }
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    do {
      if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar6) {
        pcVar6[0] = '\0';
        pcVar6[1] = '\0';
        return;
      }
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    vermelho_b_estado_13();
    return;
  }
  sub_33404();
  while( true ) {
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_0C0DA();
    uVar2 = 8;
    uVar5 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar5 = -uVar5;
      uVar2 = 4;
    }
    if (uVar5 < 8) {
      uVar2 = 0;
    }
    uVar5 = uVar2 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar5 = uVar2 | 1;
    }
    unaff_D6w = uVar5 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00033694 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00033696 + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_00033916;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_00033846, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_000339e6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00033618();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x33b26;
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
      FUN_00033618();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00033618();
      return;
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $33510 */
void vermelho_b_estado_12(void)

{
  short sVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar5;
  char *pcVar6;
  undefined **ppuVar7;
  int obj;
  bool bVar8;
  
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_00033618();
      return;
    }
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    do {
      if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar6) {
        pcVar6[0] = '\0';
        pcVar6[1] = '\0';
        return;
      }
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    vermelho_b_estado_13();
    return;
  }
  sub_33404();
  while( true ) {
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_0C0DA();
    uVar2 = 8;
    uVar5 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar5 = -uVar5;
      uVar2 = 4;
    }
    if (uVar5 < 8) {
      uVar2 = 0;
    }
    uVar5 = uVar2 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar5 = uVar2 | 1;
    }
    unaff_D6w = uVar5 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00033694 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00033696 + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_00033916;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_00033846, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_000339e6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00033618();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x33b26;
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
      FUN_00033618();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00033618();
      return;
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $33550 */
void vermelho_b_estado_13(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  undefined **ppuVar5;
  int obj;
  
  while( true ) {
    sub_0C0DA();
    uVar1 = 8;
    uVar4 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar4 = -uVar4;
      uVar1 = 4;
    }
    if (uVar4 < 8) {
      uVar1 = 0;
    }
    uVar4 = uVar1 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar4 = uVar1 | 1;
    }
    unaff_D6w = uVar4 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00033694 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00033696 + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_00033916;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_00033846, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_000339e6;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00033618();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x33b26;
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
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar3 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar3 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_00033618();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00033618();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $335FC */
void sub_335FC(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $33604 */
void vermelho_b_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $33A22 */
/* WARNING: Control flow encountered bad instruction data */

void vermelho_b_estado_33(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

/* $33C18 */
void sub_33C18(void)

{
  int obj;
  
  sub_33C6A();
  *(undefined1 *)(obj + 0xbf) = 0x20;
  return;
}

/* $33C22 */
void sub_33C22(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_33C6A();
  *(undefined1 *)(obj + 0xbf) = 0x21;
  return;
}

/* $33C34 */
void sub_33C34(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_33C6A();
  *(undefined1 *)(obj + 0xbf) = 0x22;
  return;
}

/* $33C46 */
void sub_33C46(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_33C6A();
  *(undefined1 *)(obj + 0xbf) = 0x22;
  return;
}

/* $33C58 */
void sub_33C58(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x18;
  sub_33C6A();
  *(undefined1 *)(obj + 0xbf) = 0x22;
  return;
}

/* $33C6A */
void sub_33C6A(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = dragao_vermelho_c;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x44;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $33CB4  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void dragao_vermelho_c(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  short sVar4;
  ushort uVar5;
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
  
  sVar4 = (short)unaff_D3;
  if (magia_em_curso != '\0') {
    sub_0A8A0();
    return;
  }
  if (((obj[ESPERA] != 0) && (obj[ESPERA] = obj[ESPERA] - 1, (obj[COLISAO] & 0xc0) == 0)) &&
     (7 < obj[ESPERA])) {
    obj[ESPERA] = 7;
  }
  bVar1 = *obj;
  *obj = bVar1 & 0xfb;
  if ((bVar1 & 4) != 0) {
    sub_0CBDE();
    return;
  }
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_000343a0;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_000343a0;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00033da0;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00033f02:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((uVar9 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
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
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00033f02;
        sVar4 = 0;
        sVar2 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar2 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar2)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
        goto LAB_00033f02;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00033ff6();
          return;
        }
      }
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
        sVar2 = sub_33F7E();
        if (-1 < sVar2) {
          FUN_00033ff6();
          return;
        }
      }
      else {
        sVar2 = sub_33F7E();
        if (-1 < sVar2) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00033ff6();
          return;
        }
      }
      obj[0x3c] = 0;
      sVar2 = 0x30;
      obj[ALVO_VEL_X] = 3;
      obj[0x45] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < -sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_00034164;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto vermelho_c_estado_32;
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
  case 0x20:
vermelho_c_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      uVar5 = 8;
      uVar7 = uVar9 - *(ushort *)(obj + Z);
      if (uVar9 < *(ushort *)(obj + Z)) {
        uVar7 = -uVar7;
        uVar5 = 4;
      }
      if (uVar7 < 8) {
        uVar5 = 0;
      }
      uVar9 = uVar5 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar9 = uVar5 | 1;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00034690();
          return;
        }
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar4 * 4)))();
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

/* $33CF0 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void sub_33CF0(void)

{
  byte bVar1;
  short sVar2;
  undefined2 uVar3;
  short sVar4;
  ushort uVar5;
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
  
  sVar4 = (short)unaff_D3;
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_000343a0;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_000343a0;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x00033da0;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_00033f02:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((uVar9 < 3) && (sVar4 != 0)) {
          if (sVar4 < 0) {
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
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_00033f02;
        sVar4 = 0;
        sVar2 = 2;
        sVar8 = 6;
        pcVar10 = (char *)&vaga_p1_esquerda;
        puVar13 = &objeto_jogador2;
        puVar15 = (undefined4 *)0xffffc000;
        if (*(char *)(iVar14 + 1) != '\x02') {
          sVar2 = 6;
          sVar8 = 2;
          pcVar10 = (char *)&vaga_p2_esquerda;
          puVar13 = (undefined4 *)0xffffc000;
          puVar15 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(iVar14 + sVar2)) && ((*pcVar10 == '\0' || (pcVar10[1] == '\0'))))
        goto LAB_00033f02;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00033ff6();
          return;
        }
      }
      if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
        sVar2 = sub_33F7E();
        if (-1 < sVar2) {
          FUN_00033ff6();
          return;
        }
      }
      else {
        sVar2 = sub_33F7E();
        if (-1 < sVar2) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00033ff6();
          return;
        }
      }
      obj[0x3c] = 0;
      sVar2 = 0x30;
      obj[ALVO_VEL_X] = 3;
      obj[0x45] = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < -sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_00034164;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto vermelho_c_estado_32;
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
  case 0x20:
vermelho_c_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar11) {
          pbVar11[0] = 0;
          pbVar11[1] = 0;
          return;
        }
        pbVar11 = pbVar11 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      uVar5 = 8;
      uVar7 = uVar9 - *(ushort *)(obj + Z);
      if (uVar9 < *(ushort *)(obj + Z)) {
        uVar7 = -uVar7;
        uVar5 = 4;
      }
      if (uVar7 < 8) {
        uVar5 = 0;
      }
      uVar9 = uVar5 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar9 = uVar5 | 1;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00034690();
          return;
        }
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar4 * 4)))();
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

/* $33DCA */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void vermelho_c_estado_00(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_c_estado_25();
    if (-1 < sVar5) {
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00034690:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      ia_distancias();
      script_com_caixa_salvando();
      cVar2 = sub_0ADB2();
      if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
        *(undefined1 *)(obj + 0x25) = 1;
      }
      desenha_base_centro();
      return;
    }
LAB_00033e08:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_c_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_000343a0;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00033da0;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x40;
    puVar10 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00033f02:
      puVar9 = puVar10;
      uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((uVar7 < 3) && (sVar5 != 0)) {
        if (sVar5 < 0) {
          unaff_D3 = (uint)uVar3;
          if (-1 < (short)uVar3) {
LAB_00033f32:
            if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
              uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
              if ((int)((uint)uVar7 << 0x10) < 0) {
                uVar7 = -uVar7;
              }
              if (uVar7 < 0xa0) {
                vermelho_c_estado_40();
                return;
              }
            }
          }
        }
        else {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00033f32;
          }
        }
      }
    }
    else {
      sVar5 = -0x40;
      puVar10 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00033f02;
      sVar5 = 0;
      sVar1 = 2;
      sVar6 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar9 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar6 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar9 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
      goto LAB_00033f02;
      uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000346f0 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000346f0 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00033ff6();
        return;
      }
    }
    if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
      sVar1 = sub_33F7E();
      if (-1 < sVar1) {
        FUN_00033ff6();
        return;
      }
    }
    else {
      sVar1 = sub_33F7E();
      if (-1 < sVar1) {
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        FUN_00033ff6();
        return;
      }
    }
    *(undefined1 *)(obj + 0x3c) = 0;
    sVar1 = 0x30;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    if (-1 < -sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -0x30;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + ALVO_VEL_X)) {
      if (-1 < sVar5) goto LAB_00034144;
LAB_00034164:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00034690;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_00033e08;
    }
    if (-1 < sVar5) goto LAB_00034164;
LAB_00034144:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00034690;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00033e08;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00034690;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
      uVar4 = 64000;
      if (*(char *)(obj + ESTADO) != '\x04') {
        uVar4 = 0xf800;
      }
      *(undefined2 *)(obj + VEL_Y) = uVar4;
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
      FUN_00034690();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00034690();
      return;
    }
FUN_00033da0:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $33E22 */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void vermelho_c_estado_01(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  while( true ) {
    vermelho_c_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_00033da0:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      vermelho_c_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00034690;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00033f02:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00033f32:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_c_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00033f32;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00033f02;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00033f02;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00033ff6();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          FUN_00033ff6();
          return;
        }
      }
      else {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00033ff6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) goto LAB_00034144;
      }
      else if (-1 < sVar5) {
LAB_00034144:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00034690;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00034690;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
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
            FUN_00034690();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_00034690();
            return;
          }
          goto FUN_00033da0;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_00033e08;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00034690:
            acelera_x();
            acelera_z();
            gravidade();
            integra_posicao();
            colisao_cenario();
            ia_distancias();
            script_com_caixa_salvando();
            cVar2 = sub_0ADB2();
            if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
              *(undefined1 *)(obj + 0x25) = 1;
            }
            desenha_base_centro();
            return;
          }
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
    }
LAB_00033e08:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar5 * 4)))();
  return;
}

/* $33F7E */
undefined4 sub_33F7E(void)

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
      if (unaff_D2w == 0) goto sub_33FC4;
      uVar3 = 2;
      goto LAB_00033fc8;
    }
    uVar3 = unaff_D6w | 2;
    uVar2 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar2 = -unaff_D2w;
    }
    if (0xf < uVar2) {
      if ((unaff_D7b != '\0') && (0x4f < (ushort)-in_D1w)) {
        return 0xffffffff;
      }
      goto LAB_00033fd8;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
sub_33FC4:
    uVar3 = 1;
LAB_00033fc8:
    uVar3 = unaff_D6w | uVar3;
    if (unaff_D2w == 0) goto LAB_00033fd8;
  }
  if ((short)unaff_D2w < 0) {
    uVar3 = uVar3 | 4;
  }
  else {
    uVar3 = uVar3 | 8;
  }
LAB_00033fd8:
  sVar1 = (uVar3 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_00034714 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_00034716 + sVar1);
  return 0;
}

/* $33FB4 */
undefined4 sub_33FB4(void)

{
  short sVar1;
  undefined4 uVar2;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar3;
  ushort uVar4;
  ushort unaff_D6w;
  char unaff_D7b;
  int obj;
  
  if (*(char *)(obj + ESPERA) != '\0') {
    uVar2 = sub_33FC4();
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    return uVar2;
  }
  if ((ushort)-in_D1w < 0x10) {
    if (unaff_D2w == 0) {
      uVar4 = 1;
    }
    else {
      uVar4 = 2;
    }
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_00033fd8;
  }
  else {
    uVar4 = unaff_D6w | 2;
    uVar3 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar3 = -unaff_D2w;
    }
    if (0xf < uVar3) {
      if ((unaff_D7b != '\0') && (0x4f < (ushort)-in_D1w)) {
        return 0xffffffff;
      }
      goto LAB_00033fd8;
    }
    unaff_D2w = -unaff_D2w;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00033fd8:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_00034714 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_00034716 + sVar1);
  return 0;
}

/* $33FC4 */
undefined4 sub_33FC4(void)

{
  short sVar1;
  short unaff_D2w;
  ushort unaff_D6w;
  ushort uVar2;
  int obj;
  
  uVar2 = unaff_D6w | 1;
  if (unaff_D2w != 0) {
    if (unaff_D2w < 0) {
      uVar2 = unaff_D6w | 5;
    }
    else {
      uVar2 = unaff_D6w | 9;
    }
  }
  sVar1 = (uVar2 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_00034714 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_00034716 + sVar1);
  return 0;
}

/* $340D6 */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void sub_340D6(void)

{
  short sVar1;
  char cVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint unaff_D3;
  short sVar6;
  ushort uVar7;
  short unaff_D7w;
  char *pcVar8;
  undefined **ppuVar9;
  int unaff_A4;
  undefined4 *puVar10;
  undefined4 *a5;
  int obj;
  
  *(undefined1 *)(obj + 0x3c) = 1;
  sVar1 = -0x60;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
  ppuVar9 = &PTR_DAT_00034a1c;
LAB_000340ea:
  *(undefined ***)(obj + SCRIPT) = ppuVar9;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < unaff_D7w) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(a5 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  sVar1 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar6 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar1 < 0) goto LAB_00034144;
  }
  else if (-1 < sVar1) {
LAB_00034144:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_00033da0;
            FUN_00034690();
            return;
          }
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
          FUN_00034690();
          return;
        }
        goto code_r0x00034690;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00033e08;
    }
    goto code_r0x00034690;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00034690:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
LAB_00033e08:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_c_estado_25();
    if (-1 < sVar6) {
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar6 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00033da0:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_c_estado_25();
    if (-1 < sVar6) goto LAB_000343a0;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00034690;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar6 = -0x40;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 != vaga_p1_esquerda) && (sVar6 = 0x40, cVar2 != vaga_p1_direita)) {
    sVar6 = -0x40;
    puVar10 = &objeto_jogador2;
    if ((cVar2 != vaga_p2_esquerda) && (sVar6 = 0x40, cVar2 != vaga_p2_direita)) {
      sVar6 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      a5 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        a5 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar1) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
        uVar3 = *(short *)(a5 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00033ff6();
          return;
        }
        goto LAB_00033f56;
      }
    }
  }
  a5 = puVar10;
  uVar3 = (sVar6 + *(short *)(a5 + 0xb)) - *(short *)(obj + X_BASE);
  uVar7 = *(short *)(a5 + 0xc) - *(short *)(obj + Z_BASE);
  if ((short)uVar7 < 0) {
    uVar7 = -uVar7;
  }
  unaff_D3 = (uint)uVar7;
  if ((uVar7 < 3) && (sVar6 != 0)) {
    if (sVar6 < 0) {
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00033f56;
    }
    else {
      unaff_D3 = (uint)uVar3;
      if (-1 < (short)uVar3) goto LAB_00033f56;
      unaff_D3 = (uint)(ushort)-uVar3;
    }
    if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (uVar7 < 0xa0) {
        vermelho_c_estado_40();
        return;
      }
    }
  }
LAB_00033f56:
  if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_33F7E();
    if (-1 < sVar1) {
      FUN_00033ff6();
      return;
    }
  }
  else {
    sVar1 = sub_33F7E();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_00033ff6();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x30;
  unaff_D7w = -sVar6;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_000349d2;
  goto LAB_000340ea;
}

/* $3412C */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void vermelho_c_estado_02(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x0003412c:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_00034144;
  }
  else if (-1 < sVar7) {
LAB_00034144:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
            uVar4 = 64000;
            if (*(char *)(obj + ESTADO) != '\x04') {
              uVar4 = 0xf800;
            }
            *(undefined2 *)(obj + VEL_Y) = uVar4;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          }
          if ((*(byte *)(obj + COLISAO) & 0x10) != 0) {
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_00033da0;
            FUN_00034690();
            return;
          }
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
          FUN_00034690();
          return;
        }
        goto code_r0x00034690;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_00033e08;
    }
    goto code_r0x00034690;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00034690:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
  }
LAB_00033e08:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    vermelho_c_estado_25();
    if (-1 < sVar1) {
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00033da0:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_c_estado_25();
    if (-1 < sVar1) goto LAB_000343a0;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00034690;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x40;
  puVar10 = (undefined4 *)0xffffc000;
  if ((cVar2 != vaga_p1_esquerda) && (sVar7 = 0x40, cVar2 != vaga_p1_direita)) {
    sVar7 = -0x40;
    puVar10 = &objeto_jogador2;
    if ((cVar2 != vaga_p2_esquerda) && (sVar7 = 0x40, cVar2 != vaga_p2_direita)) {
      sVar7 = 0;
      sVar1 = 2;
      sVar5 = 6;
      pcVar8 = &vaga_p1_esquerda;
      puVar9 = &objeto_jogador2;
      puVar10 = (undefined4 *)0xffffc000;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar1 = 6;
        sVar5 = 2;
        pcVar8 = &vaga_p2_esquerda;
        puVar9 = (undefined4 *)0xffffc000;
        puVar10 = &objeto_jogador2;
      }
      if ((*(short *)(unaff_A4 + sVar1) < 0) || ((*pcVar8 != '\0' && (pcVar8[1] != '\0')))) {
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar5);
        if ((*(uint *)(unaff_A4 + sVar5) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00033ff6();
          return;
        }
        goto LAB_00033f56;
      }
    }
  }
  puVar9 = puVar10;
  uVar3 = (sVar7 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
  uVar6 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
  if ((short)uVar6 < 0) {
    uVar6 = -uVar6;
  }
  unaff_D3 = (uint)uVar6;
  if ((uVar6 < 3) && (sVar7 != 0)) {
    if (sVar7 < 0) {
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00033f56;
    }
    else {
      unaff_D3 = (uint)uVar3;
      if (-1 < (short)uVar3) goto LAB_00033f56;
      unaff_D3 = (uint)(ushort)-uVar3;
    }
    if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
      uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar6 << 0x10) < 0) {
        uVar6 = -uVar6;
      }
      if (uVar6 < 0xa0) {
        vermelho_c_estado_40();
        return;
      }
    }
  }
LAB_00033f56:
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_33F7E();
    if (-1 < sVar1) {
      FUN_00033ff6();
      return;
    }
  }
  else {
    sVar1 = sub_33F7E();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_00033ff6();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x30;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < -sVar7) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -0x30;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x0003412c;
}

/* $34196 */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void vermelho_c_estado_03(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  do {
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00034690:
        acelera_x();
        acelera_z();
        gravidade();
        integra_posicao();
        colisao_cenario();
        ia_distancias();
        script_com_caixa_salvando();
        cVar2 = sub_0ADB2();
        if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
          *(undefined1 *)(obj + 0x25) = 1;
        }
        desenha_base_centro();
        return;
      }
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
LAB_00033e08:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000343a0;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_00033da0:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_c_estado_25();
        if (-1 < sVar5) {
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00034690;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00033f02:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00033f32:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_c_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00033f32;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00033f02;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00033f02;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00033ff6();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          FUN_00033ff6();
          return;
        }
      }
      else {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00033ff6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) {
LAB_00034144:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00034690;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00034690;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
              uVar4 = 64000;
              if (*(char *)(obj + ESTADO) != '\x04') {
                uVar4 = 0xf800;
              }
              *(undefined2 *)(obj + VEL_Y) = uVar4;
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
              FUN_00034690();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00034690();
              return;
            }
            goto FUN_00033da0;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00033e08;
        }
      }
      else if (-1 < sVar5) goto LAB_00034144;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $341DC */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void sub_341DC(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 5;
LAB_000341ea:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0x10;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x00034690:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar2 = sub_0ADB2();
    if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
    uVar4 = 64000;
    if (*(char *)(obj + ESTADO) != '\x04') {
      uVar4 = 0xf800;
    }
    *(undefined2 *)(obj + VEL_Y) = uVar4;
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
    FUN_00034690();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00034690();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_c_estado_25();
    if (-1 < sVar5) {
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00034690;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      vermelho_c_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000343a0;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00033f02:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00033f32:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_c_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00033f32;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00033f02;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00033f02;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00033ff6();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          FUN_00033ff6();
          return;
        }
      }
      else {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00033ff6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_00034164;
LAB_00034144:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00034690;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_000341ea;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_00034144;
LAB_00034164:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00034690;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $3421E */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void vermelho_c_estado_04(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  
code_r0x0003421e:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x00034690:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    script_com_caixa_salvando();
    cVar2 = sub_0ADB2();
    if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
      *(undefined1 *)(obj + 0x25) = 1;
    }
    desenha_base_centro();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
    uVar4 = 64000;
    if (*(char *)(obj + ESTADO) != '\x04') {
      uVar4 = 0xf800;
    }
    *(undefined2 *)(obj + VEL_Y) = uVar4;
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
    FUN_00034690();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00034690();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    vermelho_c_estado_25();
    if (-1 < sVar5) {
LAB_000343a0:
                    /* WARNING: Could not recover jumptable at 0x000343ac. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_0343ae_000347f4 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00034690;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      vermelho_c_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_000343a0;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00034690;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar10 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00033f02:
        puVar9 = puVar10;
        uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((uVar7 < 3) && (sVar5 != 0)) {
          if (sVar5 < 0) {
            unaff_D3 = (uint)uVar3;
            if (-1 < (short)uVar3) {
LAB_00033f32:
              if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                if ((int)((uint)uVar7 << 0x10) < 0) {
                  uVar7 = -uVar7;
                }
                if (uVar7 < 0xa0) {
                  vermelho_c_estado_40();
                  return;
                }
              }
            }
          }
          else {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00033f32;
            }
          }
        }
      }
      else {
        sVar5 = -0x40;
        puVar10 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00033f02;
        sVar5 = 0;
        sVar1 = 2;
        sVar6 = 6;
        pcVar8 = &vaga_p1_esquerda;
        puVar9 = &objeto_jogador2;
        puVar10 = (undefined4 *)0xffffc000;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar1 = 6;
          sVar6 = 2;
          pcVar8 = &vaga_p2_esquerda;
          puVar9 = (undefined4 *)0xffffc000;
          puVar10 = &objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
        goto LAB_00033f02;
        uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000346f0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000346f0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00033ff6();
          return;
        }
      }
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          FUN_00033ff6();
          return;
        }
      }
      else {
        sVar1 = sub_33F7E();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00033ff6();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x30;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < -sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -0x30;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_00034164;
LAB_00034144:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00034690;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x0003421e;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_00034144;
LAB_00034164:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00034690;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $342FC */
void vermelho_c_estado_24(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  undefined **ppuVar5;
  int obj;
  
  while (*(char *)(obj + PASSO_DO_SCRIPT) != '\0') {
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar3 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar3 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_00034690();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00034690();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_0C0DA();
    uVar1 = 8;
    uVar4 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar4 = -uVar4;
      uVar1 = 4;
    }
    if (uVar4 < 8) {
      uVar1 = 0;
    }
    uVar4 = uVar1 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar4 = uVar1 | 1;
    }
    unaff_D6w = uVar4 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00034714 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00034716 + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_00034996;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_000348c6, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_00034a66;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00034690();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x34ba6;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $34384 */
void vermelho_c_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $343AE */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void vermelho_c_estado_40(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034ab8;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ACEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ACEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_00033da0:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_c_estado_25();
        if (-1 < sVar5) goto LAB_000343a0;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00033e08:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000343a0;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00033da0;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00033f02:
          puVar9 = puVar10;
          uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((uVar7 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_00033f32:
                if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                  uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar7 << 0x10) < 0) {
                    uVar7 = -uVar7;
                  }
                  if (uVar7 < 0xa0) {
                    vermelho_c_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_00033f32;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00033f02;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00033f02;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000346f0 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000346f0 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00033ff6();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_33F7E();
          if (-1 < sVar1) {
            FUN_00033ff6();
            return;
          }
        }
        else {
          sVar1 = sub_33F7E();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00033ff6();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x30;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < sVar5) goto LAB_00034144;
LAB_00034164:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00033e08;
        }
        if (-1 < sVar5) goto LAB_00034164;
LAB_00034144:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00033e08;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
          uVar4 = 64000;
          if (*(char *)(obj + ESTADO) != '\x04') {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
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
          FUN_00034690();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00034690();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar11 = false;
    sub_0C18E();
    if (bVar11) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_3207C();
    }
    FUN_00034690();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $343E0 */
/* WARNING: Removing unreachable block (ram,0x000341bc) */

void vermelho_c_estado_15(void)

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
  undefined4 *puVar9;
  int unaff_A4;
  undefined4 *puVar10;
  int obj;
  bool bVar11;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_00033da0:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034818;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        vermelho_c_estado_25();
        if (-1 < sVar5) goto LAB_000343a0;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_00033e08:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        vermelho_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_000343a0;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_00033da0;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar10 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_00033f02:
          puVar9 = puVar10;
          uVar3 = (sVar5 + *(short *)(puVar9 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar9 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((uVar7 < 3) && (sVar5 != 0)) {
            if (sVar5 < 0) {
              unaff_D3 = (uint)uVar3;
              if (-1 < (short)uVar3) {
LAB_00033f32:
                if ((0xf < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
                  uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
                  if ((int)((uint)uVar7 << 0x10) < 0) {
                    uVar7 = -uVar7;
                  }
                  if (uVar7 < 0xa0) {
                    vermelho_c_estado_40();
                    return;
                  }
                }
              }
            }
            else {
              unaff_D3 = (uint)uVar3;
              if ((short)uVar3 < 0) {
                unaff_D3 = (uint)(ushort)-uVar3;
                goto LAB_00033f32;
              }
            }
          }
        }
        else {
          sVar5 = -0x40;
          puVar10 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_00033f02;
          sVar5 = 0;
          sVar1 = 2;
          sVar6 = 6;
          pcVar8 = &vaga_p1_esquerda;
          puVar9 = &objeto_jogador2;
          puVar10 = (undefined4 *)0xffffc000;
          if (*(char *)(unaff_A4 + 1) != '\x02') {
            sVar1 = 6;
            sVar6 = 2;
            pcVar8 = &vaga_p2_esquerda;
            puVar9 = (undefined4 *)0xffffc000;
            puVar10 = &objeto_jogador2;
          }
          if ((-1 < *(short *)(unaff_A4 + sVar1)) && ((*pcVar8 == '\0' || (pcVar8[1] == '\0'))))
          goto LAB_00033f02;
          uVar3 = *(short *)(puVar9 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000346f0 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000346f0 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00033ff6();
            return;
          }
        }
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_33F7E();
          if (-1 < sVar1) {
            FUN_00033ff6();
            return;
          }
        }
        else {
          sVar1 = sub_33F7E();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00033ff6();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x30;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000349d2;
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
        *(undefined2 *)(obj + ACEL_X) = 0x80;
        if (-1 < -sVar5) {
          *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          sVar1 = -0x30;
        }
        *(short *)(obj + 0x3a) = *(short *)(puVar9 + 0xb) + sVar1;
        *(undefined1 *)(obj + ESTADO) = 2;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
        if (-1 < *(short *)(obj + ALVO_VEL_X)) {
          if (-1 < sVar5) goto LAB_00034144;
LAB_00034164:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b32;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_00033e08;
        }
        if (-1 < sVar5) goto LAB_00034164;
LAB_00034144:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_00033e08;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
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
          uVar4 = 64000;
          if (*(char *)(obj + ESTADO) != '\x04') {
            uVar4 = 0xf800;
          }
          *(undefined2 *)(obj + VEL_Y) = uVar4;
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
          FUN_00034690();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034b4c;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00034690();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar11 = false;
    sub_0C18E();
    if (bVar11) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_3207C();
    }
    FUN_00034690();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $34432 */
void sub_34432(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_00034c42;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_3447C();
  return;
}

/* $34466 */
void vermelho_c_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_00033da0();
    return;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar1 = sub_0ADB2();
  if ((cVar1 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $3447C */
void sub_3447C(void)

{
  short sVar1;
  char *pcVar2;
  int obj;
  
  pcVar2 = &montarias_livres;
  sVar1 = 0xf;
  do {
    if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar2) {
      pcVar2[0] = '\0';
      pcVar2[1] = '\0';
      return;
    }
    pcVar2 = pcVar2 + 2;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  vermelho_c_estado_13();
  return;
}

/* $34498 */
void sub_34498(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00034bee;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $344D6 */
void vermelho_c_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_34498();
  bVar1 = false;
  sub_0C18E();
  if (bVar1) {
    *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
    *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
    *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
    *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4) = *(undefined1 *)(obj + DIRECAO_B7_COSTAS_B4);
    *(undefined1 *)(obj + ENERGIA) = *(undefined1 *)(obj + 0xf0);
    *(undefined1 *)(obj + 0x7a) = *(undefined1 *)(obj + 0x7a);
    *(undefined1 *)(obj + 0x5b) = *(undefined1 *)(obj + 0x5b);
    *(byte *)(obj + VARIANTE) = *(byte *)(obj + 0xbf);
    (**(code **)((int)&PTR_sub_01c80a_00034700 +
                (int)(short)((*(byte *)(obj + 0xbf) & 0xf) * 4)))();
  }
  return;
}

/* $3452C */
void vermelho_c_estado_06(void)

{
  short sVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar5;
  char *pcVar6;
  undefined **ppuVar7;
  int obj;
  bool bVar8;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
      *(undefined2 *)(obj + TEMPORIZADOR) = 0x654;
    }
    *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
    *(undefined1 *)(obj + ESTADO) = 0xc;
    *(undefined **)(obj + SCRIPT) = &DAT_00034c7c;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar6 != '\0') {
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        vermelho_c_estado_12();
        return;
      }
    }
    *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar6[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar8 = false;
      sub_0C9BC();
      if (!bVar8) {
        FUN_00034690();
        return;
      }
      pcVar6 = &montarias_livres;
      sVar1 = 0xf;
      do {
        if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar6) {
          pcVar6[0] = '\0';
          pcVar6[1] = '\0';
          return;
        }
        pcVar6 = pcVar6 + 2;
        sVar1 = sVar1 + -1;
      } while (sVar1 != -1);
      vermelho_c_estado_13();
      return;
    }
    sub_3447C();
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 0xd;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      *(undefined2 *)(obj + ACEL_Z) = 0x80;
      sub_0C0DA();
      uVar2 = 8;
      uVar5 = unaff_D6w - *(ushort *)(obj + Z);
      if (unaff_D6w < *(ushort *)(obj + Z)) {
        uVar5 = -uVar5;
        uVar2 = 4;
      }
      if (uVar5 < 8) {
        uVar2 = 0;
      }
      uVar5 = uVar2 | 2;
      if ((camera_x < 0x1200) ||
         ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X))))
         ) {
        uVar5 = uVar2 | 1;
      }
      unaff_D6w = uVar5 * 4;
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00034714 + (short)unaff_D6w) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00034716 + (short)unaff_D6w) * 4;
      ppuVar7 = &PTR_DAT_00034996;
      if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_000348c6, (uVar5 & 8) == 0)) {
        ppuVar7 = &PTR_DAT_00034a66;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar5 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_00034690();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x34ba6;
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
        FUN_00034690();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_00034690();
        return;
      }
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $3453E */
void vermelho_c_estado_32(void)

{
  short sVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar5;
  char *pcVar6;
  undefined **ppuVar7;
  int obj;
  bool bVar8;
  
  if (0x653 < *(ushort *)(obj + TEMPORIZADOR)) {
    *(undefined2 *)(obj + TEMPORIZADOR) = 0x654;
  }
  *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(undefined **)(obj + SCRIPT) = &DAT_00034c7c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar6 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar6 != '\0') {
    pcVar6 = pcVar6 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      vermelho_c_estado_12();
      return;
    }
  }
  *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar6[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_00034690();
      return;
    }
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    do {
      if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar6) {
        pcVar6[0] = '\0';
        pcVar6[1] = '\0';
        return;
      }
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    vermelho_c_estado_13();
    return;
  }
  sub_3447C();
  while( true ) {
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_0C0DA();
    uVar2 = 8;
    uVar5 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar5 = -uVar5;
      uVar2 = 4;
    }
    if (uVar5 < 8) {
      uVar2 = 0;
    }
    uVar5 = uVar2 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar5 = uVar2 | 1;
    }
    unaff_D6w = uVar5 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00034714 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00034716 + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_00034996;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_000348c6, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_00034a66;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00034690();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x34ba6;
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
      FUN_00034690();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00034690();
      return;
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $34588 */
void vermelho_c_estado_12(void)

{
  short sVar1;
  ushort uVar2;
  char cVar3;
  undefined2 uVar4;
  ushort unaff_D6w;
  ushort uVar5;
  char *pcVar6;
  undefined **ppuVar7;
  int obj;
  bool bVar8;
  
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_00034690();
      return;
    }
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    do {
      if (*(char *)(obj + NUMERO_DO_SLOT) == *pcVar6) {
        pcVar6[0] = '\0';
        pcVar6[1] = '\0';
        return;
      }
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    vermelho_c_estado_13();
    return;
  }
  sub_3447C();
  while( true ) {
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
    sub_0C0DA();
    uVar2 = 8;
    uVar5 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar5 = -uVar5;
      uVar2 = 4;
    }
    if (uVar5 < 8) {
      uVar2 = 0;
    }
    uVar5 = uVar2 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar5 = uVar2 | 1;
    }
    unaff_D6w = uVar5 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00034714 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00034716 + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_00034996;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_000348c6, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_00034a66;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00034690();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x34ba6;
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
      FUN_00034690();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00034690();
      return;
    }
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar3 = sub_0ADB2();
  if ((cVar3 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $345C8 */
void vermelho_c_estado_13(void)

{
  ushort uVar1;
  char cVar2;
  undefined2 uVar3;
  ushort unaff_D6w;
  ushort uVar4;
  undefined **ppuVar5;
  int obj;
  
  while( true ) {
    sub_0C0DA();
    uVar1 = 8;
    uVar4 = unaff_D6w - *(ushort *)(obj + Z);
    if (unaff_D6w < *(ushort *)(obj + Z)) {
      uVar4 = -uVar4;
      uVar1 = 4;
    }
    if (uVar4 < 8) {
      uVar1 = 0;
    }
    uVar4 = uVar1 | 2;
    if ((camera_x < 0x1200) ||
       ((camera_x < 0x12c0 && ((ushort)(camera_x + 0xa0) < *(ushort *)(obj + X)))))
    {
      uVar4 = uVar1 | 1;
    }
    unaff_D6w = uVar4 * 4;
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_00034714 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_00034716 + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_00034996;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_000348c6, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_00034a66;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00034690();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x34ba6;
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
      *(undefined2 *)(obj + VEL_Y) = 64000;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    }
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 0xff;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 2;
      if (-1 < *(char *)(obj + VEL_Y)) {
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 3;
      }
      uVar3 = 0xff00;
      if ((*(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x80) == 0) {
        uVar3 = 0x100;
      }
      *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      FUN_00034690();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00034690();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0xd;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    *(undefined2 *)(obj + ACEL_Z) = 0x80;
  }
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  script_com_caixa_salvando();
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $34674 */
void sub_34674(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $3467C */
void vermelho_c_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $34AA2 */
/* WARNING: Control flow encountered bad instruction data */

void vermelho_c_estado_33(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}
