/*
 * Golden Axe (Sega System 16B) - Alocacao das 16 linhas de paleta de sprite e piscada
 * Pseudo-C do Ghidra 12.1.3, ROM $03F04 a $040C3. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define PALETA                     0x0B

/* $03F04 */
void sub_03F04(void)

{
  byte bVar1;
  char *extraout_A1;
  
  sub_03EE2();
  if (ram_EC1A == '\0') {
    sub_03EB0();
    return;
  }
  if (ram_EC00 == 0) {
    return;
  }
  sub_03EB0();
  bVar1 = ram_EC00;
  if (1 < ram_EC00) {
    sub_03EB0();
  }
  sub_03EB0();
  *extraout_A1 = bVar1 + 0x30;
  return;
}

/* $03F48 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_03F48(void)

{
  short sVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  ram_F000 = DAT_000047b2;
  ram0xfffff004 = DAT_000047b6;
  sVar1 = 0xf;
  puVar2 = (undefined4 *)&ram_F040;
  do {
    puVar3 = puVar2 + 1;
    *puVar2 = 0;
    sVar1 = sVar1 + -1;
    puVar2 = puVar3;
  } while (sVar1 != -1);
  sVar1 = 0x5f;
  do {
    *puVar3 = 0xffffffff;
    sVar1 = sVar1 + -1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}

/* $03F6E  Procura ou carrega a paleta +$0B numa das linhas do hardware. */
void aloca_paleta(void)

{
  ushort uVar1;
  char cVar2;
  byte bVar3;
  ushort uVar4;
  ushort uVar5;
  short sVar6;
  char *pcVar7;
  int obj;
  
  uVar4 = (ushort)*(byte *)(obj + PALETA);
  bVar3 = *(byte *)((short)uVar4 + -0xf00);
  uVar5 = (ushort)bVar3;
  if (0x3e < uVar5) {
    if (ram_F000 < 0x3f) {
      ram_F000 = ram_F000 + 1;
      sub_03FAC();
      FUN_0000402c();
      return;
    }
    if ((char)ram_F001 < '\0') {
      *(undefined1 *)(obj + 10) = 0;
      return;
    }
    sub_03FAC();
    FUN_0000402c();
    return;
  }
  *(byte *)(obj + 10) = bVar3;
  *(byte *)((short)uVar4 + -0xf00) = bVar3;
  uVar1 = *(ushort *)((short)(uVar5 << 1) + -0xf80);
  if ((-1 < (short)uVar1) && (uVar1 != uVar4)) {
    *(undefined1 *)((short)uVar1 + -0xf00) = 0xff;
  }
  *(ushort *)((short)(uVar5 << 1) + -0xf80) = uVar4;
  *(char *)((short)uVar5 + -0xfc0) = *(char *)((short)uVar5 + -0xfc0) + '\x01';
  if (bVar3 != ram_F001) {
    return;
  }
  sVar6 = 0x3e;
  pcVar7 = (char *)((short)uVar5 + -0xfbf);
  while ((uVar5 != 0x3e && (sVar6 = sVar6 + -1, sVar6 != -1))) {
LAB_00003fec:
    uVar5 = uVar5 + 1;
    cVar2 = *pcVar7;
    pcVar7 = pcVar7 + 1;
    if (cVar2 == '\0') {
LAB_00004008:
      ram_F001 = (char)uVar5;
      return;
    }
  }
  if (uVar5 == 0x3e) {
    pcVar7 = &ram_F040;
    uVar5 = 0xffff;
    sVar6 = sVar6 + -1;
    if (sVar6 != -1) goto LAB_00003fec;
  }
  uVar5 = 0xffff;
  goto LAB_00004008;
}

/* $03FAC */
void sub_03FAC(void)

{
  char cVar1;
  short in_D0w;
  ushort in_D1w;
  ushort uVar2;
  short sVar3;
  int in_A0;
  char *pcVar4;
  int obj;
  
  *(char *)(obj + 10) = (char)in_D1w;
  *(char *)(in_A0 + in_D0w) = (char)in_D1w;
  sVar3 = *(short *)((short)(in_D1w << 1) + -0xf80);
  if ((-1 < sVar3) && (sVar3 != in_D0w)) {
    *(undefined1 *)(in_A0 + sVar3) = 0xff;
  }
  *(short *)((short)(in_D1w << 1) + -0xf80) = in_D0w;
  uVar2 = in_D1w & 0x7fff;
  *(char *)((short)uVar2 + -0xfc0) = *(char *)((short)uVar2 + -0xfc0) + '\x01';
  if ((char)uVar2 != ram_F001) {
    return;
  }
  sVar3 = 0x3e;
  pcVar4 = (char *)((short)uVar2 + -0xfbf);
  while ((uVar2 != 0x3e && (sVar3 = sVar3 + -1, sVar3 != -1))) {
LAB_00003fec:
    uVar2 = uVar2 + 1;
    cVar1 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    if (cVar1 == '\0') {
LAB_00004008:
      ram_F001 = (char)uVar2;
      return;
    }
  }
  if (uVar2 == 0x3e) {
    pcVar4 = &ram_F040;
    uVar2 = 0xffff;
    sVar3 = sVar3 + -1;
    if (sVar3 != -1) goto LAB_00003fec;
  }
  uVar2 = 0xffff;
  goto LAB_00004008;
}

/* $0400E  Libera a linha de paleta do objeto. */
void libera_paleta(void)

{
  char *pcVar1;
  byte bVar2;
  char cVar3;
  int obj;
  
  bVar2 = *(byte *)(obj + 10);
  pcVar1 = (char *)((short)(ushort)bVar2 + -0xfc0);
  cVar3 = *pcVar1 + -1;
  *pcVar1 = cVar3;
  if ((cVar3 == '\0') && ((char)ram_F001 < '\0')) {
    ram_F001 = bVar2;
    return;
  }
  return;
}

/* $0408E */
void sub_0408E(void)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  int *piVar3;
  
  piVar3 = ram_F002;
  if (ram_F006 != '\0') {
    do {
      puVar1 = (undefined4 *)*piVar3;
      ram_F002 = piVar3 + 2;
      puVar2 = (undefined4 *)piVar3[1];
      *puVar1 = *puVar2;
      puVar1[1] = puVar2[1];
      puVar1[2] = puVar2[2];
      puVar1[3] = puVar2[3];
      puVar1[4] = puVar2[4];
      puVar1[5] = puVar2[5];
      puVar1[6] = puVar2[6];
      if ((int *)0xfffff3ff < ram_F002) {
        ram_F002 = piVar3 + -0x7e;
      }
      ram_F006 = ram_F006 + -1;
      piVar3 = ram_F002;
    } while (ram_F006 != '\0');
    ram_F006 = '\0';
  }
  return;
}
