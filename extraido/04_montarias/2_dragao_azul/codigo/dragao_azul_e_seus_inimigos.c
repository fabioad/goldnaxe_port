/*
 * Golden Axe (Sega System 16B) - Dragao azul (sopro): livre e com cada inimigo montado
 * Pseudo-C do Ghidra 12.1.3, ROM $2E3C4 a $31787. Serve para leitura: nao compila.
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

/* $2E3C4 */
void sub_2E3C4(void)

{
  int obj;
  
  sub_2E3F4();
  *(undefined1 *)(obj + 0x5c) = 0xff;
  *(undefined1 *)(obj + ESTADO) = 0xc;
  *(short *)(obj + TEMPORIZADOR) = 0x708 - *(short *)(obj + PARAMETRO_DE_APARICAO);
  *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
  *(byte *)(obj + OBJETO_ACOPLADO) = *(byte *)(obj + OBJETO_ACOPLADO) | 4;
  *(undefined **)(obj + SCRIPT) = &DAT_0002f5e4;
  return;
}

/* $2E3F4 */
void sub_2E3F4(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 8;
  sub_2E44E();
  *(undefined1 *)(obj + 0xbf) = 0;
  return;
}

/* $2E406 */
void sub_2E406(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2E44E();
  *(undefined1 *)(obj + 0xbf) = 1;
  return;
}

/* $2E418 */
void sub_2E418(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2E44E();
  *(undefined1 *)(obj + 0xbf) = 2;
  return;
}

/* $2E42A */
void sub_2E42A(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2E44E();
  *(undefined1 *)(obj + 0xbf) = 3;
  return;
}

/* $2E43C */
void sub_2E43C(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x18;
  sub_2E44E();
  *(undefined1 *)(obj + 0xbf) = 4;
  return;
}

/* $2E44E */
void sub_2E44E(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = dragao_azul_a;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x43;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2E498 */
void sub_2E498(void)

{
  int obj;
  bool bVar1;
  
  bVar1 = false;
  sub_0C18E();
  if (bVar1) {
    *(code **)(obj + MANIPULADOR) = dragao_azul_a;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
    *(undefined2 *)(obj + 0x52) = 0xf40c;
    *(undefined1 *)(obj + PALETA) = 0x43;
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
    sub_2ED96();
                    /* WARNING: Subroutine does not return */
    aloca_paleta();
  }
  return;
}

/* $2E516  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void dragao_azul_a(void)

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
  undefined **ppuVar11;
  byte *pbVar12;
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
    sub_0CBD8();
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002ebfe;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002ebfe;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002e602;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0002e764:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002e7b8;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_0002f322;
      }
      else {
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0002e764;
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
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2E7E0();
          if (-1 < sVar2) {
            FUN_0002e858();
            return;
          }
        }
        else {
          sVar2 = sub_2E7E0();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002e858();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_0002f2d8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto azul_a_estado_32;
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
  case 0x20:
azul_a_estado_32:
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
    pbVar12 = &montarias_livres;
    sVar4 = 0xf;
    while (*pbVar12 != 0) {
      pbVar12 = pbVar12 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
        azul_a_estado_12();
        return;
      }
    }
    *pbVar12 = obj[NUMERO_DO_SLOT];
    pbVar12[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_0002ef96();
        return;
      }
      pbVar12 = &montarias_livres;
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar12) {
          pbVar12[0] = 0;
          pbVar12[1] = 0;
          return;
        }
        pbVar12 = pbVar12 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar7 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar7 * 4)) * 4;
      ppuVar11 = &PTR_DAT_0002f29c;
      if (((uVar7 & 4) == 0) && (ppuVar11 = &PTR_DAT_0002f1cc, (uVar7 & 8) == 0)) {
        ppuVar11 = &PTR_DAT_0002f36c;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_0002ef96();
          return;
        }
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar4 * 4)))();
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

/* $2E552 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void sub_2E552(void)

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
  undefined **ppuVar11;
  byte *pbVar12;
  undefined4 *puVar13;
  int iVar14;
  undefined4 *puVar15;
  byte *obj;
  bool bVar16;
  
  sVar4 = (short)unaff_D3;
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002ebfe;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002ebfe;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002e602;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0002e764:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002e7b8;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_0002f322;
      }
      else {
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0002e764;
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
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2E7E0();
          if (-1 < sVar2) {
            FUN_0002e858();
            return;
          }
        }
        else {
          sVar2 = sub_2E7E0();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002e858();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_0002f2d8;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto azul_a_estado_32;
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
  case 0x20:
azul_a_estado_32:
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
    pbVar12 = &montarias_livres;
    sVar4 = 0xf;
    while (*pbVar12 != 0) {
      pbVar12 = pbVar12 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
        azul_a_estado_12();
        return;
      }
    }
    *pbVar12 = obj[NUMERO_DO_SLOT];
    pbVar12[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_0002ef96();
        return;
      }
      pbVar12 = &montarias_livres;
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar12) {
          pbVar12[0] = 0;
          pbVar12[1] = 0;
          return;
        }
        pbVar12 = pbVar12 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar7 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar7 * 4)) * 4;
      ppuVar11 = &PTR_DAT_0002f29c;
      if (((uVar7 & 4) == 0) && (ppuVar11 = &PTR_DAT_0002f1cc, (uVar7 & 8) == 0)) {
        ppuVar11 = &PTR_DAT_0002f36c;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_0002ef96();
          return;
        }
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar4 * 4)))();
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

/* $2E62C */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void azul_a_estado_00(void)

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
        FUN_0002ef96();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_0002ef96();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_a_estado_25();
    if (-1 < sVar5) {
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x0002ef96:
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
LAB_0002e66a:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    azul_a_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_0002ebfe;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002e602;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x40;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002e7b8;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002e794;
        }
        goto LAB_0002e7b8;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002e7b8;
LAB_0002e794:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002e7b8;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0002e7b8;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      ppuVar9 = &PTR_DAT_0002f322;
    }
    else {
      sVar5 = -0x40;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
      goto LAB_0002e764;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_0002eff6 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_0002eff6 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002e858();
        return;
      }
LAB_0002e7b8:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2E7E0();
        if (-1 < sVar1) {
          FUN_0002e858();
          return;
        }
      }
      else {
        sVar1 = sub_2E7E0();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002e858();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      ppuVar9 = &PTR_DAT_0002f2d8;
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
      if (-1 < sVar5) goto LAB_0002e9a2;
LAB_0002e9c2:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x0002ef96;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_0002e66a;
    }
    if (-1 < sVar5) goto LAB_0002e9c2;
LAB_0002e9a2:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002ef96;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002e66a;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002ef96;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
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
      FUN_0002ef96();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_0002ef96();
      return;
    }
FUN_0002e602:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $2E684 */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void azul_a_estado_01(void)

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
    azul_a_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_0002e602:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      azul_a_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ef96;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002e7b8;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002e794;
          }
          goto LAB_0002e7b8;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002e7b8;
LAB_0002e794:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002e7b8;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002e7b8;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002f322;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
        goto LAB_0002e764;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002eff6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002eff6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002e858();
          return;
        }
LAB_0002e7b8:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            FUN_0002e858();
            return;
          }
        }
        else {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002e858();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002f2d8;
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
        if (sVar5 < 0) goto LAB_0002e9a2;
      }
      else if (-1 < sVar5) {
LAB_0002e9a2:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002ef96;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002ef96;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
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
            FUN_0002ef96();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_0002ef96();
            return;
          }
          goto FUN_0002e602;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002e66a;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002ef96:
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
LAB_0002e66a:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar5 * 4)))();
  return;
}

/* $2E7E0 */
undefined4 sub_2E7E0(void)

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
      uVar2 = sub_2E826();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x0002e826;
      uVar4 = 2;
      goto LAB_0002e82a;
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
      goto LAB_0002e83a;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0002e826:
    uVar4 = 1;
LAB_0002e82a:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_0002e83a;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0002e83a:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002f01a + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002f01c + sVar1);
  return 0;
}

/* $2E826 */
undefined4 sub_2E826(void)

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
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_0002f01a + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_0002f01c + sVar1);
  return 0;
}

/* $2E98A */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void azul_a_estado_02(void)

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
  
code_r0x0002e98a:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_0002e9a2;
  }
  else if (-1 < sVar7) {
LAB_0002e9a2:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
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
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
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
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_0002e602;
            FUN_0002ef96();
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
          FUN_0002ef96();
          return;
        }
        goto code_r0x0002ef96;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002e66a;
    }
    goto code_r0x0002ef96;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x0002ef96:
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
LAB_0002e66a:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    azul_a_estado_25();
    if (-1 < sVar1) {
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002e602:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_a_estado_25();
    if (-1 < sVar1) goto LAB_0002ebfe;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ef96;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x40;
  puVar11 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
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
LAB_0002e794:
          if ((0x4f < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar9 = &PTR_DAT_0002f322;
              goto LAB_0002e948;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002e794;
        }
      }
    }
  }
  else {
    sVar7 = -0x40;
    puVar11 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
    goto LAB_0002e764;
    uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_0002eff6 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_0002eff6 +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_0002e858();
      return;
    }
  }
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_2E7E0();
    if (-1 < sVar1) {
      FUN_0002e858();
      return;
    }
  }
  else {
    sVar1 = sub_2E7E0();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0002e858();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar7 = -sVar7;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_0002f2d8;
LAB_0002e948:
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
  goto code_r0x0002e98a;
}

/* $2E9F4 */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void azul_a_estado_03(void)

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
code_r0x0002ef96:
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
LAB_0002e66a:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002ebfe;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002e602:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_a_estado_25();
        if (-1 < sVar5) {
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ef96;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002e7b8;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002e794;
          }
          goto LAB_0002e7b8;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002e7b8;
LAB_0002e794:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002e7b8;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002e7b8;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002f322;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
        goto LAB_0002e764;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002eff6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002eff6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002e858();
          return;
        }
LAB_0002e7b8:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            FUN_0002e858();
            return;
          }
        }
        else {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002e858();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002f2d8;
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
LAB_0002e9a2:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002ef96;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x0002ef96;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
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
              FUN_0002ef96();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_0002ef96();
              return;
            }
            goto FUN_0002e602;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002e66a;
        }
      }
      else if (-1 < sVar5) goto LAB_0002e9a2;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $2EA3A */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void sub_2EA3A(void)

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
LAB_0002ea48:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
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
code_r0x0002ef96:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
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
    FUN_0002ef96();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002ef96();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_a_estado_25();
    if (-1 < sVar5) {
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ef96;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      azul_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002ebfe;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002e7b8;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002e794;
          }
          goto LAB_0002e7b8;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002e7b8;
LAB_0002e794:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002e7b8;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002e7b8;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002f322;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
        goto LAB_0002e764;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002eff6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002eff6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002e858();
          return;
        }
LAB_0002e7b8:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            FUN_0002e858();
            return;
          }
        }
        else {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002e858();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002f2d8;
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
        if (-1 < sVar5) goto LAB_0002e9c2;
LAB_0002e9a2:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002ef96;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_0002ea48;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002e9a2;
LAB_0002e9c2:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002ef96;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2EA7C */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void azul_a_estado_04(void)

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
  
code_r0x0002ea7c:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x0002ef96:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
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
    FUN_0002ef96();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_0002ef96();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_a_estado_25();
    if (-1 < sVar5) {
LAB_0002ebfe:
                    /* WARNING: Could not recover jumptable at 0x0002ec0a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02ec0c_0002f0fa + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x0002ef96;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      azul_a_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002ebfe;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x0002ef96;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002e7b8;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002e794;
          }
          goto LAB_0002e7b8;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002e7b8;
LAB_0002e794:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002e7b8;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002e7b8;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_0002f322;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
        goto LAB_0002e764;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_0002eff6 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_0002eff6 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002e858();
          return;
        }
LAB_0002e7b8:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            FUN_0002e858();
            return;
          }
        }
        else {
          sVar1 = sub_2E7E0();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002e858();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0002f2d8;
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
        if (-1 < sVar5) goto LAB_0002e9c2;
LAB_0002e9a2:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x0002ef96;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x0002ea7c;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002e9a2;
LAB_0002e9c2:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x0002ef96;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2EB5A */
void azul_a_estado_24(void)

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
      FUN_0002ef96();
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
      FUN_0002ef96();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar2 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar2 * 4)) * 4;
    ppuVar6 = &PTR_DAT_0002f29c;
    if (((uVar2 & 4) == 0) && (ppuVar6 = &PTR_DAT_0002f1cc, (uVar2 & 8) == 0)) {
      ppuVar6 = &PTR_DAT_0002f36c;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar6;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar2 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002ef96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2f50e;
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

/* $2EBE2 */
void azul_a_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $2EC0C */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void azul_a_estado_40(void)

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
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined4 *)(obj + SCRIPT) = 0x2f3a8;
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
FUN_0002e602:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_a_estado_25();
        if (-1 < sVar5) goto LAB_0002ebfe;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_0002e66a:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002ebfe;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002e602;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002e7b8;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0002e794;
            }
            goto LAB_0002e7b8;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002e7b8;
LAB_0002e794:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002e7b8;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0002e7b8;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar9 = &PTR_DAT_0002f322;
        }
        else {
          sVar5 = -0x40;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
          goto LAB_0002e764;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002eff6 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0002eff6 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002e858();
            return;
          }
LAB_0002e7b8:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2E7E0();
            if (-1 < sVar1) {
              FUN_0002e858();
              return;
            }
          }
          else {
            sVar1 = sub_2E7E0();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002e858();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar9 = &PTR_DAT_0002f2d8;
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
          if (-1 < sVar5) goto LAB_0002e9a2;
LAB_0002e9c2:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_0002e66a;
        }
        if (-1 < sVar5) goto LAB_0002e9c2;
LAB_0002e9a2:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002e66a;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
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
          FUN_0002ef96();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0002ef96();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar12 = false;
    sub_0C18E();
    if (bVar12) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_2ECA8();
    }
    FUN_0002ef96();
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

/* $2EC3E */
/* WARNING: Removing unreachable block (ram,0x0002ea1a) */

void azul_a_estado_15(void)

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
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_0002e602:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f11e;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_a_estado_25();
        if (-1 < sVar5) goto LAB_0002ebfe;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_0002e66a:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_a_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002ebfe;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002e602;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002e764:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002e7b8;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0002e794;
            }
            goto LAB_0002e7b8;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002e7b8;
LAB_0002e794:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002e7b8;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0002e7b8;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar9 = &PTR_DAT_0002f322;
        }
        else {
          sVar5 = -0x40;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002e764;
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
          goto LAB_0002e764;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_0002eff6 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_0002eff6 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002e858();
            return;
          }
LAB_0002e7b8:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2E7E0();
            if (-1 < sVar1) {
              FUN_0002e858();
              return;
            }
          }
          else {
            sVar1 = sub_2E7E0();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002e858();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar9 = &PTR_DAT_0002f2d8;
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
          if (-1 < sVar5) goto LAB_0002e9a2;
LAB_0002e9c2:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f49a;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_0002e66a;
        }
        if (-1 < sVar5) goto LAB_0002e9c2;
LAB_0002e9a2:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002e66a;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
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
          FUN_0002ef96();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f4b4;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_0002ef96();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar12 = false;
    sub_0C18E();
    if (bVar12) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_2ECA8();
    }
    FUN_0002ef96();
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

/* $2EC90 */
void sub_2EC90(void)

{
  int obj;
  
  if (*(short *)(obj + 0x100) == 0) {
    sub_2ECA8();
  }
  return;
}

/* $2ECA8 */
void sub_2ECA8(void)

{
  int a5;
  undefined2 *obj;
  
  *obj = 0x8000;
  *(code **)(obj + 1) = sopro_do_dragao_azul;
  *(undefined1 *)(obj + QUADRO) = *(undefined1 *)(a5 + 0xc);
  obj[0x1c] = (short)a5;
  obj[0x16] = *(undefined2 *)(a5 + 0x10);
  obj[Y] = *(undefined2 *)(a5 + 0x14);
  obj[0x1a] = *(undefined2 *)(a5 + 0x18);
  *(undefined1 *)(obj + 7) = 0;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  *(undefined1 *)((int)obj + 0xd) = 0x81;
  *(undefined **)(obj + Z) = &DAT_0002f422;
  *(undefined1 *)((int)obj + PALETA) = 0x45;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2ED02  Manipulador de objeto. */
void sopro_do_dragao_azul(void)

{
  undefined2 *obj;
  
  restaura_posicao();
  if ((-1 < *(char *)((short)obj[0x1c] + 0x7b)) &&
     ((*(char *)((int)obj + PASSO_DO_SCRIPT) != '\0' || (*(char *)(obj + 0x12) != '\x02')))) {
    script_com_caixa_salvando();
    desenha_base_centro();
    return;
  }
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $2ED30 */
void sub_2ED30(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0002f5aa;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_2ED7A();
  return;
}

/* $2ED64 */
void azul_a_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_0002e602();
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

/* $2ED7A */
void sub_2ED7A(void)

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
  azul_a_estado_13();
  return;
}

/* $2ED96 */
void sub_2ED96(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0002f556;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2EDD4 */
void azul_a_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_2ED96();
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
    (**(code **)(&DAT_0002f006 + (short)((ushort)*(byte *)(obj + 0xbf) << 2)))();
  }
  return;
}

/* $2EE28 */
void azul_a_estado_06(void)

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
    *(undefined **)(obj + SCRIPT) = &DAT_0002f5e4;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar7 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar7 != '\0') {
      pcVar7 = pcVar7 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        azul_a_estado_12();
        return;
      }
    }
    *pcVar7 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar7[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar9 = false;
      sub_0C9BC();
      if (!bVar9) {
        FUN_0002ef96();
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
      azul_a_estado_13();
      return;
    }
    sub_2ED7A();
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar3 * 4)) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar3 * 4)) * 4;
      ppuVar8 = &PTR_DAT_0002f29c;
      if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_0002f1cc, (uVar3 & 8) == 0)) {
        ppuVar8 = &PTR_DAT_0002f36c;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar8;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar3 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_0002ef96();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x2f50e;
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
        FUN_0002ef96();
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
        FUN_0002ef96();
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

/* $2EE3A */
void azul_a_estado_32(void)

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
  *(undefined **)(obj + SCRIPT) = &DAT_0002f5e4;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar7 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar7 != '\0') {
    pcVar7 = pcVar7 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      azul_a_estado_12();
      return;
    }
  }
  *pcVar7 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar7[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar9 = false;
    sub_0C9BC();
    if (!bVar9) {
      FUN_0002ef96();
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
    azul_a_estado_13();
    return;
  }
  sub_2ED7A();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar3 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar3 * 4)) * 4;
    ppuVar8 = &PTR_DAT_0002f29c;
    if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_0002f1cc, (uVar3 & 8) == 0)) {
      ppuVar8 = &PTR_DAT_0002f36c;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar8;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar3 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002ef96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2f50e;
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
      FUN_0002ef96();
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
      FUN_0002ef96();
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

/* $2EE84 */
void azul_a_estado_12(void)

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
      FUN_0002ef96();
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
    azul_a_estado_13();
    return;
  }
  sub_2ED7A();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar3 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar3 * 4)) * 4;
    ppuVar8 = &PTR_DAT_0002f29c;
    if (((uVar3 & 4) == 0) && (ppuVar8 = &PTR_DAT_0002f1cc, (uVar3 & 8) == 0)) {
      ppuVar8 = &PTR_DAT_0002f36c;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar8;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar3 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002ef96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2f50e;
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
      FUN_0002ef96();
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
      FUN_0002ef96();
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

/* $2EEC4 */
void azul_a_estado_13(void)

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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_0002f01a + (short)(uVar2 * 4)) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_0002f01c + (short)(uVar2 * 4)) * 4;
    ppuVar6 = &PTR_DAT_0002f29c;
    if (((uVar2 & 4) == 0) && (ppuVar6 = &PTR_DAT_0002f1cc, (uVar2 & 8) == 0)) {
      ppuVar6 = &PTR_DAT_0002f36c;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar6;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar2 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_0002ef96();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x2f50e;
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
      FUN_0002ef96();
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
      FUN_0002ef96();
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

/* $2EF7A */
void sub_2EF7A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $2EF82 */
void azul_a_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $2F60A */
void cria_objeto_2F60A(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2F62E();
  *(undefined1 *)(obj + 0xbf) = 0x11;
  return;
}

/* $2F61C */
void cria_objeto_2F61C(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_2F62E();
  *(undefined1 *)(obj + 0xbf) = 0x12;
  return;
}

/* $2F62E */
void sub_2F62E(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = dragao_azul_b;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x43;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $2F678  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void dragao_azul_b(void)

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
  undefined **ppuVar11;
  byte *pbVar12;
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
    sub_0CBD8();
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002fd60;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002fd60;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002f764;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0002f8c6:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002f91a;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_000303d4;
      }
      else {
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0002f8c6;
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
        goto LAB_0002f8c6;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000300b0 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_000300b0 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002f9ba();
          return;
        }
LAB_0002f91a:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2F942();
          if (-1 < sVar2) {
            FUN_0002f9ba();
            return;
          }
        }
        else {
          sVar2 = sub_2F942();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002f9ba();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_0003038a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002fb24;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto azul_b_estado_32;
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
  case 0x20:
azul_b_estado_32:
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
    pbVar12 = &montarias_livres;
    sVar4 = 0xf;
    while (*pbVar12 != 0) {
      pbVar12 = pbVar12 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
        azul_b_estado_12();
        return;
      }
    }
    *pbVar12 = obj[NUMERO_DO_SLOT];
    pbVar12[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_00030050();
        return;
      }
      pbVar12 = &montarias_livres;
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar12) {
          pbVar12[0] = 0;
          pbVar12[1] = 0;
          return;
        }
        pbVar12 = pbVar12 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)uVar7) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)uVar7) * 4;
      ppuVar11 = &PTR_DAT_0003034e;
      if (((uVar9 & 4) == 0) && (ppuVar11 = &PTR_DAT_0003027e, (uVar9 & 8) == 0)) {
        ppuVar11 = &PTR_DAT_0003041e;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00030050();
          return;
        }
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar4 * 4)))();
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

/* $2F6B4 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void sub_2F6B4(void)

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
  undefined **ppuVar11;
  byte *pbVar12;
  undefined4 *puVar13;
  int iVar14;
  undefined4 *puVar15;
  byte *obj;
  bool bVar16;
  
  sVar4 = (short)unaff_D3;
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_0002fd60;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_0002fd60;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0002f764;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0002f8c6:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_0002f91a;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_000303d4;
      }
      else {
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0002f8c6;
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
        goto LAB_0002f8c6;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000300b0 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_000300b0 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_0002f9ba();
          return;
        }
LAB_0002f91a:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_2F942();
          if (-1 < sVar2) {
            FUN_0002f9ba();
            return;
          }
        }
        else {
          sVar2 = sub_2F942();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002f9ba();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_0003038a;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_0002fb24;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto azul_b_estado_32;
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
  case 0x20:
azul_b_estado_32:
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
    pbVar12 = &montarias_livres;
    sVar4 = 0xf;
    while (*pbVar12 != 0) {
      pbVar12 = pbVar12 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
        azul_b_estado_12();
        return;
      }
    }
    *pbVar12 = obj[NUMERO_DO_SLOT];
    pbVar12[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_00030050();
        return;
      }
      pbVar12 = &montarias_livres;
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar12) {
          pbVar12[0] = 0;
          pbVar12[1] = 0;
          return;
        }
        pbVar12 = pbVar12 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)uVar7) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)uVar7) * 4;
      ppuVar11 = &PTR_DAT_0003034e;
      if (((uVar9 & 4) == 0) && (ppuVar11 = &PTR_DAT_0003027e, (uVar9 & 8) == 0)) {
        ppuVar11 = &PTR_DAT_0003041e;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00030050();
          return;
        }
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar4 * 4)))();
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

/* $2F78E */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void azul_b_estado_00(void)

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
        FUN_00030050();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00030050();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_b_estado_25();
    if (-1 < sVar5) {
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00030050:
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
LAB_0002f7cc:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    azul_b_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_0002fd60;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002f764;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x40;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002f91a;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002f8f6;
        }
        goto LAB_0002f91a;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002f91a;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_0002f91a;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      ppuVar9 = &PTR_DAT_000303d4;
    }
    else {
      sVar5 = -0x40;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
      goto LAB_0002f8c6;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_000300b0 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_000300b0 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_0002f9ba();
        return;
      }
LAB_0002f91a:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_2F942();
        if (-1 < sVar1) {
          FUN_0002f9ba();
          return;
        }
      }
      else {
        sVar1 = sub_2F942();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_0002f9ba();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      ppuVar9 = &PTR_DAT_0003038a;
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
      if (-1 < sVar5) goto LAB_0002fb04;
LAB_0002fb24:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00030050;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_0002f7cc;
    }
    if (-1 < sVar5) goto LAB_0002fb24;
LAB_0002fb04:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00030050;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002f7cc;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00030050;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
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
      FUN_00030050();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00030050();
      return;
    }
FUN_0002f764:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $2F7E6 */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void azul_b_estado_01(void)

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
    azul_b_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_0002f764:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      azul_b_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00030050;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002f91a;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002f8f6;
          }
          goto LAB_0002f91a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002f91a;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002f91a;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000303d4;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
        goto LAB_0002f8c6;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000300b0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000300b0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002f9ba();
          return;
        }
LAB_0002f91a:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            FUN_0002f9ba();
            return;
          }
        }
        else {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002f9ba();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0003038a;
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
        if (sVar5 < 0) goto LAB_0002fb04;
      }
      else if (-1 < sVar5) {
LAB_0002fb04:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00030050;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00030050;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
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
            FUN_00030050();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_00030050();
            return;
          }
          goto FUN_0002f764;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_0002f7cc;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00030050:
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
LAB_0002f7cc:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar5 * 4)))();
  return;
}

/* $2F942 */
undefined4 sub_2F942(void)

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
      uVar2 = sub_2F988();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x0002f988;
      uVar4 = 2;
      goto LAB_0002f98c;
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
      goto LAB_0002f99c;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x0002f988:
    uVar4 = 1;
LAB_0002f98c:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_0002f99c;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_0002f99c:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_000300cc + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_000300ce + sVar1);
  return 0;
}

/* $2F988 */
undefined4 sub_2F988(void)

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
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_000300cc + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_000300ce + sVar1);
  return 0;
}

/* $2FAEC */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void azul_b_estado_02(void)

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
  
code_r0x0002faec:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_0002fb04;
  }
  else if (-1 < sVar7) {
LAB_0002fb04:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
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
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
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
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_0002f764;
            FUN_00030050();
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
          FUN_00030050();
          return;
        }
        goto code_r0x00030050;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_0002f7cc;
    }
    goto code_r0x00030050;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00030050:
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
LAB_0002f7cc:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    azul_b_estado_25();
    if (-1 < sVar1) {
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002f764:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_b_estado_25();
    if (-1 < sVar1) goto LAB_0002fd60;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00030050;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x40;
  puVar11 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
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
LAB_0002f8f6:
          if ((0x4f < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar9 = &PTR_DAT_000303d4;
              goto LAB_0002faaa;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_0002f8f6;
        }
      }
    }
  }
  else {
    sVar7 = -0x40;
    puVar11 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
    goto LAB_0002f8c6;
    uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_000300b0 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_000300b0 +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_0002f9ba();
      return;
    }
  }
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_2F942();
    if (-1 < sVar1) {
      FUN_0002f9ba();
      return;
    }
  }
  else {
    sVar1 = sub_2F942();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_0002f9ba();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar7 = -sVar7;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_0003038a;
LAB_0002faaa:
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
  goto code_r0x0002faec;
}

/* $2FB56 */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void azul_b_estado_03(void)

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
code_r0x00030050:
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
LAB_0002f7cc:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002fd60;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0002f764:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_b_estado_25();
        if (-1 < sVar5) {
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00030050;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002f91a;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002f8f6;
          }
          goto LAB_0002f91a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002f91a;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002f91a;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000303d4;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
        goto LAB_0002f8c6;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000300b0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000300b0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002f9ba();
          return;
        }
LAB_0002f91a:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            FUN_0002f9ba();
            return;
          }
        }
        else {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002f9ba();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0003038a;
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
LAB_0002fb04:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00030050;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00030050;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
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
              FUN_00030050();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00030050();
              return;
            }
            goto FUN_0002f764;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002f7cc;
        }
      }
      else if (-1 < sVar5) goto LAB_0002fb04;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $2FB9C */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void sub_2FB9C(void)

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
LAB_0002fbaa:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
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
code_r0x00030050:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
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
    FUN_00030050();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00030050();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_b_estado_25();
    if (-1 < sVar5) {
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00030050;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      azul_b_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002fd60;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002f91a;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002f8f6;
          }
          goto LAB_0002f91a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002f91a;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002f91a;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000303d4;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
        goto LAB_0002f8c6;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000300b0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000300b0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002f9ba();
          return;
        }
LAB_0002f91a:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            FUN_0002f9ba();
            return;
          }
        }
        else {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002f9ba();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0003038a;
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
        if (-1 < sVar5) goto LAB_0002fb24;
LAB_0002fb04:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00030050;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_0002fbaa;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002fb04;
LAB_0002fb24:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00030050;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2FBDE */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void azul_b_estado_04(void)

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
  
code_r0x0002fbde:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x00030050:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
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
    FUN_00030050();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00030050();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_b_estado_25();
    if (-1 < sVar5) {
LAB_0002fd60:
                    /* WARNING: Could not recover jumptable at 0x0002fd6c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_02fd6e_000301ac + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00030050;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      azul_b_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_0002fd60;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00030050;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002f91a;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_0002f8f6;
          }
          goto LAB_0002f91a;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002f91a;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_0002f91a;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000303d4;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
        goto LAB_0002f8c6;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_000300b0 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_000300b0 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_0002f9ba();
          return;
        }
LAB_0002f91a:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            FUN_0002f9ba();
            return;
          }
        }
        else {
          sVar1 = sub_2F942();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_0002f9ba();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_0003038a;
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
        if (-1 < sVar5) goto LAB_0002fb24;
LAB_0002fb04:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00030050;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x0002fbde;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_0002fb04;
LAB_0002fb24:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00030050;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $2FCBC */
void azul_b_estado_24(void)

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
      FUN_00030050();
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
      FUN_00030050();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0003034e;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0003027e, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_0003041e;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00030050();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x305c0;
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

/* $2FD44 */
void azul_b_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $2FD6E */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void azul_b_estado_40(void)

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
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined4 *)(obj + SCRIPT) = 0x3045a;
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
FUN_0002f764:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_b_estado_25();
        if (-1 < sVar5) goto LAB_0002fd60;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_0002f7cc:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002fd60;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002f764;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002f91a;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0002f8f6;
            }
            goto LAB_0002f91a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002f91a;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0002f91a;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar9 = &PTR_DAT_000303d4;
        }
        else {
          sVar5 = -0x40;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
          goto LAB_0002f8c6;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000300b0 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000300b0 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002f9ba();
            return;
          }
LAB_0002f91a:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2F942();
            if (-1 < sVar1) {
              FUN_0002f9ba();
              return;
            }
          }
          else {
            sVar1 = sub_2F942();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002f9ba();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar9 = &PTR_DAT_0003038a;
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
          if (-1 < sVar5) goto LAB_0002fb04;
LAB_0002fb24:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_0002f7cc;
        }
        if (-1 < sVar5) goto LAB_0002fb24;
LAB_0002fb04:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002f7cc;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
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
          FUN_00030050();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00030050();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar12 = false;
    sub_0C18E();
    if (bVar12) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_2ECA8();
    }
    FUN_00030050();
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

/* $2FDA0 */
/* WARNING: Removing unreachable block (ram,0x0002fb7c) */

void azul_b_estado_15(void)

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
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_0002f764:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000301d0;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_b_estado_25();
        if (-1 < sVar5) goto LAB_0002fd60;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_0002f7cc:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_b_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_0002fd60;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0002f764;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0002f8c6:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_0002f91a;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_0002f8f6;
            }
            goto LAB_0002f91a;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_0002f91a;
LAB_0002f8f6:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_0002f91a;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_0002f91a;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar9 = &PTR_DAT_000303d4;
        }
        else {
          sVar5 = -0x40;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0002f8c6;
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
          goto LAB_0002f8c6;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_000300b0 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_000300b0 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_0002f9ba();
            return;
          }
LAB_0002f91a:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_2F942();
            if (-1 < sVar1) {
              FUN_0002f9ba();
              return;
            }
          }
          else {
            sVar1 = sub_2F942();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_0002f9ba();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar9 = &PTR_DAT_0003038a;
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
          if (-1 < sVar5) goto LAB_0002fb04;
LAB_0002fb24:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003054c;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_0002f7cc;
        }
        if (-1 < sVar5) goto LAB_0002fb24;
LAB_0002fb04:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_0002f7cc;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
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
          FUN_00030050();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030566;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00030050();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar12 = false;
    sub_0C18E();
    if (bVar12) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_2ECA8();
    }
    FUN_00030050();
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

/* $2FDF2 */
void sub_2FDF2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0003065c;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_2FE3C();
  return;
}

/* $2FE26 */
void azul_b_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_0002f764();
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

/* $2FE3C */
void sub_2FE3C(void)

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
  azul_b_estado_13();
  return;
}

/* $2FE58 */
void sub_2FE58(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00030608;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $2FE96 */
void azul_b_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_2FE58();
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
    (**(code **)((int)&PTR_sub_02181c_000300c0 +
                (int)(short)((*(byte *)(obj + 0xbf) & 0xf) * 4)))();
  }
  return;
}

/* $2FEEC */
void azul_b_estado_06(void)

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
    *(undefined **)(obj + SCRIPT) = &DAT_00030696;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar6 != '\0') {
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        azul_b_estado_12();
        return;
      }
    }
    *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar6[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar8 = false;
      sub_0C9BC();
      if (!bVar8) {
        FUN_00030050();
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
      azul_b_estado_13();
      return;
    }
    sub_2FE3C();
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)unaff_D6w) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)unaff_D6w) * 4;
      ppuVar7 = &PTR_DAT_0003034e;
      if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0003027e, (uVar5 & 8) == 0)) {
        ppuVar7 = &PTR_DAT_0003041e;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar5 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_00030050();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x305c0;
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
        FUN_00030050();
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
        FUN_00030050();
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

/* $2FEFE */
void azul_b_estado_32(void)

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
  *(undefined **)(obj + SCRIPT) = &DAT_00030696;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar6 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar6 != '\0') {
    pcVar6 = pcVar6 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      azul_b_estado_12();
      return;
    }
  }
  *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar6[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_00030050();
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
    azul_b_estado_13();
    return;
  }
  sub_2FE3C();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0003034e;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0003027e, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_0003041e;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00030050();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x305c0;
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
      FUN_00030050();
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
      FUN_00030050();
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

/* $2FF48 */
void azul_b_estado_12(void)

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
      FUN_00030050();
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
    azul_b_estado_13();
    return;
  }
  sub_2FE3C();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0003034e;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0003027e, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_0003041e;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00030050();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x305c0;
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
      FUN_00030050();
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
      FUN_00030050();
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

/* $2FF88 */
void azul_b_estado_13(void)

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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000300cc + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000300ce + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0003034e;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0003027e, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_0003041e;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00030050();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x305c0;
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
      FUN_00030050();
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
      FUN_00030050();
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

/* $30034 */
void sub_30034(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $3003C */
void azul_b_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}

/* $306AA */
void cria_objeto_306AA(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 8;
  sub_30704();
  *(undefined1 *)(obj + 0xbf) = 0x20;
  return;
}

/* $306BC */
void sub_306BC(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_30704();
  *(undefined1 *)(obj + 0xbf) = 0x21;
  return;
}

/* $306CE */
void sub_306CE(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_30704();
  *(undefined1 *)(obj + 0xbf) = 0x22;
  return;
}

/* $306E0 */
void sub_306E0(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x10;
  sub_30704();
  *(undefined1 *)(obj + 0xbf) = 0x23;
  return;
}

/* $306F2 */
void sub_306F2(void)

{
  int obj;
  
  *(undefined1 *)(obj + 0xf0) = 0x18;
  sub_30704();
  *(undefined1 *)(obj + 0xbf) = 0x24;
  return;
}

/* $30704 */
void sub_30704(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = dragao_azul_c;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
  *(undefined2 *)(obj + 0x52) = 0xf40c;
  *(undefined1 *)(obj + PALETA) = 0x43;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + ENERGIA) = 0x20;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x10;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x30;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $3074E  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void dragao_azul_c(void)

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
  undefined **ppuVar11;
  byte *pbVar12;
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
    sub_0CBD8();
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_00030e36;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_00030e36;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0003083a;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0003099c:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_000309f0;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_000314b2;
      }
      else {
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0003099c;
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
        goto LAB_0003099c;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00031186 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_00031186 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00030a90();
          return;
        }
LAB_000309f0:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_30A18();
          if (-1 < sVar2) {
            FUN_00030a90();
            return;
          }
        }
        else {
          sVar2 = sub_30A18();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00030a90();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_00031468;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_00030bfa;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto azul_c_estado_32;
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
  case 0x20:
azul_c_estado_32:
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
    pbVar12 = &montarias_livres;
    sVar4 = 0xf;
    while (*pbVar12 != 0) {
      pbVar12 = pbVar12 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
        azul_c_estado_12();
        return;
      }
    }
    *pbVar12 = obj[NUMERO_DO_SLOT];
    pbVar12[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_00031126();
        return;
      }
      pbVar12 = &montarias_livres;
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar12) {
          pbVar12[0] = 0;
          pbVar12[1] = 0;
          return;
        }
        pbVar12 = pbVar12 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)uVar7) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)uVar7) * 4;
      ppuVar11 = &PTR_DAT_0003142c;
      if (((uVar9 & 4) == 0) && (ppuVar11 = &PTR_DAT_0003135c, (uVar9 & 8) == 0)) {
        ppuVar11 = &PTR_DAT_000314fc;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00031126();
          return;
        }
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar4 * 4)))();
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

/* $3078A */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void sub_3078A(void)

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
  undefined **ppuVar11;
  byte *pbVar12;
  undefined4 *puVar13;
  int iVar14;
  undefined4 *puVar15;
  byte *obj;
  bool bVar16;
  
  sVar4 = (short)unaff_D3;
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
      sVar4 = (short)unaff_D3;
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
      if (-1 < sVar4) goto LAB_00030e36;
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
      sVar4 = (short)unaff_D3;
      if (-1 < sVar4) goto LAB_00030e36;
      if (obj[DURACAO_DO_PASSO] != 1) break;
      if (*(char *)(iVar14 + 1) == '\0') goto code_r0x0003083a;
      bVar1 = obj[NUMERO_DO_SLOT];
      sVar4 = -0x40;
      puVar15 = (undefined4 *)0xffffc000;
      if ((bVar1 == vaga_p1_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p1_direita)) {
LAB_0003099c:
        puVar13 = puVar15;
        uVar7 = (sVar4 + *(short *)(puVar13 + 0xb)) - *(short *)(obj + X_BASE);
        uVar9 = *(short *)(puVar13 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar9 < 0) {
          uVar9 = -uVar9;
        }
        unaff_D3 = (uint)uVar9;
        if ((2 < uVar9) || (sVar4 == 0)) goto LAB_000309f0;
        if (-1 < sVar4) {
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
        sVar2 = -0x60;
        obj[ALVO_VEL_X] = 4;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_000314b2;
      }
      else {
        sVar4 = -0x40;
        puVar15 = &objeto_jogador2;
        if ((bVar1 == vaga_p2_esquerda) || (sVar4 = 0x40, bVar1 == vaga_p2_direita)) goto LAB_0003099c;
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
        goto LAB_0003099c;
        uVar7 = *(short *)(puVar13 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00031186 +
                          (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)) -
                   *(uint *)(iVar14 + sVar8);
        if ((*(uint *)(iVar14 + sVar8) <=
             (uint)*(ushort *)
                    (&DAT_00031186 + (short)((byte)(obj[NUMERO_DO_SLOT] + obj[TEMPERAMENTO] * '\x02') & 0xe)))
           && (uVar7 = -uVar7, (ushort)unaff_D3 < 0x200)) {
          obj[ALVO_VEL_X] = 0;
          obj[0x45] = 0;
          obj[ALVO_VEL_Z] = 0;
          obj[0x4b] = 0;
          FUN_00030a90();
          return;
        }
LAB_000309f0:
        if ((sVar4 < 0) || ((sVar4 == 0 && ((short)uVar7 < 0)))) {
          sVar2 = sub_30A18();
          if (-1 < sVar2) {
            FUN_00030a90();
            return;
          }
        }
        else {
          sVar2 = sub_30A18();
          if (-1 < sVar2) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00030a90();
            return;
          }
        }
        obj[0x3c] = 0;
        sVar2 = 0x20;
        sVar4 = -sVar4;
        obj[ALVO_VEL_X] = 3;
        obj[0x45] = 0;
        ppuVar11 = &PTR_DAT_00031468;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
      if ((short)(*(short *)(obj + 0x3a) - *(short *)(obj + X_BASE)) < 0) goto LAB_00030bfa;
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
    if ((obj[PASSO_DO_SCRIPT] == 0) && (obj[DURACAO_DO_PASSO] == 2)) goto azul_c_estado_32;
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
  case 0x20:
azul_c_estado_32:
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
    pbVar12 = &montarias_livres;
    sVar4 = 0xf;
    while (*pbVar12 != 0) {
      pbVar12 = pbVar12 + 2;
      sVar4 = sVar4 + -1;
      if (sVar4 == -1) {
        azul_c_estado_12();
        return;
      }
    }
    *pbVar12 = obj[NUMERO_DO_SLOT];
    pbVar12[1] = 0;
  case 0xc:
    if ((obj[0x65] < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar16 = false;
      sub_0C9BC();
      if (!bVar16) {
        FUN_00031126();
        return;
      }
      pbVar12 = &montarias_livres;
      sVar4 = 0xf;
      do {
        if (obj[NUMERO_DO_SLOT] == *pbVar12) {
          pbVar12[0] = 0;
          pbVar12[1] = 0;
          return;
        }
        pbVar12 = pbVar12 + 2;
        sVar4 = sVar4 + -1;
      } while (sVar4 != -1);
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)uVar7) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)uVar7) * 4;
      ppuVar11 = &PTR_DAT_0003142c;
      if (((uVar9 & 4) == 0) && (ppuVar11 = &PTR_DAT_0003135c, (uVar9 & 8) == 0)) {
        ppuVar11 = &PTR_DAT_000314fc;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar11;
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
        uVar3 = 0xff00;
        if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) == 0) {
          uVar3 = 0x100;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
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
        if (sVar4 < 0) {
          FUN_00031126();
          return;
        }
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar4 * 4)))();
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

/* $30864 */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void azul_c_estado_00(void)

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
        FUN_00031126();
        return;
      }
      if ((*(ushort *)(obj + PARAMETRO_DE_APARICAO) & 0xf) < inimigos_vivos) {
        FUN_00031126();
        return;
      }
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_c_estado_25();
    if (-1 < sVar5) {
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') {
code_r0x00031126:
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
LAB_000308a2:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    azul_c_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) goto LAB_00030e36;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
    if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0003083a;
    cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
    sVar5 = -0x40;
    puVar11 = (undefined4 *)0xffffc000;
    if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
      puVar10 = puVar11;
      uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
      uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
      if ((short)uVar7 < 0) {
        uVar7 = -uVar7;
      }
      unaff_D3 = (uint)uVar7;
      if ((2 < uVar7) || (sVar5 == 0)) goto LAB_000309f0;
      if (-1 < sVar5) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_000309cc;
        }
        goto LAB_000309f0;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_000309f0;
LAB_000309cc:
      if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_000309f0;
      uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
      if ((int)((uint)uVar7 << 0x10) < 0) {
        uVar7 = -uVar7;
      }
      if (0x7f < uVar7) goto LAB_000309f0;
      *(undefined1 *)(obj + 0x3c) = 1;
      sVar1 = -0x60;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
      ppuVar9 = &PTR_DAT_000314b2;
    }
    else {
      sVar5 = -0x40;
      puVar11 = &objeto_jogador2;
      if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
      goto LAB_0003099c;
      uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00031186 +
                        (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02'
                                      ) & 0xe)) - *(uint *)(unaff_A4 + sVar6);
      if ((*(uint *)(unaff_A4 + sVar6) <=
           (uint)*(ushort *)
                  (&DAT_00031186 +
                  (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                         0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
        FUN_00030a90();
        return;
      }
LAB_000309f0:
      if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
        sVar1 = sub_30A18();
        if (-1 < sVar1) {
          FUN_00030a90();
          return;
        }
      }
      else {
        sVar1 = sub_30A18();
        if (-1 < sVar1) {
          *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
          FUN_00030a90();
          return;
        }
      }
      *(undefined1 *)(obj + 0x3c) = 0;
      sVar1 = 0x20;
      sVar5 = -sVar5;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
      ppuVar9 = &PTR_DAT_00031468;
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
      if (-1 < sVar5) goto LAB_00030bda;
LAB_00030bfa:
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
          goto code_r0x00031126;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
      }
      goto LAB_000308a2;
    }
    if (-1 < sVar5) goto LAB_00030bfa;
LAB_00030bda:
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00031126;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_000308a2;
    }
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0x10;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00031126;
    if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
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
      FUN_00031126();
      return;
    }
    if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
      *(undefined1 *)(obj + ESTADO) = 4;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ACEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
      FUN_00031126();
      return;
    }
FUN_0003083a:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  } while( true );
}

/* $308BC */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void azul_c_estado_01(void)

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
    azul_c_estado_25();
    sVar5 = (short)unaff_D3;
    if (-1 < sVar5) break;
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
    if (*(char *)(unaff_A4 + 1) == '\0') {
FUN_0003083a:
      sVar5 = (short)unaff_D3;
      *(undefined1 *)(obj + ESTADO) = 0;
      *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
        *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
      }
      azul_c_estado_25();
      if (-1 < sVar5) break;
      if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00031126;
    }
    else {
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_000309f0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000309cc;
          }
          goto LAB_000309f0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_000309f0;
LAB_000309cc:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_000309f0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_000309f0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000314b2;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
        goto LAB_0003099c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00031186 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00031186 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00030a90();
          return;
        }
LAB_000309f0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            FUN_00030a90();
            return;
          }
        }
        else {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00030a90();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_00031468;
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
        if (sVar5 < 0) goto LAB_00030bda;
      }
      else if (-1 < sVar5) {
LAB_00030bda:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00031126;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00031126;
          if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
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
            FUN_00031126();
            return;
          }
          if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
          if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
            FUN_00031126();
            return;
          }
          goto FUN_0003083a;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
        goto LAB_000308a2;
      }
      if (*(char *)(obj + 0x3c) != '\0') {
        *(undefined1 *)(obj + ESTADO) = 3;
        *(undefined2 *)(obj + VEL_Y) = 0xfd00;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
        *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
        *(undefined1 *)(obj + 0x25) = 0;
        if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
          if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00031126:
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
LAB_000308a2:
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
  }
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar5 * 4)))();
  return;
}

/* $30A18 */
undefined4 sub_30A18(void)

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
      uVar2 = sub_30A5E();
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      return uVar2;
    }
    if ((ushort)-in_D1w < 0x10) {
      if (unaff_D2w == 0) goto code_r0x00030a5e;
      uVar4 = 2;
      goto LAB_00030a62;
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
      goto LAB_00030a72;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
code_r0x00030a5e:
    uVar4 = 1;
LAB_00030a62:
    uVar4 = unaff_D6w | uVar4;
    if (unaff_D2w == 0) goto LAB_00030a72;
  }
  if ((short)unaff_D2w < 0) {
    uVar4 = uVar4 | 4;
  }
  else {
    uVar4 = uVar4 | 8;
  }
LAB_00030a72:
  sVar1 = (uVar4 & 0xf) * 4;
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_000311aa + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_000311ac + sVar1);
  return 0;
}

/* $30A5E */
undefined4 sub_30A5E(void)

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
  *(undefined2 *)(obj + ALVO_VEL_X) = *(undefined2 *)(&DAT_000311aa + sVar1);
  *(undefined2 *)(obj + ALVO_VEL_Z) = *(undefined2 *)(&DAT_000311ac + sVar1);
  return 0;
}

/* $30BC2 */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void azul_c_estado_02(void)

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
  
code_r0x00030bc2:
  sVar7 = *(short *)(obj + 0x3a) - *(short *)(obj + X_BASE);
  sVar1 = (short)unaff_D3;
  if (*(short *)(obj + ALVO_VEL_X) < 0) {
    if (sVar7 < 0) goto LAB_00030bda;
  }
  else if (-1 < sVar7) {
LAB_00030bda:
    if ((*(byte *)(obj + COLISAO) & 0xc0) != 0) {
      if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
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
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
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
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) == '\x01') goto FUN_0003083a;
            FUN_00031126();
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
          FUN_00031126();
          return;
        }
        goto code_r0x00031126;
      }
      *(undefined1 *)(obj + ESPERA) = 0x1e;
      goto LAB_000308a2;
    }
    goto code_r0x00031126;
  }
  if (*(char *)(obj + 0x3c) != '\0') {
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
    if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
      if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)) {
code_r0x00031126:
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
LAB_000308a2:
  do {
    *(undefined1 *)(obj + ESTADO) = 1;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + ACEL_X) = 0x20;
    *(undefined2 *)(obj + ACEL_Z) = 0x20;
    azul_c_estado_25();
    if (-1 < sVar1) {
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar1 << 2)))();
      return;
    }
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
    if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0003083a:
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_c_estado_25();
    if (-1 < sVar1) goto LAB_00030e36;
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00031126;
  } while( true );
  cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
  sVar7 = -0x40;
  puVar11 = (undefined4 *)0xffffc000;
  if ((cVar2 == vaga_p1_esquerda) || (sVar7 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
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
LAB_000309cc:
          if ((0x4f < (ushort)unaff_D3) && (*(char *)(obj + ESPERA) == '\0')) {
            uVar6 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
            if ((int)((uint)uVar6 << 0x10) < 0) {
              uVar6 = -uVar6;
            }
            if (uVar6 < 0x80) {
              *(undefined1 *)(obj + 0x3c) = 1;
              sVar1 = -0x60;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
              ppuVar9 = &PTR_DAT_000314b2;
              goto LAB_00030b80;
            }
          }
        }
      }
      else {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_000309cc;
        }
      }
    }
  }
  else {
    sVar7 = -0x40;
    puVar11 = &objeto_jogador2;
    if ((cVar2 == vaga_p2_esquerda) || (sVar7 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
    goto LAB_0003099c;
    uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
    unaff_D3 = (uint)*(ushort *)
                      (&DAT_00031186 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe)) - *(uint *)(unaff_A4 + sVar5);
    if ((*(uint *)(unaff_A4 + sVar5) <=
         (uint)*(ushort *)
                (&DAT_00031186 +
                (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)
                )) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
      *(undefined2 *)(obj + ALVO_VEL_X) = 0;
      *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
      FUN_00030a90();
      return;
    }
  }
  if ((sVar7 < 0) || ((sVar7 == 0 && ((short)uVar3 < 0)))) {
    sVar1 = sub_30A18();
    if (-1 < sVar1) {
      FUN_00030a90();
      return;
    }
  }
  else {
    sVar1 = sub_30A18();
    if (-1 < sVar1) {
      *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
      FUN_00030a90();
      return;
    }
  }
  *(undefined1 *)(obj + 0x3c) = 0;
  sVar1 = 0x20;
  sVar7 = -sVar7;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
  ppuVar9 = &PTR_DAT_00031468;
LAB_00030b80:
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
  goto code_r0x00030bc2;
}

/* $30C2C */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void azul_c_estado_03(void)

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
code_r0x00031126:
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
LAB_000308a2:
    do {
      while( true ) {
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00030e36;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
        if (*(char *)(unaff_A4 + 1) != '\0') break;
FUN_0003083a:
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_c_estado_25();
        if (-1 < sVar5) {
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar5 * 4)))();
          return;
        }
        if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00031126;
      }
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_000309f0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000309cc;
          }
          goto LAB_000309f0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_000309f0;
LAB_000309cc:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_000309f0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_000309f0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000314b2;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
        goto LAB_0003099c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00031186 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00031186 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00030a90();
          return;
        }
LAB_000309f0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            FUN_00030a90();
            return;
          }
        }
        else {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00030a90();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_00031468;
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
LAB_00030bda:
          if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00031126;
          if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
            *(undefined1 *)(obj + ESTADO) = 4;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + VEL_Z) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            *(undefined2 *)(obj + ACEL_X) = 0x10;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') goto code_r0x00031126;
            if (*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') {
              if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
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
              FUN_00031126();
              return;
            }
            if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
              *(undefined1 *)(obj + ESTADO) = 4;
              *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
              *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
              *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ACEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
            if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
              FUN_00031126();
              return;
            }
            goto FUN_0003083a;
          }
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_000308a2;
        }
      }
      else if (-1 < sVar5) goto LAB_00030bda;
    } while (*(char *)(obj + 0x3c) == '\0');
    *(undefined1 *)(obj + ESTADO) = 3;
    *(undefined2 *)(obj + VEL_Y) = 0xfd00;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
    *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
    *(undefined1 *)(obj + 0x25) = 0;
  } while( true );
}

/* $30C72 */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void sub_30C72(void)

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
LAB_00030c80:
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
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
code_r0x00031126:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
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
    FUN_00031126();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00031126();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_c_estado_25();
    if (-1 < sVar5) {
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00031126;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      azul_c_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00030e36;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_000309f0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000309cc;
          }
          goto LAB_000309f0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_000309f0;
LAB_000309cc:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_000309f0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_000309f0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000314b2;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
        goto LAB_0003099c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00031186 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00031186 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00030a90();
          return;
        }
LAB_000309f0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            FUN_00030a90();
            return;
          }
        }
        else {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00030a90();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_00031468;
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
        if (-1 < sVar5) goto LAB_00030bfa;
LAB_00030bda:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00031126;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          goto LAB_00030c80;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_00030bda;
LAB_00030bfa:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00031126;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $30CB4 */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void azul_c_estado_04(void)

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
  
code_r0x00030cb4:
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
code_r0x00031126:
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
    if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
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
    FUN_00031126();
    return;
  }
  if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
    *(undefined1 *)(obj + ESTADO) = 4;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ACEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  }
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
    FUN_00031126();
    return;
  }
  do {
    sVar5 = (short)unaff_D3;
    *(undefined1 *)(obj + ESTADO) = 0;
    *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    *(undefined2 *)(obj + VEL_X) = 0;
    *(undefined2 *)(obj + ALVO_VEL_X) = 0;
    *(undefined2 *)(obj + VEL_Z) = 0;
    *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
      *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
    }
    azul_c_estado_25();
    if (-1 < sVar5) {
LAB_00030e36:
                    /* WARNING: Could not recover jumptable at 0x00030e42. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (**(code **)((int)&PTR_sub_030e44_0003128a + (int)(short)(sVar5 * 4)))();
      return;
    }
    if (*(char *)(unaff_A4 + 1) == '\0') goto code_r0x00031126;
    while( true ) {
      *(undefined1 *)(obj + ESTADO) = 1;
      *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
      *(undefined2 *)(obj + ACEL_X) = 0x20;
      *(undefined2 *)(obj + ACEL_Z) = 0x20;
      azul_c_estado_25();
      sVar5 = (short)unaff_D3;
      if (-1 < sVar5) goto LAB_00030e36;
      if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') goto code_r0x00031126;
      if (*(char *)(unaff_A4 + 1) == '\0') break;
      cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
      sVar5 = -0x40;
      puVar11 = (undefined4 *)0xffffc000;
      if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
        puVar10 = puVar11;
        uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
        uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
        if ((short)uVar7 < 0) {
          uVar7 = -uVar7;
        }
        unaff_D3 = (uint)uVar7;
        if ((2 < uVar7) || (sVar5 == 0)) goto LAB_000309f0;
        if (-1 < sVar5) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_000309cc;
          }
          goto LAB_000309f0;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_000309f0;
LAB_000309cc:
        if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_000309f0;
        uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
        if ((int)((uint)uVar7 << 0x10) < 0) {
          uVar7 = -uVar7;
        }
        if (0x7f < uVar7) goto LAB_000309f0;
        *(undefined1 *)(obj + 0x3c) = 1;
        sVar1 = -0x60;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
        ppuVar9 = &PTR_DAT_000314b2;
      }
      else {
        sVar5 = -0x40;
        puVar11 = &objeto_jogador2;
        if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
        goto LAB_0003099c;
        uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00031186 +
                          (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                        *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar6);
        if ((*(uint *)(unaff_A4 + sVar6) <=
             (uint)*(ushort *)
                    (&DAT_00031186 +
                    (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02') &
                           0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          FUN_00030a90();
          return;
        }
LAB_000309f0:
        if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            FUN_00030a90();
            return;
          }
        }
        else {
          sVar1 = sub_30A18();
          if (-1 < sVar1) {
            *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
            FUN_00030a90();
            return;
          }
        }
        *(undefined1 *)(obj + 0x3c) = 0;
        sVar1 = 0x20;
        sVar5 = -sVar5;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
        ppuVar9 = &PTR_DAT_00031468;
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
        if (-1 < sVar5) goto LAB_00030bfa;
LAB_00030bda:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) goto code_r0x00031126;
        if (*(ushort *)(obj + ALTURA_DO_DEGRAU) < 0x41) {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          *(undefined2 *)(obj + VEL_Z) = 0;
          *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0x10;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          goto code_r0x00030cb4;
        }
        *(undefined1 *)(obj + ESPERA) = 0x1e;
      }
      else {
        if (-1 < sVar5) goto LAB_00030bda;
LAB_00030bfa:
        if (*(char *)(obj + 0x3c) != '\0') {
          *(undefined1 *)(obj + ESTADO) = 3;
          *(undefined2 *)(obj + VEL_Y) = 0xfd00;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
          *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
          *(undefined1 *)(obj + 0x25) = 0;
          if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
            if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0))
            goto code_r0x00031126;
            *(undefined2 *)(obj + VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
          }
        }
      }
    }
  } while( true );
}

/* $30D92 */
void azul_c_estado_24(void)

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
      FUN_00031126();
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
      FUN_00031126();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0003142c;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0003135c, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_000314fc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00031126();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x3169e;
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

/* $30E1A */
void azul_c_estado_25(void)

{
  int obj;
  
  if (((byte)contador_de_quadros & 7) != *(byte *)(obj + FASE_DE_DECISAO)) {
    return;
  }
  ia_escolhe_ataque();
  return;
}

/* $30E44 */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void azul_c_estado_40(void)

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
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  *(undefined1 *)(obj + ESTADO) = 0xf;
  *(undefined4 *)(obj + SCRIPT) = 0x31538;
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
FUN_0003083a:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_c_estado_25();
        if (-1 < sVar5) goto LAB_00030e36;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_000308a2:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00030e36;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0003083a;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_000309f0;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000309cc;
            }
            goto LAB_000309f0;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_000309f0;
LAB_000309cc:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_000309f0;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_000309f0;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar9 = &PTR_DAT_000314b2;
        }
        else {
          sVar5 = -0x40;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
          goto LAB_0003099c;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00031186 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00031186 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00030a90();
            return;
          }
LAB_000309f0:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_30A18();
            if (-1 < sVar1) {
              FUN_00030a90();
              return;
            }
          }
          else {
            sVar1 = sub_30A18();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00030a90();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar9 = &PTR_DAT_00031468;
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
          if (-1 < sVar5) goto LAB_00030bda;
LAB_00030bfa:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_000308a2;
        }
        if (-1 < sVar5) goto LAB_00030bfa;
LAB_00030bda:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_000308a2;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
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
          FUN_00031126();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00031126();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar12 = false;
    sub_0C18E();
    if (bVar12) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_2ECA8();
    }
    FUN_00031126();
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

/* $30E76 */
/* WARNING: Removing unreachable block (ram,0x00030c52) */

void azul_c_estado_15(void)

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
  bool bVar12;
  
  sVar5 = (short)unaff_D3;
  if (*(char *)(obj + PASSO_DO_SCRIPT) == '\0') {
    if (1 < *(byte *)(obj + DURACAO_DO_PASSO)) {
      if (*(byte *)(obj + DURACAO_DO_PASSO) != 2) {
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
FUN_0003083a:
      do {
        sVar5 = (short)unaff_D3;
        *(undefined1 *)(obj + ESTADO) = 0;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000312ae;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        *(undefined2 *)(obj + VEL_Z) = 0;
        *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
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
          *(undefined2 *)(obj + PARAMETRO_DE_APARICAO) = 0;
        }
        azul_c_estado_25();
        if (-1 < sVar5) goto LAB_00030e36;
        if (*(char *)(unaff_A4 + 1) == '\0') break;
LAB_000308a2:
        *(undefined1 *)(obj + ESTADO) = 1;
        *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
        *(undefined2 *)(obj + ACEL_X) = 0x20;
        *(undefined2 *)(obj + ACEL_Z) = 0x20;
        azul_c_estado_25();
        sVar5 = (short)unaff_D3;
        if (-1 < sVar5) goto LAB_00030e36;
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') break;
        if (*(char *)(unaff_A4 + 1) == '\0') goto FUN_0003083a;
        cVar2 = *(char *)(obj + NUMERO_DO_SLOT);
        sVar5 = -0x40;
        puVar11 = (undefined4 *)0xffffc000;
        if ((cVar2 == vaga_p1_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p1_direita)) {
LAB_0003099c:
          puVar10 = puVar11;
          uVar3 = (sVar5 + *(short *)(puVar10 + 0xb)) - *(short *)(obj + X_BASE);
          uVar7 = *(short *)(puVar10 + 0xc) - *(short *)(obj + Z_BASE);
          if ((short)uVar7 < 0) {
            uVar7 = -uVar7;
          }
          unaff_D3 = (uint)uVar7;
          if ((2 < uVar7) || (sVar5 == 0)) goto LAB_000309f0;
          if (-1 < sVar5) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_000309cc;
            }
            goto LAB_000309f0;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_000309f0;
LAB_000309cc:
          if (((ushort)unaff_D3 < 0x50) || (*(char *)(obj + ESPERA) != '\0')) goto LAB_000309f0;
          uVar7 = (camera_x + 0xa0) - *(short *)(obj + X_BASE);
          if ((int)((uint)uVar7 << 0x10) < 0) {
            uVar7 = -uVar7;
          }
          if (0x7f < uVar7) goto LAB_000309f0;
          *(undefined1 *)(obj + 0x3c) = 1;
          sVar1 = -0x60;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x400;
          ppuVar9 = &PTR_DAT_000314b2;
        }
        else {
          sVar5 = -0x40;
          puVar11 = &objeto_jogador2;
          if ((cVar2 == vaga_p2_esquerda) || (sVar5 = 0x40, cVar2 == vaga_p2_direita)) goto LAB_0003099c;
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
          goto LAB_0003099c;
          uVar3 = *(short *)(puVar10 + 0xb) - *(short *)(obj + X_BASE);
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00031186 +
                            (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) +
                                          *(char *)(obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(unaff_A4 + sVar6);
          if ((*(uint *)(unaff_A4 + sVar6) <=
               (uint)*(ushort *)
                      (&DAT_00031186 +
                      (short)((byte)(*(char *)(obj + NUMERO_DO_SLOT) + *(char *)(obj + TEMPERAMENTO) * '\x02')
                             & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
            FUN_00030a90();
            return;
          }
LAB_000309f0:
          if ((sVar5 < 0) || ((sVar5 == 0 && ((short)uVar3 < 0)))) {
            sVar1 = sub_30A18();
            if (-1 < sVar1) {
              FUN_00030a90();
              return;
            }
          }
          else {
            sVar1 = sub_30A18();
            if (-1 < sVar1) {
              *(short *)(obj + ALVO_VEL_X) = -*(short *)(obj + ALVO_VEL_X);
              FUN_00030a90();
              return;
            }
          }
          *(undefined1 *)(obj + 0x3c) = 0;
          sVar1 = 0x20;
          sVar5 = -sVar5;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0x300;
          ppuVar9 = &PTR_DAT_00031468;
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
          if (-1 < sVar5) goto LAB_00030bda;
LAB_00030bfa:
          if (*(char *)(obj + 0x3c) != '\0') {
            *(undefined1 *)(obj + ESTADO) = 3;
            *(undefined2 *)(obj + VEL_Y) = 0xfd00;
            *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
            *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
            *(undefined ***)(obj + SCRIPT) = &PTR_DAT_0003162a;
            *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) & 0xef;
            *(undefined1 *)(obj + 0x25) = 0;
            if ((*(byte *)(obj + COLISAO) & 0x10) == 0) {
              if ((*(char *)(obj + 0x25) == '\0') && ((*(byte *)(obj + COLISAO) & 0xc0) == 0)
                 ) break;
              *(undefined2 *)(obj + VEL_X) = 0;
              *(undefined2 *)(obj + ALVO_VEL_X) = 0;
            }
          }
          goto LAB_000308a2;
        }
        if (-1 < sVar5) goto LAB_00030bfa;
LAB_00030bda:
        if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
        if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
          *(undefined1 *)(obj + ESPERA) = 0x1e;
          goto LAB_000308a2;
        }
        *(undefined1 *)(obj + ESTADO) = 4;
        *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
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
          FUN_00031126();
          return;
        }
        if (*(char *)(obj + PASSO_DO_SCRIPT) != '\x04') {
          *(undefined1 *)(obj + ESTADO) = 4;
          *(undefined ***)(obj + SCRIPT) = &PTR_DAT_00031644;
          *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 4;
          *(undefined1 *)(obj + DURACAO_DO_PASSO) = 7;
          *(undefined2 *)(obj + VEL_X) = 0;
          *(undefined2 *)(obj + ACEL_X) = 0;
          *(undefined2 *)(obj + ALVO_VEL_X) = 0;
        }
        if (*(char *)(obj + DURACAO_DO_PASSO) != '\x01') {
          FUN_00031126();
          return;
        }
      } while( true );
    }
  }
  else if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x03') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    bVar12 = false;
    sub_0C18E();
    if (bVar12) {
      inimigos_vivos = inimigos_vivos - 1;
      sub_2ECA8();
    }
    FUN_00031126();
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

/* $30EC8 */
void sub_30EC8(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xb;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined **)(obj + SCRIPT) = &DAT_0003173a;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0;
  *(undefined2 *)(obj + VEL_X) = 0;
  *(undefined2 *)(obj + ALVO_VEL_X) = 0;
  *(undefined2 *)(obj + VEL_Z) = 0;
  *(undefined2 *)(obj + ALVO_VEL_Z) = 0;
  sub_30F12();
  return;
}

/* $30EFC */
void azul_c_estado_11(void)

{
  char cVar1;
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    FUN_0003083a();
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

/* $30F12 */
void sub_30F12(void)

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
  azul_c_estado_13();
  return;
}

/* $30F2E */
void sub_30F2E(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 6;
  *(undefined1 *)(obj + VULNERABILIDADE) = 0xff;
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_DAT_000316e6;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $30F6C */
void azul_c_estado_26(void)

{
  int obj;
  bool bVar1;
  
  sub_30F2E();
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
    (**(code **)(&DAT_00031196 + (short)((*(byte *)(obj + 0xbf) & 0xf) * 4)))();
  }
  return;
}

/* $30FC2 */
void azul_c_estado_06(void)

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
    *(undefined **)(obj + SCRIPT) = &DAT_00031774;
    *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
    inimigos_vivos = inimigos_vivos + -1;
    pcVar6 = &montarias_livres;
    sVar1 = 0xf;
    while (*pcVar6 != '\0') {
      pcVar6 = pcVar6 + 2;
      sVar1 = sVar1 + -1;
      if (sVar1 == -1) {
        azul_c_estado_12();
        return;
      }
    }
    *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
    pcVar6[1] = '\0';
    if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
      bVar8 = false;
      sub_0C9BC();
      if (!bVar8) {
        FUN_00031126();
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
      azul_c_estado_13();
      return;
    }
    sub_30F12();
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
      *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)unaff_D6w) * 4;
      *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)unaff_D6w) * 4;
      ppuVar7 = &PTR_DAT_0003142c;
      if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0003135c, (uVar5 & 8) == 0)) {
        ppuVar7 = &PTR_DAT_000314fc;
      }
      *(undefined ***)(obj + SCRIPT) = ppuVar7;
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
      if ((uVar5 & 2) == 0) {
        *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
      }
      if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
      if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
        FUN_00031126();
        return;
      }
      *(undefined1 *)(obj + ESTADO) = 0x18;
      *(undefined4 *)(obj + SCRIPT) = 0x3169e;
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
        FUN_00031126();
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
        FUN_00031126();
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

/* $30FD4 */
void azul_c_estado_32(void)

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
  *(undefined **)(obj + SCRIPT) = &DAT_00031774;
  *(undefined1 *)(obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  inimigos_vivos = inimigos_vivos + -1;
  pcVar6 = &montarias_livres;
  sVar1 = 0xf;
  while (*pcVar6 != '\0') {
    pcVar6 = pcVar6 + 2;
    sVar1 = sVar1 + -1;
    if (sVar1 == -1) {
      azul_c_estado_12();
      return;
    }
  }
  *pcVar6 = *(char *)(obj + NUMERO_DO_SLOT);
  pcVar6[1] = '\0';
  if ((*(byte *)(obj + 0x65) < 3) && (*(ushort *)(obj + TEMPORIZADOR) < 0x708)) {
    bVar8 = false;
    sub_0C9BC();
    if (!bVar8) {
      FUN_00031126();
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
    azul_c_estado_13();
    return;
  }
  sub_30F12();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0003142c;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0003135c, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_000314fc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00031126();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x3169e;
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
      FUN_00031126();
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
      FUN_00031126();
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

/* $3101E */
void azul_c_estado_12(void)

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
      FUN_00031126();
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
    azul_c_estado_13();
    return;
  }
  sub_30F12();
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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)unaff_D6w) * 4;
    ppuVar7 = &PTR_DAT_0003142c;
    if (((uVar5 & 4) == 0) && (ppuVar7 = &PTR_DAT_0003135c, (uVar5 & 8) == 0)) {
      ppuVar7 = &PTR_DAT_000314fc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar7;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar5 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00031126();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x3169e;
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
      FUN_00031126();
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
      FUN_00031126();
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

/* $3105E */
void azul_c_estado_13(void)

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
    *(short *)(obj + ALVO_VEL_X) = *(short *)(&DAT_000311aa + (short)unaff_D6w) * 4;
    *(short *)(obj + ALVO_VEL_Z) = *(short *)(&DAT_000311ac + (short)unaff_D6w) * 4;
    ppuVar5 = &PTR_DAT_0003142c;
    if (((uVar4 & 4) == 0) && (ppuVar5 = &PTR_DAT_0003135c, (uVar4 & 8) == 0)) {
      ppuVar5 = &PTR_DAT_000314fc;
    }
    *(undefined ***)(obj + SCRIPT) = ppuVar5;
    *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) | 0x80;
    if ((uVar4 & 2) == 0) {
      *(byte *)(obj + DIRECAO_B7_COSTAS_B4) = *(byte *)(obj + DIRECAO_B7_COSTAS_B4) & 0x7f;
    }
    if ((*(byte *)(obj + COLISAO) & 0xc0) == 0) break;
    if (0x40 < *(ushort *)(obj + ALTURA_DO_DEGRAU)) {
      FUN_00031126();
      return;
    }
    *(undefined1 *)(obj + ESTADO) = 0x18;
    *(undefined4 *)(obj + SCRIPT) = 0x3169e;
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
      FUN_00031126();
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
      FUN_00031126();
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

/* $3110A */
void sub_3110A(void)

{
  int obj;
  
  *(undefined1 *)(obj + ESTADO) = 0xe;
  return;
}

/* $31112 */
void azul_c_estado_14(void)

{
  undefined2 *obj;
  
  *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
  *obj = 0;
  libera_paleta();
  oculta_sprite();
  return;
}
