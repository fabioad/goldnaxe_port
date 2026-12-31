/*
 * Golden Axe (Sega System 16B) - Montaria de cauda: livre e com cada inimigo montado
 * Pseudo-C do Ghidra 12.1.3, ROM $2B0AE a $2E3C3. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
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

/* $2B0AE */
/* WARNING: Control flow encountered bad instruction data */

void cria_objeto_2B0AE(void)

{
  undefined2 *obj;
  
  inimigos_vivos = inimigos_vivos + -1;
  if (ram_E039 != 0) {
    switch(ram_E039 & 3) {
    case 0:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 1:
      cria_objeto_2B10C();
      *(undefined1 *)(obj + 0x2e) = 0xff;
      *(undefined1 *)(obj + 0x11) = 0xc;
      obj[0x13] = 0x708 - obj[0x3a];
      obj[0x3a] = 0;
      *(byte *)(obj + VEL_X) = *(byte *)(obj + VEL_X) | 4;
      *(undefined ***)(obj + Z) = &PTR_DAT_0002c244;
      return;
    case 2:
      sub_2E3F4();
      *(undefined1 *)(obj + 0x2e) = 0xff;
      *(undefined1 *)(obj + 0x11) = 0xc;
      obj[0x13] = 0x708 - obj[0x3a];
      obj[0x3a] = 0;
      *(byte *)(obj + VEL_X) = *(byte *)(obj + VEL_X) | 4;
      *(undefined **)(obj + Z) = &DAT_0002f5e4;
      return;
    case 3:
      cria_objeto_317B8();
      *(undefined1 *)(obj + 0x2e) = 0xff;
      *(undefined1 *)(obj + 0x11) = 0xc;
      obj[0x13] = 0x708 - obj[0x3a];
      obj[0x3a] = 0;
      *(byte *)(obj + VEL_X) = *(byte *)(obj + VEL_X) | 4;
      *(undefined **)(obj + Z) = &DAT_00032adc;
      return;
    }
  }
  *obj = 0;
  return;
}

/* $2B0B4 */
/* WARNING: Control flow encountered bad instruction data */

void cria_objeto_2B0B4(void)

{
  undefined2 *obj;
  
  inimigos_vivos = inimigos_vivos + -1;
  if (ram_E0B9 != 0) {
    switch(ram_E0B9 & 3) {
    case 0:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 1:
      cria_objeto_2B10C();
      *(undefined1 *)(obj + 0x2e) = 0xff;
      *(undefined1 *)(obj + 0x11) = 0xc;
      obj[0x13] = 0x708 - obj[0x3a];
      obj[0x3a] = 0;
      *(byte *)(obj + VEL_X) = *(byte *)(obj + VEL_X) | 4;
      *(undefined ***)(obj + Z) = &PTR_DAT_0002c244;
      return;
    case 2:
      sub_2E3F4();
      *(undefined1 *)(obj + 0x2e) = 0xff;
      *(undefined1 *)(obj + 0x11) = 0xc;
      obj[0x13] = 0x708 - obj[0x3a];
      obj[0x3a] = 0;
      *(byte *)(obj + VEL_X) = *(byte *)(obj + VEL_X) | 4;
      *(undefined **)(obj + Z) = &DAT_0002f5e4;
      return;
    case 3:
      cria_objeto_317B8();
      *(undefined1 *)(obj + 0x2e) = 0xff;
      *(undefined1 *)(obj + 0x11) = 0xc;
      obj[0x13] = 0x708 - obj[0x3a];
      obj[0x3a] = 0;
      *(byte *)(obj + VEL_X) = *(byte *)(obj + VEL_X) | 4;
      *(undefined **)(obj + Z) = &DAT_00032adc;
      return;
    }
  }
  *obj = 0;
  return;
}

/* $2B0DC */
void sub_2B0DC(void)

{
  int obj;
  
  cria_objeto_2B10C();
  *(undefined1 *)(obj + 0x5c) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(short *)(obj + TEMPORIZADOR) = 0x708 - *(short *)(obj + PARAMETRO_DE_APARICAO);
  *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
  *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c244;
  return;
}

/* $2B10C */
void cria_objeto_2B10C(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 8;
  sub_2B166();
  *(undefined1 *)(obj + 0xbf) = 0;
  return;
}

/* $2B11E */
void sub_2B11E(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2B166();
  *(undefined1 *)(obj + 0xbf) = 1;
  return;
}

/* $2B130 */
void sub_2B130(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2B166();
  *(undefined1 *)(obj + 0xbf) = 2;
  return;
}

/* $2B142 */
void sub_2B142(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2B166();
  *(undefined1 *)(obj + 0xbf) = 3;
  return;
}

/* $2B154 */
void sub_2B154(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x18;
  sub_2B166();
  *(undefined1 *)(obj + 0xbf) = 4;
  return;
}

/* $2B166 */
void sub_2B166(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = montaria_de_cauda_a;
  *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x23;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2B1B0 */
void sub_2B1B0(void)

{
  int obj;
  bool bVar1;
  
  bVar1 = false;
  sub_0C18E();
  if (bVar1) {
    *(code **)(obj + MANIPULADOR) = montaria_de_cauda_a;
    *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
    *(undefined2 *)(obj + 0x52) = 0xf40c;
    *(undefined1 *)(obj + PALETA) = 0x23;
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
    sub_2B9E8();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  return;
}

/* $2B22E  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void montaria_de_cauda_a(void)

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
    sub_0CBD2();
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002b916;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002b916;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002b31a;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x30;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002bf74;
      }
      else {
        sVar4 = -0x30;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002b47c;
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
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2B4F8();
          if (-1 < sVar2) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar2 = sub_2B4F8();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto cauda_a_estado_32;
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
      if (sVar4 < 0) {
        FUN_0002bbe8();
        return;
      }
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar4 * 4)))();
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
  case 0x20:
cauda_a_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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

/* $2B26A */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void sub_2B26A(void)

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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002b916;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002b916;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002b31a;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x30;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002bf74;
      }
      else {
        sVar4 = -0x30;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002b47c;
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
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2B4F8();
          if (-1 < sVar2) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar2 = sub_2B4F8();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto cauda_a_estado_32;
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
      if (sVar4 < 0) {
        FUN_0002bbe8();
        return;
      }
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar4 * 4)))();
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
  case 0x20:
cauda_a_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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

/* $2B344 */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void cauda_a_estado_00(void)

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
        FUN_0002bbe8();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002bbe8();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_a_estado_25();
    if (-1 < sVar5) {
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x0002bbe8:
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
LAB_0002b382:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cauda_a_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_0002b916;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002b31a;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x30;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002b47c:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002b4d0;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002b4ac;
        }
        goto LAB_0002b4d0;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002b4d0;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0002b4d0;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      ppuVar9 = &PTR_DAT_0002bf74;
    }
    else {
      sVar5 = -0x30;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002b47c;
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
      goto LAB_0002b47c;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0002bc48 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_0002bc48 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002b570();
        return;
      }
LAB_0002b4d0:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2B4F8();
        if (-1 < sVar1) {
          FUN_0002b570();
          return;
        }
      }
      else {
        sVar1 = sub_2B4F8();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002b570();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      ppuVar9 = &PTR_DAT_0002bf2a;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + ALVO_VEL_X)) {
      if (-1 < sVar5) goto LAB_0002b6ba;
LAB_0002b6da:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x0002bbe8;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_0002b382;
    }
    if (-1 < sVar5) goto LAB_0002b6da;
LAB_0002b6ba:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002bbe8;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002b382;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002bbe8;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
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
      FUN_0002bbe8();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0002bbe8();
      return;
    }
FUN_0002b31a:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $2B39C */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void cauda_a_estado_01(void)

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
    cauda_a_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_0002b31a:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      cauda_a_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002bbe8;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002b4ac;
          }
          goto LAB_0002b4d0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002b4d0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002b4d0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002bf74;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002b47c;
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
        goto LAB_0002b47c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002bc48 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002bc48 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002b570();
          return;
        }
LAB_0002b4d0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) goto LAB_0002b6ba;
      }
      else if (-1 < sVar5) {
LAB_0002b6ba:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002bbe8;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002bbe8;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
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
            FUN_0002bbe8();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_0002bbe8();
            return;
          }
          goto FUN_0002b31a;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002b382;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002bbe8:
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
LAB_0002b382:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
  return;
}

/* $2B4F8 */
undefined4 sub_2B4F8(void)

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
      uVar2 = sub_2B53E();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x0002b53e;
      uVar4 = 2;
      goto LAB_0002b542;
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
      goto LAB_0002b552;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0002b53e:
    uVar4 = 1;
LAB_0002b542:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_0002b552;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0002b552:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002bc6c + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002bc6e + sVar1);
  return 0;
}

/* $2B53E */
undefined4 sub_2B53E(void)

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
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002bc6c + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002bc6e + sVar1);
  return 0;
}

/* $2B6A2 */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void cauda_a_estado_02(void)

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
  
code_r0x0002b6a2:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_0002b6ba;
  }
  else if (-1 < sVar7) {
LAB_0002b6ba:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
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
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_0002b31a;
            FUN_0002bbe8();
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
          FUN_0002bbe8();
          return;
        }
        goto code_r0x0002bbe8;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002b382;
    }
    goto code_r0x0002bbe8;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002bbe8:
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
LAB_0002b382:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cauda_a_estado_25();
    if (-1 < sVar1) {
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002b31a:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_a_estado_25();
    if (-1 < sVar1) goto LAB_0002b916;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002bbe8;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x30;
  puVar11 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002b47c:
    puVar10 = puVar11;
    uVar3 = (sVar7 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
    uVar6 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
    if ((short)uVar6 < 0) {
      uVar6 = -uVar6;
    }
    unaff_D3 = (uint)uVar6;
    if ((uVar6 < 3) && (sVar7 != 0)) {
      if (sVar7 < 0) {
        unaff_D3 = (uint)uVar3;
        if (-1 < (short)uVar3) {
LAB_0002b4ac:
          if ((0x4f < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar9 = &PTR_DAT_0002bf74;
              goto LAB_0002b660;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002b4ac;
        }
      }
    }
  }
  else {
    sVar7 = -0x30;
    puVar11 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002b47c;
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
    goto LAB_0002b47c;
    uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_0002bc48 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_0002bc48 +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_0002b570();
      return;
    }
  }
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_2B4F8();
    if (-1 < sVar1) {
      FUN_0002b570();
      return;
    }
  }
  else {
    sVar1 = sub_2B4F8();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0002b570();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar7 = -sVar7;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_0002bf2a;
LAB_0002b660:
  *(undefined ***)(obj + SCRIPT) = ppuVar9;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < sVar7) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x0002b6a2;
}

/* $2B70C */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void cauda_a_estado_03(void)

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
code_r0x0002bbe8:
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
LAB_0002b382:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        cauda_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002b916;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002b31a:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        cauda_a_estado_25();
        if (-1 < sVar5) {
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002bbe8;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002b4ac;
          }
          goto LAB_0002b4d0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002b4d0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002b4d0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002bf74;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002b47c;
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
        goto LAB_0002b47c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002bc48 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002bc48 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002b570();
          return;
        }
LAB_0002b4d0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) {
LAB_0002b6ba:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002bbe8;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002bbe8;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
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
              FUN_0002bbe8();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_0002bbe8();
              return;
            }
            goto FUN_0002b31a;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002b382;
        }
      }
      else if (-1 < sVar5) goto LAB_0002b6ba;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $2B752 */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void sub_2B752(void)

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
  
  *(undefined1 *)(obj + ESTADO) = 5;
LAB_0002b760:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
code_r0x0002bbe8:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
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
    FUN_0002bbe8();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002bbe8();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_a_estado_25();
    if (-1 < sVar5) {
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002bbe8;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002b916;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002b4ac;
          }
          goto LAB_0002b4d0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002b4d0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002b4d0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002bf74;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002b47c;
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
        goto LAB_0002b47c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002bc48 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002bc48 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002b570();
          return;
        }
LAB_0002b4d0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_0002b6da;
LAB_0002b6ba:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002bbe8;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_0002b760;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002b6ba;
LAB_0002b6da:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002bbe8;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2B794 */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void cauda_a_estado_04(void)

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
  
code_r0x0002b794:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x0002bbe8:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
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
    FUN_0002bbe8();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002bbe8();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_a_estado_25();
    if (-1 < sVar5) {
LAB_0002b916:
                    /* WARNING: Could not recover jumptable at 0x0002b922. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02b924_0002bd4c + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002bbe8;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002b916;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002bbe8;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002b4ac;
          }
          goto LAB_0002b4d0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002b4d0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002b4d0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002bf74;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002b47c;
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
        goto LAB_0002b47c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002bc48 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002bc48 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002b570();
          return;
        }
LAB_0002b4d0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_0002b6da;
LAB_0002b6ba:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002bbe8;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x0002b794;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002b6ba;
LAB_0002b6da:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002bbe8;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2B872 */
void cauda_a_estado_24(void)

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
      FUN_0002bbe8();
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
      FUN_0002bbe8();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar2 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar2 * 4)) * 4;
    ppuVar6 = &PTR_DAT_0002beee;
    if (((uVar2 & 4) == 0) && (ppuVar6 = &PTR_DAT_0002be1e, (uVar2 & 8) == 0)) {
      ppuVar6 = &PTR_DAT_0002bfbe;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar6;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar2 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002bbe8();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2c158;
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

/* $2B8FA */
void cauda_a_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $2B924 */
void cauda_a_estado_40(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &switchD_0002b318::caseD_21;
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

/* $2B95E */
/* WARNING: Removing unreachable block (ram,0x0002b732) */

void cauda_a_estado_15(void)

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
FUN_0002b31a:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002bd70;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      cauda_a_estado_25();
      if (-1 < sVar5) goto LAB_0002b916;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_0002b382:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002b916;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002b31a;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002b47c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002b4d0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002b4ac;
          }
          goto LAB_0002b4d0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002b4d0;
LAB_0002b4ac:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002b4d0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002b4d0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002bf74;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002b47c;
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
        goto LAB_0002b47c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002bc48 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002bc48 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002b570();
          return;
        }
LAB_0002b4d0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            FUN_0002b570();
            return;
          }
        }
        else {
          sVar1 = sub_2B4F8();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002b570();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002bf2a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (-1 < *(short *)(obj + ALVO_VEL_X)) {
        if (-1 < sVar5) goto LAB_0002b6ba;
LAB_0002b6da:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002c0d4;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            break;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
        goto LAB_0002b382;
      }
      if (-1 < sVar5) goto LAB_0002b6da;
LAB_0002b6ba:
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002b382;
      }
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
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
        FUN_0002bbe8();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c0fe;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0002bbe8();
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
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $2B982 */
void sub_2B982(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002c20a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_2B9CC();
  return;
}

/* $2B9B6 */
void cauda_a_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_0002b31a();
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

/* $2B9CC */
void sub_2B9CC(void)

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
  cauda_a_estado_13();
  return;
}

/* $2B9E8 */
void sub_2B9E8(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c1a0;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2BA26 */
void cauda_a_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_2B9E8();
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
    (**(code **)((int)&PTR_sub_018ad2_0002bc58 +
                (int)(short)((ushort)*(byte *)(obj + 0xbf) << 2)))();
  }
  return;
}

/* $2BA7A */
void cauda_a_estado_06(void)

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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c244;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar7 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar7 != '\0') {
      pcVar7 = pcVar7 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        cauda_a_estado_12();
        return;
      }
    }
    *pcVar7 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar7[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar9 = false;
      sub_0C9BC();
      if (!bVar9) {
        FUN_0002bbe8();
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
      cauda_a_estado_13();
      return;
    }
    sub_2B9CC();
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar3 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar3 * 4)) * 4;
      ppuVar8 = &PTR_DAT_0002beee;
      if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_0002be1e, (uVar3 & 8) == 0)) {
        ppuVar8 = &PTR_DAT_0002bfbe;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar3 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_0002bbe8();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x2c158;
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
        FUN_0002bbe8();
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
        FUN_0002bbe8();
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

/* $2BA8C */
void cauda_a_estado_32(void)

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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002c244;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar7 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar7 != '\0') {
    pcVar7 = pcVar7 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      cauda_a_estado_12();
      return;
    }
  }
  *pcVar7 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar7[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar9 = false;
    sub_0C9BC();
    if (!bVar9) {
      FUN_0002bbe8();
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
    cauda_a_estado_13();
    return;
  }
  sub_2B9CC();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar3 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar3 * 4)) * 4;
    ppuVar8 = &PTR_DAT_0002beee;
    if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_0002be1e, (uVar3 & 8) == 0)) {
      ppuVar8 = &PTR_DAT_0002bfbe;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar8;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar3 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002bbe8();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2c158;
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
      FUN_0002bbe8();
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
      FUN_0002bbe8();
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

/* $2BAD6 */
void cauda_a_estado_12(void)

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
      FUN_0002bbe8();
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
    cauda_a_estado_13();
    return;
  }
  sub_2B9CC();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar3 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar3 * 4)) * 4;
    ppuVar8 = &PTR_DAT_0002beee;
    if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_0002be1e, (uVar3 & 8) == 0)) {
      ppuVar8 = &PTR_DAT_0002bfbe;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar8;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar3 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002bbe8();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2c158;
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
      FUN_0002bbe8();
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
      FUN_0002bbe8();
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

/* $2BB16 */
void cauda_a_estado_13(void)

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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002bc6c + (short)(uVar2 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002bc6e + (short)(uVar2 * 4)) * 4;
    ppuVar6 = &PTR_DAT_0002beee;
    if (((uVar2 & 4) == 0) && (ppuVar6 = &PTR_DAT_0002be1e, (uVar2 & 8) == 0)) {
      ppuVar6 = &PTR_DAT_0002bfbe;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar6;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar2 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002bbe8();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2c158;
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
      FUN_0002bbe8();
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
      FUN_0002bbe8();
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

/* $2BBCC */
void sub_2BBCC(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $2BBD4 */
void cauda_a_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $2C264 */
void cria_objeto_2C264(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2C29A();
  *(undefined1 *)(obj + 0xbf) = 0x10;
  return;
}

/* $2C276 */
void cria_objeto_2C276(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2C29A();
  *(undefined1 *)(obj + 0xbf) = 0x11;
  return;
}

/* $2C288 */
void sub_2C288(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2C29A();
  *(undefined1 *)(obj + 0xbf) = 0x12;
  return;
}

/* $2C29A */
void sub_2C29A(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = montaria_de_cauda_b;
  *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x23;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2C2E4  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void montaria_de_cauda_b(void)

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
    sub_0CBD2();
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002c9cc;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002c9cc;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002c3d0;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x30;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002c532:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002c586;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002d01a;
      }
      else {
        sVar4 = -0x30;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002c532;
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
        goto LAB_0002c532;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ccf6 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_0002ccf6 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002c626();
          return;
        }
LAB_0002c586:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2C5AE();
          if (-1 < sVar2) {
            FUN_0002c626();
            return;
          }
        }
        else {
          sVar2 = sub_2C5AE();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002c626();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002cfd0;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002c790;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto cauda_b_estado_32;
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
      if (sVar4 < 0) {
        FUN_0002cc96();
        return;
      }
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar4 * 4)))();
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
  case 0x20:
cauda_b_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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

/* $2C320 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void sub_2C320(void)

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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002c9cc;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002c9cc;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002c3d0;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x30;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002c532:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002c586;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002d01a;
      }
      else {
        sVar4 = -0x30;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002c532;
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
        goto LAB_0002c532;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ccf6 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_0002ccf6 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002c626();
          return;
        }
LAB_0002c586:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2C5AE();
          if (-1 < sVar2) {
            FUN_0002c626();
            return;
          }
        }
        else {
          sVar2 = sub_2C5AE();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002c626();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002cfd0;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002c790;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto cauda_b_estado_32;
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
      if (sVar4 < 0) {
        FUN_0002cc96();
        return;
      }
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar4 * 4)))();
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
  case 0x20:
cauda_b_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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

/* $2C3FA */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void cauda_b_estado_00(void)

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
        FUN_0002cc96();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002cc96();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_b_estado_25();
    if (-1 < sVar5) {
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x0002cc96:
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
LAB_0002c438:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cauda_b_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_0002c9cc;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002c3d0;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x30;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002c532:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002c586;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002c562;
        }
        goto LAB_0002c586;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002c586;
LAB_0002c562:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002c586;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0002c586;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      ppuVar9 = &PTR_DAT_0002d01a;
    }
    else {
      sVar5 = -0x30;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002c532;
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
      goto LAB_0002c532;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0002ccf6 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_0002ccf6 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002c626();
        return;
      }
LAB_0002c586:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2C5AE();
        if (-1 < sVar1) {
          FUN_0002c626();
          return;
        }
      }
      else {
        sVar1 = sub_2C5AE();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002c626();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      ppuVar9 = &PTR_DAT_0002cfd0;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + ALVO_VEL_X)) {
      if (-1 < sVar5) goto LAB_0002c770;
LAB_0002c790:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x0002cc96;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_0002c438;
    }
    if (-1 < sVar5) goto LAB_0002c790;
LAB_0002c770:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002cc96;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002c438;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002cc96;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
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
      FUN_0002cc96();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0002cc96();
      return;
    }
FUN_0002c3d0:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $2C452 */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void cauda_b_estado_01(void)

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
    cauda_b_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_0002c3d0:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      cauda_b_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002cc96;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002c532:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002c586;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002c562;
          }
          goto LAB_0002c586;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002c586;
LAB_0002c562:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002c586;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002c586;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002d01a;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002c532;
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
        goto LAB_0002c532;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ccf6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ccf6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002c626();
          return;
        }
LAB_0002c586:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            FUN_0002c626();
            return;
          }
        }
        else {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002c626();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002cfd0;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) goto LAB_0002c770;
      }
      else if (-1 < sVar5) {
LAB_0002c770:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002cc96;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002cc96;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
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
            FUN_0002cc96();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_0002cc96();
            return;
          }
          goto FUN_0002c3d0;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002c438;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002cc96:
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
LAB_0002c438:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
  return;
}

/* $2C5AE */
undefined4 sub_2C5AE(void)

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
      uVar2 = sub_2C5F4();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x0002c5f4;
      uVar4 = 2;
      goto LAB_0002c5f8;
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
      goto LAB_0002c608;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0002c5f4:
    uVar4 = 1;
LAB_0002c5f8:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_0002c608;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0002c608:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002cd12 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002cd14 + sVar1);
  return 0;
}

/* $2C5F4 */
undefined4 sub_2C5F4(void)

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
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002cd12 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002cd14 + sVar1);
  return 0;
}

/* $2C758 */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void cauda_b_estado_02(void)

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
  
code_r0x0002c758:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_0002c770;
  }
  else if (-1 < sVar7) {
LAB_0002c770:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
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
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_0002c3d0;
            FUN_0002cc96();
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
          FUN_0002cc96();
          return;
        }
        goto code_r0x0002cc96;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002c438;
    }
    goto code_r0x0002cc96;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002cc96:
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
LAB_0002c438:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cauda_b_estado_25();
    if (-1 < sVar1) {
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002c3d0:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_b_estado_25();
    if (-1 < sVar1) goto LAB_0002c9cc;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002cc96;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x30;
  puVar11 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002c532:
    puVar10 = puVar11;
    uVar3 = (sVar7 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
    uVar6 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
    if ((short)uVar6 < 0) {
      uVar6 = -uVar6;
    }
    unaff_D3 = (uint)uVar6;
    if ((uVar6 < 3) && (sVar7 != 0)) {
      if (sVar7 < 0) {
        unaff_D3 = (uint)uVar3;
        if (-1 < (short)uVar3) {
LAB_0002c562:
          if ((0x4f < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar9 = &PTR_DAT_0002d01a;
              goto LAB_0002c716;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002c562;
        }
      }
    }
  }
  else {
    sVar7 = -0x30;
    puVar11 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002c532;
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
    goto LAB_0002c532;
    uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_0002ccf6 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_0002ccf6 +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_0002c626();
      return;
    }
  }
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_2C5AE();
    if (-1 < sVar1) {
      FUN_0002c626();
      return;
    }
  }
  else {
    sVar1 = sub_2C5AE();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0002c626();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar7 = -sVar7;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_0002cfd0;
LAB_0002c716:
  *(undefined ***)(obj + SCRIPT) = ppuVar9;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < sVar7) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x0002c758;
}

/* $2C7C2 */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void cauda_b_estado_03(void)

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
code_r0x0002cc96:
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
LAB_0002c438:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        cauda_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002c9cc;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002c3d0:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        cauda_b_estado_25();
        if (-1 < sVar5) {
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002cc96;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002c532:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002c586;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002c562;
          }
          goto LAB_0002c586;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002c586;
LAB_0002c562:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002c586;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002c586;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002d01a;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002c532;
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
        goto LAB_0002c532;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ccf6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ccf6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002c626();
          return;
        }
LAB_0002c586:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            FUN_0002c626();
            return;
          }
        }
        else {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002c626();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002cfd0;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) {
LAB_0002c770:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002cc96;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002cc96;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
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
              FUN_0002cc96();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_0002cc96();
              return;
            }
            goto FUN_0002c3d0;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002c438;
        }
      }
      else if (-1 < sVar5) goto LAB_0002c770;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $2C808 */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void sub_2C808(void)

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
  
  *(undefined1 *)(obj + ESTADO) = 5;
LAB_0002c816:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
code_r0x0002cc96:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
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
    FUN_0002cc96();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002cc96();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_b_estado_25();
    if (-1 < sVar5) {
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002cc96;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_b_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002c9cc;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002c532:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002c586;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002c562;
          }
          goto LAB_0002c586;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002c586;
LAB_0002c562:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002c586;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002c586;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002d01a;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002c532;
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
        goto LAB_0002c532;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ccf6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ccf6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002c626();
          return;
        }
LAB_0002c586:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            FUN_0002c626();
            return;
          }
        }
        else {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002c626();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002cfd0;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_0002c790;
LAB_0002c770:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002cc96;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_0002c816;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002c770;
LAB_0002c790:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002cc96;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2C84A */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void cauda_b_estado_04(void)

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
  
code_r0x0002c84a:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x0002cc96:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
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
    FUN_0002cc96();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002cc96();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_b_estado_25();
    if (-1 < sVar5) {
LAB_0002c9cc:
                    /* WARNING: Could not recover jumptable at 0x0002c9d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02c9da_0002cdf2 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002cc96;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_b_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002c9cc;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002cc96;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002c532:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002c586;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002c562;
          }
          goto LAB_0002c586;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002c586;
LAB_0002c562:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002c586;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002c586;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002d01a;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002c532;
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
        goto LAB_0002c532;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ccf6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ccf6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002c626();
          return;
        }
LAB_0002c586:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            FUN_0002c626();
            return;
          }
        }
        else {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002c626();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002cfd0;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_0002c790;
LAB_0002c770:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002cc96;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x0002c84a;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002c770;
LAB_0002c790:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002cc96;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2C928 */
void cauda_b_estado_24(void)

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
      FUN_0002cc96();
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
      FUN_0002cc96();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0002cf94;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0002cec4, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_0002d064;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002cc96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2d1fe;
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

/* $2C9B0 */
void cauda_b_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $2C9DA */
void cauda_b_estado_40(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &switchD_0002c3ce::caseD_21;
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

/* $2CA14 */
/* WARNING: Removing unreachable block (ram,0x0002c7e8) */

void cauda_b_estado_15(void)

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
FUN_0002c3d0:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002ce16;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      cauda_b_estado_25();
      if (-1 < sVar5) goto LAB_0002c9cc;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_0002c438:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_b_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002c9cc;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002c3d0;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002c532:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002c586;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002c562;
          }
          goto LAB_0002c586;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002c586;
LAB_0002c562:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002c586;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002c586;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002d01a;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002c532;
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
        goto LAB_0002c532;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ccf6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ccf6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002c626();
          return;
        }
LAB_0002c586:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            FUN_0002c626();
            return;
          }
        }
        else {
          sVar1 = sub_2C5AE();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002c626();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002cfd0;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (-1 < *(short *)(obj + ALVO_VEL_X)) {
        if (-1 < sVar5) goto LAB_0002c770;
LAB_0002c790:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002d17a;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            break;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
        goto LAB_0002c438;
      }
      if (-1 < sVar5) goto LAB_0002c790;
LAB_0002c770:
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002c438;
      }
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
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
        FUN_0002cc96();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d1a4;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0002cc96();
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
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $2CA38 */
void sub_2CA38(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002d2b0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_2CA82();
  return;
}

/* $2CA6C */
void cauda_b_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_0002c3d0();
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

/* $2CA82 */
void sub_2CA82(void)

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
  cauda_b_estado_13();
  return;
}

/* $2CA9E */
void sub_2CA9E(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d246;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2CADC */
void cauda_b_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_2CA9E();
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
    (**(code **)(&DAT_0002cd06 + (short)((*(byte *)(obj + 0xbf) & 0xf) * 4)))();
  }
  return;
}

/* $2CB32 */
void cauda_b_estado_06(void)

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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d2ea;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar6 != '\0') {
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        cauda_b_estado_12();
        return;
      }
    }
    *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar6[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar8 = false;
      sub_0C9BC();
      if (!bVar8) {
        FUN_0002cc96();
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
      cauda_b_estado_13();
      return;
    }
    sub_2CA82();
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)unaff_D6w) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)unaff_D6w) * 4;
      ppuVar7 = &PTR_DAT_0002cf94;
      if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0002cec4, (uVar5 & 8) == 0)) {
        ppuVar7 = &PTR_DAT_0002d064;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar5 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_0002cc96();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x2d1fe;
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
        FUN_0002cc96();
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
        FUN_0002cc96();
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

/* $2CB44 */
void cauda_b_estado_32(void)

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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002d2ea;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar6 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar6 != '\0') {
    pcVar6 = pcVar6 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      cauda_b_estado_12();
      return;
    }
  }
  *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar6[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_0002cc96();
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
    cauda_b_estado_13();
    return;
  }
  sub_2CA82();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0002cf94;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0002cec4, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_0002d064;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002cc96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2d1fe;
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
      FUN_0002cc96();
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
      FUN_0002cc96();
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

/* $2CB8E */
void cauda_b_estado_12(void)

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
      FUN_0002cc96();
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
    cauda_b_estado_13();
    return;
  }
  sub_2CA82();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0002cf94;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0002cec4, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_0002d064;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002cc96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2d1fe;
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
      FUN_0002cc96();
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
      FUN_0002cc96();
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

/* $2CBCE */
void cauda_b_estado_13(void)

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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002cd12 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002cd14 + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0002cf94;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0002cec4, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_0002d064;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002cc96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2d1fe;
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
      FUN_0002cc96();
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
      FUN_0002cc96();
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

/* $2CC7A */
void sub_2CC7A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $2CC82 */
void cauda_b_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $2D306 */
void sub_2D306(void)

{
  int obj;
  
  sub_2D358();
  *(undefined1 *)(obj + 0xbf) = 0x20;
  return;
}

/* $2D310 */
void sub_2D310(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2D358();
  *(undefined1 *)(obj + 0xbf) = 0x21;
  return;
}

/* $2D322 */
void sub_2D322(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2D358();
  *(undefined1 *)(obj + 0xbf) = 0x22;
  return;
}

/* $2D334 */
void sub_2D334(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2D358();
  *(undefined1 *)(obj + 0xbf) = 0x23;
  return;
}

/* $2D346 */
void sub_2D346(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x18;
  sub_2D358();
  *(undefined1 *)(obj + 0xbf) = 0x24;
  return;
}

/* $2D358 */
void sub_2D358(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = montaria_de_cauda_c;
  *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x23;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2D3A2  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void montaria_de_cauda_c(void)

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
    sub_0CBD2();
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002da8a;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002da8a;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002d48e;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x30;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002d5f0:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002d644;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002e0e0;
      }
      else {
        sVar4 = -0x30;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002d5f0;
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
        goto LAB_0002d5f0;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ddb4 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_0002ddb4 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002d6e4();
          return;
        }
LAB_0002d644:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2D66C();
          if (-1 < sVar2) {
            FUN_0002d6e4();
            return;
          }
        }
        else {
          sVar2 = sub_2D66C();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002d6e4();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002e096;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002d84e;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto cauda_c_estado_32;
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
      if (sVar4 < 0) {
        FUN_0002dd54();
        return;
      }
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar4 * 4)))();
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
  case 0x20:
cauda_c_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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

/* $2D3DE */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void sub_2D3DE(void)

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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002da8a;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002da8a;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002d48e;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x30;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p1_direita)) {
LAB_0002d5f0:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002d644;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002e0e0;
      }
      else {
        sVar4 = -0x30;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x30, bVar1 == vaga_p2_direita)) goto LAB_0002d5f0;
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
        goto LAB_0002d5f0;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ddb4 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_0002ddb4 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002d6e4();
          return;
        }
LAB_0002d644:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2D66C();
          if (-1 < sVar2) {
            FUN_0002d6e4();
            return;
          }
        }
        else {
          sVar2 = sub_2D66C();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002d6e4();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar12 = &PTR_DAT_0002e096;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar12;
      obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] & 0x7f;
      obj[ACEL_X] = 0;
      obj[0x43] = 0x80;
      if (-1 < sVar4) {
        obj[DIRECAO_B7_COSTAS_B4] = obj[DIRECAO_B7_COSTAS_B4] | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar2 = -sVar2;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar13 + 0xb) + sVar2;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002d84e;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto cauda_c_estado_32;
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
      if (sVar4 < 0) {
        FUN_0002dd54();
        return;
      }
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar4 * 4)))();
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
  case 0x20:
cauda_c_estado_32:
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
    sVar4 = 0xf;
    while (*pbVar11 != 0) {
      pbVar11 = pbVar11 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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

/* $2D4B8 */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void cauda_c_estado_00(void)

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
        FUN_0002dd54();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002dd54();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_c_estado_25();
    if (-1 < sVar5) {
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x0002dd54:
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
LAB_0002d4f6:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cauda_c_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_0002da8a;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002d48e;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x30;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002d5f0:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002d644;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002d620;
        }
        goto LAB_0002d644;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002d644;
LAB_0002d620:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002d644;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0002d644;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      ppuVar9 = &PTR_DAT_0002e0e0;
    }
    else {
      sVar5 = -0x30;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002d5f0;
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
      goto LAB_0002d5f0;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0002ddb4 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_0002ddb4 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002d6e4();
        return;
      }
LAB_0002d644:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2D66C();
        if (-1 < sVar1) {
          FUN_0002d6e4();
          return;
        }
      }
      else {
        sVar1 = sub_2D66C();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002d6e4();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      ppuVar9 = &PTR_DAT_0002e096;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar9;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    *(undefined2 *)(obj + ACEL_X) = 0x80;
    if (-1 < sVar5) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      sVar1 = -sVar1;
    }
    *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
    *(undefined1 *)(obj + ESTADO) = 2;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
    if (-1 < *(short *)(obj + ALVO_VEL_X)) {
      if (-1 < sVar5) goto LAB_0002d82e;
LAB_0002d84e:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x0002dd54;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_0002d4f6;
    }
    if (-1 < sVar5) goto LAB_0002d84e;
LAB_0002d82e:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002dd54;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002d4f6;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002dd54;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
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
      FUN_0002dd54();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0002dd54();
      return;
    }
FUN_0002d48e:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $2D510 */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void cauda_c_estado_01(void)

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
    cauda_c_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_0002d48e:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      cauda_c_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002dd54;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002d5f0:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002d644;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002d620;
          }
          goto LAB_0002d644;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002d644;
LAB_0002d620:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002d644;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002d644;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002e0e0;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002d5f0;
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
        goto LAB_0002d5f0;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ddb4 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ddb4 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002d6e4();
          return;
        }
LAB_0002d644:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            FUN_0002d6e4();
            return;
          }
        }
        else {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002d6e4();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002e096;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) goto LAB_0002d82e;
      }
      else if (-1 < sVar5) {
LAB_0002d82e:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002dd54;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002dd54;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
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
            FUN_0002dd54();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_0002dd54();
            return;
          }
          goto FUN_0002d48e;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002d4f6;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002dd54:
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
LAB_0002d4f6:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
  return;
}

/* $2D66C */
undefined4 sub_2D66C(void)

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
      uVar2 = sub_2D6B2();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x0002d6b2;
      uVar4 = 2;
      goto LAB_0002d6b6;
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
      goto LAB_0002d6c6;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0002d6b2:
    uVar4 = 1;
LAB_0002d6b6:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_0002d6c6;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0002d6c6:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002ddd8 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002ddda + sVar1);
  return 0;
}

/* $2D6B2 */
undefined4 sub_2D6B2(void)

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
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002ddd8 + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002ddda + sVar1);
  return 0;
}

/* $2D816 */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void cauda_c_estado_02(void)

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
  
code_r0x0002d816:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_0002d82e;
  }
  else if (-1 < sVar7) {
LAB_0002d82e:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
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
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_0002d48e;
            FUN_0002dd54();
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
          FUN_0002dd54();
          return;
        }
        goto code_r0x0002dd54;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002d4f6;
    }
    goto code_r0x0002dd54;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002dd54:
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
LAB_0002d4f6:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    cauda_c_estado_25();
    if (-1 < sVar1) {
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002d48e:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_c_estado_25();
    if (-1 < sVar1) goto LAB_0002da8a;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002dd54;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x30;
  puVar11 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002d5f0:
    puVar10 = puVar11;
    uVar3 = (sVar7 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
    uVar6 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
    if ((short)uVar6 < 0) {
      uVar6 = -uVar6;
    }
    unaff_D3 = (uint)uVar6;
    if ((uVar6 < 3) && (sVar7 != 0)) {
      if (sVar7 < 0) {
        unaff_D3 = (uint)uVar3;
        if (-1 < (short)uVar3) {
LAB_0002d620:
          if ((0x4f < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar9 = &PTR_DAT_0002e0e0;
              goto LAB_0002d7d4;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002d620;
        }
      }
    }
  }
  else {
    sVar7 = -0x30;
    puVar11 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002d5f0;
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
    goto LAB_0002d5f0;
    uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_0002ddb4 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_0002ddb4 +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_0002d6e4();
      return;
    }
  }
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_2D66C();
    if (-1 < sVar1) {
      FUN_0002d6e4();
      return;
    }
  }
  else {
    sVar1 = sub_2D66C();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0002d6e4();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar7 = -sVar7;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_0002e096;
LAB_0002d7d4:
  *(undefined ***)(obj + SCRIPT) = ppuVar9;
  *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
  *(undefined2 *)(obj + ACEL_X) = 0x80;
  if (-1 < sVar7) {
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
    sVar1 = -sVar1;
  }
  *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
  *(undefined1 *)(obj + ESTADO) = 2;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  goto code_r0x0002d816;
}

/* $2D880 */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void cauda_c_estado_03(void)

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
code_r0x0002dd54:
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
LAB_0002d4f6:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        cauda_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002da8a;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002d48e:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        cauda_c_estado_25();
        if (-1 < sVar5) {
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002dd54;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002d5f0:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002d644;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002d620;
          }
          goto LAB_0002d644;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002d644;
LAB_0002d620:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002d644;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002d644;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002e0e0;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002d5f0;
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
        goto LAB_0002d5f0;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ddb4 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ddb4 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002d6e4();
          return;
        }
LAB_0002d644:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            FUN_0002d6e4();
            return;
          }
        }
        else {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002d6e4();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002e096;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (sVar5 < 0) {
LAB_0002d82e:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002dd54;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002dd54;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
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
              FUN_0002dd54();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_0002dd54();
              return;
            }
            goto FUN_0002d48e;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002d4f6;
        }
      }
      else if (-1 < sVar5) goto LAB_0002d82e;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $2D8C6 */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void sub_2D8C6(void)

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
  
  *(undefined1 *)(obj + ESTADO) = 5;
LAB_0002d8d4:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
code_r0x0002dd54:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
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
    FUN_0002dd54();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002dd54();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_c_estado_25();
    if (-1 < sVar5) {
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002dd54;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_c_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002da8a;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002d5f0:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002d644;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002d620;
          }
          goto LAB_0002d644;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002d644;
LAB_0002d620:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002d644;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002d644;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002e0e0;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002d5f0;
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
        goto LAB_0002d5f0;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ddb4 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ddb4 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002d6e4();
          return;
        }
LAB_0002d644:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            FUN_0002d6e4();
            return;
          }
        }
        else {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002d6e4();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002e096;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_0002d84e;
LAB_0002d82e:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002dd54;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_0002d8d4;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002d82e;
LAB_0002d84e:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002dd54;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2D908 */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void cauda_c_estado_04(void)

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
  
code_r0x0002d908:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x0002dd54:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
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
    FUN_0002dd54();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002dd54();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    cauda_c_estado_25();
    if (-1 < sVar5) {
LAB_0002da8a:
                    /* WARNING: Could not recover jumptable at 0x0002da96. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02da98_0002deb8 + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002dd54;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_c_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002da8a;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002dd54;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002d5f0:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002d644;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002d620;
          }
          goto LAB_0002d644;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002d644;
LAB_0002d620:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002d644;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002d644;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002e0e0;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002d5f0;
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
        goto LAB_0002d5f0;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ddb4 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ddb4 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002d6e4();
          return;
        }
LAB_0002d644:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            FUN_0002d6e4();
            return;
          }
        }
        else {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002d6e4();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002e096;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        if (-1 < sVar5) goto LAB_0002d84e;
LAB_0002d82e:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002dd54;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x0002d908;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002d82e;
LAB_0002d84e:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002dd54;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2D9E6 */
void cauda_c_estado_24(void)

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
      FUN_0002dd54();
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
      FUN_0002dd54();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0002e05a;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0002df8a, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_0002e12a;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002dd54();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2e2c4;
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

/* $2DA6E */
void cauda_c_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $2DA98 */
void cauda_c_estado_40(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined **)(obj + SCRIPT) = &switchD_0002d48c::caseD_21;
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

/* $2DAD2 */
/* WARNING: Removing unreachable block (ram,0x0002d8a6) */

void cauda_c_estado_15(void)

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
FUN_0002d48e:
    do {
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined **)(obj + SCRIPT) = &DAT_0002dedc;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      cauda_c_estado_25();
      if (-1 < sVar5) goto LAB_0002da8a;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_0002d4f6:
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      cauda_c_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002da8a;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002d48e;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x30;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p1_direita)) {
LAB_0002d5f0:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002d644;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002d620;
          }
          goto LAB_0002d644;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002d644;
LAB_0002d620:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002d644;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002d644;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002e0e0;
      }
      else {
        sVar5 = -0x30;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x30, cVar2 == vaga_p2_direita)) goto LAB_0002d5f0;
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
        goto LAB_0002d5f0;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002ddb4 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002ddb4 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002d6e4();
          return;
        }
LAB_0002d644:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            FUN_0002d6e4();
            return;
          }
        }
        else {
          sVar1 = sub_2D66C();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002d6e4();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002e096;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar9;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      *(undefined2 *)(obj + ACEL_X) = 0x80;
      if (-1 < sVar5) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
        *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
        sVar1 = -sVar1;
      }
      *(short *)(obj + 0x3a) = *(short *)(puVar10 + 0xb) + sVar1;
      *(undefined1 *)(obj + ESTADO) = 2;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      sVar5 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
      if (-1 < *(short *)(obj + ALVO_VEL_X)) {
        if (-1 < sVar5) goto LAB_0002d82e;
LAB_0002d84e:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined **)(obj + SCRIPT) = &DAT_0002e240;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            break;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
        goto LAB_0002d4f6;
      }
      if (-1 < sVar5) goto LAB_0002d84e;
LAB_0002d82e:
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002d4f6;
      }
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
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
        FUN_0002dd54();
        return;
      }
      if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e26a;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ACEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      }
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
        FUN_0002dd54();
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
  cVar2 = sub_0ADB2();
  if ((cVar2 != '\0') && (*(char *)(obj + ESTADO) == '\x03')) {
    *(undefined1 *)(obj + 0x25) = 1;
  }
  desenha_base_centro();
  return;
}

/* $2DAF6 */
void sub_2DAF6(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002e376;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_2DB40();
  return;
}

/* $2DB2A */
void cauda_c_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_0002d48e();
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

/* $2DB40 */
void sub_2DB40(void)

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
  cauda_c_estado_13();
  return;
}

/* $2DB5C */
void sub_2DB5C(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e30c;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2DB9A */
void cauda_c_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_2DB5C();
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
    (**(code **)((int)&PTR_sub_01c80a_0002ddc4 +
                (int)(short)((*(byte *)(obj + 0xbf) & 0xf) * 4)))();
  }
  return;
}

/* $2DBF0 */
void cauda_c_estado_06(void)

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
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e3b0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar6 != '\0') {
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        cauda_c_estado_12();
        return;
      }
    }
    *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar6[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar8 = false;
      sub_0C9BC();
      if (!bVar8) {
        FUN_0002dd54();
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
      cauda_c_estado_13();
      return;
    }
    sub_2DB40();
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)unaff_D6w) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)unaff_D6w) * 4;
      ppuVar7 = &PTR_DAT_0002e05a;
      if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0002df8a, (uVar5 & 8) == 0)) {
        ppuVar7 = &PTR_DAT_0002e12a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar5 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_0002dd54();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x2e2c4;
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
        FUN_0002dd54();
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
        FUN_0002dd54();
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

/* $2DC02 */
void cauda_c_estado_32(void)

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
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002e3b0;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar6 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar6 != '\0') {
    pcVar6 = pcVar6 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      cauda_c_estado_12();
      return;
    }
  }
  *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar6[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_0002dd54();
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
    cauda_c_estado_13();
    return;
  }
  sub_2DB40();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0002e05a;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0002df8a, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_0002e12a;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002dd54();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2e2c4;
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
      FUN_0002dd54();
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
      FUN_0002dd54();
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

/* $2DC4C */
void cauda_c_estado_12(void)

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
      FUN_0002dd54();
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
    cauda_c_estado_13();
    return;
  }
  sub_2DB40();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0002e05a;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0002df8a, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_0002e12a;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002dd54();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2e2c4;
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
      FUN_0002dd54();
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
      FUN_0002dd54();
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

/* $2DC8C */
void cauda_c_estado_13(void)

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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002ddd8 + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002ddda + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0002e05a;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0002df8a, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_0002e12a;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002dd54();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2e2c4;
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
      FUN_0002dd54();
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
      FUN_0002dd54();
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

/* $2DD38 */
void sub_2DD38(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $2DD40 */
void cauda_c_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}
