/*
 * Golden Axe (Sega System 16B) - Letreiro de luzes feito de sprites com zoom
 * Pseudo-C do Ghidra 12.1.3, ROM $007E2 a $00941. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define QUADRO                     0x06
#define NUMERO_DO_SLOT             0x08
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define Y_BASE                     0x34

/* $007E2  64 sprites em grade 8x8; cada letra e um mapa de bits de 8 bytes em $2C50. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_letreiro_luzes(void)

{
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

/* $00868 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_00868(void)

{
  objetos._0_2_ = 0x8000;
  ram0xffffc002 = 0x8da;
  ram_C004._2_2_ = 99;
  ram_C00B = 0x13;
  ram_C00D = 2;
  ram_C010 = (ram_C008 & 7) * -0x18 + 0x10f4;
  ram_C014 = 0x1100;
  ram_C018 = (ushort)(ram_C008 >> 3) * 0x18 + 0xf58;
  ram_C00E = 0x3f;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $008DA  Aumenta ou diminui o zoom da luz conforme o bit da letra atual. */
void luz_do_letreiro(void)

{
  int obj;
  
  if ((*(byte *)((short)(ushort)(*(byte *)(obj + NUMERO_DO_SLOT) >> 3) + ram_C028) &
      '\x01' << (*(byte *)(obj + NUMERO_DO_SLOT) & 7)) != 0) {
    *(char *)(obj + 0xe) = *(char *)(obj + 0xe) + -2;
    if (0x15 < *(byte *)(obj + 0xe)) goto LAB_00000916;
    *(undefined1 *)(obj + 0xe) = 0x15;
  }
  *(char *)(obj + 0xe) = *(char *)(obj + 0xe) + '\x02';
  if (0x3f < *(byte *)(obj + 0xe)) {
    *(undefined1 *)(obj + 0xe) = 0x3f;
  }
LAB_00000916:
  *(undefined2 *)(obj + QUADRO) = 99;
  if ((*(byte *)(obj + 0xe) & 0x20) == 0) {
    *(undefined2 *)(obj + QUADRO) = 0x62;
  }
  *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
  *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
  *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
  desenha_centro();
  return;
}
