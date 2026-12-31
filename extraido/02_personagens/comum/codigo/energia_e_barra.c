/*
 * Golden Axe (Sega System 16B) - Energia, barra de vida e dano recebido
 * Pseudo-C do Ghidra 12.1.3, ROM $0C660 a $0C923. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define ORDEM_DE_DESENHO           0x09
#define PALETA                     0x0B
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define SCRIPT                     0x28
#define REGISTRO_DE_IA             0x38
#define ENERGIA                    0x70

/* $0C660 */
void sub_0C660(void)

{
  return;
}

/* $0C662 */
void sub_0C662(void)

{
  short sVar1;
  undefined *puVar2;
  
  if (-1 < ram_DC00) {
    puVar2 = &DAT_0000ccc6;
    sVar1 = 3;
    do {
      sub_0C6A8(sVar1,puVar2);
      puVar2 = puVar2 + 4;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    puVar2 = &DAT_0000ccc6;
    sVar1 = 3;
    do {
      sub_0C6A2(sVar1,puVar2);
      puVar2 = puVar2 + 4;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
  }
  return;
}

/* $0C6A2 */
void sub_0C6A2(void)

{
  undefined4 *in_A1;
  undefined2 *obj;
  
  obj[0x1c] = 0xc400;
  *(undefined4 *)(obj + Z) = *in_A1;
  *obj = 0x8000;
  *(code **)(obj + 1) = sub_0C6E0;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 3;
  *(undefined1 *)((int)obj + 0xd) = 3;
  obj[3] = 1;
  *(undefined1 *)((int)obj + PALETA) = 0;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0C6A8 */
void sub_0C6A8(void)

{
  undefined4 *in_A1;
  undefined2 *obj;
  
  obj[0x1c] = 0xc000;
  *(undefined4 *)(obj + Z) = *in_A1;
  *obj = 0x8000;
  *(code **)(obj + 1) = sub_0C6E0;
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 3;
  *(undefined1 *)((int)obj + 0xd) = 3;
  obj[3] = 1;
  *(undefined1 *)((int)obj + PALETA) = 0;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0C6E0 */
void sub_0C6E0(void)

{
  undefined2 uVar1;
  int iVar2;
  int obj;
  
  iVar2 = (int)*(short *)(obj + REGISTRO_DE_IA);
  uVar1 = *(undefined2 *)(iVar2 + *(short *)(obj + 0x2a));
  *(undefined2 *)(obj + X) = *(undefined2 *)(iVar2 + *(short *)(obj + SCRIPT));
  *(undefined2 *)(obj + Z) = *(undefined2 *)(iVar2 + 0x14);
  *(undefined2 *)(obj + Y) = uVar1;
  *(byte *)(obj + PALETA) = (byte)(contador_de_quadros >> 1) & 7;
  libera_paleta();
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0C726  Desconta D0 da energia +$70. */
void desconta_energia(void)

{
  byte in_D0b;
  char cVar1;
  int obj;
  
  cVar1 = *(byte *)(obj + ENERGIA) - in_D0b;
  if (*(byte *)(obj + ENERGIA) < in_D0b) {
    cVar1 = '\0';
  }
  *(char *)(obj + ENERGIA) = cVar1;
  return;
}

/* $0C736 */
void sub_0C736(void)

{
  if (((ram_EC26 & 0x40) == 0) && (((ram_EC26 & 1) == 0 || (numero_da_demo < 2)))) {
    sub_0A668();
    sub_0A6AC();
    sub_0C7B0();
    sub_0C8A6();
    sub_0C7B0();
    sub_0C8A6();
    return;
  }
  return;
}

/* $0C7B0 */
void sub_0C7B0(void)

{
  short in_D0w;
  short in_D1w;
  ushort uVar1;
  short sVar2;
  short sVar3;
  byte *in_A0;
  undefined2 *puVar4;
  short *in_A1;
  undefined4 *unaff_A2;
  int a5;
  int obj;
  
  if (((*in_A0 & 1) == 0) && ((*in_A0 & 0x10) == 0)) {
    *(undefined2 *)((int)in_D1w + (int)in_A1) = 0;
    ((undefined2 *)((int)in_D1w + (int)in_A1))[0x40] = 0;
    return;
  }
  sVar3 = (ushort)*(byte *)(a5 + 0x37) * 8;
  sVar2 = 0;
  if (-1 < in_D1w) {
    sVar2 = 0x200;
  }
  *in_A1 = sVar2 + *(short *)(&DAT_0000ce1a + sVar3);
  in_A1[1] = sVar2 + *(short *)(&DAT_0000ce1c + sVar3);
  in_A1[0x40] = sVar2 + *(short *)(&DAT_0000ce1e + sVar3);
  in_A1[0x41] = sVar2 + *(short *)(&DAT_0000ce20 + sVar3);
  uVar1 = (ushort)*(byte *)(a5 + 0x18);
  if (5 < *(byte *)(a5 + 0x18)) {
    uVar1 = 6;
  }
  *(undefined2 *)((int)in_D1w + (int)in_A1) = *(undefined2 *)(&DAT_0000ce32 + (short)(uVar1 * 4));
  ((undefined2 *)((int)in_D1w + (int)in_A1))[0x40] =
       *(undefined2 *)(&DAT_0000ce34 + (short)(uVar1 * 4));
  if ((*(byte *)(int)(short)in_A0 & 1) == 0) {
    return;
  }
  puVar4 = (undefined2 *)&DAT_0000ce02;
  if ((*(char *)(a5 + 0x33) != '\0') &&
     (*(char *)(a5 + 0x33) = *(char *)(a5 + 0x33) + -1,
     puVar4 = (undefined2 *)&DAT_0000ce02, (*(byte *)(a5 + 0x33) & 2) == 0)) {
    puVar4 = &DAT_0000ce0e;
  }
  uVar1 = (ushort)(*(byte *)(obj + ENERGIA) + 0xf) >> 4;
  if (5 < (byte)uVar1) {
    uVar1 = 5;
  }
  sVar3 = 5 - uVar1;
  while (uVar1 = uVar1 - 1, uVar1 != 0xffff) {
    *(undefined2 *)unaff_A2 = *puVar4;
    *(undefined2 *)((int)unaff_A2 + 2) = puVar4[1];
    *(undefined2 *)(unaff_A2 + 1) = puVar4[2];
    *(undefined2 *)(unaff_A2 + 0x20) = puVar4[3];
    *(undefined2 *)((int)unaff_A2 + 0x82) = puVar4[4];
    *(undefined2 *)(unaff_A2 + 0x21) = puVar4[5];
    unaff_A2 = (undefined4 *)((int)in_D0w + (int)unaff_A2);
  }
  while (sVar3 = sVar3 + -1, sVar3 != -1) {
    *unaff_A2 = 0;
    *(undefined2 *)(unaff_A2 + 1) = 0;
    unaff_A2[0x20] = 0;
    *(undefined2 *)(unaff_A2 + 0x21) = 0;
    unaff_A2 = (undefined4 *)((int)in_D0w + (int)unaff_A2);
  }
  return;
}

/* $0C8A6 */
void sub_0C8A6(void)

{
  byte bVar1;
  undefined4 uVar2;
  short sVar3;
  short sVar4;
  undefined2 *in_A0;
  int in_A1;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 *puVar7;
  int a5;
  
  bVar1 = *(byte *)(a5 + 0x30);
  if (bVar1 != 0) {
    uVar2 = 0x400;
    sVar3 = 9;
    puVar6 = *(undefined1 **)(in_A1 + (short)((ushort)*(byte *)(a5 + 0x37) << 2));
    puVar7 = in_A0;
    do {
      puVar5 = puVar6 + 1;
      uVar2 = CONCAT31((int3)((uint)uVar2 >> 8),*puVar6);
      *puVar7 = (short)uVar2;
      sVar3 = sVar3 + -1;
      puVar6 = puVar5;
      puVar7 = puVar7 + 1;
    } while (sVar3 != -1);
    puVar5 = puVar5 + (short)((bVar1 - 1) * 0x14);
    uVar2 = 0x400;
    if ((*(char *)(a5 + 0x32) != '\0') &&
       (*(char *)(a5 + 0x32) = *(char *)(a5 + 0x32) + -1,
       (*(byte *)(a5 + 0x32) & 2) == 0)) {
      uVar2 = 0xe00;
    }
    sVar3 = 1;
    do {
      in_A0 = in_A0 + 0x40;
      sVar4 = 9;
      puVar6 = puVar5;
      puVar7 = in_A0;
      do {
        puVar5 = puVar6 + 1;
        uVar2 = CONCAT31((int3)((uint)uVar2 >> 8),*puVar6);
        *puVar7 = (short)uVar2;
        sVar4 = sVar4 + -1;
        puVar6 = puVar5;
        puVar7 = puVar7 + 1;
      } while (sVar4 != -1);
      sVar3 = sVar3 + -1;
    } while (sVar3 != -1);
    return;
  }
  sVar3 = 2;
  do {
    sVar4 = 9;
    puVar7 = in_A0;
    do {
      *puVar7 = 0;
      sVar4 = sVar4 + -1;
      puVar7 = puVar7 + 1;
    } while (sVar4 != -1);
    in_A0 = in_A0 + 0x40;
    sVar3 = sVar3 + -1;
  } while (sVar3 != -1);
  return;
}
