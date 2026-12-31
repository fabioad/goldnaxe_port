/*
 * Golden Axe (Sega System 16B) - Scripts de animacao dos objetos comuns
 * Pseudo-C do Ghidra 12.1.3, ROM $0CDE0 a $0D397. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define MANIPULADOR                0x02
#define PALETA                     0x0B
#define GOLPES_QUE_RECEBE          0x72
#define GOLPES_QUE_DA              0x73

/* $0D34A */
void sub_0D34A(void)

{
  int obj;
  
  *(undefined1 *)(obj + PALETA) = 0x13;
  *(undefined1 *)(obj + 1) = 0;
  *(code **)(obj + MANIPULADOR) = ax_battler;
  *(undefined1 *)(obj + 0x71) = 0;
  *(undefined2 *)(obj + 0x52) = 0xf808;
  *(undefined1 *)(obj + GOLPES_QUE_DA) = 0x7f;
  *(undefined1 *)(obj + GOLPES_QUE_RECEBE) = 0x7f;
  ax_reacao_04();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}
