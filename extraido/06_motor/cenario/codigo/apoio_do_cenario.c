/*
 * Golden Axe (Sega System 16B) - Apoio do cenario
 * Pseudo-C do Ghidra 12.1.3, ROM $020A4 a $020FB. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $020A4 */
void sub_020A4(void)

{
  short sVar1;
  undefined2 uVar2;
  short sVar3;
  short sVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  
  sVar1 = sRam00002d32;
  puVar5 = (undefined1 *)0x2d34;
  uVar2 = uRam00002d2e;
  sVar3 = sRam00002d30;
  puVar7 = (undefined2 *)((int)&DAT_00110000 + (int)sRam00002d2c);
  do {
    sVar4 = sVar1;
    puVar6 = puVar5;
    puVar8 = puVar7;
    do {
      puVar5 = puVar6 + 1;
      uVar2 = CONCAT11((char)((ushort)uVar2 >> 8),*puVar6);
      *puVar8 = uVar2;
      sVar4 = sVar4 + -1;
      puVar6 = puVar5;
      puVar8 = puVar8 + 1;
    } while (sVar4 != -1);
    sVar3 = sVar3 + -1;
    puVar7 = puVar7 + 0x40;
  } while (sVar3 != -1);
  return;
}

/* $020CE */
void sub_020CE(void)

{
  short sVar1;
  short sVar2;
  short *extraout_A0;
  short *psVar3;
  short *psVar4;
  
  sub_020E4();
  sVar1 = extraout_A0[1];
  sVar2 = extraout_A0[2];
  psVar3 = extraout_A0 + 3;
  psVar4 = (short *)((int)&DAT_00110000 + (int)*extraout_A0);
  do {
    sVar1 = CONCAT11((char)((ushort)sVar1 >> 8),*(undefined1 *)psVar3);
    *psVar4 = sVar1;
    sVar2 = sVar2 + -1;
    psVar3 = (short *)((int)psVar3 + 1);
    psVar4 = psVar4 + 1;
  } while (sVar2 != -1);
  return;
}

/* $020E4 */
void sub_020E4(void)

{
  short sVar1;
  short sVar2;
  short *in_A0;
  short *psVar3;
  short *psVar4;
  
  sVar1 = in_A0[1];
  sVar2 = in_A0[2];
  psVar3 = in_A0 + 3;
  psVar4 = (short *)((int)&DAT_00110000 + (int)*in_A0);
  do {
    sVar1 = CONCAT11((char)((ushort)sVar1 >> 8),*(undefined1 *)psVar3);
    *psVar4 = sVar1;
    sVar2 = sVar2 + -1;
    psVar3 = (short *)((int)psVar3 + 1);
    psVar4 = psVar4 + 1;
  } while (sVar2 != -1);
  return;
}
