/*
 * Golden Axe (Sega System 16B) - Abertura: decapitacao do soldado
 * Pseudo-C do Ghidra 12.1.3, ROM $370B8 a $37D35. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define PALETA                     0x0B
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define SCRIPT                     0x28
#define X_BASE                     0x2C
#define REGISTRO_DE_IA             0x38
#define TEMPERAMENTO               0x3D
#define VARIANTE                   0x3F
#define ALVO_VEL_X                 0x44
#define VEL_Z                      0x46
#define ACEL_Z                     0x48
#define ALVO_VEL_Z                 0x4A
#define ENERGIA                    0x70
#define GOLPES_QUE_RECEBE          0x72
#define GOLPES_QUE_DA              0x73
#define GOLPE_RECEBIDO             0x79
#define VULNERABILIDADE            0x7B
#define OBJETO_ACOPLADO            0x80

/* $370B8 */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_abertura(void)

{
  ram_FEFC = 0x370c6;
  sub_01C1A();
  fase = 0;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x370d8;
  espera_quadro();
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  banco_de_tiles = 1;
  ram_FEFC = 0x370ee;
  sub_03962();
  ram_FEFC = 0x370f4;
  sub_0399E();
  ram_FEFC = 0x370fa;
  sub_039B2();
  ram_FEFC = 0x37100;
  sub_03C64();
  ram_FEFC = 0x37106;
  sub_03F48();
  ram_FEFC = 0x3710c;
  sub_039E4();
  ram_FEFC = 0x37112;
  sub_03A0A();
  ram_FEFC = 0x37118;
  sub_01C4C();
  DAT_00140020 = DAT_000379f0;
  DAT_00140024 = DAT_000379f4;
  DAT_00140028 = DAT_000379f8;
  DAT_0014002c = DAT_000379fc;
  ram_EC24 = 0xc51;
  contador_de_quadros = 0;
  ram_EC2C = 0;
  ram_E01E = 0;
  ram_E020 = 0;
  ram_E01F = 0;
  ram_E09E = 0;
  ram_E0A0 = 0;
  ram_E09F = 0;
  ram_ED52 = 0;
  ram_ED44 = 0;
  ram_EC99 = 0;
  magia_em_curso = 0;
  ram_ED30 = 0;
  ram_ED38 = 0;
  ram_ED3A = 0;
  ram_EE00 = 0;
  ram_ED48 = 0;
  camera_x = 0x1000;
  ram_ED3C = 0x1000;
  ram_ED36 = DAT_0000ccfc;
  ram_FEFC = 0x37192;
  sub_03D3A();
  ram_FEFC = 0x37198;
  sub_00A78();
  camera_x = 0x1490;
  magia_pedida = 0xff;
  ram_FEFC = 0x371aa;
  camera();
  ram_FEFC = 0x371b0;
  carrega_cenario();
  ram_ED3C = 0x14c0;
  ram_EE00 = 0x200;
  bonus_dos_gnomos = 1;
  ram_FEFC = 0x371c8;
  ciclos_de_paleta();
  bonus_dos_gnomos = 0;
  ram_E037 = 0;
  ram_FEFC = 0x371d8;
  cria_jogador_1();
  ram_C030 = 0x1078;
  ram_FEFC = 0x371e4;
  sub_00942();
  ram_ED56 = &DAT_00037a94;
  ram_FEFC = 0x371f2;
  aparicao_le_tabela();
  ram_FEFC = 0x371f8;
  laco_dos_objetos();
  ram_FEFC = 0x371fe;
  transicao_preenche();
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0x3720c;
  espera_quadro();
  ram_FEFC = 0x37212;
  transicao_abre();
  do {
    contador_de_quadros = contador_de_quadros + 1;
    ram_FEFC = 0x3721a;
    sub_37266();
    ram_FEFC = 0x37220;
    sub_03F04();
    ram_FEFC = 0x37226;
    sub_01E7C();
    ram_FEFC = 0x3722c;
    camera();
    ram_FEFC = 0x37232;
    laco_dos_objetos();
    ram_FEFC = 0x3723a;
    espera_quadro();
    ram_FEFC = 0x3723c;
    sub_3724E();
  } while (ram_EC2C == '\0');
  ram_FEFC = 0x37248;
  transicao_fecha();
  sub_00650();
  return;
}

/* $3724E */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_3724E(void)

{
  _DAT_0014001e = *(undefined2 *)(&DAT_00037a00 + (short)((contador_de_quadros & 0xf) * 2));
  return;
}

/* $37266 */
void sub_37266(void)

{
  undefined1 uVar1;
  
  ram_E020 = ram_E01E;
  ram_E01E = ram_E01F;
  uVar1 = 0;
  if (contador_de_quadros < 0x54) {
    uVar1 = 0x40;
    if (contador_de_quadros == 0x3c) {
      ram_E02D = 1;
    }
  }
  else {
    if (contador_de_quadros != 0x54) {
      if ((contador_de_quadros != 0x55) && (contador_de_quadros != 0x72)) {
        ram_E01F = 0;
        return;
      }
      uVar1 = 2;
    }
    ram_E02D = 0;
  }
  ram_E01F = uVar1;
  return;
}

/* $372B2 */
void cria_objeto_372B2(void)

{
  int obj;
  
  *(undefined1 *)(obj + ENERGIA) = 0x10;
  *(undefined1 *)(obj + PALETA) = 0x18;
  sub_372C6();
  sub_0C174();
  return;
}

/* $372C6 */
void sub_372C6(void)

{
  int obj;
  
  *(code **)(obj + MANIPULADOR) = soldado_da_abertura;
  *(undefined **)(obj + SCRIPT) = &DAT_00037d32;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + DURACAO_DO_PASSO) = 1;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 3;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $372F4  Manipulador de objeto. */
/* WARNING: Control flow encountered bad instruction data */

void soldado_da_abertura(void)

{
  char cVar1;
  short sVar2;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  ushort uVar5;
  short sVar6;
  char *pcVar7;
  undefined **ppuVar8;
  byte *unaff_A3;
  int iVar9;
  byte *pbVar10;
  undefined2 *obj;
  bool bVar11;
  
  restaura_posicao();
  ia_sorteia_temperamento();
  *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) & 0x7f;
  if (*(char *)((int)obj + GOLPE_RECEBIDO) != '\0') {
    (**(code **)((int)&PTR_sub_037756_00037ad2 +
                (int)(short)((*(byte *)((int)obj + GOLPE_RECEBIDO) - 1) * 4)))();
  }
  iVar9 = (int)(short)obj[0x1c];
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(*(undefined1 *)(obj + 0x11)) {
  case 0:
sub_3736A:
    if (obj[0x3a] != 0) {
      if ((ushort)obj[0x3a] < 0x1000) {
        obj[0x3a] = obj[0x3a] + -1;
        sub_377E0();
        return;
      }
      if ((obj[0x3a] & 0xf) < inimigos_vivos) {
        sub_377E0();
        return;
      }
      obj[0x3a] = 0;
    }
    sub_37752();
    if (((short)unaff_D3 < 0) &&
       ((bVar11 = false, *(char *)(iVar9 + 1) != '\0' || (ia_montaria_livre(), bVar11)))) {
      do {
        *(undefined1 *)(obj + 0x11) = 1;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
        obj[0x21] = 0x20;
        obj[DURACAO_DO_PASSO] = 0x20;
sub_373CC:
        sub_37752();
        if (-1 < (short)unaff_D3) break;
        bVar11 = false;
        if (*(char *)(iVar9 + 1) == '\0') {
          ia_montaria_livre();
          if (!bVar11) goto code_r0x0003733e;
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
LAB_00037510:
          uVar3 = (sVar6 + *(short *)(pbVar10 + 0x2c)) - obj[0x16];
          sVar2 = *(short *)(pbVar10 + 0x30);
          if (sVar6 == 0) {
            sVar2 = sVar2 + 1;
          }
          uVar5 = sVar2 - obj[Y];
          if ((short)uVar5 < 0) {
            uVar5 = -uVar5;
          }
          unaff_D3 = (uint)uVar5;
          if ((2 < uVar5) || (sVar6 == 0)) goto LAB_00037564;
          if (-1 < sVar6) {
            unaff_D3 = (uint)uVar3;
            if ((short)uVar3 < 0) {
              unaff_D3 = (uint)(ushort)-uVar3;
              goto LAB_00037546;
            }
            goto LAB_00037564;
          }
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) goto LAB_00037564;
LAB_00037546:
          if ((ushort)unaff_D3 < 0x60) goto LAB_00037564;
          uVar5 = (camera_x + 0xa0) - obj[0x16];
          if ((int)((uint)uVar5 << 0x10) < 0) {
            uVar5 = -uVar5;
          }
          if (0x7f < uVar5) goto LAB_00037564;
          *(undefined1 *)(obj + 0x1e) = 1;
          sVar2 = -0x60;
          obj[ESTADO] = 0x400;
          ppuVar8 = &PTR_DAT_00037c86;
        }
        else {
          if (*(char *)(obj + 0x12) != '\x01') break;
          cVar1 = *(char *)(obj + 4);
          pbVar10 = (byte *)&objetos;
          sVar6 = -0x20;
          if ((cVar1 == vaga_p1_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p1_direita)) goto LAB_00037510;
          pbVar10 = (byte *)&objeto_jogador2;
          sVar6 = -0x20;
          if ((cVar1 == vaga_p2_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p2_direita)) goto LAB_00037510;
          sVar6 = 0;
          sVar2 = 2;
          sVar4 = 6;
          pcVar7 = &vaga_p1_esquerda;
          unaff_A3 = (byte *)&objeto_jogador2;
          pbVar10 = (byte *)&objetos;
          if (*(char *)(iVar9 + 1) != '\x02') {
            sVar2 = 6;
            sVar4 = 2;
            pcVar7 = &vaga_p2_esquerda;
            unaff_A3 = (byte *)&objetos;
            pbVar10 = (byte *)&objeto_jogador2;
          }
          if ((-1 < *(short *)(iVar9 + sVar2)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
          goto LAB_00037510;
          uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
          unaff_D3 = (uint)*(ushort *)
                            (&DAT_00037aa2 +
                            (short)((byte)(*(char *)(obj + 4) +
                                          *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                     *(uint *)(iVar9 + sVar4);
          pbVar10 = unaff_A3;
          if ((*(uint *)(iVar9 + sVar4) <=
               (uint)*(ushort *)
                      (&DAT_00037aa2 +
                      (short)((byte)(*(char *)(obj + 4) +
                                    *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
             (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
            obj[ESTADO] = 0;
            obj[0x25] = 0;
            FUN_00037610();
            return;
          }
LAB_00037564:
          if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
            sVar2 = sub_3758E();
            if (-1 < sVar2) {
              FUN_00037610();
              return;
            }
          }
          else {
            sVar2 = sub_3758E();
            if (-1 < sVar2) {
              obj[ESTADO] = -obj[ESTADO];
              FUN_00037610();
              return;
            }
          }
          *(undefined1 *)(obj + 0x1e) = 0;
          sVar2 = 0x40;
          sVar6 = -sVar6;
          obj[ESTADO] = 0x300;
          ppuVar8 = &PTR_DAT_00037c32;
        }
        *(undefined ***)(obj + Z) = ppuVar8;
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
        obj[0x21] = 0x80;
        if (-1 < sVar6) {
          *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
          obj[ESTADO] = -obj[ESTADO];
          sVar2 = -sVar2;
        }
        obj[0x1d] = *(short *)(pbVar10 + 0x2c) + sVar2;
        *(undefined1 *)(obj + 0x11) = 2;
        obj[PASSO_DO_SCRIPT] = 0;
        obj[0x25] = 0;
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
        *(undefined1 *)(obj + 0x12) = 1;
sub_3771E:
        if ((short)obj[ESTADO] < 0) {
          if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_00037736;
        }
        else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_00037736:
          if ((*(byte *)(obj + X_BASE) & 0xc0) != 0) {
            sub_377E0();
            return;
          }
          break;
        }
        if (*(char *)(obj + 0x1e) != '\0') break;
      } while( true );
    }
  default:
code_r0x000377e0:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    ia_montaria_livre();
    script_com_caixa_salvando();
    toca_som_do_golpe();
    sub_0ADB2();
    desenha_base_centro();
    return;
  case 1:
    goto sub_373CC;
  case 2:
    goto sub_3771E;
  case 7:
    if ((*(char *)((int)obj + PASSO_DO_SCRIPT) != '\x01') || (*(char *)(obj + 0x12) != '\x01'))
    goto code_r0x000377e0;
    sub_37822();
  case 6:
    if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
      *(undefined1 *)((int)obj + VULNERABILIDADE) = 0;
      FUN_0003733e();
      return;
    }
    goto code_r0x000377e0;
  case 8:
    if (*(char *)((int)obj + VULNERABILIDADE) == '\0') {
      *(undefined1 *)(obj + 0x11) = 6;
      ppuVar8 = &PTR_DAT_00037cda;
      goto LAB_0003777c;
    }
sub_3776A:
    *(undefined1 *)((int)obj + GOLPE_RECEBIDO) = 2;
    *(undefined1 *)(obj + 0x11) = 7;
    ppuVar8 = &PTR_PTR_00037d0a;
LAB_0003777c:
    *(undefined1 *)((int)obj + VULNERABILIDADE) = *(undefined1 *)((int)obj + GOLPE_RECEBIDO);
    *(undefined1 *)((int)obj + GOLPE_RECEBIDO) = 0;
    *(undefined ***)(obj + Z) = ppuVar8;
                    /* WARNING: Subroutine does not return */
    toca_som();
  case 9:
    goto sub_3776A;
  case 10:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
code_r0x0003733e:
  *(undefined1 *)(obj + 0x11) = 0;
  *(undefined **)(obj + Z) = &DAT_00037d32;
  *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
  *(undefined1 *)(obj + 0x12) = 1;
  obj[0x20] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[0x25] = 0;
  goto sub_3736A;
}

/* $3736A */
void sub_3736A(void)

{
  char cVar1;
  short sVar2;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  ushort uVar5;
  short sVar6;
  char *pcVar7;
  undefined **ppuVar8;
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar9;
  undefined2 *obj;
  bool bVar10;
  
code_r0x0003736a:
  if (obj[0x3a] != 0) {
    if ((ushort)obj[0x3a] < 0x1000) {
      obj[0x3a] = obj[0x3a] + -1;
      sub_377E0();
      return;
    }
    if ((obj[0x3a] & 0xf) < inimigos_vivos) {
      sub_377E0();
      return;
    }
    obj[0x3a] = 0;
  }
  sub_37752();
  if ((-1 < (short)unaff_D3) ||
     ((bVar10 = false, *(char *)(unaff_A4 + 1) == '\0' && (ia_montaria_livre(), !bVar10)))) {
code_r0x000377e0:
    acelera_x();
    acelera_z();
    gravidade();
    integra_posicao();
    colisao_cenario();
    ia_distancias();
    ia_montaria_livre();
    script_com_caixa_salvando();
    toca_som_do_golpe();
    sub_0ADB2();
    desenha_base_centro();
    return;
  }
  do {
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
    sub_37752();
    if (-1 < (short)unaff_D3) goto code_r0x000377e0;
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (!bVar10) break;
      sVar6 = 0;
      pbVar9 = unaff_A3;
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
LAB_00037510:
      uVar3 = (sVar6 + *(short *)(pbVar9 + 0x2c)) - obj[0x16];
      sVar2 = *(short *)(pbVar9 + 0x30);
      if (sVar6 == 0) {
        sVar2 = sVar2 + 1;
      }
      uVar5 = sVar2 - obj[Y];
      if ((short)uVar5 < 0) {
        uVar5 = -uVar5;
      }
      unaff_D3 = (uint)uVar5;
      if ((2 < uVar5) || (sVar6 == 0)) goto LAB_00037564;
      if (-1 < sVar6) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00037546;
        }
        goto LAB_00037564;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00037564;
LAB_00037546:
      if ((ushort)unaff_D3 < 0x60) goto LAB_00037564;
      uVar5 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar5 << 0x10) < 0) {
        uVar5 = -uVar5;
      }
      if (0x7f < uVar5) goto LAB_00037564;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar2 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar8 = &PTR_DAT_00037c86;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000377e0;
      cVar1 = *(char *)(obj + 4);
      pbVar9 = (byte *)&objetos;
      sVar6 = -0x20;
      if ((cVar1 == vaga_p1_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p1_direita)) goto LAB_00037510;
      pbVar9 = (byte *)&objeto_jogador2;
      sVar6 = -0x20;
      if ((cVar1 == vaga_p2_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p2_direita)) goto LAB_00037510;
      sVar6 = 0;
      sVar2 = 2;
      sVar4 = 6;
      pcVar7 = &vaga_p1_esquerda;
      unaff_A3 = (byte *)&objeto_jogador2;
      pbVar9 = (byte *)&objetos;
      if (*(char *)(unaff_A4 + 1) != '\x02') {
        sVar2 = 6;
        sVar4 = 2;
        pcVar7 = &vaga_p2_esquerda;
        unaff_A3 = (byte *)&objetos;
        pbVar9 = (byte *)&objeto_jogador2;
      }
      if ((-1 < *(short *)(unaff_A4 + sVar2)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
      goto LAB_00037510;
      uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
      unaff_D3 = (uint)*(ushort *)
                        (&DAT_00037aa2 +
                        (short)((byte)(*(char *)(obj + 4) +
                                      *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                 *(uint *)(unaff_A4 + sVar4);
      pbVar9 = unaff_A3;
      if ((*(uint *)(unaff_A4 + sVar4) <=
           (uint)*(ushort *)
                  (&DAT_00037aa2 +
                  (short)((byte)(*(char *)(obj + 4) + *(char *)((int)obj + TEMPERAMENTO) * '\x02')
                         & 0xe))) && (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
        obj[ESTADO] = 0;
        obj[0x25] = 0;
        FUN_00037610();
        return;
      }
LAB_00037564:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar2 = sub_3758E();
        if (-1 < sVar2) {
          FUN_00037610();
          return;
        }
      }
      else {
        sVar2 = sub_3758E();
        if (-1 < sVar2) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00037610();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar2 = 0x40;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar8 = &PTR_DAT_00037c32;
    }
    *(undefined ***)(obj + Z) = ppuVar8;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar2 = -sVar2;
    }
    obj[0x1d] = *(short *)(pbVar9 + 0x2c) + sVar2;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    if ((short)obj[ESTADO] < 0) {
      if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_00037736;
    }
    else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_00037736:
      if ((*(byte *)(obj + X_BASE) & 0xc0) != 0) {
        sub_377E0();
        return;
      }
      goto code_r0x000377e0;
    }
    if (*(char *)(obj + 0x1e) != '\0') goto code_r0x000377e0;
  } while( true );
  *(undefined1 *)(obj + 0x11) = 0;
  *(undefined **)(obj + Z) = &DAT_00037d32;
  *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
  *(undefined1 *)(obj + 0x12) = 1;
  obj[0x20] = 0;
  obj[ESTADO] = 0;
  obj[PASSO_DO_SCRIPT] = 0;
  obj[0x25] = 0;
  goto code_r0x0003736a;
}

/* $373CC */
void sub_373CC(void)

{
  char cVar1;
  short sVar2;
  ushort uVar3;
  uint unaff_D3;
  short sVar4;
  ushort uVar5;
  short sVar6;
  char *pcVar7;
  undefined **ppuVar8;
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar9;
  undefined2 *obj;
  bool bVar10;
  
  do {
    sub_37752();
    if (-1 < (short)unaff_D3) {
code_r0x000377e0:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      ia_distancias();
      ia_montaria_livre();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      sub_0ADB2();
      desenha_base_centro();
      return;
    }
    bVar10 = false;
    if (*(char *)(unaff_A4 + 1) == '\0') {
      ia_montaria_livre();
      if (bVar10) {
        sVar6 = 0;
        pbVar9 = unaff_A3;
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
        goto LAB_00037510;
      }
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_00037d32;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          sub_377E0();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          sub_377E0();
          return;
        }
        obj[0x3a] = 0;
      }
      sub_37752();
      if ((-1 < (short)unaff_D3) ||
         ((bVar10 = false, *(char *)(unaff_A4 + 1) == '\0' && (ia_montaria_livre(), !bVar10))))
      goto code_r0x000377e0;
    }
    else {
      if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000377e0;
      cVar1 = *(char *)(obj + 4);
      pbVar9 = (byte *)&objetos;
      sVar6 = -0x20;
      if ((cVar1 == vaga_p1_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p1_direita)) {
LAB_00037510:
        uVar3 = (sVar6 + *(short *)(pbVar9 + 0x2c)) - obj[0x16];
        sVar2 = *(short *)(pbVar9 + 0x30);
        if (sVar6 == 0) {
          sVar2 = sVar2 + 1;
        }
        uVar5 = sVar2 - obj[Y];
        if ((short)uVar5 < 0) {
          uVar5 = -uVar5;
        }
        unaff_D3 = (uint)uVar5;
        if ((2 < uVar5) || (sVar6 == 0)) goto LAB_00037564;
        if (-1 < sVar6) {
          unaff_D3 = (uint)uVar3;
          if ((short)uVar3 < 0) {
            unaff_D3 = (uint)(ushort)-uVar3;
            goto LAB_00037546;
          }
          goto LAB_00037564;
        }
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) goto LAB_00037564;
LAB_00037546:
        if ((ushort)unaff_D3 < 0x60) goto LAB_00037564;
        uVar5 = (camera_x + 0xa0) - obj[0x16];
        if ((int)((uint)uVar5 << 0x10) < 0) {
          uVar5 = -uVar5;
        }
        if (0x7f < uVar5) goto LAB_00037564;
        *(undefined1 *)(obj + 0x1e) = 1;
        sVar2 = -0x60;
        obj[ESTADO] = 0x400;
        ppuVar8 = &PTR_DAT_00037c86;
      }
      else {
        pbVar9 = (byte *)&objeto_jogador2;
        sVar6 = -0x20;
        if ((cVar1 == vaga_p2_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p2_direita)) goto LAB_00037510;
        sVar6 = 0;
        sVar2 = 2;
        sVar4 = 6;
        pcVar7 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar9 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar2 = 6;
          sVar4 = 2;
          pcVar7 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar9 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar2)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_00037510;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00037aa2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar4);
        pbVar9 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar4) <=
             (uint)*(ushort *)
                    (&DAT_00037aa2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00037610();
          return;
        }
LAB_00037564:
        if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
          sVar2 = sub_3758E();
          if (-1 < sVar2) {
            FUN_00037610();
            return;
          }
        }
        else {
          sVar2 = sub_3758E();
          if (-1 < sVar2) {
            obj[ESTADO] = -obj[ESTADO];
            FUN_00037610();
            return;
          }
        }
        *(undefined1 *)(obj + 0x1e) = 0;
        sVar2 = 0x40;
        sVar6 = -sVar6;
        obj[ESTADO] = 0x300;
        ppuVar8 = &PTR_DAT_00037c32;
      }
      *(undefined ***)(obj + Z) = ppuVar8;
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
      obj[0x21] = 0x80;
      if (-1 < sVar6) {
        *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
        obj[ESTADO] = -obj[ESTADO];
        sVar2 = -sVar2;
      }
      obj[0x1d] = *(short *)(pbVar9 + 0x2c) + sVar2;
      *(undefined1 *)(obj + 0x11) = 2;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      if ((short)obj[ESTADO] < 0) {
        if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_00037736;
      }
      else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_00037736:
        if ((*(byte *)(obj + X_BASE) & 0xc0) != 0) {
          sub_377E0();
          return;
        }
        goto code_r0x000377e0;
      }
      if (*(char *)(obj + 0x1e) != '\0') goto code_r0x000377e0;
    }
    *(undefined1 *)(obj + 0x11) = 1;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
    obj[0x21] = 0x20;
    obj[DURACAO_DO_PASSO] = 0x20;
  } while( true );
}

/* $3758E */
undefined4 sub_3758E(void)

{
  short sVar1;
  short in_D1w;
  ushort unaff_D2w;
  ushort uVar2;
  ushort unaff_D6w;
  ushort uVar3;
  short sVar4;
  short unaff_D7w;
  byte *obj;
  
  if (in_D1w < 0) {
    if (((ushort)-in_D1w < 0x10) && (unaff_D7w != 0)) {
      if (unaff_D2w == 0) goto LAB_000375c8;
      uVar3 = unaff_D6w | 2;
      goto LAB_000375cc;
    }
    uVar3 = unaff_D6w | 2;
    uVar2 = unaff_D2w;
    if ((short)unaff_D2w < 0) {
      uVar2 = -unaff_D2w;
    }
    if ((char)unaff_D7w == '\0') goto LAB_000375cc;
    if (0xf < uVar2) {
      if (0x7f < (ushort)-in_D1w) {
        return 0xffffffff;
      }
      goto LAB_000375dc;
    }
    unaff_D2w = -unaff_D2w;
  }
  else {
LAB_000375c8:
    uVar3 = unaff_D6w | 1;
LAB_000375cc:
    if (unaff_D2w == 0) goto LAB_000375dc;
  }
  if ((short)unaff_D2w < 0) {
    uVar3 = uVar3 | 4;
  }
  else {
    uVar3 = uVar3 | 8;
  }
LAB_000375dc:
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

/* $3771E */
void sub_3771E(void)

{
  char cVar1;
  short sVar2;
  ushort uVar3;
  short sVar4;
  uint unaff_D3;
  ushort uVar5;
  short sVar6;
  char *pcVar7;
  undefined **ppuVar8;
  byte *unaff_A3;
  int unaff_A4;
  byte *pbVar9;
  undefined2 *obj;
  bool bVar10;
  
  do {
    if ((short)obj[ESTADO] < 0) {
      if ((short)(obj[0x1d] - obj[0x16]) < 0) goto LAB_00037736;
    }
    else if (-1 < (short)(obj[0x1d] - obj[0x16])) {
LAB_00037736:
      if ((*(byte *)(obj + X_BASE) & 0xc0) != 0) {
        sub_377E0();
        return;
      }
      goto code_r0x000377e0;
    }
    if (*(char *)(obj + 0x1e) != '\0') {
code_r0x000377e0:
      acelera_x();
      acelera_z();
      gravidade();
      integra_posicao();
      colisao_cenario();
      ia_distancias();
      ia_montaria_livre();
      script_com_caixa_salvando();
      toca_som_do_golpe();
      sub_0ADB2();
      desenha_base_centro();
      return;
    }
    while( true ) {
      *(undefined1 *)(obj + 0x11) = 1;
      *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x21] = 0x20;
      obj[DURACAO_DO_PASSO] = 0x20;
      sub_37752();
      if (-1 < (short)unaff_D3) goto code_r0x000377e0;
      bVar10 = false;
      if (*(char *)(unaff_A4 + 1) != '\0') {
        if (*(char *)(obj + 0x12) != '\x01') goto code_r0x000377e0;
        cVar1 = *(char *)(obj + 4);
        pbVar9 = (byte *)&objetos;
        sVar6 = -0x20;
        if ((cVar1 == vaga_p1_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p1_direita)) goto LAB_00037510;
        pbVar9 = (byte *)&objeto_jogador2;
        sVar6 = -0x20;
        if ((cVar1 == vaga_p2_esquerda) || (sVar6 = 0x20, cVar1 == vaga_p2_direita)) goto LAB_00037510;
        sVar6 = 0;
        sVar2 = 2;
        sVar4 = 6;
        pcVar7 = &vaga_p1_esquerda;
        unaff_A3 = (byte *)&objeto_jogador2;
        pbVar9 = (byte *)&objetos;
        if (*(char *)(unaff_A4 + 1) != '\x02') {
          sVar2 = 6;
          sVar4 = 2;
          pcVar7 = &vaga_p2_esquerda;
          unaff_A3 = (byte *)&objetos;
          pbVar9 = (byte *)&objeto_jogador2;
        }
        if ((-1 < *(short *)(unaff_A4 + sVar2)) && ((*pcVar7 == '\0' || (pcVar7[1] == '\0'))))
        goto LAB_00037510;
        uVar3 = *(short *)(unaff_A3 + 0x2c) - obj[0x16];
        unaff_D3 = (uint)*(ushort *)
                          (&DAT_00037aa2 +
                          (short)((byte)(*(char *)(obj + 4) +
                                        *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe)) -
                   *(uint *)(unaff_A4 + sVar4);
        pbVar9 = unaff_A3;
        if ((*(uint *)(unaff_A4 + sVar4) <=
             (uint)*(ushort *)
                    (&DAT_00037aa2 +
                    (short)((byte)(*(char *)(obj + 4) +
                                  *(char *)((int)obj + TEMPERAMENTO) * '\x02') & 0xe))) &&
           (uVar3 = -uVar3, (ushort)unaff_D3 < 0x200)) {
          obj[ESTADO] = 0;
          obj[0x25] = 0;
          FUN_00037610();
          return;
        }
        goto LAB_00037564;
      }
      ia_montaria_livre();
      if (bVar10) break;
      *(undefined1 *)(obj + 0x11) = 0;
      *(undefined **)(obj + Z) = &DAT_00037d32;
      *(byte *)((int)obj + PASSO_DO_SCRIPT) = *(byte *)((int)obj + PASSO_DO_SCRIPT) & 1;
      *(undefined1 *)(obj + 0x12) = 1;
      obj[0x20] = 0;
      obj[ESTADO] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[0x25] = 0;
      if (obj[0x3a] != 0) {
        if ((ushort)obj[0x3a] < 0x1000) {
          obj[0x3a] = obj[0x3a] + -1;
          sub_377E0();
          return;
        }
        if ((obj[0x3a] & 0xf) < inimigos_vivos) {
          sub_377E0();
          return;
        }
        obj[0x3a] = 0;
      }
      sub_37752();
      if ((-1 < (short)unaff_D3) ||
         ((bVar10 = false, *(char *)(unaff_A4 + 1) == '\0' && (ia_montaria_livre(), !bVar10))))
      goto code_r0x000377e0;
    }
    sVar6 = 0;
    pbVar9 = unaff_A3;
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
LAB_00037510:
    uVar3 = (sVar6 + *(short *)(pbVar9 + 0x2c)) - obj[0x16];
    sVar2 = *(short *)(pbVar9 + 0x30);
    if (sVar6 == 0) {
      sVar2 = sVar2 + 1;
    }
    uVar5 = sVar2 - obj[Y];
    if ((short)uVar5 < 0) {
      uVar5 = -uVar5;
    }
    unaff_D3 = (uint)uVar5;
    if ((uVar5 < 3) && (sVar6 != 0)) {
      if (-1 < sVar6) {
        unaff_D3 = (uint)uVar3;
        if ((short)uVar3 < 0) {
          unaff_D3 = (uint)(ushort)-uVar3;
          goto LAB_00037546;
        }
        goto LAB_00037564;
      }
      unaff_D3 = (uint)uVar3;
      if ((short)uVar3 < 0) goto LAB_00037564;
LAB_00037546:
      if ((ushort)unaff_D3 < 0x60) goto LAB_00037564;
      uVar5 = (camera_x + 0xa0) - obj[0x16];
      if ((int)((uint)uVar5 << 0x10) < 0) {
        uVar5 = -uVar5;
      }
      if (0x7f < uVar5) goto LAB_00037564;
      *(undefined1 *)(obj + 0x1e) = 1;
      sVar2 = -0x60;
      obj[ESTADO] = 0x400;
      ppuVar8 = &PTR_DAT_00037c86;
    }
    else {
LAB_00037564:
      if ((sVar6 < 0) || ((sVar6 == 0 && ((short)uVar3 < 0)))) {
        sVar2 = sub_3758E();
        if (-1 < sVar2) {
          FUN_00037610();
          return;
        }
      }
      else {
        sVar2 = sub_3758E();
        if (-1 < sVar2) {
          obj[ESTADO] = -obj[ESTADO];
          FUN_00037610();
          return;
        }
      }
      *(undefined1 *)(obj + 0x1e) = 0;
      sVar2 = 0x40;
      sVar6 = -sVar6;
      obj[ESTADO] = 0x300;
      ppuVar8 = &PTR_DAT_00037c32;
    }
    *(undefined ***)(obj + Z) = ppuVar8;
    *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) & 0x7f;
    obj[0x21] = 0x80;
    if (-1 < sVar6) {
      *(byte *)(obj + QUADRO) = *(byte *)(obj + QUADRO) | 0x80;
      obj[ESTADO] = -obj[ESTADO];
      sVar2 = -sVar2;
    }
    obj[0x1d] = *(short *)(pbVar9 + 0x2c) + sVar2;
    *(undefined1 *)(obj + 0x11) = 2;
    obj[PASSO_DO_SCRIPT] = 0;
    obj[0x25] = 0;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    *(undefined1 *)(obj + 0x12) = 1;
  } while( true );
}

/* $37752 */
void sub_37752(void)

{
  return;
}

/* $37756 */
void sub_37756(void)

{
  undefined **ppuVar1;
  int obj;
  
  if (*(char *)(obj + VULNERABILIDADE) == '\0') {
    *(undefined1 *)(obj + ESTADO) = 6;
    ppuVar1 = &PTR_DAT_00037cda;
  }
  else {
    *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
    *(undefined1 *)(obj + ESTADO) = 7;
    ppuVar1 = &PTR_PTR_00037d0a;
  }
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = ppuVar1;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $3776A */
void sub_3776A(void)

{
  int obj;
  
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 2;
  *(undefined1 *)(obj + ESTADO) = 7;
  *(undefined1 *)(obj + VULNERABILIDADE) = *(undefined1 *)(obj + GOLPE_RECEBIDO);
  *(undefined1 *)(obj + GOLPE_RECEBIDO) = 0;
  *(undefined ***)(obj + SCRIPT) = &PTR_PTR_00037d0a;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $377B6 */
void sub_377B6(void)

{
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\x01') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    sub_37822();
    if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
      *(undefined1 *)(obj + VULNERABILIDADE) = 0;
      FUN_0003733e();
      return;
    }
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
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $377CA */
void sub_377CA(void)

{
  int obj;
  
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x02')) {
    *(undefined1 *)(obj + VULNERABILIDADE) = 0;
    FUN_0003733e();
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
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $377E0 */
void sub_377E0(void)

{
  acelera_x();
  acelera_z();
  gravidade();
  integra_posicao();
  colisao_cenario();
  ia_distancias();
  ia_montaria_livre();
  script_com_caixa_salvando();
  toca_som_do_golpe();
  sub_0ADB2();
  desenha_base_centro();
  return;
}

/* $37822 */
void sub_37822(void)

{
  int obj;
  
  *(undefined2 *)(obj + OBJETO_ACOPLADO) = 0x8000;
  *(code **)(obj + 0x82) = cabeca_cortada;
  *(undefined1 *)(obj + 0x8d) = 3;
  *(undefined1 *)(obj + 0x89) = 2;
  *(undefined1 *)(obj + 0x8b) = 0x83;
  *(undefined1 *)(obj + 0x8e) = 0x40;
  sub_0799A();
  *(short *)(obj + 0xc0) = (*(short *)(obj + 0xe4) - *(short *)(obj + 0xac)) * 8;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $3788A  Manipulador de objeto. */
void cabeca_cortada(void)

{
  byte *pbVar1;
  byte bVar2;
  char cVar3;
  int obj;
  bool bVar4;
  
  *(undefined2 *)(obj + QUADRO) = 0x464;
  cVar3 = *(char *)(obj + 0xe) + -3;
  *(char *)(obj + 0xe) = cVar3;
  if (cVar3 < '\0') {
    *(undefined1 *)(obj + 0xe) = 0;
    pbVar1 = (byte *)(obj + VEL_Z);
    bVar2 = *pbVar1;
    *pbVar1 = *pbVar1 | 0x80;
    if (bVar2 == 0) {
      sub_37900();
    }
    else {
      *(short *)(obj + ACEL_Z) = *(short *)(obj + ACEL_Z) + 1;
      if (0x31 < *(ushort *)(obj + ACEL_Z)) {
        if (*(ushort *)(obj + ACEL_Z) == 0x32) {
          sub_3798E();
        }
        if (0xa9 < *(ushort *)(obj + ACEL_Z)) {
          ram_EC2C = 0xff;
        }
      }
    }
  }
  else if (0x1f < *(byte *)(obj + 0xe)) {
    *(undefined2 *)(obj + QUADRO) = 0x465;
  }
  if (*(char *)(obj + 0xe) != '<') {
    bVar4 = *(short *)(obj + 0x6e) == 0;
    sub_0796C();
    if (!bVar4) {
      oculta_sprite();
      return;
    }
  }
  desenha_centro();
  return;
}

/* $37900 */
void sub_37900(void)

{
  byte *pbVar1;
  int obj;
  
  pbVar1 = (byte *)(obj + OBJETO_ACOPLADO);
  pbVar1[0] = 0x80;
  pbVar1[1] = 0;
  *(code **)(obj + 0x82) = sangue_da_abertura;
  *(undefined1 *)(obj + 0x8d) = 2;
  *(undefined1 *)(obj + 0x89) = 2;
  *(undefined1 *)(obj + 0x8b) = 0x85;
  *(undefined2 *)(obj + 0x86) = 0x433;
  *(undefined2 *)(obj + 0x90) = DAT_00037a70;
  *(undefined2 *)(obj + 0x94) = 0x1078;
  *(undefined2 *)(obj + 0x98) = DAT_00037a72;
  *(undefined1 *)(obj + 0xa4) = DAT_00037a74;
  *(undefined1 *)(obj + 0xa3) = DAT_00037a75;
  *(undefined1 *)(obj + 0x8e) = 0x20;
  if ((*(byte *)(obj + 0x88) & 1) != 0) {
    *pbVar1 = *pbVar1 | 2;
  }
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $3796E  Manipulador de objeto. */
void sangue_da_abertura(void)

{
  int obj;
  
  if (*(char *)(obj + DURACAO_DO_PASSO) != '\0') {
    *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + -1;
    return;
  }
  if (*(char *)(obj + 0xe) != *(char *)(obj + PASSO_DO_SCRIPT)) {
    *(char *)(obj + 0xe) = *(char *)(obj + 0xe) + -4;
  }
  desenha_centro();
  return;
}

/* $3798E */
void sub_3798E(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  short *psVar4;
  short *psVar5;
  short *psVar6;
  short *psVar7;
  
  psVar4 = &DAT_00037a20;
  psVar6 = &DAT_00110c66;
  sVar3 = 3;
  do {
    sVar1 = 9;
    psVar5 = psVar4;
    do {
      psVar7 = psVar6;
      psVar4 = psVar5 + 1;
      *psVar7 = *psVar5 + -0x7b34;
      sVar1 = sVar1 + -1;
      psVar5 = psVar4;
      psVar6 = psVar7 + 1;
    } while (sVar1 != -1);
    psVar6 = psVar7 + 0x37;
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  psVar6 = &DAT_00110cb4;
  sVar3 = -0x7c48;
  sVar1 = 1;
  do {
    sVar2 = 0xd;
    do {
      psVar4 = psVar6;
      *psVar4 = sVar3;
      sVar3 = sVar3 + 1;
      sVar2 = sVar2 + -1;
      psVar6 = psVar4 + 1;
    } while (sVar2 != -1);
    psVar6 = psVar4 + 0x33;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $379D0 */
void sub_379D0(void)

{
  short sVar1;
  short sVar2;
  short sVar3;
  short *psVar4;
  short *psVar5;
  
  psVar5 = (short *)0x11054a;
  sVar1 = -0x7c48;
  sVar3 = 1;
  do {
    sVar2 = 0xd;
    do {
      psVar4 = psVar5;
      *psVar4 = sVar1;
      sVar1 = sVar1 + 1;
      sVar2 = sVar2 + -1;
      psVar5 = psVar4 + 1;
    } while (sVar2 != -1);
    psVar5 = psVar4 + 0x33;
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  return;
}
