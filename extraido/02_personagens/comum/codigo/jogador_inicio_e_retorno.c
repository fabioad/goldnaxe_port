/*
 * Golden Axe (Sega System 16B) - Jogadores: criacao, volta apos a morte, vitoria e magia recebida
 * Pseudo-C do Ghidra 12.1.3, ROM $0A668 a $0A8CF. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define QUADRO                     0x06
#define PALETA                     0x0B
#define Z                          0x14
#define PASSO_DO_SCRIPT            0x23
#define REGISTRO_DE_IA             0x38
#define GOLPE_RECEBIDO             0x79

/* $0A668 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_0A668(void)

{
  byte bVar1;
  short sVar2;
  short *psVar3;
  byte *pbVar4;
  
  if ((DAT_0000d33f & '\x01' << (ram0x0000d33a & 7)) != 0) {
    bVar1 = fase;
    if (bonus_dos_gnomos != '\0') {
      bVar1 = fase + 5;
    }
    sVar2 = 7;
    psVar3 = (short *)&DAT_00110132;
    pbVar4 = (byte *)(s_STAGE_1_STAGE_3_STAGE_5_STAGE_7_S_0000d2d2 + (short)((ushort)bVar1 << 3));
    do {
      *psVar3 = *pbVar4 + 0x200;
      sVar2 = sVar2 + -1;
      psVar3 = psVar3 + 1;
      pbVar4 = pbVar4 + 1;
    } while (sVar2 != -1);
    return;
  }
  return;
}

/* $0A69E */
void sub_0A69E(void)

{
  short in_D0w;
  short unaff_D2w;
  short *in_A0;
  byte *in_A1;
  
  do {
    *in_A0 = in_D0w + (ushort)*in_A1;
    unaff_D2w = unaff_D2w + -1;
    in_A0 = in_A0 + 1;
    in_A1 = in_A1 + 1;
  } while (unaff_D2w != -1);
  return;
}

/* $0A6AC */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_0A6AC(void)

{
  if (bonus_dos_gnomos != '\0') {
    if ((DAT_0000d33d & '\x01' << (ram0x0000d33a & 7)) == 0) {
      return;
    }
    if (contador_de_quadros == 1) {
      sub_0A69E();
      sub_0A69E();
      return;
    }
    if (contador_de_quadros == 0x78) {
      sub_03976();
      return;
    }
  }
  return;
}

/* $0A700 */
// falha: Exception while decompiling 0000a700: Decompiler process died

/* $0A738 */
// falha: Exception while decompiling 0000a738: Decompiler process died

/* $0A7F4 */
void sub_0A7F4(void)

{
  uRam00110376 = uRam0000d2a8;
  return;
}

/* $0A802 */
void sub_0A802(void)

{
  if (ram_EC28 == '\x01') {
    ram_ECCE = 1;
  }
  if (ram_EC29 == '\x01') {
    ram_ECCF = 1;
  }
  return;
}

/* $0A824 */
void sub_0A824(void)

{
  char *pcVar1;
  int obj;
  
  pcVar1 = (char *)((int)(short)((ushort)fase * 2) + *(short *)(obj + REGISTRO_DE_IA) + 0x3b);
  *pcVar1 = *pcVar1 + '\x01';
  return;
}

/* $0A83A */
void sub_0A83A(void)

{
  undefined2 *obj;
  
  *(code **)(obj + 1) = sub_0A868;
  *(undefined **)(obj + Z) = &DAT_0000d2aa;
  *(undefined1 *)((int)obj + PALETA) = 0x60;
  *(undefined1 *)(obj + QUADRO) = 0;
  *(undefined1 *)(obj + 7) = 0;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
  libera_paleta();
  if (ram_ECCC == '\x02') {
    restaura_posicao();
    if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
      *obj = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
    script_com_caixa_salvando();
  }
  desenha_base_centro();
  return;
}

/* $0A868 */
void sub_0A868(void)

{
  undefined2 *obj;
  
  if (ram_ECCC == '\x02') {
    restaura_posicao();
    if ((*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + 0x12) == '\x02')) {
      *obj = 0;
      libera_paleta();
      oculta_sprite();
      return;
    }
    script_com_caixa_salvando();
  }
  desenha_base_centro();
  return;
}

/* $0A8A0 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_0A8A0(void)

{
  undefined2 uVar1;
  ushort uVar2;
  undefined2 in_D0w;
  byte *obj;
  
  if ((*obj & 8) != 0) {
    obj[GOLPE_RECEBIDO] = 5;
    obj[0x7a] = ram_ECA0;
    obj[0x5b] = 0;
    if (3 < ram_ECA1) {
      obj[0x5b] = 1;
    }
    uVar2 = contador_de_quadros;
    _DAT_001f0000 = CONCAT11((char)((ushort)in_D0w >> 8),obj[10]);
    _DAT_001f0002 = *(undefined2 *)(obj + QUADRO);
    if (0x45 < ram_ECA2) {
      if ((contador_de_quadros & 1) != (ram_ED09 >> 1 & 1)) {
        obj[QUADRO] = 0;
        obj[7] = 0;
      }
      if ((uVar2 >> 1 & 1) != 0) {
        obj[10] = (byte)(uVar2 >> 2) & 1;
      }
    }
    desenha_base_centro();
    uVar1 = _DAT_001f0000;
    *obj = *obj | 8;
    _DAT_001f0000 = 1;
    obj[10] = (byte)uVar1;
    *(undefined2 *)(obj + QUADRO) = _DAT_001f0006;
  }
  return;
}
