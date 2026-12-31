/*
 * Golden Axe (Sega System 16B) - Camera: rolagem, limites e trechos travados
 * Pseudo-C do Ghidra 12.1.3, ROM $0BF42 a $0C0D9. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $0BF42  Rolagem e trechos travados. */
void camera(void)

{
  ushort uVar1;
  ushort extraout_D1w;
  undefined2 extraout_D1w_00;
  bool bVar2;
  
  if ((((ram_EC26 & 0x40) == 0) && (magia_pedida == '\0')) && (magia_em_curso == '\0')) {
    if (((camera_x == 0x14c0) || (camera_x < 0x1460)) ||
       ((fase == 1 && ((ushort)(camera_x + 1) < 0x14a0)))) {
      sub_0C094();
    }
    sub_0C0BE();
    uVar1 = sub_0C36E();
    if (((extraout_D1w <= uVar1) && (uVar1 = extraout_D1w, extraout_D1w <= camera_x)) &&
       (inimigos_vivos == 0)) {
      if (extraout_D1w < 0x14c0) {
        ram_ED44 = ram_ED44 + '\x01';
        bVar2 = ram_EC9A != 0;
        ram_EC9A = 0x41;
        if (bVar2) {
          ram_EC9A = 0x40;
        }
      }
      else {
        uVar1 = 0x14c0;
      }
    }
    if ((uVar1 == 0x14c0) && (inimigos_vivos == 0)) {
      if (0x3b < ram_ED52) {
        ram_E039 = objetos._1_1_;
        ram_E0B9 = objeto_jogador2._1_1_;
      }
      ram_ED52 = ram_ED52 + 1;
      if (0x77 < ram_ED52) {
        ram_EC26 = ram_EC26 | 0x20;
        ram_ED52 = 0;
      }
    }
    ram_ED3C = uVar1 + ((ushort)fase << 0xc | (ushort)(fase >> 4));
    camera_x = uVar1;
    limites_do_chao();
    sub_0C094();
    sub_0C0BE();
    ram_ED36 = extraout_D1w_00;
    sub_03D3A();
    return;
  }
  sub_03D3A();
  return;
}

/* $0C094 */
short sub_0C094(void)

{
  short in_D0w;
  short in_D1w;
  short unaff_D2w;
  char cVar1;
  
  cVar1 = (ram_EC28 & 1) == 0;
  if ((bool)cVar1) {
    in_D0w = in_D1w;
  }
  if ((ram_EC29 & 1) == 0) {
    cVar1 = cVar1 + '\x01';
    in_D1w = in_D0w;
  }
  if (cVar1 != '\x02') {
    return (short)(in_D1w + in_D0w) >> 1;
  }
  return unaff_D2w;
}

/* $0C0BE */
void sub_0C0BE(void)

{
  return;
}
