/*
 * Golden Axe (Sega System 16B) - Fase: preparacao e laco principal
 * Pseudo-C do Ghidra 12.1.3, ROM $00F56 a $01805. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $013F6 */
void sub_013F6(void)

{
  short in_D0w;
  undefined2 in_D1w;
  undefined2 *in_A1;
  
  do {
    in_A1[0x40] = in_D1w;
    *in_A1 = in_D1w;
    in_D0w = in_D0w + -1;
    in_A1 = in_A1 + 1;
  } while (in_D0w != -1);
  return;
}
