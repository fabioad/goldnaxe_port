//@@ $0000

/* WARNING: This function may have set the stack pointer */

void partida(void)

{
  short sVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  
  disableMaskableInterrupts();
  setInterruptMode(1);
  puVar3 = &DAT_ram_f800;
  puVar2 = &DAT_ram_f801;
  sVar1 = 0x7ff;
  DAT_ram_f800 = 0;
  do {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
    sVar1 = sVar1 + -1;
  } while (sVar1 != 0);
  DAT_ram_f814 = 0x40;
  rotina_00aa();
  return;
}


//@@ $0038

undefined1 interrupcao_do_latch_de_som(undefined2 param_1,undefined2 param_2)

{
  undefined2 in_AF;
  
  rotina_0089(param_2,param_1);
  enableMaskableInterrupts();
  return (char)((ushort)in_AF >> 8);
}


//@@ $0066

void nmi_proximo_byte_da_adpcm(void)

{
  byte unaff_C_;
  undefined1 *unaff_HL_;
  
  *(undefined1 *)(ushort)unaff_C_ = *unaff_HL_;
  if (((char)(unaff_HL_ + 1) == '\0') && ((undefined1 *)0xbfff < unaff_HL_ + 1)) {
    DAT_ram_f838 = DAT_ram_f838 + 1;
    DAT_io_0040 = DAT_ram_f838 | 0xc0;
  }
  return;
}


//@@ $0200

void laco_principal(void)

{
  do {
    rotina_0cb5();
    rotina_0e3f();
    rotina_02c7();
    rotina_0223();
    atualiza_20_canais();
  } while( true );
}


//@@ $02d6
// falha: Exception while decompiling ram:02d6: process: timeout

//@@ $04da

void para_tudo(void)

{
  DAT_ram_f804._0_1_ = 0;
  DAT_ram_f804._1_1_ = 0;
  DAT_io_0040 = 0;
  comando_vazio();
  return;
}


//@@ $04e6

void inicio_do_comando_81(void)

{
  cria_canais(0xf9a0);
  return;
}


//@@ $04ec

void inicio_do_comando_84(void)

{
  cria_canais(0xf9c8);
  return;
}


//@@ $04f2

void inicio_do_comando_C0(void)

{
  DAT_ram_f814 = 0x40;
  rotina_0b5f();
  cria_canais(&DAT_ram_f860);
  return;
}


//@@ $0500

void inicio_do_comando_90(void)

{
  cria_canais(&DAT_ram_f9f0);
  return;
}


//@@ $0506

void inicio_do_comando_A0(void)

{
  cria_canais(&DAT_ram_f9f0);
  return;
}


//@@ $050c

void inicio_do_comando_A7(void)

{
  cria_canais(0xfa40);
  return;
}


//@@ $0512

void inicio_do_comando_9C(void)

{
  cria_canais(0xfa90);
  return;
}


//@@ $0518

void inicio_do_comando_9D(void)

{
  cria_canais(&DAT_ram_f9f0);
  return;
}


//@@ $051e

void inicio_do_comando_9F(void)

{
  cria_canais(0xfa40);
  return;
}


//@@ $0524

void inicio_do_comando_B0(void)

{
  cria_canais(0xfa40);
  return;
}


//@@ $052a

void inicio_do_comando_B1(void)

{
  cria_canais(&DAT_ram_f9f0);
  return;
}


//@@ $0530

void inicio_do_comando_BB(void)

{
  cria_canais(&DAT_ram_f9f0);
  return;
}


//@@ $0536

void inicio_do_comando_BD(void)

{
  cria_canais(0xfa90);
  return;
}


//@@ $053c

void cria_canais(char *param_1,char *param_2)

{
  char cVar2;
  short sVar1;
  char cVar3;
  char *pcVar4;
  
  cVar2 = *param_1;
  param_1 = param_1 + 1;
  do {
    sVar1 = 9;
    do {
      pcVar4 = param_2;
      *pcVar4 = *param_1;
      param_1 = param_1 + 1;
      sVar1 = sVar1 + -1;
      param_2 = pcVar4 + 1;
    } while (sVar1 != 0);
    pcVar4[1] = '(';
    pcVar4[2] = '\x02';
    param_2 = pcVar4 + 3;
    cVar3 = '\x1d';
    do {
      *param_2 = '\0';
      param_2 = param_2 + 1;
      cVar3 = cVar3 + -1;
    } while (cVar3 != '\0');
    cVar2 = cVar2 + -1;
  } while (cVar2 != '\0');
  return;
}


//@@ $0558

void comando_vazio(void)

{
  return;
}


//@@ $0559

void atualiza_20_canais(void)

{
  char cVar1;
  byte *pbVar2;
  
  pbVar2 = &DAT_ram_f860;
  cVar1 = '\x14';
  do {
    if ((*pbVar2 & 0x80) != 0) {
      atualiza_canal();
    }
    pbVar2 = pbVar2 + 0x28;
    cVar1 = cVar1 + -1;
  } while (cVar1 != '\0');
  return;
}


//@@ $0570

void atualiza_canal(byte *param_1)

{
  bool bVar1;
  ushort uVar2;
  byte bVar3;
  char cVar4;
  short sVar5;
  short sVar6;
  
  sVar6 = *(short *)(param_1 + 0xc);
  *(short *)(param_1 + 0xc) = sVar6 + 1;
  if (*(short *)(param_1 + 10) == sVar6 + 1) {
    le_partitura();
  }
  if (param_1[0x16] != 0) {
    passo_do_envelope();
  }
  rotina_0752();
  if ((*param_1 & 0x20) == 0) {
    if (param_1[6] != 0) {
      passo_do_vibrato();
    }
    if (param_1[0x12] == 0xff) {
      escreve_ym2151_do_canal(param_1[1] & 7,8);
      return;
    }
    if ((*param_1 & 2) == 0) {
      if (param_1[6] == 0) {
        escreve_ym2151_do_canal(0,(param_1[1] & 7) + 0x30);
      }
      else {
        escreve_ym2151_do_canal(param_1[0x13],(param_1[1] & 7) + 0x30);
      }
      cVar4 = (param_1[1] & 7) + 0x28;
    }
    else {
      cVar4 = '\x0f';
    }
    escreve_ym2151_do_canal(param_1[0x12],cVar4);
  }
  else {
    if (*(short *)(param_1 + 0x12) == -1) {
      return;
    }
    sVar5 = *(short *)(param_1 + 0x12);
    sVar6 = *(short *)(param_1 + 0x14) - sVar5;
    bVar1 = sVar6 < 0;
    if (bVar1) {
      rotina_0797();
    }
    divide_a(param_1[0xc],sVar6);
    divide_b(*(undefined2 *)(param_1 + 10));
    if (bVar1) {
      rotina_0797();
    }
    sVar6 = *(short *)(param_1 + 0x12);
    uVar2 = (ushort)(sVar5 + sVar6) >> 3;
    cVar4 = (char)uVar2;
    if (cVar4 == '`') {
      cVar4 = '_';
    }
    escreve_ym2151_do_canal
              ((&DAT_ram_0d78)[CONCAT11((char)(uVar2 >> 8),cVar4)],(param_1[1] & 7) + 0x28);
    escreve_ym2151_do_canal((&DAT_ram_074a)[(byte)(sVar5 + sVar6) & 7],(param_1[1] & 7) + 0x30);
  }
  if ((*param_1 & 1) != 0) {
    return;
  }
  if (param_1[0xc] != 0 || param_1[0xd] != 0) {
    return;
  }
  cVar4 = '@';
  do {
    cVar4 = cVar4 + -1;
  } while (cVar4 != '\0');
  bVar3 = escreve_ym2151_do_canal(param_1[1] & 7,8);
  escreve_ym2151_do_canal(bVar3 | 0x78);
  return;
}


//@@ $0613

void passo_do_envelope(short param_1)

{
  byte bVar1;
  char cVar2;
  byte bVar3;
  char cVar4;
  undefined *puVar5;
  
  puVar5 = &DAT_ram_1058;
  pega_ponteiro_da_tabela();
  while( true ) {
    while( true ) {
      while( true ) {
        cVar2 = puVar5[*(byte *)(param_1 + 0xe)];
        if (cVar2 != -3) break;
        *(undefined1 *)(param_1 + 0xe) = 0;
      }
      if (cVar2 != -2) break;
      *(char *)(param_1 + 0xe) = *(char *)(param_1 + 0xe) + -1;
    }
    if (cVar2 != -4) break;
    *(char *)(param_1 + 0xe) = puVar5[*(byte *)(param_1 + 0xe) + 1] - (char)puVar5;
  }
  *(char *)(param_1 + 0xe) = *(char *)(param_1 + 0xe) + '\x01';
  bVar1 = *(byte *)(param_1 + 8);
  bVar3 = bVar1 & 0xf9;
  if ((bVar1 & 2) != 0) {
    bVar3 = bVar3 | 4;
  }
  if ((bVar1 & 4) != 0) {
    bVar3 = bVar3 | 2;
  }
  cVar4 = '\x04';
  do {
    bVar1 = bVar3 & 1;
    bVar3 = bVar3 >> 1 | bVar3 << 7;
    if (bVar1 != 0) {
      escreve_ym2151_do_canal(cVar2);
    }
    cVar4 = cVar4 + -1;
  } while (cVar4 != '\0');
  return;
}


//@@ $0685

void passo_do_vibrato(short param_1)

{
  byte bVar1;
  undefined *puVar2;
  
  puVar2 = &DAT_ram_1060;
  pega_ponteiro_da_tabela();
  while( true ) {
    while( true ) {
      while( true ) {
        bVar1 = puVar2[*(byte *)(param_1 + 0xf)];
        if (bVar1 != 0xfd) break;
        *(undefined1 *)(param_1 + 0xf) = 0;
      }
      if (bVar1 != 0xfe) break;
      *(char *)(param_1 + 0xf) = *(char *)(param_1 + 0xf) + -1;
    }
    if (bVar1 != 0xfc) break;
    *(char *)(param_1 + 0xf) = puVar2[*(byte *)(param_1 + 0xf) + 1] - (char)puVar2;
  }
  *(char *)(param_1 + 0xf) = *(char *)(param_1 + 0xf) + '\x01';
  *(byte *)(param_1 + 0x13) = (bVar1 << 1 | bVar1 < 0xfc) << 1 | bVar1 >> 7;
  return;
}


//@@ $06cc

void passo_do_deslizamento(byte *param_1)

{
  bool bVar1;
  ushort uVar2;
  byte bVar3;
  char cVar4;
  short sVar5;
  short sVar6;
  
  if (*(short *)(param_1 + 0x12) == -1) {
    return;
  }
  sVar5 = *(short *)(param_1 + 0x12);
  sVar6 = *(short *)(param_1 + 0x14) - sVar5;
  bVar1 = sVar6 < 0;
  if (bVar1) {
    rotina_0797();
  }
  divide_a(param_1[0xc],sVar6);
  divide_b(*(undefined2 *)(param_1 + 10));
  if (bVar1) {
    rotina_0797();
  }
  sVar6 = *(short *)(param_1 + 0x12);
  uVar2 = (ushort)(sVar5 + sVar6) >> 3;
  cVar4 = (char)uVar2;
  if (cVar4 == '`') {
    cVar4 = '_';
  }
  escreve_ym2151_do_canal
            ((&DAT_ram_0d78)[CONCAT11((char)(uVar2 >> 8),cVar4)],(param_1[1] & 7) + 0x28);
  escreve_ym2151_do_canal((&DAT_ram_074a)[(byte)(sVar5 + sVar6) & 7],(param_1[1] & 7) + 0x30);
  if ((*param_1 & 1) != 0) {
    return;
  }
  if (param_1[0xc] != 0 || param_1[0xd] != 0) {
    return;
  }
  cVar4 = '@';
  do {
    cVar4 = cVar4 + -1;
  } while (cVar4 != '\0');
  bVar3 = escreve_ym2151_do_canal(param_1[1] & 7,8);
  escreve_ym2151_do_canal(bVar3 | 0x78);
  return;
}


//@@ $079f

undefined1 pega_ponteiro_da_tabela(char param_1,short param_2)

{
  return *(undefined1 *)(param_2 + (ushort)(byte)(param_1 - 1) * 2);
}


//@@ $07aa

/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Instruction at (ram,0x3718) overlaps instruction at (ram,0x3716)
    */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Removing unreachable block (ram,0x362d) */
/* WARNING: Removing unreachable block (ram,0x361f) */
/* WARNING: Removing unreachable block (ram,0x360f) */
/* WARNING: Removing unreachable block (ram,0x3621) */
/* WARNING: Removing unreachable block (ram,0x319c) */
/* WARNING: Removing unreachable block (ram,0x335a) */
/* WARNING: Removing unreachable block (ram,0x3617) */
/* WARNING: Removing unreachable block (ram,0x3627) */
/* WARNING: Removing unreachable block (ram,0x369a) */
/* WARNING: Removing unreachable block (ram,0x3676) */
/* WARNING: Removing unreachable block (ram,0x367e) */
/* WARNING: Removing unreachable block (ram,0x3640) */
/* WARNING: Removing unreachable block (ram,0x334a) */
/* WARNING: Removing unreachable block (ram,0x31da) */
/* WARNING: Removing unreachable block (ram,0x3409) */
/* WARNING: Removing unreachable block (ram,0x331e) */
/* WARNING: Removing unreachable block (ram,0x332b) */
/* WARNING: Removing unreachable block (ram,0x3352) */
/* WARNING: Removing unreachable block (ram,0x335e) */
/* WARNING: Removing unreachable block (ram,0x3686) */
/* WARNING: Removing unreachable block (ram,0x3688) */
/* WARNING: Removing unreachable block (ram,0x3698) */
/* WARNING: Removing unreachable block (ram,0x368e) */
/* WARNING: Removing unreachable block (ram,0x36d0) */
/* WARNING: Removing unreachable block (ram,0x362a) */
/* WARNING: Removing unreachable block (ram,0x3556) */
/* WARNING: Removing unreachable block (ram,0x35ad) */
/* WARNING: Removing unreachable block (ram,0x35c2) */
/* WARNING: Removing unreachable block (ram,0x35c5) */
/* WARNING: Removing unreachable block (ram,0x3606) */
/* WARNING: Removing unreachable block (ram,0x3699) */
/* WARNING: Removing unreachable block (ram,0x369f) */
/* WARNING: Removing unreachable block (ram,0x36a3) */
/* WARNING: Removing unreachable block (ram,0x36e6) */
/* WARNING: Removing unreachable block (ram,0x36eb) */
/* WARNING: Removing unreachable block (ram,0x370b) */
/* WARNING: Removing unreachable block (ram,0x3718) */
/* WARNING: Removing unreachable block (ram,0x370e) */
/* WARNING: Removing unreachable block (ram,0x36af) */
/* WARNING: Removing unreachable block (ram,0x36b8) */
/* WARNING: Removing unreachable block (ram,0x36be) */
/* WARNING: Removing unreachable block (ram,0x36c1) */
/* WARNING: Removing unreachable block (ram,0x36c5) */
/* WARNING: Removing unreachable block (ram,0x36c8) */
/* WARNING: Removing unreachable block (ram,0x36d2) */
/* WARNING: Removing unreachable block (ram,0x36d1) */
/* WARNING: Removing unreachable block (ram,0x36d3) */
/* WARNING: Removing unreachable block (ram,0x35d0) */
/* WARNING: Removing unreachable block (ram,0x35d7) */
/* WARNING: Removing unreachable block (ram,0x3597) */
/* WARNING: Removing unreachable block (ram,0x35a0) */
/* WARNING: Removing unreachable block (ram,0x35a1) */
/* WARNING: Removing unreachable block (ram,0x3576) */
/* WARNING: Removing unreachable block (ram,0x357f) */
/* WARNING: Removing unreachable block (ram,0x3580) */
/* WARNING: Removing unreachable block (ram,0x358a) */
/* WARNING: Removing unreachable block (ram,0x358b) */
/* WARNING: Removing unreachable block (ram,0x34a5) */
/* WARNING: Removing unreachable block (ram,0x3560) */
/* WARNING: Removing unreachable block (ram,0x3569) */
/* WARNING: Removing unreachable block (ram,0x356a) */
/* WARNING: Removing unreachable block (ram,0x3574) */
/* WARNING: Removing unreachable block (ram,0x3575) */
/* WARNING: Removing unreachable block (ram,0x358c) */
/* WARNING: Removing unreachable block (ram,0x3595) */
/* WARNING: Removing unreachable block (ram,0x3596) */
/* WARNING: Removing unreachable block (ram,0x35a2) */
/* WARNING: Removing unreachable block (ram,0x35ab) */
/* WARNING: Removing unreachable block (ram,0x35ac) */
/* WARNING: Removing unreachable block (ram,0x36d4) */
/* WARNING: Removing unreachable block (ram,0x36d5) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void le_partitura(byte *param_1)

{
  bool bVar1;
  bool bVar2;
  byte bVar4;
  char cVar5;
  short sVar3;
  code cVar6;
  byte bVar7;
  byte bVar8;
  byte bVar9;
  undefined2 uVar10;
  byte *pbVar11;
  byte bVar13;
  undefined1 uVar14;
  byte *pbVar15;
  char cVar18;
  char cVar19;
  byte *pbVar16;
  char *pcVar17;
  ushort uVar20;
  code *UNRECOVERED_JUMPTABLE;
  undefined1 uVar21;
  byte **ppbVar22;
  short *psVar23;
  undefined2 *puVar24;
  undefined1 *puVar25;
  byte *pbStack_2;
  char cVar12;
  
  pbVar16 = *(byte **)(param_1 + 3);
  bVar4 = *pbVar16;
  pbVar15 = pbVar16 + 1;
  if (bVar4 < 0xe0) {
    if ((*param_1 & 0x10) == 0) {
      if ((*param_1 & 0x20) == 0) {
        if ((*param_1 & 2) == 0) {
          if (bVar4 == 0) {
            param_1[0x12] = 0xff;
          }
          else {
            param_1[0x12] = (&DAT_ram_0d78)[(byte)((bVar4 - 1) + param_1[5])];
          }
        }
        else if (bVar4 == 0) {
          param_1[0x12] = 0xff;
        }
        else {
          param_1[0x12] = (bVar4 - 1) + param_1[5] | 0x80;
        }
      }
      else if ((byte)(bVar4 + param_1[5]) == '\0') {
        param_1[0x12] = 0xff;
        param_1[0x13] = 0xff;
        param_1[0x14] = 0xff;
        param_1[0x15] = 0xff;
        pbVar15 = pbVar16 + 2;
      }
      else {
        *(ushort *)(param_1 + 0x12) = (ushort)(byte)((bVar4 + param_1[5]) - 1) * 8;
        *(ushort *)(param_1 + 0x14) = (ushort)(byte)((*pbVar15 - 1) + param_1[5]) * 8;
        pbVar15 = pbVar16 + 2;
      }
    }
    else if ((*param_1 & 1) == 0) {
      pbStack_2 = pbVar15;
      executa_comando();
      pbVar15 = pbStack_2;
    }
    uVar20 = (ushort)param_1[2];
    pbStack_2 = (byte *)0x7ef;
    multiplica(*pbVar15);
    param_1[10] = (byte)uVar20;
    param_1[0xb] = (byte)(uVar20 >> 8);
    *(byte **)(param_1 + 3) = pbVar15 + 1;
    param_1[0xe] = 0;
    param_1[0xf] = 0;
    param_1[0xc] = 0;
    param_1[0xd] = 0;
    return;
  }
  ppbVar22 = &pbStack_2;
  pbStack_2 = (byte *)0x87e;
  pbVar11 = (byte *)(ushort)(bVar4 & 0x1f);
  UNRECOVERED_JUMPTABLE = *(code **)(&switchD_ram:087d::switchdataD_ram_0882 + (short)pbVar11 * 2);
  switch(bVar4 & 0x1f) {
  default:
    return;
  case 1:
    param_1[2] = *pbVar15;
    return;
  case 2:
    return;
  case 4:
  case 0x1b:
    DAT_ram_f812 = 0;
    break;
  case 5:
    *param_1 = *param_1 | 2;
    return;
  case 6:
    param_1[0x16] = *pbVar15;
    param_1[8] = pbVar16[2];
    return;
  case 7:
    param_1[6] = *pbVar15;
    return;
  case 8:
    param_1[9] = param_1[9] - 1;
    bVar4 = param_1[9];
    param_1[9] = param_1[9] - 1;
    param_1[bVar4] = (byte)((ushort)(pbVar16 + 2) >> 8);
    (param_1 + bVar4)[-1] = (byte)(pbVar16 + 2);
    return;
  case 9:
    param_1[9] = param_1[9] + 1;
    param_1[9] = param_1[9] + 1;
    return;
  case 10:
    return;
  case 0xb:
    param_1[5] = *pbVar15 + param_1[5];
    return;
  case 0xc:
    param_1 = param_1 + (byte)(*pbVar15 + 0x17);
    if (*param_1 == 0) {
      *param_1 = pbVar16[2];
    }
    bVar4 = *param_1;
    *param_1 = bVar4 - 1;
    if ((byte)(bVar4 - 1) != 0) {
      return;
    }
    return;
  case 0xd:
    *param_1 = *param_1 | 0x20;
    *param_1 = *param_1 & 0xfe;
    return;
  case 0xe:
    *param_1 = *param_1 & 0xdf;
    *param_1 = *param_1 & 0xfe;
    return;
  case 0xf:
    *param_1 = *param_1 | 8;
    return;
  case 0x10:
    *param_1 = *param_1 & 0xf7;
    return;
  case 0x11:
    bVar4 = *pbVar15;
    param_1[7] = bVar4;
    if (bVar4 != 0) {
      pega_ponteiro_da_tabela(0x10b2);
      carrega_instrumento();
      param_1[0x1b] = 0;
      rotina_0afb();
      return;
    }
    return;
  case 0x12:
    escreve_ym2151(0,0xf);
    *param_1 = *param_1 & 0xfd;
    return;
  case 0x13:
    if ((DAT_ram_f808 == '\0') &&
       ((char)DAT_ram_f804 == '\0' && (char)((ushort)DAT_ram_f804 >> 8) == '\0')) {
      DAT_ram_f808 = 0x30;
      return;
    }
    rotina_0b5f();
    return;
  case 0x14:
    *param_1 = *param_1 | 1;
    return;
  case 0x15:
    *param_1 = *param_1 | 0x10;
    return;
  case 0x16:
    *param_1 = *param_1 & 0xef;
    return;
  case 0x17:
    uVar10 = CONCAT11(pbVar16[2],(param_1[1] & 7) + 0x60 + *pbVar15);
    rotina_0a55(uVar10);
    escreve_ym2151_do_canal((char)((ushort)uVar10 >> 8));
    return;
  case 0x18:
    DAT_ram_f812 = DAT_ram_f812 & 0xf0;
    break;
  case 0x19:
    DAT_ram_f812 = DAT_ram_f812 & 0xcf;
    break;
  case 0x1a:
    bVar4 = param_1[1] & 7;
    grava_lista_de_registradores(0xe36,param_1);
    escreve_ym2151(bVar4,CONCAT11(bVar4,8));
    return;
  case 0x1c:
    return;
  case 0x1d:
    param_1[2] = *pbVar15 + param_1[2];
    return;
  case 0x1e:
    DAT_ram_f818 = *pbVar15;
    return;
  case 0x1f:
switchD_ram_087d_caseD_1f:
    cVar18 = (char)((ushort)pbVar15 >> 8);
    cVar5 = cVar18 + '\x01';
    uVar14 = SUB21(pbVar15,0);
    pbVar15 = (byte *)CONCAT11(cVar5,uVar14);
    if (cVar5 == '\0') goto loc_3258;
    cVar18 = cVar18 + '\x02';
    psVar23 = (short *)ppbVar22;
code_r0x3220:
    cVar18 = cVar18 + '\x01';
    cVar5 = cVar18;
code_r0x3221:
    if ((cVar18 != '\0') && (cVar6 = SUB21(uRam0014,0), cVar5 != -1)) {
      cVar5 = cVar5 + '\x02';
      goto code_r0x322c;
    }
    cVar5 = cVar5 + '\x01';
    do {
      pbVar15 = (byte *)CONCAT11(cVar5 + '\x02',uVar14);
      cVar6 = DAT_ram_3814;
      do {
        bVar9 = (byte)((ushort)pbVar15 >> 8);
        bVar4 = bVar9 + 1;
        uVar14 = SUB21(pbVar15,0);
        pbVar16 = (byte *)CONCAT11(bVar4,uVar14);
        puVar24 = psVar23;
        if (bVar9 < 0xff) {
          bVar8 = bVar9 + 2;
          if (0xfe < bVar4) goto loc_328a;
          pbVar16 = (byte *)CONCAT11(bVar9 + 3,uVar14);
          if (0xfe < bVar8) goto loc_328e;
          pbVar16 = (byte *)CONCAT11(bVar9 + 4,uVar14);
          if (0xfe < (byte)(bVar9 + 3)) goto loc_3292;
          puVar24 = (undefined2 *)((short)psVar23 + 2);
          psVar23 = (short *)((short)psVar23 + 2);
          bVar4 = bVar9 + 7;
          pbVar16 = (byte *)CONCAT11(bVar4,uVar14);
          if (bVar9 != 0xf9) goto code_r0x3287;
loc_329a:
          pbVar16 = (byte *)CONCAT11((char)((ushort)pbVar16 >> 8) + '\x04',(char)pbVar16);
          bVar9 = 0;
          if (DAT_ram_3aa0 == 'A') goto loc_32e5;
code_r0x32a8:
          cVar18 = (char)((ushort)pbVar16 >> 8);
          cVar5 = cVar18 + '\x01';
          uVar14 = SUB21(pbVar16,0);
          pbVar16 = (byte *)CONCAT11(cVar5,uVar14);
          bVar9 = DAT_ram_f15f + (char)UNRECOVERED_JUMPTABLE & (byte)((ushort)pbVar11 >> 8);
          uVar21 = (undefined1)((ushort)UNRECOVERED_JUMPTABLE >> 8);
          UNRECOVERED_JUMPTABLE = (code *)CONCAT11(uVar21,0x78);
          cVar6 = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
          *UNRECOVERED_JUMPTABLE = cVar6;
          bVar4 = (cVar6 == (code)0x0) << 6 | ((char)cVar6 < '\0') << 7;
          if (cVar6 == (code)0x0) goto code_r0x32ea;
          pbVar16 = (byte *)CONCAT11(cVar18 + '\x02',uVar14);
          if (cVar5 != -1) goto loc_32e5;
          UNRECOVERED_JUMPTABLE = (code *)CONCAT11(uVar21,0x14);
          cVar6 = *UNRECOVERED_JUMPTABLE;
          *UNRECOVERED_JUMPTABLE = (code)((char)cVar6 - 1U);
          if (-1 < (char)((char)cVar6 - 1U)) {
            *(undefined2 *)((short)psVar23 + -2) = 0x32c4;
            rotina_a035();
          }
          bVar4 = (byte)((ushort)pbVar11 >> 8);
          cVar6 = *UNRECOVERED_JUMPTABLE;
          *UNRECOVERED_JUMPTABLE = (code)((char)cVar6 - 1U);
          if ((code)((char)cVar6 - 1U) != (code)0x0) {
            pbVar16 = pbVar16 + -1;
            psVar23 = (short *)0x331b;
            bVar4 = *pbVar16;
            goto loc_32d3;
          }
loc_32fd:
          bVar9 = (byte)pbVar11;
          pbVar11 = (byte *)CONCAT11(bVar9,bVar9);
          sVar3 = (ushort)(bVar4 & bVar9) << 8;
          if (-1 < (char)(bVar4 & bVar9)) {
            *(undefined2 *)((short)psVar23 + -2) = 0x3302;
            bVar4 = rotina_a041();
            sVar3 = (ushort)bVar4 << 8;
          }
          while( true ) {
            cVar5 = (char)((ushort)pbVar16 >> 8);
            *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
            *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
            pbVar15 = (byte *)CONCAT11(cVar5 + '\x02',(char)pbVar16);
            if ((char)(cVar5 + '\x02') == '\0') break;
            *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
            pbVar16 = (byte *)CONCAT11(cVar5 + '\x04',(char)pbVar16);
            if ((char)(cVar5 + '\x04') != '\0') {
              bVar8 = (byte)((ushort)pbVar11 >> 8);
              bVar8 = ((byte)((ushort)sVar3 >> 8) ^ 0xf1) + cVar5 + bVar8 & bVar8;
              bVar8 = bVar8 ^ bVar8 >> 1;
              bVar8 = bVar8 ^ bVar8 >> 2;
              bVar8 = bVar8 ^ bVar8 >> 4;
              goto loc_331d;
            }
            sVar3 = *psVar23;
            psVar23 = psVar23 + 1;
          }
          uVar14 = (undefined1)((ushort)UNRECOVERED_JUMPTABLE >> 8);
        }
        else {
code_r0x3287:
          psVar23 = puVar24;
          if (bVar4 == 0) goto code_r0x32a8;
          bVar8 = (char)((ushort)pbVar16 >> 8) + 1;
          uVar14 = SUB21(pbVar16,0);
loc_328a:
          UNRECOVERED_JUMPTABLE = (code *)((short)UNRECOVERED_JUMPTABLE * 2);
          pbVar16 = (byte *)CONCAT11(bVar8 + 1,uVar14);
          if (SCARRY1(bVar8,'\x01')) {
            return;
          }
loc_328e:
          *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE + 1);
          psVar23 = puVar24 + 1;
          cVar6 = (code)((char)((ushort)*puVar24 >> 8) + (char)((ushort)pbVar16 >> 8));
loc_3292:
          pbVar11 = (byte *)CONCAT11((char)((ushort)pbVar11 >> 8) + -1,(char)pbVar11);
          bVar4 = 0;
          if (cVar6 != (code)0xff) {
            pbVar16 = (byte *)CONCAT11((char)((ushort)pbVar16 >> 8) + '\x01',(char)pbVar16);
            goto loc_329a;
          }
loc_32d3:
          *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
          bVar4 = bVar4 & (byte)((ushort)pbVar11 >> 8);
          if (-1 < (char)bVar4) {
            *(undefined2 *)((short)psVar23 + -2) = 0x32d8;
            bVar4 = rotina_a035();
          }
          bVar4 = bVar4 ^ 0x3a;
          bVar8 = bVar4 ^ bVar4 >> 1;
          bVar8 = bVar8 ^ bVar8 >> 2;
          bVar8 = bVar8 ^ bVar8 >> 4;
          bVar9 = (byte)((ushort)pbVar11 >> 8);
          pbVar11 = (byte *)CONCAT11((char)pbVar11,(char)pbVar11);
          if (bVar4 == 0) {
loc_331d:
            bVar1 = (bVar8 & 1) == 0;
            _DAT_ram_200a = UNRECOVERED_JUMPTABLE;
            _DAT_ram_240a = UNRECOVERED_JUMPTABLE;
          }
          else {
            pbVar16 = (byte *)CONCAT11((char)((ushort)pbVar16 >> 8) + '\x01',(char)pbVar16);
loc_32e5:
            if (bVar9 == 0xff) {
              cVar5 = (char)((ushort)UNRECOVERED_JUMPTABLE >> 8);
              bVar1 = SCARRY1(cVar5,'\x01');
              UNRECOVERED_JUMPTABLE = (code *)CONCAT11(cVar5 + '\x01',(char)UNRECOVERED_JUMPTABLE);
              _DAT_ram_200a = UNRECOVERED_JUMPTABLE;
              _DAT_ram_240a = UNRECOVERED_JUMPTABLE;
            }
            else {
              cVar5 = (char)((ushort)pbVar16 >> 8) + '\x01';
              pbVar16 = (byte *)CONCAT11(cVar5,(char)pbVar16);
              bVar4 = (cVar5 < '\0') << 7;
              pbVar11 = (byte *)CONCAT11((char)pbVar11,(char)pbVar11);
code_r0x32ea:
              cVar5 = (char)((ushort)pbVar11 >> 8);
              uVar14 = SUB21(pbVar11,0);
              if (-1 < (char)bVar4) {
                *(undefined2 *)((short)psVar23 + -2) = 0x32ee;
                cVar5 = rotina_a041();
              }
              pbVar11 = (byte *)CONCAT11(uVar14,uVar14);
              if (cVar5 != ':') {
                pbVar16 = pbVar16 + -2;
                bVar4 = *pbVar16;
                goto loc_32fd;
              }
              cVar5 = (char)((ushort)UNRECOVERED_JUMPTABLE >> 8);
              bVar1 = SCARRY1(cVar5,'\x01');
              UNRECOVERED_JUMPTABLE = (code *)((ushort)(byte)(cVar5 + 1) << 8);
            }
          }
          uVar14 = (undefined1)((ushort)UNRECOVERED_JUMPTABLE >> 8);
          if (bVar1) {
            *(undefined2 *)((short)psVar23 + -2) = 0x3338;
            func_0x0300();
          }
          pbVar15 = pbVar16 + 1;
        }
        UNRECOVERED_JUMPTABLE = (code *)CONCAT11(uVar14,10);
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)0xa;
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)0xa;
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)0xa;
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        *UNRECOVERED_JUMPTABLE = (code)0xa;
        *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
        cVar5 = (char)((ushort)pbVar11 >> 8);
        cVar6 = (code)(cVar5 - 1);
        if (cVar6 == (code)0x0) {
          puVar25 = (undefined1 *)0x143a;
code_r0x3424:
          sVar3 = CONCAT11((char)((ushort)pbVar15 >> 8) + '\x04',(char)pbVar15);
code_r0x3434:
          cVar5 = (char)((ushort)sVar3 >> 8);
          uVar14 = (undefined1)sVar3;
          bVar9 = cVar5 + 4;
          bVar4 = (byte)((ushort)pbVar11 >> 8);
          if ((byte)(cVar5 + 3U) < 0xff) {
            bVar8 = cVar5 + 5;
            if (0xfe < bVar9) goto loc_345b;
            bVar9 = cVar5 + 6;
            if (0xfe < bVar8) goto code_r0x3462;
            cVar18 = cVar5 + '\a';
            if (0xfe < bVar9) goto loc_3463;
            bVar9 = cVar5 + 8;
            if (cVar18 != -1) goto code_r0x3458;
loc_346b:
            bVar8 = bVar9 + 5;
            if (bVar9 != 0xfb) goto code_r0x3482;
code_r0x3496:
            bVar9 = bVar8 + 1;
            if (0xfe < bVar8) goto loc_34a3;
          }
          else {
code_r0x3458:
            bVar8 = 0;
            if (bVar9 != 0) {
              bVar8 = bVar9 + 1;
loc_345b:
              UNRECOVERED_JUMPTABLE = (code *)((short)UNRECOVERED_JUMPTABLE * 2);
              bVar9 = bVar8 + 2;
code_r0x3462:
              cVar18 = bVar9 + 1;
loc_3463:
              bVar9 = cVar18 + 2;
              goto loc_346b;
            }
code_r0x3482:
            bVar9 = bVar8 + 1;
            if (bVar8 != 0xff) {
              if (0xfe < bVar9) goto loc_349d;
              bVar9 = bVar8 + 3;
              cVar6 = DAT_ram_3814;
              if (0xfe < (byte)(bVar8 + 2)) goto loc_34a1;
              bVar8 = bVar8 + 4;
              if (0xfe < bVar9) {
                bVar4 = (byte)DAT_ram_3814 & bVar4;
                goto loc_34a3;
              }
              goto code_r0x3496;
            }
          }
          if (bVar9 != 0xff) {
loc_349d:
                    /* WARNING: Could not recover jumptable at 0x349d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (*UNRECOVERED_JUMPTABLE)();
            return;
          }
          bVar1 = true;
          cVar6 = DAT_ram_3814;
          goto code_r0x34b3;
        }
        cVar18 = (char)((ushort)pbVar15 >> 8);
        pbVar16 = (byte *)CONCAT11(cVar18 + '\x01',(char)pbVar15);
        if (cVar18 != -1) {
          *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE - 1);
          sVar3 = CONCAT11(cVar18 + '\x02',(char)pbVar15);
          if (-1 < (char)(cVar5 + -2)) {
            uRam330e = 0x33f1;
            rotina_a03d();
          }
          puVar25 = (undefined1 *)0x3310;
          bVar4 = (byte)((ushort)pbVar11 >> 8);
          if (bVar4 != 1) {
            pcVar17 = (char *)(sVar3 + -1);
            bVar4 = *pcVar17 - 1U & bVar4;
            if (-1 < (char)bVar4) {
              uRam330e = 0x3405;
              bVar4 = rotina_a03d();
            }
            *pbVar11 = bVar4 ^ 0xec;
            cVar6 = *UNRECOVERED_JUMPTABLE;
            pbVar11 = (byte *)CONCAT11((char)((ushort)pbVar11 >> 8) + -1,(char)pbVar11);
            pbVar16 = (byte *)CONCAT11(0xa1,(char)pcVar17);
            goto loc_3412;
          }
          goto code_r0x3434;
        }
loc_3412:
        bVar9 = (byte)((ushort)pbVar11 >> 8);
        bVar4 = (byte)cVar6 & bVar9;
        *pbVar16 = bVar4;
        bVar4 = bVar4 & bVar9;
        bVar9 = (byte)((ushort)pbVar16 >> 8);
        cVar5 = bVar9 + 1;
        cVar18 = (char)pbVar16;
        if (SBORROW1(bVar4,cVar18) != SBORROW1(bVar4 - cVar18,0xfe < bVar9)) {
          uRam330e = 0x341a;
          laco_principal();
        }
        puVar25 = (undefined1 *)0x3310;
        cVar19 = (char)pbVar11 + -1;
        cVar12 = (char)((ushort)pbVar11 >> 8);
        pbVar11 = (byte *)CONCAT11(cVar12,cVar19);
        cVar6 = *UNRECOVERED_JUMPTABLE;
        *UNRECOVERED_JUMPTABLE = (code)((char)cVar6 + 1);
        if (!SCARRY1((char)cVar6,'\x01')) {
          pbVar15 = (byte *)CONCAT11(cVar5 + '\x01',cVar18);
          goto code_r0x3424;
        }
        psVar23 = (short *)0x3312;
        bVar4 = (char)((ushort)uRam3310 >> 8) + cVar19;
        pbVar11 = (byte *)CONCAT11(cVar12 + -1,cVar19);
        if ((char)(cVar12 + -1) == '\0') {
code_r0x3198:
          pbVar11 = (byte *)CONCAT11((char)((ushort)pbVar11 >> 8) + -1,(char)pbVar11);
          pbVar15 = (byte *)CONCAT11(0x9b,cVar18);
          bVar4 = (char)((ushort)*psVar23 >> 8) + cVar18;
          psVar23 = (short *)0x14;
          cVar5 = '\0';
          if (bVar4 != 0) goto code_r0x31a6;
code_r0x31d4:
          if (cVar5 == -1) {
            psVar23 = (short *)((short)psVar23 + 1);
            cVar12 = '\0';
code_r0x320b:
            bVar4 = cVar12 + 1;
            *UNRECOVERED_JUMPTABLE = (code)0x28;
            ppbVar22 = (byte **)((short)psVar23 + 1);
            if (-1 < (char)bVar4) {
              *(undefined2 *)((short)psVar23 + -1) = 0x3212;
              bVar4 = func_0xa036();
              ppbVar22 = (byte **)((short)psVar23 + 1);
            }
          }
          else {
            bVar4 = (byte)((ushort)*psVar23 >> 8);
            ppbVar22 = (byte **)(psVar23 + 1);
          }
          if ((byte)((bVar4 ^ 0xf1) + (char)pbVar15) == '\0') goto code_r0x3255;
          goto switchD_ram_087d_caseD_1f;
        }
        bVar4 = bVar4 >> 1 | bVar4 * -0x80;
        pbVar11 = (byte *)CONCAT11(cVar12 + -2,cVar19);
        pbVar15 = (byte *)CONCAT11(0x14,cVar18);
        if ((char)(cVar12 + -2) != '\0') {
          psVar23 = (short *)0x3314;
          goto code_r0x3198;
        }
code_r0x31a6:
        cVar18 = (char)((ushort)pbVar15 >> 8);
        cVar5 = cVar18 + '\x01';
        uVar14 = SUB21(pbVar15,0);
        bVar1 = cVar5 == '\0';
        bVar9 = bVar1 << 6 | (cVar5 < '\0') << 7;
        if (bVar1) {
          psVar23 = (short *)((short)psVar23 + 1);
          bVar4 = bVar4 + 1;
          bVar9 = ((char)bVar4 < '\0') << 7;
          *UNRECOVERED_JUMPTABLE = (code)0x28;
code_r0x31df:
          if (-1 < (char)bVar9) {
            *(undefined2 *)((short)psVar23 + -2) = 0x31e2;
            bVar4 = func_0xa036();
          }
code_r0x31e2:
          bVar4 = (bVar4 ^ 0x31) + 1;
          UNRECOVERED_JUMPTABLE = (code *)CONCAT11((char)((ushort)UNRECOVERED_JUMPTABLE >> 8),0x3c);
code_r0x31e7:
          psVar23 = (short *)0x3328;
          if (bVar4 == 0xff) {
            psVar23 = (short *)0x3329;
            cVar18 = '\0';
            goto code_r0x3221;
          }
          cVar6 = SUB21(uRam0014,0);
code_r0x322c:
          cVar18 = cVar5 + '\x01';
          pbVar15 = (byte *)CONCAT11(cVar18,uVar14);
          bVar1 = cVar18 == '\0';
          bVar2 = true;
          if (cVar5 != -1) {
            cVar19 = cVar5 + '\x02';
            if (cVar18 == -1) goto loc_3249;
            pbVar15 = (byte *)CONCAT11(cVar5 + 3U,uVar14);
            if (cVar19 == -1) goto loc_324d;
            bVar2 = 0xfe < (byte)(cVar5 + 3U);
            pbVar15 = (byte *)CONCAT11(cVar5 + '\x04',uVar14);
code_r0x323b:
            if (bVar2) goto loc_3251;
            cVar5 = (char)((ushort)pbVar15 >> 8);
            psVar23 = (short *)((short)psVar23 + 2);
            bVar2 = 0xfe < (byte)(cVar5 + 2U);
            cVar5 = cVar5 + '\x03';
            pbVar15 = (byte *)CONCAT11(cVar5,(char)pbVar15);
            bVar1 = cVar5 == '\0';
          }
        }
        else {
          if (bVar1) goto code_r0x31df;
          if (cVar18 == -2) {
            *UNRECOVERED_JUMPTABLE = (code)0xa0;
            cVar5 = '\0';
            goto code_r0x31e2;
          }
          cVar5 = '\0';
          if (cVar18 == -3) goto code_r0x31e7;
          if (cVar18 == -4) {
            cVar18 = '\0';
            goto code_r0x3220;
          }
          if (cVar18 == -5) {
            bVar4 = bVar4 + 1;
code_r0x31f0:
            cVar19 = '\0';
            cVar12 = bVar4 + 3;
            UNRECOVERED_JUMPTABLE = (code *)((ushort)UNRECOVERED_JUMPTABLE & 0xff00);
          }
          else {
            if (cVar18 == -6) goto code_r0x31f0;
            cVar19 = cVar18 + '\a';
            cVar5 = (char)((ushort)*psVar23 >> 8) + (char)((ushort)pbVar11 >> 8);
            cVar12 = '\0';
            if (cVar5 != '\0') {
              pbVar15 = (byte *)CONCAT11(cVar18 + '\b',uVar14);
              cVar5 = cVar5 + '\x01';
              UNRECOVERED_JUMPTABLE =
                   (code *)CONCAT11((char)((ushort)UNRECOVERED_JUMPTABLE >> 8),0x3c);
              psVar23 = (short *)0x3328;
              goto code_r0x31d4;
            }
          }
          pbVar15 = (byte *)CONCAT11(cVar19 + '\x01',uVar14);
          UNRECOVERED_JUMPTABLE = (code *)CONCAT11((char)((ushort)UNRECOVERED_JUMPTABLE >> 8),0x14);
          psVar23 = (short *)0x3328;
          cVar6 = (code)(cVar12 + 2);
          bVar1 = cVar6 == (code)0x0;
          bVar2 = false;
          if (0xfe < (byte)(cVar12 + 1U)) {
            psVar23 = (short *)0x3329;
            bVar2 = true;
            if (!bVar1) {
              cVar12 = cVar12 + '\x03';
              goto code_r0x320b;
            }
            goto code_r0x323b;
          }
        }
        if (bVar2) goto loc_3259;
      } while (bVar1);
      cVar19 = (char)((ushort)pbVar15 >> 8) + '\x01';
      uVar14 = SUB21(pbVar15,0);
loc_3249:
      UNRECOVERED_JUMPTABLE = (code *)((short)UNRECOVERED_JUMPTABLE * 2);
      pbVar15 = (byte *)CONCAT11(cVar19 + '\x01',uVar14);
      if (SCARRY1(cVar19,'\x01')) {
        return;
      }
loc_324d:
      *UNRECOVERED_JUMPTABLE = (code)((char)*UNRECOVERED_JUMPTABLE + 1);
loc_3251:
      pbVar15 = (byte *)CONCAT11((char)((ushort)pbVar15 >> 8) + '\x01',(char)pbVar15);
code_r0x3255:
      UNRECOVERED_JUMPTABLE = (code *)((short)UNRECOVERED_JUMPTABLE * 2);
      pbVar15 = (byte *)CONCAT11((char)((ushort)pbVar15 >> 8) + '\x01',(char)pbVar15);
loc_3258:
      UNRECOVERED_JUMPTABLE =
           (code *)CONCAT11((char)((ushort)UNRECOVERED_JUMPTABLE >> 8),
                            (char)UNRECOVERED_JUMPTABLE + '\x01');
loc_3259:
      uVar14 = SUB21(pbVar15,0);
      psVar23 = (short *)&DAT_ram_f114;
      cVar5 = (char)((ushort)pbVar15 >> 8) + '\x03';
    } while( true );
  }
  bVar4 = param_1[1] & 7;
  grava_lista_de_registradores(0xe36,param_1);
  escreve_ym2151(bVar4,CONCAT11(bVar4,8));
  escreve_ym2151(0,0xf);
  *param_1 = 0;
  if ((((byte *)0xf9ef < param_1) && (pbVar16 = param_1 + -400, (*pbVar16 & 0x80) != 0)) &&
     (*pbVar16 = *pbVar16 & 0xfb, param_1[-0x189] != 0)) {
    pega_ponteiro_da_tabela(0x10b2);
    carrega_instrumento();
    rotina_0a97();
  }
  return;
code_r0x34b3:
  bVar9 = (byte)((ushort)pbVar11 >> 8);
  if (!bVar1) {
    if (-1 < (char)(bVar4 + 1)) {
      *(undefined2 *)(puVar25 + -2) = 0x34c7;
      cVar6 = (code)rotina_a016();
    }
    cVar6 = (code)((byte)cVar6 ^ 0x16);
  }
  bVar4 = 0;
  if (((byte)cVar6 & bVar9) == 0) {
loc_34e7:
    bVar8 = (bVar4 ^ 0x16) & bVar9;
    cVar5 = 'P';
    bVar4 = bVar9;
    if (bVar8 != 0) goto loc_34f3;
    cVar5 = 'Q';
    bVar4 = 0;
code_r0x3505:
    cVar18 = '\x14';
    if (-1 < (char)(cVar5 + '\x01')) {
      *(undefined2 *)(puVar25 + -2) = 0x350b;
      bVar4 = rotina_a016();
    }
    bVar13 = bVar4 ^ 0x16;
    bVar8 = (bVar13 == 0) << 6 | ((char)bVar13 < '\0') << 7;
    bVar7 = bVar4 ^ 0x16;
    bVar4 = bVar9;
    if (bVar13 != 0) goto code_r0x350f;
loc_3525:
    if (-1 < (char)(cVar18 + '\x01')) {
      *(undefined2 *)(puVar25 + -2) = 0x352b;
      bVar7 = rotina_a016();
    }
    if (bVar7 != 0x16) {
      cVar5 = 'P';
      bVar13 = bVar9;
      goto code_r0x3537;
    }
  }
  else {
    cVar5 = '\x14';
    *(undefined2 *)(puVar25 + -2) = 0x34d9;
    bVar4 = bVar9;
    bVar7 = rotina_a016();
    bVar8 = bVar7 ^ 0x16;
    if ((bVar7 ^ 0x16) != 0) {
      bVar9 = bVar4;
      if (-1 < (char)(bVar7 ^ 0x16)) {
        *(undefined2 *)(puVar25 + -2) = 0x34e7;
        bVar4 = rotina_a016();
      }
      goto loc_34e7;
    }
loc_34f3:
    cVar18 = '\x14';
    if (-1 < (char)(cVar5 + '\x01')) {
      *(undefined2 *)(puVar25 + -2) = 0x34f9;
      bVar8 = rotina_a016();
    }
    if (bVar8 != 0x16) {
      cVar5 = 'P';
      bVar9 = bVar4;
      goto code_r0x3505;
    }
    bVar8 = ((char)(cVar18 + '\x01') < '\0') << 7;
code_r0x350f:
    bVar13 = bVar4;
    if (-1 < (char)bVar8) {
      *(undefined2 *)(puVar25 + -2) = 0x3519;
      bVar4 = rotina_a016();
    }
    bVar7 = (bVar4 ^ 0x16) & bVar13;
    cVar18 = 'P';
    bVar9 = bVar13;
    if (bVar7 != 0) goto loc_3525;
    cVar5 = 'Q';
    bVar9 = 0;
code_r0x3537:
    if (-1 < (char)(cVar5 + '\x01')) {
      *(undefined2 *)(puVar25 + -2) = 0x353d;
      bVar9 = rotina_a016();
    }
    bVar1 = bVar9 == 0x16;
    bVar9 = bVar13;
    if (bVar1) {
loc_3557:
      *(undefined2 *)(puVar25 + -2) = 0x355a;
      func_0xec36();
      cVar6 = *UNRECOVERED_JUMPTABLE;
      *UNRECOVERED_JUMPTABLE = (code)((char)cVar6 - 1);
      if (!SBORROW1((char)cVar6,'\x01')) {
        return;
      }
      return;
    }
  }
  *(byte *)CONCAT11(0xa1,uVar14) = bVar9;
  bVar9 = bVar9 ^ bVar9 >> 1;
  bVar9 = bVar9 ^ bVar9 >> 2;
  if (((bVar9 ^ bVar9 >> 4) & 1) == 0) {
    *(undefined2 *)(puVar25 + -2) = 0x3551;
    rotina_0e00();
  }
  pbVar11 = (byte *)((ushort)(byte)*UNRECOVERED_JUMPTABLE << 8);
  cVar6 = *UNRECOVERED_JUMPTABLE;
  *UNRECOVERED_JUMPTABLE = (code)((char)cVar6 - 1);
  if (!SBORROW1((char)cVar6,'\x01')) goto loc_3557;
  puVar25 = puVar25 + 2;
  cVar6 = *UNRECOVERED_JUMPTABLE;
loc_34a1:
  bVar4 = (byte)cVar6 & (byte)((ushort)pbVar11 >> 8);
loc_34a3:
  cVar6 = (code)(bVar4 & (byte)((ushort)pbVar11 >> 8));
  bVar1 = cVar6 == (code)0x0;
  bVar4 = 0x50;
  goto code_r0x34b3;
}


//@@ $08c0

void partitura_comando_FE(undefined1 *param_1)

{
  DAT_ram_f818 = *param_1;
  return;
}


//@@ $08c5

void partitura_comando_E1(undefined1 *param_1,short param_2)

{
  *(undefined1 *)(param_2 + 2) = *param_1;
  return;
}


//@@ $08ca

void partitura_comando_FD(char *param_1,short param_2)

{
  *(char *)(param_2 + 2) = *param_1 + *(char *)(param_2 + 2);
  return;
}


//@@ $08d2

void partitura_comando_E2(void)

{
  return;
}


//@@ $08d3

void partitura_comando_E5(byte *param_1)

{
  *param_1 = *param_1 | 2;
  return;
}


//@@ $08d9

void partitura_comando_F2(byte *param_1)

{
  escreve_ym2151(0,0xf);
  *param_1 = *param_1 & 0xfd;
  return;
}


//@@ $08e5

void partitura_comando_E6(undefined1 *param_1,short param_2)

{
  *(undefined1 *)(param_2 + 0x16) = *param_1;
  *(undefined1 *)(param_2 + 8) = param_1[1];
  return;
}


//@@ $08ef

void partitura_comando_E7(undefined1 *param_1,short param_2)

{
  *(undefined1 *)(param_2 + 6) = *param_1;
  return;
}


//@@ $08f4

void partitura_comando_FC(void)

{
  return;
}


//@@ $08f5

void partitura_comando_E8(short param_1,short param_2)

{
  byte bVar1;
  undefined1 *puVar2;
  
  *(char *)(param_2 + 9) = *(char *)(param_2 + 9) + -1;
  bVar1 = *(byte *)(param_2 + 9);
  *(char *)(param_2 + 9) = *(char *)(param_2 + 9) + -1;
  puVar2 = (undefined1 *)(param_2 + (ushort)bVar1);
  *puVar2 = (char)((ushort)(param_1 + 1) >> 8);
  puVar2[-1] = (char)(param_1 + 1);
  return;
}


//@@ $0910

void partitura_comando_E9(short param_1)

{
  *(char *)(param_1 + 9) = *(char *)(param_1 + 9) + '\x01';
  *(char *)(param_1 + 9) = *(char *)(param_1 + 9) + '\x01';
  return;
}


//@@ $0923

void partitura_comando_EA(void)

{
  return;
}


//@@ $0929

void partitura_comando_EB(char *param_1,short param_2)

{
  *(char *)(param_2 + 5) = *param_1 + *(char *)(param_2 + 5);
  return;
}


//@@ $0931

char partitura_comando_EC(char *param_1,short param_2)

{
  char cVar1;
  char cVar2;
  char *pcVar3;
  
  pcVar3 = (char *)(param_2 + (ushort)(byte)(*param_1 + 0x17));
  cVar2 = *pcVar3;
  if (cVar2 == '\0') {
    cVar2 = param_1[1];
    *pcVar3 = cVar2;
  }
  cVar1 = *pcVar3;
  *pcVar3 = cVar1 + -1;
  if ((char)(cVar1 + -1) == '\0') {
    return cVar2;
  }
  return cVar2;
}


//@@ $0948

void partitura_comando_ED(byte *param_1)

{
  *param_1 = *param_1 | 0x20;
  *param_1 = *param_1 & 0xfe;
  return;
}


//@@ $0950

void partitura_comando_E0(void)

{
  return;
}


//@@ $0952

void partitura_comando_F4(byte *param_1)

{
  *param_1 = *param_1 | 1;
  return;
}


//@@ $0958

void partitura_comando_EE(byte *param_1)

{
  *param_1 = *param_1 & 0xdf;
  *param_1 = *param_1 & 0xfe;
  return;
}


//@@ $0962

void partitura_comando_EF(byte *param_1)

{
  *param_1 = *param_1 | 8;
  return;
}


//@@ $0968

void partitura_comando_F0(byte *param_1)

{
  *param_1 = *param_1 & 0xf7;
  return;
}


//@@ $096e

void partitura_comando_F5(byte *param_1)

{
  *param_1 = *param_1 | 0x10;
  return;
}


//@@ $0974

void partitura_comando_F6(byte *param_1)

{
  *param_1 = *param_1 & 0xef;
  return;
}


//@@ $097a

undefined1 partitura_comando_F8(undefined1 *param_1)

{
  byte bVar1;
  undefined1 uVar2;
  byte *pbVar3;
  
  DAT_ram_f812 = DAT_ram_f812 & 0xf0;
  bVar1 = param_1[1] & 7;
  grava_lista_de_registradores(bVar1,0xe36,param_1);
  escreve_ym2151(bVar1,8);
  bVar1 = 0;
  uVar2 = escreve_ym2151(0,0xf);
  *param_1 = 0;
  if (((undefined1 *)0xf9ef < param_1 || -(short)param_1 - 0x611U < (ushort)(bVar1 & 1)) &&
     (pbVar3 = param_1 + -400, (*pbVar3 & 0x80) != 0)) {
    *pbVar3 = *pbVar3 & 0xfb;
    uVar2 = 0;
    if (param_1[-0x189] != '\0') {
      pega_ponteiro_da_tabela(param_1[-0x189],0x10b2);
      carrega_instrumento(pbVar3[1] & 7);
      uVar2 = rotina_0a97();
    }
  }
  return uVar2;
}


//@@ $0985

undefined1 partitura_comando_F9(undefined1 *param_1)

{
  byte bVar1;
  undefined1 uVar2;
  byte *pbVar3;
  
  DAT_ram_f812 = DAT_ram_f812 & 0xcf;
  bVar1 = param_1[1] & 7;
  grava_lista_de_registradores(bVar1,0xe36,param_1);
  escreve_ym2151(bVar1,8);
  bVar1 = 0;
  uVar2 = escreve_ym2151(0,0xf);
  *param_1 = 0;
  if (((undefined1 *)0xf9ef < param_1 || -(short)param_1 - 0x611U < (ushort)(bVar1 & 1)) &&
     (pbVar3 = param_1 + -400, (*pbVar3 & 0x80) != 0)) {
    *pbVar3 = *pbVar3 & 0xfb;
    uVar2 = 0;
    if (param_1[-0x189] != '\0') {
      pega_ponteiro_da_tabela(param_1[-0x189],0x10b2);
      carrega_instrumento(pbVar3[1] & 7);
      uVar2 = rotina_0a97();
    }
  }
  return uVar2;
}


//@@ $0990

undefined1 partitura_comando_E4(undefined1 *param_1)

{
  byte bVar1;
  undefined1 uVar2;
  byte *pbVar3;
  
  DAT_ram_f812 = 0;
  bVar1 = param_1[1] & 7;
  grava_lista_de_registradores(bVar1,0xe36,param_1);
  escreve_ym2151(bVar1,8);
  bVar1 = 0;
  uVar2 = escreve_ym2151(0,0xf);
  *param_1 = 0;
  if (((undefined1 *)0xf9ef < param_1 || -(short)param_1 - 0x611U < (ushort)(bVar1 & 1)) &&
     (pbVar3 = param_1 + -400, (*pbVar3 & 0x80) != 0)) {
    *pbVar3 = *pbVar3 & 0xfb;
    uVar2 = 0;
    if (param_1[-0x189] != '\0') {
      pega_ponteiro_da_tabela(param_1[-0x189],0x10b2);
      carrega_instrumento(pbVar3[1] & 7);
      uVar2 = rotina_0a97();
    }
  }
  return uVar2;
}


//@@ $09f0

void partitura_comando_FA(short param_1)

{
  byte bVar1;
  
  bVar1 = *(byte *)(param_1 + 1) & 7;
  grava_lista_de_registradores(bVar1,0xe36,param_1);
  escreve_ym2151(bVar1,8);
  return;
}


//@@ $0a0d

void partitura_comando_F1(char *param_1,short param_2)

{
  char cVar1;
  
  cVar1 = *param_1;
  *(char *)(param_2 + 7) = cVar1;
  if (cVar1 == '\0') {
    return;
  }
  pega_ponteiro_da_tabela(cVar1,0x10b2);
  carrega_instrumento(*(byte *)(param_2 + 1) & 7);
  *(undefined1 *)(param_2 + 0x1b) = 0;
  rotina_0afb();
  return;
}


//@@ $0a2a

void partitura_comando_F3(void)

{
  byte bVar1;
  
  bVar1 = DAT_ram_f808;
  if (DAT_ram_f808 == 0) {
    bVar1 = (byte)DAT_ram_f804 | (byte)((ushort)DAT_ram_f804 >> 8);
    if (bVar1 == 0) {
      DAT_ram_f808 = 0x30;
      return;
    }
  }
  rotina_0b5f(bVar1);
  return;
}


//@@ $0a40

void partitura_comando_F7(char *param_1,short param_2)

{
  char cVar1;
  
  cVar1 = param_1[1];
  rotina_0a55(cVar1,(*(byte *)(param_2 + 1) & 7) + 0x60 + *param_1);
  escreve_ym2151_do_canal(cVar1);
  return;
}


//@@ $0c3c

byte divide_b(undefined2 param_1,ushort param_2)

{
  ushort uVar1;
  ushort uVar2;
  byte bVar3;
  byte bVar4;
  bool bVar5;
  byte bVar6;
  byte bVar7;
  char cVar8;
  ushort uVar9;
  byte bVar11;
  ushort uVar10;
  
  if ((char)param_2 == '\0' && (char)(param_2 >> 8) == '\0') {
    return 0;
  }
  bVar6 = (byte)((ushort)param_1 >> 8);
  uVar9 = 0;
  cVar8 = '\x10';
  bVar5 = false;
  bVar4 = (byte)param_1;
  do {
    bVar7 = bVar4;
    bVar4 = bVar7 << 1 | bVar5;
    bVar3 = bVar6 >> 7;
    bVar6 = bVar6 << 1 | bVar7 >> 7;
    bVar11 = (byte)(uVar9 >> 8);
    uVar10 = CONCAT11(bVar11 << 1 | (byte)uVar9 >> 7,(byte)uVar9 << 1 | bVar3);
    uVar1 = (ushort)(bVar11 >> 7);
    uVar2 = uVar10 - param_2;
    bVar5 = param_2 <= uVar10 && uVar1 <= uVar2;
    uVar9 = uVar2 - uVar1;
    if (param_2 > uVar10 || uVar1 > uVar2) {
      uVar9 = uVar10;
    }
    cVar8 = cVar8 + -1;
  } while (cVar8 != '\0');
  return bVar6 << 1 | (bVar7 & 0x7f) >> 6;
}


//@@ $0c68

void divide_a(ushort param_1,short param_2)

{
  bool bVar1;
  char cVar2;
  short sVar3;
  ushort uVar4;
  
  uVar4 = 0;
  cVar2 = '\x10';
  do {
    bVar1 = CARRY2(uVar4,uVar4);
    uVar4 = uVar4 * 2;
    sVar3 = CONCAT11((char)((ushort)param_2 >> 8) << 1 | (byte)param_2 >> 7,
                     (byte)param_2 << 1 | bVar1);
    if ((param_2 < 0) && (bVar1 = CARRY2(uVar4,param_1), uVar4 = uVar4 + param_1, bVar1)) {
      sVar3 = sVar3 + 1;
    }
    cVar2 = cVar2 + -1;
    param_2 = sVar3;
  } while (cVar2 != '\0');
  return;
}


//@@ $0c7d

void multiplica(byte param_1)

{
  for (; param_1 != 0; param_1 = param_1 >> 1) {
  }
  return;
}


//@@ $0cc3

void escreve_ym2151_do_canal(undefined1 param_1,byte *param_2)

{
  undefined2 in_AF;
  
  if ((*param_2 & 4) == 0) {
    do {
    } while ((DAT_io_0001 & 0x80) != 0);
    uIo0000 = param_1;
    DAT_io_0001 = (char)((ushort)in_AF >> 8);
    return;
  }
  return;
}


//@@ $0cc8

void escreve_ym2151(undefined1 param_1)

{
  undefined2 in_AF;
  
  do {
  } while ((DAT_io_0001 & 0x80) != 0);
  uIo0000 = param_1;
  DAT_io_0001 = (char)((ushort)in_AF >> 8);
  return;
}


//@@ $0cd7

void carrega_instrumento(undefined2 param_1,undefined1 *param_2)

{
  char cVar1;
  char cVar2;
  
  cVar2 = (char)((ushort)param_1 >> 8);
  for (DAT_ram_f850 = '\x19'; DAT_ram_f850 != '\0'; DAT_ram_f850 = DAT_ram_f850 + -1) {
    if (DAT_ram_f850 == '\x19') {
      rotina_0cfa();
    }
    rotina_0d08();
    cVar1 = rotina_0d3e();
    escreve_ym2151_do_canal(*param_2,cVar1 + cVar2);
    param_2 = param_2 + 1;
  }
  return;
}


//@@ $0d65

void grava_lista_de_registradores(undefined2 param_1,byte *param_2)

{
  byte bVar1;
  char cVar2;
  
  cVar2 = (char)((ushort)param_1 >> 8);
  for (; bVar1 = *param_2, bVar1 != 2; param_2 = param_2 + 1) {
    if (0x1f < bVar1) {
      bVar1 = bVar1 + cVar2;
    }
    param_2 = param_2 + 1;
    escreve_ym2151_do_canal(*param_2,bVar1);
  }
  return;
}


//@@ $0e4c

void inicia_amostra_upd7759(void)

{
  char cVar1;
  undefined1 *puVar2;
  short sVar3;
  ushort uVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  
  cVar1 = DAT_ram_f808;
  if (DAT_ram_f808 == '\0') {
    return;
  }
  puVar5 = &DAT_ram_f808;
  sVar3 = 7;
  puVar2 = &DAT_ram_f809;
  do {
    puVar6 = puVar2;
    *puVar5 = *puVar6;
    puVar5 = puVar5 + 1;
    sVar3 = sVar3 + -1;
    puVar2 = puVar6 + 1;
  } while (sVar3 != 0);
  *puVar6 = 0;
  if (0x14 < (byte)(cVar1 - 0x40U)) {
    return;
  }
  uVar4 = (ushort)(byte)(cVar1 + 0xbf);
  DAT_ram_f838 = *(byte *)(uVar4 + 0xeb4);
  DAT_ram_f804 = *(undefined2 *)(uVar4 * 2 + 0xec8);
  DAT_io_0040 = DAT_ram_f838 | 0xc0;
  bIo0080 = DAT_io_0040;
  return;
}


