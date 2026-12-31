/*
 * Golden Axe (Sega System 16B) - Inicializacao de variaveis de jogo, partida e demonstracao
 * Pseudo-C do Ghidra 12.1.3, ROM $00942 a $00CE9. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $00942 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_00942(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  ram_ED4E = 0;
  ram_ED56 = 0;
  inimigos_vivos = 0;
  vaga_p1_esquerda = 0;
  vaga_p1_direita = 0;
  vaga_p2_esquerda = 0;
  vaga_p2_direita = 0;
  montarias_livres = 0;
  ram_E504 = 0;
  ram_E508 = 0;
  ram_E50C = 0;
  sVar1 = 0x27;
  puVar2 = &registros_de_ia;
  do {
    *puVar2 = 0;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  return;
}

/* $00980 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_00980(void)

{
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  banco_de_tiles = (&DAT_00002a50)[(short)(ushort)fase];
  sub_03962();
  sub_0399E();
  sub_039B2();
  sub_03C64();
  sub_03F48();
  sub_039E4();
  sub_03A0A();
  sub_01C4C();
  ram_EC26 = 0;
  ram_ECCA = 0xff;
  ram_ECCB = 0;
  ram_ECCC = 0;
  magia_pedida = 0;
  ram_EC9A = 0;
  ram_ED44 = 0;
  ram_EC99 = 0;
  ram_EC24 = 0xc51;
  ram_EE00 = (ushort)fase * 0x300;
  magia_em_curso = 0;
  bonus_dos_gnomos = 0;
  contador_de_quadros = 0;
  ram_EC2C = 0;
  ram_ED30 = 0;
  ram_ED38 = 0;
  ram_ED3A = 0;
  ram_ED48 = 0;
  ram_ED50 = 0;
  ram_ED52 = 0;
  ram_ED54 = 0;
  ram_ECC2 = 0;
  ram_ED4C = 0;
  ram_ECCE = 0;
  ram_ECCF = 0;
  ram_E032 = 0;
  ram_E0B2 = 0;
  camera_x = 0x1000;
  ram_ED3C = 0x1000;
  sub_01C90();
  ram_ED36 = DAT_0000ccfc;
  sub_00942();
  sub_0C1D0();
  sub_03D3A();
  return;
}

/* $00A78 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_00A78(void)

{
  ram_EC3C = 0;
  ram_EC3E = 0xec40;
  ram_ED44 = 0;
  banco_de_tiles = (&DAT_00002a50)[(short)(ushort)fase];
  ram_EE00 = (ushort)fase * 0x300;
  magia_em_curso = 0;
  bonus_dos_gnomos = 0;
  contador_de_quadros = 0;
  ram_EC2C = 0;
  ram_ED30 = 0;
  ram_ED38 = 0;
  ram_ED3A = 0;
  ram_ED48 = 0;
  ram_ED50 = 0;
  ram_ED52 = 0;
  ram_ECCA = 0xff;
  ram_ECCB = 0;
  ram_ECCC = 0;
  magia_pedida = 0;
  ram_EC9A = 0;
  ram_E032 = 0;
  ram_E0B2 = 0;
  ram_ED54 = 0;
  ram_ECC2 = 0;
  ram_ED4C = 0;
  sub_01C90();
  camera_x = 0x1000;
  ram_ED3C = 0x1000;
  sub_00942();
  sub_0C1D0();
  sub_03D3A();
  return;
}

/* $00BF8 */
void sub_00BF8(void)

{
  fase = 0;
  ram_EC28 = 1;
  frascos_p1 = 1;
  nivel_da_magia = 1;
  ram_E037 = 0;
  ram_EC29 = 0;
  FUN_00000f56();
  return;
}

/* $00C1E */
void sub_00C1E(void)

{
  fase = 0;
  ram_EC28 = 1;
  frascos_p1 = 1;
  nivel_da_magia = 1;
  ram_E037 = 1;
  ram_EC29 = 0;
  FUN_00000f56();
  return;
}

/* $00C44 */
void sub_00C44(void)

{
  fase = 0;
  ram_EC28 = 1;
  frascos_p1 = 1;
  nivel_da_magia = 1;
  ram_E037 = 2;
  ram_EC29 = 0;
  FUN_00000f56();
  return;
}

/* $00C6A */
void sub_00C6A(void)

{
  fase = 2;
  ram_ED36 = 0x1310;
  ram_EC28 = 1;
  frascos_p1 = 1;
  nivel_da_magia = 6;
  ram_E037 = 1;
  ram_EC29 = 1;
  frascos_p2 = 1;
  ram_E0B0 = 1;
  ram_E0B7 = 2;
  FUN_00000f56();
  return;
}

/* $00CAA */
void sub_00CAA(void)

{
  fase = 4;
  ram_ED36 = 0x1230;
  ram_EC28 = 1;
  frascos_p1 = 1;
  nivel_da_magia = 5;
  ram_E037 = 1;
  ram_EC29 = 1;
  frascos_p2 = 1;
  ram_E0B0 = 3;
  ram_E0B7 = 0;
  FUN_00000f56();
  return;
}
