/*
 * Golden Axe (Sega System 16B) - Ciclos de paleta (agua, fogo) da fase
 * Pseudo-C do Ghidra 12.1.3, ROM $37D36 a $37E03. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $37D36  Tres ciclos por fase, indice em $67E90. */
void ciclos_de_paleta(void)

{
  short sVar1;
  short sVar2;
  ushort uVar3;
  short *psVar4;
  undefined2 *puVar5;
  undefined **ppuVar6;
  short *psVar8;
  short *psVar9;
  undefined2 *puVar11;
  undefined **ppuVar7;
  short *psVar10;
  
  uVar3 = (ushort)ram_EE00;
  ppuVar6 = &PTR_00067e8c;
  do {
    ppuVar7 = ppuVar6;
    ppuVar6 = ppuVar7 + 1;
    uVar3 = uVar3 - 1;
  } while (uVar3 != 0xffff);
  if (ram_EE01 < '\0') {
    psVar4 = &ram_EE04;
    psVar8 = (short *)((int)ppuVar6 + (short)*(ushort *)((int)ppuVar7 + 6) + 4);
    sVar1 = ram_EE02;
    sVar2 = ram_EE02;
    do {
      if (*psVar4 < 0) {
        uVar3 = (ushort)*(byte *)(psVar4 + 1);
        if (*(byte *)(psVar4 + 1) < 7) {
          *(char *)(psVar4 + 1) = *(char *)(psVar4 + 1) + '\x01';
          *(undefined1 *)((int)psVar4 + 3) = 0;
          psVar9 = psVar8;
          do {
            psVar10 = psVar9;
            psVar9 = psVar10 + 9;
            uVar3 = uVar3 - 1;
          } while (uVar3 != 0xffff);
          *psVar4 = *psVar9;
          *(short **)(psVar4 + 2) = psVar10 + 10;
        }
        else {
          sVar2 = sVar2 + -1;
          if (sVar2 < 0) {
            ram_EE01 = 0;
            ram_EE00 = ram_EE00 + 1;
            return;
          }
        }
      }
      psVar4 = psVar4 + 6;
      psVar8 = psVar8 + 0x4a;
      sVar1 = sVar1 + -1;
    } while (sVar1 != -1);
    return;
  }
  if (ram_ED3C < *(ushort *)ppuVar6) {
    return;
  }
  if ((camera_x == 0x14c0) && (bonus_dos_gnomos == '\0')) {
    return;
  }
  ram_EE01 = 0xff;
  puVar11 = (undefined2 *)((int)(short)*(ushort *)((int)ppuVar7 + 6) + (int)ppuVar6);
  sVar2 = puVar11[-1];
  puVar5 = &ram_EE04;
  ram_EE02 = sVar2;
  do {
    puVar5[1] = 0;
    puVar5[4] = *puVar11;
    puVar5[5] = puVar11[1];
    *puVar5 = puVar11[2];
    *(undefined2 **)(puVar5 + 2) = puVar11 + 3;
    puVar5 = puVar5 + 6;
    sVar2 = sVar2 + -1;
    puVar11 = puVar11 + 0x4a;
  } while (sVar2 != -1);
  return;
}
