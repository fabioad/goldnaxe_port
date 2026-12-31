/*
 * Golden Axe (Sega System 16B) - Tela de propaganda: rotina principal
 * Pseudo-C do Ghidra 12.1.3, ROM $00764 a $00797. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $00764  Tela de propaganda. */
void tela_propaganda(void)

{
  bool bVar1;
  
  contador_de_quadros = 300;
  sub_01F9E();
  controle_de_video = controle_de_video | 0x20;
  espera_quadro();
  do {
    sub_03F04();
    sub_01E7C();
    espera_quadro();
    bVar1 = contador_de_quadros != 0;
    contador_de_quadros = contador_de_quadros + -1;
  } while (bVar1);
  sub_00650();
  return;
}
