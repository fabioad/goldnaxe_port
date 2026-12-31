/*
 * Golden Axe (Sega System 16B) - Biografias: imagem e revelacao do texto por coluna
 * Pseudo-C do Ghidra 12.1.3, ROM $36306 a $3652D. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $36306 */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Removing unreachable block (ram,0x00036378) */
/* WARNING: Removing unreachable block (ram,0x00036384) */
/* WARNING: Removing unreachable block (ram,0x0003638c) */
/* WARNING: Removing unreachable block (ram,0x000363d2) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_biografia_1(void)

{
  undefined4 uVar1;
  undefined4 extraout_D1;
  undefined4 extraout_D1_00;
  short sVar2;
  short sVar3;
  uint uVar4;
  short sVar5;
  short sVar6;
  undefined2 *puVar7;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  short *psVar8;
  uint *puVar9;
  
  psVar8 = (short *)&DAT_000364ee;
  sVar2 = 2;
  sVar3 = 3;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x36354;
  espera_quadro();
  ram_EC22 = 0x9c7;
  ram_EC24 = 0xc51;
  _DAT_00140000 = 0xeee;
  _DAT_00140064 = 0xeee;
  banco_de_tiles = 1;
  ram_ECF4 = 0x1111;
  ram_ECF6 = 0;
  ram_ECE2 = 0xc0;
  ram_ECE4 = 0xc0;
  ram_ECE8 = 0;
  ram_ECEA = 0;
  do {
    ram_FEFC = 0x363be;
    copia_bloco();
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  do {
    ram_FEFC = 0x363ca;
    sub_364AA();
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0x363fe;
  espera_quadro();
  sVar2 = 2;
  contador_de_quadros = 0;
  do {
    uVar1 = 0;
    puVar9 = (uint *)(psVar8 + 1);
    puVar7 = (undefined2 *)(&DAT_00101000 + *psVar8);
    sVar3 = *(short *)puVar9;
    psVar8 = psVar8 + 3;
    uVar4 = *puVar9;
    do {
      while ((contador_de_quadros & 3) != 0) {
        ram_FEFC = 0x3641c;
        sub_36462();
        uVar1 = extraout_D1;
        puVar7 = extraout_A0;
      }
      uVar4 = uVar4 << 0x10 | uVar4 >> 0x10;
      do {
        *puVar7 = (short)uVar1;
        puVar7 = puVar7 + 0x40;
        sVar6 = (short)(uVar4 >> 0x10);
        sVar5 = (short)uVar4 + -1;
        uVar4 = CONCAT22(sVar6,sVar5);
      } while (sVar5 != -1);
      ram_FEFC = 0x36436;
      sub_36462();
      sVar6 = sVar6 + -1;
      uVar4 = CONCAT22(sVar3,sVar6);
      uVar1 = extraout_D1_00;
      puVar7 = extraout_A0_00;
    } while (sVar6 != -1);
    sVar3 = 0x3b;
    do {
      ram_FEFC = 0x36440;
      sub_36462();
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  contador_de_quadros = 0;
  do {
    ram_FEFC = 0x3644e;
    sub_36462();
  } while (contador_de_quadros < 300);
  ram_FEFC = 0x3645c;
  transicao_fecha();
  sub_00650();
  return;
}

/* $36314 */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Removing unreachable block (ram,0x00036378) */
/* WARNING: Removing unreachable block (ram,0x00036384) */
/* WARNING: Removing unreachable block (ram,0x0003638c) */
/* WARNING: Removing unreachable block (ram,0x000363d2) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_biografia_2(void)

{
  undefined4 uVar1;
  undefined4 extraout_D1;
  undefined4 extraout_D1_00;
  short sVar2;
  short sVar3;
  uint uVar4;
  short sVar5;
  short sVar6;
  undefined2 *puVar7;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  short *psVar8;
  uint *puVar9;
  
  psVar8 = (short *)&DAT_00036500;
  sVar2 = 2;
  sVar3 = 3;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x36354;
  espera_quadro();
  ram_EC22 = 0x9c7;
  ram_EC24 = 0xc51;
  _DAT_00140000 = 0xeee;
  _DAT_00140064 = 0xeee;
  banco_de_tiles = 1;
  ram_ECF4 = 0x1111;
  ram_ECF6 = 0;
  ram_ECE2 = 0xc0;
  ram_ECE4 = 0xc0;
  ram_ECE8 = 0;
  ram_ECEA = 0;
  do {
    ram_FEFC = 0x363be;
    copia_bloco();
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  do {
    ram_FEFC = 0x363ca;
    sub_364AA();
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0x363fe;
  espera_quadro();
  sVar2 = 2;
  contador_de_quadros = 0;
  do {
    uVar1 = 0;
    puVar9 = (uint *)(psVar8 + 1);
    puVar7 = (undefined2 *)(&DAT_00101000 + *psVar8);
    sVar3 = *(short *)puVar9;
    psVar8 = psVar8 + 3;
    uVar4 = *puVar9;
    do {
      while ((contador_de_quadros & 3) != 0) {
        ram_FEFC = 0x3641c;
        sub_36462();
        uVar1 = extraout_D1;
        puVar7 = extraout_A0;
      }
      uVar4 = uVar4 << 0x10 | uVar4 >> 0x10;
      do {
        *puVar7 = (short)uVar1;
        puVar7 = puVar7 + 0x40;
        sVar6 = (short)(uVar4 >> 0x10);
        sVar5 = (short)uVar4 + -1;
        uVar4 = CONCAT22(sVar6,sVar5);
      } while (sVar5 != -1);
      ram_FEFC = 0x36436;
      sub_36462();
      sVar6 = sVar6 + -1;
      uVar4 = CONCAT22(sVar3,sVar6);
      uVar1 = extraout_D1_00;
      puVar7 = extraout_A0_00;
    } while (sVar6 != -1);
    sVar3 = 0x3b;
    do {
      ram_FEFC = 0x36440;
      sub_36462();
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  contador_de_quadros = 0;
  do {
    ram_FEFC = 0x3644e;
    sub_36462();
  } while (contador_de_quadros < 300);
  ram_FEFC = 0x3645c;
  transicao_fecha();
  sub_00650();
  return;
}

/* $36322 */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Removing unreachable block (ram,0x00036378) */
/* WARNING: Removing unreachable block (ram,0x00036384) */
/* WARNING: Removing unreachable block (ram,0x0003638c) */
/* WARNING: Removing unreachable block (ram,0x000363d2) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_biografia_3(void)

{
  undefined4 uVar1;
  undefined4 extraout_D1;
  undefined4 extraout_D1_00;
  short sVar2;
  short sVar3;
  uint uVar4;
  short sVar5;
  short sVar6;
  undefined2 *puVar7;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  short *psVar8;
  uint *puVar9;
  
  psVar8 = (short *)&DAT_00036512;
  sVar2 = 2;
  sVar3 = 3;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x36354;
  espera_quadro();
  ram_EC22 = 0x9c7;
  ram_EC24 = 0xc51;
  _DAT_00140000 = 0xeee;
  _DAT_00140064 = 0xeee;
  banco_de_tiles = 1;
  ram_ECF4 = 0x1111;
  ram_ECF6 = 0;
  ram_ECE2 = 0xc0;
  ram_ECE4 = 0xc0;
  ram_ECE8 = 0;
  ram_ECEA = 0;
  do {
    ram_FEFC = 0x363be;
    copia_bloco();
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  do {
    ram_FEFC = 0x363ca;
    sub_364AA();
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0x363fe;
  espera_quadro();
  sVar2 = 2;
  contador_de_quadros = 0;
  do {
    uVar1 = 0;
    puVar9 = (uint *)(psVar8 + 1);
    puVar7 = (undefined2 *)(&DAT_00101000 + *psVar8);
    sVar3 = *(short *)puVar9;
    psVar8 = psVar8 + 3;
    uVar4 = *puVar9;
    do {
      while ((contador_de_quadros & 3) != 0) {
        ram_FEFC = 0x3641c;
        sub_36462();
        uVar1 = extraout_D1;
        puVar7 = extraout_A0;
      }
      uVar4 = uVar4 << 0x10 | uVar4 >> 0x10;
      do {
        *puVar7 = (short)uVar1;
        puVar7 = puVar7 + 0x40;
        sVar6 = (short)(uVar4 >> 0x10);
        sVar5 = (short)uVar4 + -1;
        uVar4 = CONCAT22(sVar6,sVar5);
      } while (sVar5 != -1);
      ram_FEFC = 0x36436;
      sub_36462();
      sVar6 = sVar6 + -1;
      uVar4 = CONCAT22(sVar3,sVar6);
      uVar1 = extraout_D1_00;
      puVar7 = extraout_A0_00;
    } while (sVar6 != -1);
    sVar3 = 0x3b;
    do {
      ram_FEFC = 0x36440;
      sub_36462();
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  contador_de_quadros = 0;
  do {
    ram_FEFC = 0x3644e;
    sub_36462();
  } while (contador_de_quadros < 300);
  ram_FEFC = 0x3645c;
  transicao_fecha();
  sub_00650();
  return;
}

/* $36330 */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Removing unreachable block (ram,0x000363f0) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_biografia_4(void)

{
  short sVar2;
  undefined4 uVar1;
  undefined4 extraout_D1;
  undefined4 extraout_D1_00;
  short sVar3;
  short sVar4;
  uint uVar5;
  short sVar6;
  undefined2 *extraout_A0;
  undefined2 *extraout_A0_00;
  short *psVar7;
  uint *puVar8;
  undefined2 *puVar9;
  
  psVar7 = &DAT_00036524;
  sVar3 = 0;
  sVar4 = 3;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0x36354;
  espera_quadro();
  ram_EC22 = 0x9c7;
  ram_EC24 = 0xc51;
  _DAT_00140000 = 0xeee;
  _DAT_00140064 = 0xeee;
  puVar9 = &DAT_001405e2;
  sVar2 = 0xb;
  do {
    *puVar9 = 0x100f;
    puVar9 = puVar9 + 8;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  banco_de_tiles = 1;
  ram_ECF4 = 0x1111;
  ram_ECF6 = 0;
  ram_ECE2 = 0xc0;
  ram_ECE4 = 0xc0;
  ram_ECE8 = 0;
  ram_ECEA = 0;
  do {
    ram_FEFC = 0x363be;
    copia_bloco();
    sVar4 = sVar4 + -1;
  } while (sVar4 != -1);
  do {
    ram_FEFC = 0x363ca;
    sub_364AA();
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  ram_FEFC = 0x363d8;
  transicao_preenche();
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0x363e6;
  espera_quadro();
  ram_FEFC = 0x363ec;
  transicao_abre();
  sVar2 = 0;
  contador_de_quadros = 0;
  do {
    uVar1 = 0;
    puVar8 = (uint *)(psVar7 + 1);
    puVar9 = (undefined2 *)(&DAT_00101000 + *psVar7);
    sVar3 = *(short *)puVar8;
    psVar7 = psVar7 + 3;
    uVar5 = *puVar8;
    do {
      while ((contador_de_quadros & 3) != 0) {
        ram_FEFC = 0x3641c;
        sub_36462();
        uVar1 = extraout_D1;
        puVar9 = extraout_A0;
      }
      uVar5 = uVar5 << 0x10 | uVar5 >> 0x10;
      do {
        *puVar9 = (short)uVar1;
        puVar9 = puVar9 + 0x40;
        sVar4 = (short)(uVar5 >> 0x10);
        sVar6 = (short)uVar5 + -1;
        uVar5 = CONCAT22(sVar4,sVar6);
      } while (sVar6 != -1);
      ram_FEFC = 0x36436;
      sub_36462();
      sVar4 = sVar4 + -1;
      uVar5 = CONCAT22(sVar3,sVar4);
      uVar1 = extraout_D1_00;
      puVar9 = extraout_A0_00;
    } while (sVar4 != -1);
    sVar3 = 0x3b;
    do {
      ram_FEFC = 0x36440;
      sub_36462();
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  contador_de_quadros = 0;
  do {
    ram_FEFC = 0x3644e;
    sub_36462();
  } while (contador_de_quadros < 300);
  ram_FEFC = 0x3645c;
  transicao_fecha();
  sub_00650();
  return;
}

/* $36462 */
void sub_36462(void)

{
  sub_03F04();
  sub_01E7C();
  espera_quadro();
  contador_de_quadros = contador_de_quadros + 1;
  return;
}

/* $36484  Copia um bloco estatico de tiles. */
void copia_bloco(void)

{
  uint uVar1;
  uint uVar2;
  short sVar3;
  short sVar4;
  short *in_A0;
  short *psVar5;
  short *psVar6;
  short *psVar7;
  short *psVar8;
  
  psVar7 = (short *)(*in_A0 + 0x100000);
  psVar5 = in_A0 + 3;
  uVar1 = *(uint *)(in_A0 + 1);
  uVar2 = uVar1 << 0x10 | uVar1 >> 0x10;
  do {
    uVar2 = uVar2 << 0x10 | uVar2 >> 0x10;
    psVar6 = psVar5;
    psVar8 = psVar7;
    do {
      psVar5 = psVar6 + 1;
      *psVar8 = *psVar6;
      sVar4 = (short)(uVar2 >> 0x10);
      sVar3 = (short)uVar2 + -1;
      uVar2 = CONCAT22(sVar4,sVar3);
      psVar6 = psVar5;
      psVar8 = psVar8 + 1;
    } while (sVar3 != -1);
    psVar7 = psVar7 + 0x40;
    sVar4 = sVar4 + -1;
    uVar2 = CONCAT22((short)uVar1,sVar4);
  } while (sVar4 != -1);
  return;
}

/* $364AA */
void sub_364AA(void)

{
  uint uVar1;
  uint uVar2;
  short sVar3;
  short sVar4;
  undefined2 *puVar5;
  undefined2 *puVar6;
  short *unaff_A3;
  
  puVar5 = (undefined2 *)(&DAT_00101000 + *unaff_A3);
  uVar1 = *(uint *)(unaff_A3 + 1);
  uVar2 = uVar1 << 0x10 | uVar1 >> 0x10;
  do {
    uVar2 = uVar2 << 0x10 | uVar2 >> 0x10;
    puVar6 = puVar5;
    do {
      *puVar6 = 0x81b0;
      sVar4 = (short)(uVar2 >> 0x10);
      sVar3 = (short)uVar2 + -1;
      uVar2 = CONCAT22(sVar4,sVar3);
      puVar6 = puVar6 + 1;
    } while (sVar3 != -1);
    puVar5 = puVar5 + 0x40;
    sVar4 = sVar4 + -1;
    uVar2 = CONCAT22((short)uVar1,sVar4);
  } while (sVar4 != -1);
  return;
}
