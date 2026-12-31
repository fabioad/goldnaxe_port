/*
 * Golden Axe (Sega System 16B) - Interrupcao de quadro, entradas, creditos, fila de som, seno e aleatorio
 * Pseudo-C do Ghidra 12.1.3, ROM $02F60 a $0395F. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $0306A */
void sub_0306A(void)

{
  undefined4 *puVar1;
  short in_D1w;
  byte *in_A0;
  int in_A1;
  undefined4 *unaff_A2;
  
  do {
    if (-1 < (char)*in_A0) {
      puVar1 = (undefined4 *)(in_A1 + (short)((ushort)*in_A0 << 4));
      *unaff_A2 = *puVar1;
      unaff_A2[1] = puVar1[1];
      unaff_A2[2] = puVar1[2];
      unaff_A2 = unaff_A2 + 4;
    }
    in_D1w = in_D1w + -1;
    in_A0 = in_A0 + 1;
  } while (in_D1w != -1);
  return;
}

/* $03280 */
void sub_03280(void)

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

/* $032B6  Copia de toca_som usada pela interrupcao (som da ficha). */
void toca_som_na_interrupcao(void)

{
  char in_D0b;
  ushort uVar1;
  short sVar2;
  char *pcVar3;
  char *pcVar4;
  
  if (in_D0b == '\0') {
    ram_EC3C = in_D0b;
    ram_ECFC = in_D0b;
    return;
  }
  if (((ram_EC26 & 1) == 0) || (in_D0b == -100)) {
    pcVar3 = (char *)(int)ram_EC3E;
    uVar1 = (ushort)ram_EC3C;
    if (uVar1 != 0) {
      if (uVar1 == 0x20) {
        DAT_00000001 = 3;
      }
      sVar2 = uVar1 - 1;
      pcVar4 = pcVar3;
      do {
        pcVar3 = pcVar4 + 1;
        if (in_D0b == *pcVar4) {
          return;
        }
        if (pcVar3 == (char *)0xffffec60) {
          pcVar3 = &fila_de_som;
        }
        sVar2 = sVar2 + -1;
        pcVar4 = pcVar3;
      } while (sVar2 != -1);
    }
    *pcVar3 = in_D0b;
    ram_EC3C = ram_EC3C + 1;
  }
  return;
}

/* $03314 */
void sub_03314(void)

{
  undefined1 *puVar1;
  
  if (ram_EC3C != '\0') {
    puVar1 = (undefined1 *)(int)ram_EC3E + 1;
    ram_ECFC = *(undefined1 *)(int)ram_EC3E;
    if (puVar1 == (undefined1 *)0xffffec60) {
      puVar1 = &fila_de_som;
    }
    ram_EC3E = (short)puVar1;
    ram_EC3C = ram_EC3C + -1;
    return;
  }
  return;
}

/* $03338 */
void sub_03338(void)

{
  byte bVar1;
  byte in_D0b;
  byte bVar2;
  
  if (9 < ram_EC00) {
    ram_EC00 = 0;
  }
  bVar1 = ~in_D0b & 0xb;
  bVar2 = ram_EC03 & ~bVar1;
  ram_EC03 = bVar1;
  if (bVar2 != 0) {
    if ((bVar2 & 8) != 0) {
      bVar2 = sub_0348E();
    }
    if ((bVar2 & 1) != 0) {
      DAT_00c43035 = 0x11;
      sub_0350A();
      bVar2 = sub_033B8();
    }
    if ((bVar2 & 2) != 0) {
      DAT_00c43035 = 0x11;
      sub_03518();
      sub_033B8();
    }
  }
  sub_034B8();
  sub_034B8();
  return;
}

/* $033B8 */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Instruction at (ram,0x00003455) overlaps instruction at (ram,0x00003454)
    */

void sub_033B8(void)

{
  uint *puVar1;
  byte bVar2;
  byte bVar3;
  char cVar4;
  ushort uVar5;
  ushort uVar6;
  ushort uVar7;
  undefined3 uVar8;
  undefined4 in_D0;
  undefined2 uVar9;
  ushort uVar10;
  ushort uVar11;
  ushort uVar12;
  int unaff_D4;
  byte *in_A0;
  byte *in_A1;
  byte *extraout_A1;
  byte *extraout_A1_00;
  byte *extraout_A1_01;
  uint *unaff_A2;
  uint *unaff_A4;
  bool bVar14;
  bool bVar15;
  bool bVar16;
  undefined2 uStack_a;
  ushort uStack_8;
  ushort uStack_6;
  undefined4 uStack_4;
  ushort uVar13;
  
  uVar9 = (undefined2)in_D0;
  bVar2 = *in_A0;
  uVar12 = (ushort)bVar2;
  uVar13 = (ushort)bVar2;
  if ('\x13' < (char)bVar2) {
    bVar3 = in_A0[2] + 1;
    uVar11 = (ushort)bVar3;
    unaff_A4 = (uint *)(&DAT_000035e6 +
                        *(short *)(&DAT_000035e6 + (short)(ushort)(byte)(bVar2 - 0x14)) +
                       (short)(ushort)bVar3);
    if ((char)(&DAT_000035e6)[*(short *)(&DAT_000035e6 + (short)(ushort)(byte)(bVar2 - 0x14))] <=
        (char)bVar3) {
      uVar11 = 0;
    }
switchD_000033c4_caseD_80:
    in_A0[2] = (byte)uVar11;
switchD_000033c4_caseD_84:
    bVar15 = *(char *)unaff_A4 == '\0';
    goto switchD_000033c4_caseD_86;
  }
  uVar11 = 0;
  uVar10 = 0;
  bVar14 = false;
  bVar15 = true;
  bVar16 = false;
  uVar8 = (undefined3)((uint)in_D0 >> 8);
  cVar4 = (char)in_D0 >> 6;
  uVar5 = 0;
  uVar6 = 0;
  uVar7 = (ushort)bVar2;
  switch(uVar12) {
  case 0:
    break;
  case 1:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 2:
    break;
  case 3:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 4:
    break;
  case 5:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 6:
    break;
  case 7:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 8:
    break;
  case 9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 10:
    break;
  case 0xb:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xc:
    if (in_A0[1] == 0) goto LAB_0000340e;
LAB_00003414:
    in_A0[1] = 0;
LAB_0000341a:
    uStack_4 = 0x341c;
    sub_03456();
    in_A1 = extraout_A1_00;
    goto switchD_000033c4_caseD_8a;
  case 0xd:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe:
    if ('\x01' < (char)in_A0[1]) goto LAB_00003414;
    goto LAB_0000340e;
  case 0xf:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x10:
    if ('\x02' < (char)in_A0[1]) goto LAB_00003414;
    goto LAB_0000340e;
  case 0x11:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x12:
    if (in_A0[1] != 0) {
      in_A0[1] = 0;
      goto LAB_0000341a;
    }
LAB_0000340e:
    in_A0[1] = in_A0[1] + 1;
    goto switchD_000033c4_caseD_8a;
  case 0x13:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x80:
    goto switchD_000033c4_caseD_80;
  case 0x81:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x82:
    bVar15 = (bVar2 | 0x14) == 0;
  case 0x86:
switchD_000033c4_caseD_86:
    if (!bVar15) {
switchD_000033c4_caseD_88:
      uStack_4 = 0x3452;
      sub_03456();
      in_A1 = extraout_A1_01;
    }
    goto switchD_000033c4_caseD_8a;
  case 0x83:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x84:
    goto switchD_000033c4_caseD_84;
  case 0x85:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x87:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x88:
    goto switchD_000033c4_caseD_88;
  case 0x89:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x8a:
    goto switchD_000033c4_caseD_8a;
  case 0x8b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x8c:
    goto switchD_000033c4_caseD_8c;
  case 0x8d:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x8e:
    ram_EC02 = 0;
  case 0x92:
switchD_000033c4_caseD_92:
    uVar12 = 0;
switchD_000033c4_caseD_94:
    uVar11 = (ushort)ram_EC00;
switchD_000033c4_caseD_98:
    bVar16 = (byte)uVar11 < 9;
    bVar15 = (byte)uVar11 == 9;
    uVar6 = uVar11;
switchD_000033c4_caseD_9c:
    uVar13 = uVar12;
    uVar10 = uVar6;
    if (bVar16 || bVar15) {
switchD_000033c4_caseD_ae:
      ram_EC00 = (byte)uVar10;
      uVar5 = uVar10;
      uVar7 = uVar13;
switchD_000033c4_caseD_b2:
      uStack_6 = uVar7;
      uStack_8 = uVar5;
      uStack_4 = CONCAT22((short)in_A0,(short)in_A1);
      register0x0000003c = (BADSPACEBASE *)&uStack_a;
      uStack_a = uVar9;
switchD_000033c4_caseD_b6:
switchD_000033c4_caseD_ba:
      *(undefined4 *)((int)register0x0000003c + -4) = 0x3486;
      toca_som_na_interrupcao();
switchD_000033c4_caseD_be:
switchD_000033c4_caseD_c2:
      FUN_00003526();
      return;
    }
switchD_000033c4_caseD_9e:
switchD_000033c4_caseD_a0:
switchD_000033c4_caseD_a4:
    ram_EC00 = 9;
switchD_000033c4_caseD_aa:
    FUN_00003526();
    return;
  case 0x8f:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x90:
    goto switchD_000033c4_caseD_92;
  case 0x91:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x93:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x94:
    goto switchD_000033c4_caseD_94;
  case 0x95:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x96:
    uVar9 = (undefined2)CONCAT31(uVar8,cVar4);
    goto switchD_000033c4_caseD_98;
  case 0x97:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x98:
    goto switchD_000033c4_caseD_98;
  case 0x99:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x9a:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x9b:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x9c:
    goto switchD_000033c4_caseD_9c;
  case 0x9d:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0x9e:
    goto switchD_000033c4_caseD_9e;
  case 0x9f:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xa0:
    goto switchD_000033c4_caseD_a0;
  case 0xa1:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xa2:
    goto switchD_000033c4_caseD_a4;
  case 0xa3:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xa4:
    goto switchD_000033c4_caseD_a4;
  case 0xa5:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xa6:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xa7:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xa8:
    goto switchD_000033c4_caseD_aa;
  case 0xa9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xaa:
    goto switchD_000033c4_caseD_aa;
  case 0xab:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xac:
    puVar1 = (uint *)((int)unaff_A2 + unaff_D4 + -0x59);
    *puVar1 = *puVar1 | 0x11c1ec00;
    halt_baddata();
  case 0xad:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xae:
    goto switchD_000033c4_caseD_ae;
  case 0xaf:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xb0:
    uVar9 = (undefined2)CONCAT31(uVar8,cVar4);
    goto switchD_000033c4_caseD_b2;
  case 0xb1:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xb2:
    goto switchD_000033c4_caseD_b2;
  case 0xb3:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xb4:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xb5:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xb6:
    goto switchD_000033c4_caseD_b6;
  case 0xb7:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xb8:
    *unaff_A4 = *unaff_A4 | 0x6100fe32;
    goto switchD_000033c4_caseD_be;
  case 0xb9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xba:
    goto switchD_000033c4_caseD_ba;
  case 0xbb:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xbc:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xbd:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xbe:
    goto switchD_000033c4_caseD_be;
  case 0xbf:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xc0:
    goto switchD_000033c4_caseD_c2;
  case 0xc1:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xc2:
    goto switchD_000033c4_caseD_c2;
  case 0xc3:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xc4:
    *unaff_A2 = *unaff_A2 | 0x11c1ec02;
  case 0xca:
switchD_000033c4_caseD_ca:
    uVar11 = (ushort)ram_EC00;
switchD_000033c4_caseD_ce:
    bVar16 = (byte)uVar11 < 9;
    bVar15 = (byte)uVar11 == 9;
switchD_000033c4_caseD_d2:
    if (!bVar16 && !bVar15) {
switchD_000033c4_caseD_d4:
      ram_EC00 = 9;
switchD_000033c4_caseD_da:
      return;
    }
switchD_000033c4_caseD_dc:
    ram_EC00 = (byte)uVar11;
switchD_000033c4_caseD_e0:
    FUN_00003536();
    return;
  case 0xc5:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xc6:
    ram_EC02 = 0;
    goto switchD_000033c4_caseD_ca;
  case 199:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 200:
    goto switchD_000033c4_caseD_ca;
  case 0xc9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xcb:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xcc:
    goto switchD_000033c4_caseD_ce;
  case 0xcd:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xce:
    goto switchD_000033c4_caseD_ce;
  case 0xcf:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd0:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd1:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd2:
    goto switchD_000033c4_caseD_d2;
  case 0xd3:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd4:
    goto switchD_000033c4_caseD_d4;
  case 0xd5:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd6:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd7:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xd8:
    return;
  case 0xd9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xda:
    goto switchD_000033c4_caseD_da;
  case 0xdb:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xdc:
    goto switchD_000033c4_caseD_dc;
  case 0xdd:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xde:
    goto switchD_000033c4_caseD_e0;
  case 0xdf:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe0:
    goto switchD_000033c4_caseD_e0;
  case 0xe1:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe2:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe3:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe4:
  case 0xe8:
    toca_som_na_interrupcao();
    return;
  case 0xe5:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe6:
    *unaff_A4 = *unaff_A4 | 0x6000fe04;
  default:
    bVar14 = (char)*in_A1 < '\0';
    bVar15 = *in_A1 == 0;
switchD_000033c4_caseD_f2:
    if (bVar15) {
      return;
    }
switchD_000033c4_caseD_f4:
    if (bVar14) {
      bVar2 = in_A1[1] - 1;
      in_A1[1] = bVar2;
      if (bVar2 != 0) {
        return;
      }
      *in_A1 = (*in_A1 & 0x7f) - 1;
      return;
    }
switchD_000033c4_caseD_f6:
    bVar15 = in_A1[1] == 0;
switchD_000033c4_caseD_fa:
    if (!bVar15) {
      bVar2 = in_A1[1] - 1;
      in_A1[1] = bVar2;
      if (bVar2 != 0) {
        return;
      }
      DAT_00c40001 = controle_de_video;
      in_A1[1] = 6;
      *in_A1 = *in_A1 | 0x80;
      return;
    }
  case 0xfc:
switchD_000033c4_caseD_fc:
    controle_de_video = (byte)uVar11 | controle_de_video;
code_r0x000034c8:
    DAT_00c40001 = controle_de_video;
    in_A1[1] = 6;
    return;
  case 0xe7:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xe9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xea:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xeb:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xed:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xef:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xf1:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xf2:
    goto switchD_000033c4_caseD_f2;
  case 0xf3:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xf4:
    goto switchD_000033c4_caseD_f4;
  case 0xf5:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xf6:
    goto switchD_000033c4_caseD_f6;
  case 0xf7:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xf8:
    uVar11 = 0x14;
    goto switchD_000033c4_caseD_fc;
  case 0xf9:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xfa:
    goto switchD_000033c4_caseD_fa;
  case 0xfb:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xfd:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 0xfe:
    goto code_r0x000034c8;
  case 0xff:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  uStack_4 = 0x33ea;
  sub_03456();
  in_A1 = extraout_A1;
switchD_000033c4_caseD_8a:
  *in_A1 = *in_A1 + 1;
switchD_000033c4_caseD_8c:
  return;
}

/* $03456 */
void sub_03456(void)

{
  undefined4 in_D1;
  
  ram_EC02 = (char)in_D1;
  ram_EC00 = ram_EC00 + ram_EC02;
  if (9 < ram_EC00) {
    ram_EC00 = 9;
    FUN_00003526();
    return;
  }
  toca_som_na_interrupcao((short)CONCAT31((int3)((uint)in_D1 >> 8),ram_EC00));
  FUN_00003526();
  return;
}

/* $0348E */
void sub_0348E(void)

{
  char in_D1b;
  
  ram_EC02 = in_D1b;
  ram_EC00 = ram_EC00 + in_D1b;
  if (9 < ram_EC00) {
    ram_EC00 = 9;
    return;
  }
  FUN_00003536();
  return;
}

/* $034AC */
void switchD_000033c4::caseD_e4(void)

{
  toca_som_na_interrupcao();
  return;
}

/* $034B8 */
byte sub_034B8(void)

{
  byte bVar1;
  byte bVar2;
  byte in_D1b;
  byte *in_A1;
  
  bVar2 = *in_A1;
  if (bVar2 != 0) {
    if ((char)bVar2 < '\0') {
      bVar1 = in_A1[1] - 1;
      in_A1[1] = bVar1;
      if (bVar1 == 0) {
        *in_A1 = (*in_A1 & 0x7f) - 1;
        return bVar2;
      }
    }
    else if (in_A1[1] == 0) {
      controle_de_video = in_D1b | controle_de_video;
      DAT_00c40001 = controle_de_video;
      in_A1[1] = 6;
    }
    else {
      bVar1 = in_A1[1] - 1;
      in_A1[1] = bVar1;
      if (bVar1 == 0) {
        controle_de_video = ~in_D1b & controle_de_video;
        DAT_00c40001 = controle_de_video;
        in_A1[1] = 6;
        *in_A1 = *in_A1 | 0x80;
        return bVar2;
      }
    }
  }
  return bVar2;
}

/* $0350A */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_0350A(void)

{
  ushort uVar1;
  undefined4 in_D0;
  undefined4 in_D1;
  short sVar2;
  ushort *puVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  
  ram_FF10 = ram_FF10 + 1;
  ram_FF0E = 0;
  sVar2 = 0x37;
  puVar3 = (ushort *)&ram_FF10;
  do {
    uVar1 = *puVar3 ^ ram_FF0E;
    ram_FF0E = uVar1 >> 1;
    if ((uVar1 & 1) != 0) {
      ram_FF0E = ram_FF0E ^ 0x8810;
    }
    sVar2 = sVar2 + -1;
    puVar3 = puVar3 + 1;
  } while (sVar2 != -1);
  ram_FF00 = ram_FF80;
  sVar2 = 0x1f;
  puVar4 = &ram_FF00;
  puVar5 = &ram_FF80;
  do {
    *puVar5 = *puVar4;
    sVar2 = sVar2 + -1;
    puVar4 = puVar4 + 1;
    puVar5 = puVar5 + 1;
  } while (sVar2 != -1);
  return CONCAT44(in_D0,in_D1);
}

/* $03518 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_03518(void)

{
  ushort uVar1;
  undefined4 in_D0;
  undefined4 in_D1;
  short sVar2;
  ushort *puVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  
  ram_FF12 = ram_FF12 + 1;
  ram_FF0E = 0;
  sVar2 = 0x37;
  puVar3 = &ram_FF10;
  do {
    uVar1 = *puVar3 ^ ram_FF0E;
    ram_FF0E = uVar1 >> 1;
    if ((uVar1 & 1) != 0) {
      ram_FF0E = ram_FF0E ^ 0x8810;
    }
    sVar2 = sVar2 + -1;
    puVar3 = puVar3 + 1;
  } while (sVar2 != -1);
  ram_FF00 = ram_FF80;
  sVar2 = 0x1f;
  puVar4 = &ram_FF00;
  puVar5 = &ram_FF80;
  do {
    *puVar5 = *puVar4;
    sVar2 = sVar2 + -1;
    puVar4 = puVar4 + 1;
    puVar5 = puVar5 + 1;
  } while (sVar2 != -1);
  return CONCAT44(in_D0,in_D1);
}

/* $03586  Copia o proximo quadro de um ciclo de paleta. */
void anima_paleta(void)

{
  undefined4 *puVar1;
  byte *pbVar2;
  byte bVar3;
  short sVar4;
  short sVar5;
  undefined4 *puVar6;
  short *psVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  
  if (ram_EE01 != '\0') {
    psVar7 = &ram_EE04;
    puVar6 = (undefined4 *)&DAT_00140000;
    sVar4 = ram_EE02;
    do {
      pbVar2 = (byte *)((int)psVar7 + 3);
      bVar3 = *pbVar2;
      *pbVar2 = *pbVar2 | 0x80;
      if (bVar3 == 0) {
        puVar1 = *(undefined4 **)(psVar7 + 2);
        puVar6 = (undefined4 *)CONCAT22((short)((uint)puVar6 >> 0x10),psVar7[4]);
        sVar5 = psVar7[5];
        puVar8 = puVar6;
        do {
          *puVar8 = *puVar1;
          puVar8[1] = puVar1[1];
          puVar9 = puVar8 + 3;
          puVar8[2] = puVar1[2];
          puVar8 = puVar8 + 4;
          *puVar9 = puVar1[3];
          sVar5 = sVar5 + -1;
        } while (sVar5 != -1);
      }
      *psVar7 = *psVar7 + -1;
      psVar7 = psVar7 + 6;
      sVar4 = sVar4 + -1;
    } while (sVar4 != -1);
  }
  return;
}

/* $03616  Poe o comando D0 na fila $EC40. */
void toca_som(void)

{
  char in_D0b;
  ushort uVar1;
  short sVar2;
  char *pcVar3;
  char *pcVar4;
  
  if (in_D0b == '\0') {
    ram_EC3C = in_D0b;
    DAT_00fe0007 = in_D0b;
    return;
  }
  if ((((ram_EC26 & 1) == 0) || ((ram_EC1B & 2) == 0)) || (in_D0b == -100)) {
    pcVar3 = (char *)(int)ram_EC3E;
    uVar1 = (ushort)ram_EC3C;
    if (uVar1 != 0) {
      if (uVar1 == 0x20) {
        DAT_00000001 = 3;
      }
      sVar2 = uVar1 - 1;
      pcVar4 = pcVar3;
      do {
        pcVar3 = pcVar4 + 1;
        if (in_D0b == *pcVar4) {
          return;
        }
        if (pcVar3 == (char *)0xffffec60) {
          pcVar3 = &fila_de_som;
        }
        sVar2 = sVar2 + -1;
        pcVar4 = pcVar3;
      } while (sVar2 != -1);
    }
    *pcVar3 = in_D0b;
    ram_EC3C = ram_EC3C + 1;
  }
  return;
}

/* $03680 */
short sub_03680(void)

{
  short in_D0w;
  short sVar1;
  short in_D1w;
  short extraout_D1w;
  short extraout_D1w_00;
  short extraout_D1w_01;
  short extraout_D1w_02;
  short unaff_D2w;
  short unaff_D3w;
  bool bVar2;
  
  if (in_D0w == unaff_D2w) {
    if ((short)(in_D1w - unaff_D3w) < 0) {
      return 0;
    }
    return 0;
  }
  if (-1 < (short)(in_D0w - unaff_D2w)) {
    bVar2 = in_D1w == unaff_D3w;
    if (!bVar2) {
      if ((short)(in_D1w - unaff_D3w) < 0) {
        bVar2 = in_D1w == unaff_D3w;
        sub_03706();
        if (!bVar2) {
          if (extraout_D1w_00 == 0x80) {
            return 0;
          }
          sVar1 = sub_03730();
          return sVar1;
        }
      }
      else {
        sub_03706();
        if (!bVar2) {
          if (extraout_D1w == 0x80) {
            return 0;
          }
          sVar1 = sub_03730();
          return sVar1;
        }
      }
    }
    return 0x100;
  }
  bVar2 = in_D1w == unaff_D3w;
  if (!bVar2) {
    if ((short)(in_D1w - unaff_D3w) < 0) {
      bVar2 = in_D1w == unaff_D3w;
      sub_03706();
      if (!bVar2) {
        if (extraout_D1w_02 == 0x80) {
          return 0;
        }
        sVar1 = sub_03730();
        return -sVar1;
      }
    }
    else {
      sub_03706();
      if (!bVar2) {
        if (extraout_D1w_01 == 0x80) {
          return 0;
        }
        sVar1 = sub_03730();
        return -sVar1;
      }
    }
  }
  return -0x100;
}

/* $03706 */
void sub_03706(void)

{
  ushort in_D0w;
  ushort in_D1w;
  
  if (in_D1w == in_D0w) {
    return;
  }
  if (in_D1w < in_D0w) {
    return;
  }
  return;
}

/* $0372A */
undefined4 sub_0372A(void)

{
  undefined4 uVar1;
  ushort in_D1w;
  undefined4 extraout_D1;
  
  if (in_D1w < 0x41) {
    uVar1 = sub_0374E();
    return uVar1;
  }
  sub_0374E();
  return extraout_D1;
}

/* $03730 */
undefined4 sub_03730(void)

{
  undefined4 uVar1;
  ushort in_D1w;
  undefined4 extraout_D1;
  
  if (in_D1w < 0x41) {
    uVar1 = sub_0374E();
    return uVar1;
  }
  sub_0374E();
  return extraout_D1;
}

/* $0374E */
ulonglong sub_0374E(void)

{
  short in_D1w;
  int in_A0;
  
  return (ulonglong)CONCAT14(((byte *)(in_D1w + in_A0))[1],(uint)*(byte *)(in_D1w + in_A0));
}

/* $0375C */
short sub_0375C(void)

{
  short in_D0w;
  short sVar1;
  short in_D1w;
  short extraout_D1w;
  short extraout_D1w_00;
  short unaff_D2w;
  short unaff_D3w;
  bool bVar2;
  
  sVar1 = in_D0w - unaff_D2w;
  if (sVar1 == 0) {
    if (-1 < (short)(in_D1w - unaff_D3w)) {
      return sVar1;
    }
    return sVar1;
  }
  if (-1 < sVar1) {
    bVar2 = in_D1w == unaff_D3w;
    if (!bVar2) {
      if ((short)(in_D1w - unaff_D3w) < 0) {
        bVar2 = in_D1w == unaff_D3w;
        sVar1 = sub_03706();
        if (!bVar2) {
          return 0x200 - extraout_D1w;
        }
      }
      else {
        sVar1 = sub_03706();
        if (!bVar2) {
          return sVar1;
        }
      }
    }
    return sVar1;
  }
  sVar1 = -sVar1;
  bVar2 = in_D1w == unaff_D3w;
  if (!bVar2) {
    if ((short)(in_D1w - unaff_D3w) < 0) {
      bVar2 = in_D1w == unaff_D3w;
      sVar1 = sub_03706();
      if (!bVar2) {
        return sVar1;
      }
    }
    else {
      sVar1 = sub_03706();
      if (!bVar2) {
        return 0x100 - extraout_D1w_00;
      }
    }
  }
  return sVar1;
}

/* $037BE */
uint sub_037BE(void)

{
  uint uVar1;
  uint extraout_D1;
  ushort in_D1w;
  uint extraout_D1_00;
  short extraout_D1w;
  short extraout_D1w_00;
  
  if ((in_D1w & 0x100) != 0) {
    if ((in_D1w & 0x80) != 0) {
      if ((in_D1w & 0x7f) == 0) {
        return 0xff00;
      }
      sub_0372A();
      return (uint)(ushort)-extraout_D1w_00;
    }
    if ((in_D1w & 0x7f) == 0) {
      return 0;
    }
    sub_0372A();
    return (uint)(ushort)-extraout_D1w;
  }
  if ((in_D1w & 0x80) != 0) {
    if ((in_D1w & 0x7f) == 0) {
      return 0x100;
    }
    sub_0372A();
    return extraout_D1_00;
  }
  if ((in_D1w & 0x7f) == 0) {
    return 0;
  }
  if (0x40 < (in_D1w & 0x7f)) {
    uVar1 = sub_0374E();
    return uVar1;
  }
  sub_0374E();
  return extraout_D1;
}

/* $037C4  Tabela de seno. */
uint seno_cosseno(void)

{
  uint uVar1;
  uint extraout_D1;
  ushort in_D1w;
  uint extraout_D1_00;
  short extraout_D1w;
  short extraout_D1w_00;
  
  if ((in_D1w & 0x100) != 0) {
    if ((in_D1w & 0x80) != 0) {
      if ((in_D1w & 0x7f) == 0) {
        return 0xff00;
      }
      sub_03730();
      return (uint)(ushort)-extraout_D1w_00;
    }
    if ((in_D1w & 0x7f) == 0) {
      return 0;
    }
    sub_03730();
    return (uint)(ushort)-extraout_D1w;
  }
  if ((in_D1w & 0x80) != 0) {
    if ((in_D1w & 0x7f) == 0) {
      return 0x100;
    }
    sub_03730();
    return extraout_D1_00;
  }
  if ((in_D1w & 0x7f) == 0) {
    return 0;
  }
  if (0x40 < (in_D1w & 0x7f)) {
    uVar1 = sub_0374E();
    return uVar1;
  }
  sub_0374E();
  return extraout_D1;
}
