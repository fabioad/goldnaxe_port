/*
 * Golden Axe (Sega System 16B) - Entradas da tabela de atracao para a abertura e o aviso do FBI
 * Pseudo-C do Ghidra 12.1.3, ROM $00754 a $00763. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $00754 */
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

/* $0075A */
void sub_0075A(void)

{
  tela_aviso_fbi();
  sub_00650();
  return;
}
