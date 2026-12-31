/*
 * Golden Axe (Sega System 16B) - Laco que chama o manipulador de cada objeto
 * Pseudo-C do Ghidra 12.1.3, ROM $03CC8 a $03F03. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $03CC8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100. */
void laco_dos_objetos(void)

{
  char *pcVar1;
  
  sub_03A0A();
  sub_039E4();
  pcVar1 = (char *)&objetos;
  ram_ED09 = 0;
  do {
    if (*pcVar1 < '\0') {
      if ((ram_ED50 == 0) || (ram_ED50 == ram_ED09)) {
        (**(code **)(pcVar1 + 2))();
      }
      else {
        oculta_sprite();
      }
    }
    pcVar1 = pcVar1 + 0x80;
    ram_ED09 = ram_ED09 + 1;
  } while (ram_ED09 < 0x40);
  sub_040E6();
  ia_distribui_vagas();
  pcVar1 = (char *)&objetos_pequenos;
  ram_ED09 = 0;
  do {
    if (*pcVar1 < '\0') {
      (**(code **)(pcVar1 + 2))();
    }
    pcVar1 = pcVar1 + 0x40;
    ram_ED09 = ram_ED09 + 1;
  } while (ram_ED09 < 0x10);
  return;
}

/* $03D3A */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_03D3A(void)

{
  ushort uVar1;
  ushort uVar2;
  
  ram_ED38 = camera_x;
  uVar2 = camera_x - 0x1000;
  ram_ED20 = -uVar2;
  if (fase == '\x03') {
    if (0x12ff < camera_x) {
      ram_ECB4 = ram_ECB4 + 4;
      if (0x600 < ram_ECB4) {
        ram_ECB4 = 0x600;
      }
      ram_ECB0 = ram_ECB0 + ram_ECB4 * 0x100;
      if (0x14bfffff < ram_ECB0) {
        ram_ECB0 = ram_ECB0 + 0xfe000000;
      }
      uVar2 = (ushort)(ram_ECB0 >> 0x10);
      goto LAB_00003dae;
    }
    ram_ECB0 = CONCAT22(camera_x,ram_ECB0._2_2_);
    ram_ECB4 = 0x100;
  }
  if (fase == '\0') {
    uVar2 = (ushort)(((uint)uVar2 * 3) / 4);
  }
LAB_00003dae:
  ram_ED24 = -uVar2;
  ram_ED28 = ram_ED48 + ram_ED36 + -0x1000;
  ram_ED2C = ram_ED28;
  if (fase == '\x03') {
    if (camera_x < 0x1300) {
      ram_ECB6 = CONCAT22(ram_ED36,ram_ECB6._2_2_);
      ram_ECBA = -0x100;
    }
    else {
      ram_ECBA = ram_ECBA + -1;
      if (ram_ECBA < -0x180) {
        ram_ECBA = -0x180;
      }
      ram_ECB6 = ram_ECB6 + ram_ECBA * 0x100;
      ram_ED2C = (short)((uint)ram_ECB6 >> 0x10);
    }
  }
  uVar1 = ram_ED20 + ram_ECE0 + 0xc0;
  ram_ECE2 = uVar1 & 0x1ff;
  ram_ECF4 = *(ushort *)(&DAT_0000478a + (short)(uVar1 >> 8 & 6));
  if ((ram_ED28 + ram_ECE6 & 0x100U) != 0) {
    ram_ECF4 = ram_ECF4 << 8 | ram_ECF4 >> 8;
  }
  ram_ECE8 = ram_ED28 + ram_ECE6 & 0xff;
  uVar2 = -uVar2 + ram_ECE0 + 0xc0;
  ram_ECE4 = uVar2 & 0x1ff;
  ram_ECF6 = *(ushort *)(&DAT_00004792 + (short)(uVar2 >> 8 & 6));
  if ((ram_ED2C + ram_ECE6 & 0x100U) != 0) {
    ram_ECF6 = ram_ECF6 << 8 | ram_ECF6 >> 8;
  }
  ram_ECEA = ram_ED2C + ram_ECE6 & 0xff;
  return;
}

/* $03E8E */
void sub_03E8E(void)

{
  uint in_D0;
  uint uVar1;
  short sVar2;
  undefined1 in_D1b;
  short sVar3;
  undefined1 *in_A0;
  
  uVar1 = in_D0 << 0x10 | in_D0 >> 0x10;
  do {
    sVar2 = (short)(uVar1 >> 0x10);
    sVar3 = sVar2;
    do {
      *in_A0 = in_D1b;
      in_A0 = in_A0 + 2;
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    in_A0 = in_A0 + (0x80 - (short)((sVar2 + 1) * 2));
    sVar3 = (short)uVar1 + -1;
    uVar1 = CONCAT22(sVar2,sVar3);
  } while (sVar3 != -1);
  return;
}

/* $03EB0 */
void sub_03EB0(void)

{
  short in_D0w;
  undefined1 *in_A0;
  undefined1 *in_A1;
  
  do {
    *in_A1 = *in_A0;
    in_A1 = in_A1 + 2;
    in_D0w = in_D0w + -1;
    in_A0 = in_A0 + 1;
  } while (in_D0w != -1);
  return;
}

/* $03EBA */
void sub_03EBA(void)

{
  short in_D0w;
  undefined1 *in_A1;
  
  do {
    *in_A1 = 0;
    in_A1 = in_A1 + 2;
    in_D0w = in_D0w + -1;
  } while (in_D0w != -1);
  return;
}

/* $03EC4 */
void sub_03EC4(void)

{
  byte bVar1;
  short sVar2;
  undefined1 *puVar3;
  char *extraout_A1;
  bool bVar4;
  
  if ((ram_EC28 == '\x01') && (ram_EC29 == '\x01')) {
    bVar4 = ram_EC99 == '\0';
    ram_EC99 = ram_EC99 + -1;
    if (ram_EC99 == '\0') {
      puVar3 = (undefined1 *)((int)&DAT_00110000 + (int)ram_EC24);
      sVar2 = 8;
      ram_EC99 = 0;
      do {
        *puVar3 = 0;
        puVar3 = puVar3 + 2;
        sVar2 = sVar2 + -1;
      } while (sVar2 != -1);
      return;
    }
    if (bVar4) {
      ram_EC99 = 0;
      return;
    }
  }
  else {
    ram_EC99 = 'x';
  }
  sub_03EE2();
  if (ram_EC1A == '\0') {
    sub_03EB0();
    return;
  }
  if (ram_EC00 != 0) {
    sub_03EB0();
    bVar1 = ram_EC00;
    if (1 < ram_EC00) {
      sub_03EB0();
    }
    sub_03EB0();
    *extraout_A1 = bVar1 + 0x30;
    return;
  }
  return;
}

/* $03EE2 */
void sub_03EE2(void)

{
  short sVar1;
  undefined1 *puVar2;
  
  puVar2 = (undefined1 *)((int)&DAT_00110000 + (int)ram_EC24);
  sVar1 = 8;
  do {
    *puVar2 = 0;
    puVar2 = puVar2 + 2;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  return;
}
