/*
 * Golden Axe (Sega System 16B) - Demonstracoes: cinco entradas ($ECCD = 0 a 4)
 * Pseudo-C do Ghidra 12.1.3, ROM $00798 a $007C9. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $00798 */
void sub_00798(void)

{
  numero_da_demo = 0;
  FUN_00000b22();
  return;
}

/* $007A2 */
void sub_007A2(void)

{
  numero_da_demo = 1;
  FUN_00000b22();
  return;
}

/* $007AC */
void sub_007AC(void)

{
  numero_da_demo = 2;
  FUN_00000b22();
  return;
}

/* $007B6 */
void sub_007B6(void)

{
  numero_da_demo = 3;
  FUN_00000b22();
  return;
}

/* $007C0 */
void sub_007C0(void)

{
  numero_da_demo = 4;
  FUN_00000b22();
  return;
}
