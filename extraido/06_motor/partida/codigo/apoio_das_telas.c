/*
 * Golden Axe (Sega System 16B) - Apoio das telas: limpeza, registradores de pagina e textos
 * Pseudo-C do Ghidra 12.1.3, ROM $01B9C a $01FA9. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $01B9C */
void sub_01B9C(void)

{
  undefined1 uVar1;
  undefined1 uVar2;
  
  contador_de_quadros = contador_de_quadros + 1;
  ram_EC2D = ram_EC2D + 1;
  if (0x3b < ram_EC2D) {
    ram_EC2C = ram_EC2C + '\x01';
    ram_EC2D = 0;
    if (((ram_EC26 & 0x40) == 0) && (ram_ECA6 != 0)) {
      uVar2 = bcdAdjust((char)ram_ECA6 + -1);
      uVar1 = bcdAdjust(ram_ECA6._0_1_ - ((char)ram_ECA6 == '\0'));
      ram_ECA6 = CONCAT11(uVar1,uVar2);
    }
  }
  if (ram_ECA5 != '\0') {
    if (ram_ECA6 < 0x60) {
      if ((contador_de_quadros & 3) == 0) {
        bcdAdjust((char)ram_ECA6 + '\x01');
        bcdAdjust(ram_ECA6._0_1_);
        ram_ECA6 = CONCAT11(ram_ECA6._0_1_,(char)ram_ECA6 + '\x01');
      }
    }
    else {
      ram_ECA5 = '\0';
    }
  }
  return;
}

/* $01C1A */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_01C1A(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  sVar1 = 0x3f;
  puVar2 = &jogador1;
  do {
    *puVar2 = 0;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
  } while (sVar1 != -1);
  ram_E008 = 0x1100b4;
  ram_E088 = 0x1100ec;
  return;
}

/* $01C4C */
void sub_01C4C(void)

{
  undefined1 extraout_D1b;
  undefined1 extraout_D1b_00;
  short sVar1;
  int extraout_A0;
  int extraout_A0_00;
  
  sVar1 = 0x3f;
  do {
    sub_01C88();
    *(undefined1 *)(extraout_A0 + -0x78) = extraout_D1b;
    *(undefined1 *)(extraout_A0 + -0x73) = 3;
    *(undefined1 *)(extraout_A0 + -0x77) = 2;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  sVar1 = 0xf;
  do {
    sub_01C88();
    *(undefined1 *)(extraout_A0_00 + -0x78) = extraout_D1b_00;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}

/* $01C88 */
void sub_01C88(void)

{
  undefined4 in_D0;
  short unaff_D4w;
  undefined4 *in_A0;
  
  do {
    *in_A0 = in_D0;
    unaff_D4w = unaff_D4w + -1;
    in_A0 = in_A0 + 1;
  } while (unaff_D4w != -1);
  return;
}

/* $01C90 */
void sub_01C90(void)

{
  ram_E01E = 0;
  ram_E020 = 0;
  ram_E01F = 0;
  ram_E02A = 0;
  ram_E02B = 0;
  ram_E02C = 0;
  ram_E02D = 0;
  ram_E09E = 0;
  ram_E0A0 = 0;
  ram_E09F = 0;
  ram_E0AA = 0;
  ram_E0AB = 0;
  ram_E0AC = 0;
  ram_E0AD = 0;
  return;
}

/* $01CCC */
void sub_01CCC(void)

{
  byte bVar1;
  byte bVar2;
  byte *in_A0;
  undefined *puVar3;
  byte *pbVar4;
  
  bVar2 = ram_ECD1;
  bVar1 = ram_ECD0;
  ram_E020 = ram_E01E;
  ram_E0A0 = ram_E09E;
  ram_E01E = ram_E01F;
  ram_E09E = ram_E09F;
  if ((ram_EC26 & 1) != 0) {
    if (1 < numero_da_demo) {
      ram_E01F = 0x40;
      ram_E09F = 0;
      if (0x3b < contador_de_quadros) {
        ram_E01F = 1;
      }
      goto LAB_00001d42;
    }
    puVar3 = &DAT_00054000;
    if (numero_da_demo != 0) {
      puVar3 = &DAT_00055000;
    }
    pbVar4 = puVar3 + (short)(contador_de_quadros * 2);
    if (ram_ECA4 == '\0') {
      bVar1 = *pbVar4;
      in_A0 = pbVar4 + 2;
      bVar2 = pbVar4[1];
    }
    else {
      *pbVar4 = ram_ECD0;
      in_A0 = pbVar4 + 2;
      pbVar4[1] = bVar2;
    }
  }
  ram_E01F = ~bVar1;
  ram_E09F = ~bVar2;
LAB_00001d42:
  if ((ram_EC26 & 0x40) != 0) {
    ram_E01F = 0;
    ram_E09F = 0;
    if (0x59 < contador_de_quadros) {
      if (contador_de_quadros == 0xb4) {
        ram_E02D = 0;
        ram_E0AD = 0;
        ram_E01F = 0x60;
        ram_E09F = 0x60;
      }
      else if (contador_de_quadros < 0xb4) {
        ram_E01F = 0x40;
        ram_E09F = 0x40;
        if (contador_de_quadros == 0x96) {
          ram_E02D = 1;
          ram_E0AD = 1;
          ram_E01F = 0x40;
          ram_E09F = 0x40;
        }
      }
    }
  }
  if (ram_ECCC != '\0') {
    ram_E01F = 0;
    ram_E09F = 0;
  }
  if (ram_ECCB != '\0') {
    ram_E01F = 0;
    ram_E09F = 0;
    if (ram_ECCB < '\0') {
      ram_E01F = 0xa0;
      ram_E09F = 0x60;
      if (ram_ECCA == '\x10') {
        ram_ECCB = '\x10';
        ram_E01F = 0x50;
        ram_E09F = 0x90;
      }
    }
  }
  if ((ram_E01F & 6) == 6) {
    ram_E01E = ram_E01E | 6;
  }
  if ((ram_E09F & 6) == 6) {
    ram_E09E = ram_E09E | 6;
  }
  sub_01DFC(in_A0);
  sub_01DFC();
  return;
}

/* $01DFC */
void sub_01DFC(void)

{
  byte bVar1;
  int in_A0;
  
  if ((ram_EC26 & 0x40) == 0) {
    bVar1 = *(byte *)(in_A0 + 0x1e) & 0xf0;
    *(undefined1 *)(in_A0 + 0x2d) = 0;
    *(char *)(in_A0 + 0x2c) = *(char *)(in_A0 + 0x2c) + '\x01';
    if (*(char *)(in_A0 + 0x2a) == '\x01') {
      if (bVar1 != 0) {
        if ((bVar1 == *(byte *)(in_A0 + 0x2b)) && (*(byte *)(in_A0 + 0x2c) < 0xf)) {
          return;
        }
        goto LAB_00001e4c;
      }
    }
    else {
      if (*(char *)(in_A0 + 0x2a) != '\0') {
        if (bVar1 == *(byte *)(in_A0 + 0x2b)) {
          *(undefined1 *)(in_A0 + 0x2a) = 0;
          *(undefined1 *)(in_A0 + 0x2d) = 1;
          return;
        }
        if ((bVar1 == 0) && (*(byte *)(in_A0 + 0x2c) < 0xf)) {
          return;
        }
LAB_00001e4c:
        *(undefined1 *)(in_A0 + 0x2a) = 0;
        return;
      }
      if ((*(byte *)(in_A0 + 0x20) & 0xf0) != 0) {
        return;
      }
      if ((bVar1 != 0x80) && (bVar1 != 0x40)) {
        return;
      }
      *(byte *)(in_A0 + 0x2b) = bVar1;
    }
    *(char *)(in_A0 + 0x2a) = *(char *)(in_A0 + 0x2a) + '\x01';
    *(undefined1 *)(in_A0 + 0x2c) = 0;
  }
  return;
}

/* $01E7C */
void sub_01E7C(void)

{
  if ((ram_EC20 & 1) == 0) {
    sub_03EBA();
    return;
  }
  if (ram_EC1A != '\0') {
    if ((~ram_EC1B & 1) == 0) {
      if (ram_EC00 == '\0') goto LAB_00001ed8;
    }
    else {
      if ((ram_EC20 & 2) == 0) {
        sub_03EB0();
        return;
      }
      if (ram_EC00 < '\x01') {
LAB_00001ed8:
        sub_03EB0();
        return;
      }
      if (ram_EC00 == '\x01') {
        sub_03EB0();
        return;
      }
    }
  }
  sub_03EB0();
  return;
}

/* $01F0A */
undefined4 sub_01F0A(void)

{
  uint in_D0;
  uint uVar1;
  
  uVar1 = in_D0 & 0xffffff0f;
  if ((char)uVar1 == '\x0f') {
    uVar1 = 0;
  }
  return CONCAT22((short)(uVar1 >> 0x10),(short)uVar1 * 2);
}

/* $01F1A */
void sub_01F1A(void)

{
  short sVar1;
  short sVar2;
  short *psVar3;
  
  sVar1 = -0x7105;
  sVar2 = 8;
  psVar3 = (short *)0x110ad0;
  do {
    *psVar3 = sVar1;
    sVar1 = sVar1 + 1;
    sVar2 = sVar2 + -1;
    psVar3 = psVar3 + 1;
  } while (sVar2 != -1);
  return;
}

/* $01F30 */
void sub_01F30(void)

{
  sub_03EB0();
  return;
}

/* $01F42 */
void sub_01F42(void)

{
  sub_03EB0();
  return;
}

/* $01F54 */
void sub_01F54(void)

{
  sub_03EB0();
  return;
}

/* $01F66 */
void sub_01F66(void)

{
  sub_03EB0();
  return;
}

/* $01F78 */
void sub_01F78(void)

{
  sub_03EBA();
  return;
}

/* $01F86 */
void sub_01F86(void)

{
  imprime_texto();
  return;
}

/* $01F8E */
void sub_01F8E(void)

{
  imprime_texto();
  return;
}

/* $01F96 */
void sub_01F96(void)

{
  imprime_texto();
  return;
}

/* $01F9E */
void sub_01F9E(void)

{
  imprime_texto();
  return;
}
