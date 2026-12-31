/*
 * Golden Axe (Sega System 16B) - Colisao com o mapa de alturas do cenario
 * Pseudo-C do Ghidra 12.1.3, ROM $0C42C a $0C65F. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define VEL_X                      0x40
#define VEL_Z                      0x46
#define VEL_Y                      0x4C
#define ALTURA_DO_CHAO             0x54
#define COLISAO                    0x58
#define ALTURA_DO_DEGRAU           0x66

/* $0C42C  Compara com o mapa de alturas. */
void colisao_cenario(void)

{
  ushort uVar1;
  ushort extraout_D1w;
  ushort extraout_D1w_00;
  int obj;
  
  *(undefined1 *)(obj + 0x5a) = *(undefined1 *)(obj + COLISAO);
  *(undefined1 *)(obj + COLISAO) = *(undefined1 *)(obj + 0x5b);
  *(undefined2 *)(obj + 0x56) = *(undefined2 *)(obj + ALTURA_DO_CHAO);
  *(undefined2 *)(obj + ALTURA_DO_DEGRAU) = 0;
  while( true ) {
    sub_0C4B2();
    if ((*(ushort *)(obj + Y) < extraout_D1w) ||
       (*(ushort *)(obj + 0x56) <= extraout_D1w)) break;
    uVar1 = *(ushort *)(obj + Z);
    if (uVar1 < *(ushort *)(obj + 0x1e)) {
      *(ushort *)(obj + Z) = (uVar1 & 0xfff8) + 8;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 8;
    }
    else {
      *(ushort *)(obj + Z) = (uVar1 & 0xfff8) - 1;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 4;
    }
  }
  do {
    sub_0C4B2();
    if (*(ushort *)(obj + Y) < extraout_D1w_00) {
LAB_0000c594:
      *(ushort *)(obj + ALTURA_DO_CHAO) = extraout_D1w_00;
      return;
    }
    if (*(ushort *)(obj + 0x56) <= extraout_D1w_00) {
      *(ushort *)(obj + Y) = extraout_D1w_00;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x10;
      *(undefined2 *)(obj + VEL_Y) = 0;
      goto LAB_0000c594;
    }
    *(ushort *)(obj + ALTURA_DO_DEGRAU) = *(short *)(obj + 0x56) - extraout_D1w_00;
    uVar1 = *(ushort *)(obj + X);
    if (uVar1 < *(ushort *)(obj + 0x1c)) {
      *(ushort *)(obj + X) = uVar1 - ((uVar1 + (short)*(char *)(obj + 0x53) & 7) - 8);
      *(undefined2 *)(obj + VEL_X) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x80;
    }
    else {
      *(ushort *)(obj + X) = uVar1 - ((uVar1 + (short)*(char *)(obj + 0x52) & 7) + 1);
      *(undefined2 *)(obj + VEL_X) = 0;
      *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x40;
    }
  } while( true );
}

/* $0C48C */
void sub_0C48C(void)

{
  int obj;
  
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x40;
  FUN_0000c4fc();
  return;
}

/* $0C4AA */
void sub_0C4AA(void)

{
  int obj;
  
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 8;
  FUN_0000c4fc();
  return;
}

/* $0C4B2 */
void sub_0C4B2(void)

{
  short in_D0w;
  short in_D1w;
  ushort uVar1;
  byte bVar2;
  short unaff_D2w;
  byte *pbVar3;
  
  uVar1 = (in_D1w - 0xf80U & 0x1f8) >> 3;
  pbVar3 = &DAT_0010c000 + (int)(short)uVar1 + (int)(short)((in_D0w - 0x1000U & 0x3ff8) << 3);
  bVar2 = 0xff;
  while( true ) {
    if (*pbVar3 <= bVar2) {
      bVar2 = *pbVar3;
    }
    if (&DAT_0010c000 + (int)(short)((unaff_D2w - 0x1000U & 0x3ff8) << 3) + (int)(short)uVar1 ==
        pbVar3) break;
    pbVar3 = pbVar3 + 0x40;
  }
  return;
}

/* $0C556 */
void sub_0C556(void)

{
  undefined2 in_D1w;
  int obj;
  
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x40;
  *(undefined2 *)(obj + Y) = in_D1w;
  *(byte *)(obj + COLISAO) = *(byte *)(obj + COLISAO) | 0x10;
  *(undefined2 *)(obj + VEL_Y) = 0;
  *(undefined2 *)(obj + ALTURA_DO_CHAO) = in_D1w;
  return;
}

/* $0C59A */
void sub_0C59A(void)

{
  ushort uVar1;
  short sVar2;
  
  uVar1 = (ushort)fase * 0x6000 & 0x7000;
  sVar2 = 0x17ff;
  do {
    *(undefined4 *)((short)uVar1 + 0x100000) = 0;
    *(undefined4 *)(&DAT_00108000 + (short)uVar1) = 0;
    uVar1 = uVar1 + 4 & 0x7ffc;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  return;
}

/* $0C5CE */
uint sub_0C5CE(void)

{
  undefined2 uVar1;
  short extraout_D1w;
  short sVar2;
  short sVar3;
  short sVar4;
  short sVar5;
  int extraout_A1;
  uint uVar6;
  bool bVar7;
  
  uVar6 = 0x100000;
  sVar5 = 3;
  do {
    sVar4 = 0x3f;
    do {
      sVar3 = 0xf;
      sVar2 = 0;
      bVar7 = false;
      do {
        uVar1 = sub_0C62A();
        if (!bVar7) {
          *(undefined2 *)(extraout_A1 + (short)(extraout_D1w + 0x80U & 0x1ffe)) = uVar1;
        }
        sub_0C62A();
        bVar7 = 0xff7f < (ushort)(sVar2 + 0x100U);
        sVar2 = sVar2 + 0x180;
        sVar3 = sVar3 + -1;
      } while (sVar3 != -1);
      sVar4 = sVar4 + -1;
    } while (sVar4 != -1);
    uVar6 = CONCAT22((short)(uVar6 >> 0x10),(short)uVar6 + 0x2000) & 0xffff7000;
    sVar5 = sVar5 + -1;
  } while (sVar5 != -1);
  return uVar6;
}

/* $0C62A */
void sub_0C62A(void)

{
  ushort uVar1;
  ushort uVar2;
  short unaff_D2w;
  byte *in_A0;
  int in_A1;
  
  uVar1 = (ushort)*in_A0 * 8 + 0xe00;
  if (0xfff < uVar1) {
    uVar2 = uVar1 >> 4 & 0xf;
    if (9 < uVar2) {
      uVar2 = uVar2 + 7;
    }
    *(ushort *)(in_A1 + (short)(unaff_D2w + uVar1 * 0x10 & 0x1ffe)) = uVar2 + 0x30;
  }
  return;
}
