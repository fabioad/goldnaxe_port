/*
 * Golden Axe (Sega System 16B) - Titulo: rotina principal
 * Pseudo-C do Ghidra 12.1.3, ROM $00710 a $00753. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $00710  Tela do titulo. */
void tela_titulo(void)

{
  prepara_titulo();
  controle_de_video = controle_de_video | 0x20;
  espera_quadro();
  do {
    sub_03F04();
    sub_01E7C();
    laco_dos_objetos();
    espera_quadro();
    laco_do_titulo();
    contador_de_quadros = contador_de_quadros + 1;
  } while (ram_EC2C == '\0');
  transicao_fecha();
  sub_00650();
  return;
}
