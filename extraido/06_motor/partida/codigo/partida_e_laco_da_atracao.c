/*
 * Golden Axe (Sega System 16B) - Partida da maquina e laco da sequencia de atracao
 * Pseudo-C do Ghidra 12.1.3, ROM $00400 a $0070F. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $00400  Ponto de entrada depois do reset. */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void thunk_FUN_0000040e(void)

{
  int iVar1;
  byte bVar2;
  short sVar3;
  undefined4 *puVar4;
  
  DAT_00c43007 = 0x80;
  DAT_00c40001 = 0x80;
  sVar3 = 0xeff;
  puVar4 = &objetos;
  do {
    *puVar4 = 0;
    sVar3 = sVar3 + -1;
    puVar4 = puVar4 + 1;
  } while (sVar3 != -1);
  ram_FEFC = 0x486;
  sub_06AC0();
  ram_FEFC = 0x48c;
  sub_04D76();
  controle_de_video = 0x80;
  ram_EC94 = 0xff;
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  ram_EC1A = DAT_00c42003;
  ram_FEFC = 0x4b4;
  ram_EC08 = sub_01F0A();
  ram_FEFC = 0x4c0;
  ram_EC0C = sub_01F0A();
  ram_EC1B = DAT_00c42001;
  bVar2 = DAT_00c41001;
  if ((bVar2 & 0x30) != 0) {
    ram_EC1B = ram_EC1B | 0xc0;
  }
  bVar2 = ~ram_EC1B;
  DAT_00c43035 = 0x1f;
  DAT_00c43035 = 0x13;
  DAT_00c43035 = bVar2 >> 4;
  DAT_00c43035 = bVar2 & 0xf;
  ram_EC98 = 1;
  if ((bVar2 & 1) != 0) {
    ram_EC98 = 2;
  }
  ram_EC19 = (&DAT_00002c48)[(short)((bVar2 & 0xc) >> 2)];
  ram_EC9E = (&DAT_00002c4c)[(short)((bVar2 & 0x30) >> 4)];
  ram_ECE0 = 0;
  ram_ECE6 = 0;
  ram_ECF8 = 0xfff9;
  ram_ECFA = 0;
  ram_ECEC = &DAT_00110e80;
  ram_ECF0 = &DAT_00110e82;
  ram_FEFC = 0x56a;
  sub_03F48();
  ram_FEFC = 0x570;
  sub_039E4();
  ram_FEFC = 0x576;
  sub_03A0A();
  ram_E008 = 0x1100b4;
  ram_E088 = 0x1100ec;
  ram_ECC4 = 0x200000;
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  DAT_00c43035 = 0x1f;
  ram_FEFC = 0x5ae;
  sub_03962();
  ram_FEFC = 0x5b4;
  sub_0399E();
  ram_FEFC = 0x5ba;
  sub_039B2();
  ram_FEFC = 0x5c0;
  sub_03C64();
  ram_FEFC = 0x5c6;
  sub_03F48();
  if ((DAT_0000d341 & '\x01' << (ram0x0000d33a & 7)) == 0) {
    ram_EC31 = '\0';
    DAT_00c43035 = 0x1f;
    ram_EC26 = 1;
    banco_de_tiles = 1;
    controle_de_video = controle_de_video & 0xdf;
    ram_FEFC = 0x67a;
    espera_quadro();
    ram_EC3C = 0;
    ram_EC3E = 0xec40;
    ram_FEFC = 0x68a;
    sub_03962();
    ram_FEFC = 0x690;
    sub_0399E();
    ram_FEFC = 0x696;
    sub_039B2();
    ram_FEFC = 0x69c;
    sub_03C64();
    ram_FEFC = 0x6a2;
    sub_03F48();
    ram_FEFC = 0x6a6;
    sub_01C4C();
    ram_FEFC = 0x6ac;
    sub_039E4();
    ram_FEFC = 0x6b2;
    sub_03A0A();
    ram_EC22 = 0x947;
    ram_EC24 = 0xa51;
    ram_EC31 = ram_EC31 + 4;
    while( true ) {
      iVar1 = *(int *)((int)&PTR_DAT_00002aaa + (int)(short)(ram0x0000d33a * 4));
      if (-1 < *(short *)(iVar1 + (short)(ushort)ram_EC31)) break;
      ram_EC31 = 0;
    }
                    /* WARNING: Could not recover jumptable at 0x000006f2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)(iVar1 + (short)(ushort)ram_EC31))();
    return;
  }
  ram_FEFC = 0x5de;
  sub_00608();
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0x5ec;
  espera_quadro();
  ram_FEFC = 0x5f6;
  espera_quadro();
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x604;
  espera_quadro();
  laco_da_atracao();
  return;
}

/* $00404 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulonglong thunk_FUN_00002f60(void)

{
  int iVar1;
  byte bVar2;
  byte bVar3;
  undefined3 uVar4;
  undefined4 in_D0;
  uint uVar5;
  short sVar6;
  undefined4 in_D1;
  undefined4 uVar7;
  byte bVar8;
  byte *pbVar9;
  undefined4 *puVar10;
  ulonglong uVar11;
  undefined8 uVar12;
  
  if (ram_EC1E == '\0') {
    if (quadro_pronto == '\0') {
      quadro_pronto = 1;
      puVar10 = (undefined4 *)((uint)ram_ECC4 << 0x10);
      DAT_001f2001 = 0;
      DAT_001f2003 = banco_de_tiles;
      _DAT_00110e98 = ram_ECE2 & 0x1ff;
      _DAT_00110e90 = ram_ECE8 & 0x1ff;
      _DAT_00110e9a = ram_ECE4 & 0x1ff;
      _DAT_00110e92 = ram_ECEA & 0x1ff;
      *ram_ECEC = ram_ECF4;
      *ram_ECF0 = ram_ECF6;
      sub_0306A();
      sub_0306A();
      sub_0306A();
      for (pbVar9 = (byte *)&ram_E608; -1 < (char)*pbVar9; pbVar9 = pbVar9 + 6) {
        iVar1 = (int)(short)((ushort)*pbVar9 << 4);
        *puVar10 = *(undefined4 *)(iVar1 + -0xc00);
        puVar10[1] = *(undefined4 *)(iVar1 + -0xbfc);
        puVar10[2] = *(undefined4 *)(iVar1 + -0xbf8);
        puVar10 = puVar10 + 4;
      }
      sub_0306A();
      sub_0306A();
      sub_0306A();
      sub_0306A();
      uVar11 = FUN_00003084();
      return uVar11;
    }
    ram_ED4C = ram_ED4C + 1;
    sub_03338();
    sub_03314();
    uVar12 = anima_paleta();
    uVar5 = (uint)((ulonglong)uVar12 >> 0x20);
    uVar7 = (undefined4)uVar12;
    ram_FF80 = ram_FF80 + 1;
    if ((ram_EC26 & 1) == 0) {
      ram_E014 = ram_E014 + 1;
      if (0x3b < ram_E014) {
        ram_E014 = 0;
        ram_E010 = ram_E010 + 1;
      }
      uVar5 = uVar5 & 0xffffff00;
      ram_E094 = ram_E094 + 1;
      if (0x3b < ram_E094) {
        ram_E094 = 0;
        ram_E090 = ram_E090 + 1;
      }
    }
    uVar4 = (undefined3)(uVar5 >> 8);
    if (ram_EC02 == '\0') {
      bVar3 = ~ram_EC96;
      if ((bVar3 & 4) != 0) {
        do {
        } while ((ram_EC96 & 4) == 0);
        sVar6 = 0x7f;
        do {
          sVar6 = sVar6 + -1;
        } while (sVar6 != -1);
        ram_ECFC = 0;
        ram_EC1E = 0xff;
        return (ulonglong)CONCAT24(0xffff,uVar7);
      }
      if ((bVar3 & 0x80) != 0) {
        do {
        } while ((ram_EC96 & 0x80) == 0);
        return CONCAT44(CONCAT31(uVar4,bVar3),uVar7);
      }
      if (((bVar3 & 0x30) != 0) && ((ram_EC26 & 1) != 0)) {
        bVar8 = 0;
        if ((ram_EC1A != '\0') && (bVar8 = 1, (ram_EC1B & 1) == 0)) {
          bVar8 = 2;
        }
        bVar2 = ram_EC00 - bVar8;
        if (bVar8 <= ram_EC00) {
          ram_EC00 = bVar2;
          if ((bVar3 & 0x10) == 0) {
            if ((bVar3 & 0x20) == 0) goto LAB_0000316e;
            DAT_00c43035 = 3;
            ram_EC28 = 0;
            frascos_p1 = 0;
            ram_E01A = 0;
            ram_EC29 = 1;
            frascos_p2 = ram_EC19;
            ram_E09A = 1;
          }
          else {
            DAT_00c43035 = 1;
            ram_EC28 = 1;
            frascos_p1 = ram_EC19;
            ram_E01A = 1;
            ram_EC29 = 0;
            frascos_p2 = 0;
            ram_E09A = 0;
          }
          ram_EC26 = 0;
          ram_EC09 = 0;
          ram_EC0A = 0;
          ram_EC0D = 0;
          ram_EC0E = 0;
          return (ulonglong)CONCAT31((int3)((ulonglong)uVar12 >> 8),bVar2);
        }
      }
    }
    else if ((ram_EC26 & 0x40) == 0) {
      ram_EC99 = 0xf0;
      ram_EC02 = '\0';
      if ((ram_EC26 & 1) != 0) {
        return CONCAT44(CONCAT31(uVar4,ram_EC96),uVar7);
      }
    }
  }
LAB_0000316e:
  return CONCAT44(in_D0,in_D1);
}

/* $00408 */
void thunk_FUN_0000040c(void)

{
  return;
}

/* $00608 */
void sub_00608(void)

{
  byte bVar1;
  undefined1 uVar2;
  short in_D0w;
  byte *pbVar3;
  short *psVar5;
  short *psVar6;
  byte *pbVar4;
  
  psVar5 = &DAT_00110030;
  pbVar4 = &DAT_00002e18;
  psVar6 = psVar5;
  while( true ) {
    while( true ) {
      pbVar3 = pbVar4 + 1;
      bVar1 = *pbVar4;
      uVar2 = (undefined1)((ushort)in_D0w >> 8);
      in_D0w = CONCAT11(uVar2,bVar1);
      if ((char)bVar1 < '\0') break;
      *psVar5 = in_D0w;
      psVar5 = psVar5 + 1;
      pbVar4 = pbVar3;
    }
    if (bVar1 == 0xf1) break;
    if (bVar1 == 0xf3) {
      psVar5 = (short *)((int)(short)((ushort)*pbVar3 * 2) + (int)psVar5);
      pbVar4 = pbVar4 + 2;
    }
    else if (bVar1 == 0xf2) {
      psVar5 = psVar6 + 0x40;
      pbVar4 = pbVar3;
      psVar6 = psVar5;
    }
    else {
      if (bVar1 != 0xf4) {
        return;
      }
      in_D0w = CONCAT11(uVar2,*pbVar3) << 8;
      pbVar4 = pbVar4 + 2;
    }
  }
  return;
}

/* $0064C  Percorre a tabela $2AAA e chama a proxima tela da atracao. */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void laco_da_atracao(void)

{
  int iVar1;
  
  ram_EC31 = '\0';
  DAT_00c43035 = 0x1f;
  ram_EC26 = 1;
  banco_de_tiles = 1;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x67a;
  espera_quadro();
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  ram_FEFC = 0x68a;
  sub_03962();
  ram_FEFC = 0x690;
  sub_0399E();
  ram_FEFC = 0x696;
  sub_039B2();
  ram_FEFC = 0x69c;
  sub_03C64();
  ram_FEFC = 0x6a2;
  sub_03F48();
  ram_FEFC = 0x6a6;
  sub_01C4C();
  ram_FEFC = 0x6ac;
  sub_039E4();
  ram_FEFC = 0x6b2;
  sub_03A0A();
  ram_EC22 = 0x947;
  ram_EC24 = 0xa51;
  ram_EC31 = ram_EC31 + 4;
  while( true ) {
    iVar1 = *(int *)((int)&PTR_DAT_00002aaa + (int)(short)(ram0x0000d33a * 4));
    if (-1 < *(short *)(iVar1 + (short)(ushort)ram_EC31)) break;
    ram_EC31 = 0;
  }
                    /* WARNING: Could not recover jumptable at 0x000006f2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(iVar1 + (short)(ushort)ram_EC31))();
  return;
}

/* $00650 */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_00650(void)

{
  int iVar1;
  
  DAT_00c43035 = 0x1f;
  ram_EC26 = 1;
  banco_de_tiles = 1;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x67a;
  espera_quadro();
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  ram_FEFC = 0x68a;
  sub_03962();
  ram_FEFC = 0x690;
  sub_0399E();
  ram_FEFC = 0x696;
  sub_039B2();
  ram_FEFC = 0x69c;
  sub_03C64();
  ram_FEFC = 0x6a2;
  sub_03F48();
  ram_FEFC = 0x6a6;
  sub_01C4C();
  ram_FEFC = 0x6ac;
  sub_039E4();
  ram_FEFC = 0x6b2;
  sub_03A0A();
  ram_EC22 = 0x947;
  ram_EC24 = 0xa51;
  ram_EC31 = ram_EC31 + 4;
  while( true ) {
    iVar1 = *(int *)((int)&PTR_DAT_00002aaa + (int)(short)(ram0x0000d33a * 4));
    if (-1 < *(short *)(iVar1 + (short)(ushort)ram_EC31)) break;
    ram_EC31 = 0;
  }
                    /* WARNING: Could not recover jumptable at 0x000006f2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(iVar1 + (short)(ushort)ram_EC31))();
  return;
}

/* $006F4 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_006F4(void)

{
  code *UNRECOVERED_JUMPTABLE;
  
  sub_01CCC();
  if ((ram_E01E == '\a') && (ram_E09E == '\a')) {
    contador_de_quadros = 0;
    ram_EC2C = 0;
    ram_EC2D = 0;
    ram_EC24 = 0xc51;
    sub_00868();
    _DAT_00140000 = 0x5f6c;
    controle_de_video = controle_de_video | 0x20;
    espera_quadro();
    do {
      contador_de_quadros = contador_de_quadros + 1;
      ram_EC2D = ram_EC2D + 1;
      if (0x1d < ram_EC2D) {
        ram_EC2C = ram_EC2C + 1;
        ram_EC2D = 0;
      }
      ram_C028 = &DAT_00002c50 + (short)(((ushort)ram_EC2C % 0xb) * 8);
      sub_03F04();
      sub_01E7C();
      laco_dos_objetos();
      espera_quadro();
    } while (contador_de_quadros < 0x2b2);
    sub_00650();
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x0000070e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*UNRECOVERED_JUMPTABLE)();
  return;
}
