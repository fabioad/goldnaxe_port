/*
 * Golden Axe (Sega System 16B) - Game over: rotina principal
 * Pseudo-C do Ghidra 12.1.3, ROM $01AD0 a $01B9B. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $01B18 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_01B18(void)

{
  ram_EC9C = 0x3f;
                    /* WARNING: Subroutine does not return */
  toca_som();
}

/* $01B50 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_01B50(void)

{
  ram_EC2C = 0;
  sub_01F30();
  do {
    espera_quadro();
    sub_01B9C();
    laco_dos_objetos();
    sub_0C736();
  } while (ram_EC2C < 4);
  laco_da_atracao();
  return;
}

/* $01B7C */
void sub_01B7C(void)

{
  ushort in_D0w;
  ushort uVar1;
  short sVar2;
  short *in_A0;
  
  sVar2 = 3;
  do {
    uVar1 = in_D0w >> 0xc;
    in_D0w = in_D0w << 4 | uVar1;
    if (9 < uVar1) {
      uVar1 = uVar1 + 7;
    }
    *in_A0 = uVar1 + 0x430;
    sVar2 = sVar2 + -1;
    in_A0 = in_A0 + 1;
  } while (sVar2 != -1);
  return;
}
