/*
 * Golden Axe (Sega System 16B) - Selecao de personagem: rotina principal e contagem
 * Pseudo-C do Ghidra 12.1.3, ROM $00CEA a $00F55. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $00CEA  Selecao de personagem com contagem de 15 segundos. */
/* WARNING: This function may have set the stack pointer */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_selecao(void)

{
  ram_FEFC = 0xcf6;
  sub_01C1A();
  DAT_ffffed4a_1 = 0;
  fase = 0;
  controle_de_video = controle_de_video & 0xdf;
  ram_FEFC = 0xd08;
  espera_quadro();
  ram_FEFC = 0xd0c;
  sub_00980();
  if ((ram_EC1B & 0x40) == 0) {
    controle_de_video = controle_de_video | 0x20;
    ram_FEFC = 0xd24;
    espera_quadro();
    while( true ) {
      ram_FEFC = 0xd28;
      sub_01CCC();
      if ((ram_E01E & ~ram_E020 & 7) != 0) break;
      if (((ram_E01E & ~ram_E020 & 0xf0) != 0) &&
         (fase = fase + 1, 4 < fase)) {
        fase = 0;
      }
      DAT_00110756 = (undefined2)CONCAT31(2,fase + 0x31);
      ram_FEFC = 0xd6a;
      espera_quadro();
    }
    controle_de_video = controle_de_video & 0xdf;
    ram_FEFC = 0xd7c;
    espera_quadro();
  }
  ram_FEFC = 0xd80;
  sub_01C90();
  ram_FEFC = 0xd84;
  sub_020FC();
  if ((ram_EC28 & 1) != 0) {
    ram_FEFC = 0xd90;
    sub_022BA();
  }
  if ((ram_EC29 & 1) != 0) {
    ram_FEFC = 0xd9c;
    sub_022CC();
  }
  ram_EC2C = 0x15;
  ram_FEFC = 0xda8;
  laco_dos_objetos();
  ram_FEFC = 0xdac;
  transicao_preenche();
  controle_de_video = controle_de_video | 0x20;
  ram_FEFC = 0xdba;
  espera_quadro();
                    /* WARNING: Subroutine does not return */
  ram_FEFC = 0xdc4;
  toca_som();
}

/* $00E8E */
void sub_00E8E(void)

{
  uint in_D0;
  short in_D1w;
  short sVar1;
  short *in_A0;
  
  sVar1 = in_D1w;
  do {
    in_D0 = in_D0 << 0x1c | in_D0 >> 4;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  do {
    in_D0 = in_D0 << 4 | in_D0 >> 0x1c;
    *in_A0 = ((byte)in_D0 & 0xf) + 0x30;
    in_D1w = in_D1w + -1;
    in_A0 = in_A0 + 1;
  } while (in_D1w != -1);
  return;
}

/* $00EAA */
void sub_00EAA(void)

{
  undefined1 extraout_D1b;
  undefined1 in_CF;
  
  func_0x00000eb8();
  if (!(bool)in_CF) {
    ram_EC00 = extraout_D1b;
    return;
  }
  return;
}

/* $00EB8 */
void sub_00EB8(void)

{
  return;
}

/* $00ED4 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_00ED4(void)

{
  if (((ram_EC26 & 1) == 0) && (DAT_00c43035 = 3, (ram_EC29 & 0x10) != 0)) {
    DAT_00c43035 = 3;
  }
  ram_EC29 = 1;
  frascos_p2 = ram_EC19;
  ram_E09A = 1;
  ram_E090 = 0;
  ram_EC09 = 0;
  ram_EC0A = 0;
  ram_EC0D = 0;
  ram_EC0E = 0;
  return;
}

/* $00F0C */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_00F0C(void)

{
  if (((ram_EC26 & 1) == 0) && (DAT_00c43035 = 1, (ram_EC28 & 0x10) != 0)) {
    DAT_00c43035 = 1;
  }
  ram_EC28 = 1;
  frascos_p1 = ram_EC19;
  ram_E01A = 1;
  ram_E010 = 0;
  ram_EC09 = 0;
  ram_EC0A = 0;
  ram_EC0D = 0;
  ram_EC0E = 0;
  return;
}
