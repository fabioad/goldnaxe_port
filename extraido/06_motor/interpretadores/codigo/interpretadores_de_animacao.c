/*
 * Golden Axe (Sega System 16B) - Interpretadores de script de animacao ($BD66, $BE34, $BEBE)
 * Pseudo-C do Ghidra 12.1.3, ROM $0BD2E a $0BF41. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define QUADRO                     0x06
#define DIRECAO_B7_COSTAS_B4       0x0C
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define X_BASE                     0x2C
#define Z_BASE                     0x30
#define Y_BASE                     0x34
#define CAIXA                      0x68

/* $0BD2E  Volta a posicao base antes do deslocamento do script. */
void restaura_posicao(void)

{
  int obj;
  
  *(undefined2 *)(obj + X) = *(undefined2 *)(obj + X_BASE);
  *(undefined2 *)(obj + 0x1c) = *(undefined2 *)(obj + X_BASE);
  *(undefined2 *)(obj + Z) = *(undefined2 *)(obj + Z_BASE);
  *(undefined2 *)(obj + 0x1e) = *(undefined2 *)(obj + Z_BASE);
  *(undefined2 *)(obj + Y) = *(undefined2 *)(obj + Y_BASE);
  *(undefined2 *)(obj + 0x20) = *(undefined2 *)(obj + Y_BASE);
  return;
}

/* $0BD54  Salva a posicao base e cai em $BD66. */
void script_com_caixa_salvando(void)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  short sVar4;
  short sVar5;
  short sVar6;
  short sVar7;
  byte *extraout_A0;
  byte *extraout_A0_00;
  byte *pbVar8;
  byte *obj;
  
  *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
  *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
  *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
  bVar3 = obj[DURACAO_DO_PASSO] - 1;
  obj[DURACAO_DO_PASSO] = bVar3;
  if (bVar3 == 0) {
    indice_x12();
    pbVar8 = extraout_A0_00 + 1;
    obj[DURACAO_DO_PASSO] = *extraout_A0_00;
  }
  else {
    indice_x12();
    pbVar8 = extraout_A0;
  }
  *obj = *obj & 0xfe;
  *obj = *obj & 0xfd;
  *obj = *pbVar8 | *obj;
  sVar4 = *(short *)(pbVar8 + 1);
  sVar5 = *(short *)(pbVar8 + 3);
  bVar3 = pbVar8[6];
  bVar1 = pbVar8[7];
  bVar2 = pbVar8[8];
  sVar6 = (short)(char)pbVar8[5];
  sVar7 = (short)(char)bVar3;
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
    *obj = *obj ^ 1;
    sVar4 = -sVar4;
    sVar7 = -sVar6;
    sVar6 = -(short)(char)bVar3;
  }
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x20) != 0) {
    *obj = *obj ^ 2;
    sVar5 = -sVar5;
  }
  *(short *)(obj + 0x2e) = sVar4;
  sVar4 = *(short *)(obj + X) + sVar4;
  *(short *)(obj + X) = sVar4;
  *(short *)(obj + 0x36) = sVar5;
  sVar5 = *(short *)(obj + Y) + sVar5;
  *(short *)(obj + Y) = sVar5;
  *(undefined2 *)(obj + QUADRO) = *(undefined2 *)(pbVar8 + 9);
  *(short *)(obj + 0x6a) = sVar4 + sVar7;
  *(short *)(obj + 0x6c) = sVar5 + (char)bVar1;
  *(short *)(obj + 0x6e) = sVar5 + (char)bVar2;
  *(short *)(obj + CAIXA) = sVar4 + sVar6;
  return;
}

/* $0BE10  Indice do passo vezes 12. */
short indice_x12(void)

{
  short in_D0w;
  int obj;
  
  *(char *)(obj + PASSO_DO_SCRIPT) = (char)in_D0w;
  return in_D0w * 0xc;
}

/* $0BE22  Salva a posicao base e cai em $BE34. */
void script_simples_salvando(void)

{
  byte bVar1;
  short sVar2;
  short sVar3;
  byte *extraout_A0;
  byte *extraout_A0_00;
  byte *pbVar4;
  byte *obj;
  
  *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + X);
  *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + Z);
  *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + Y);
  bVar1 = obj[DURACAO_DO_PASSO] - 1;
  obj[DURACAO_DO_PASSO] = bVar1;
  if (bVar1 == 0) {
    indice_x8();
    pbVar4 = extraout_A0_00 + 1;
    obj[DURACAO_DO_PASSO] = *extraout_A0_00;
  }
  else {
    indice_x8();
    pbVar4 = extraout_A0;
  }
  *obj = *obj & 0xfe;
  *obj = *obj & 0xfd;
  *obj = *pbVar4 | *obj;
  sVar2 = *(short *)(pbVar4 + 1);
  sVar3 = *(short *)(pbVar4 + 3);
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x80) != 0) {
    *obj = *obj ^ 1;
    sVar2 = -sVar2;
  }
  if ((obj[DIRECAO_B7_COSTAS_B4] & 0x20) != 0) {
    *obj = *obj ^ 2;
    sVar3 = -sVar3;
  }
  *(short *)(obj + 0x2e) = sVar2;
  *(short *)(obj + X) = *(short *)(obj + X) + sVar2;
  *(short *)(obj + 0x36) = sVar3;
  *(short *)(obj + Y) = *(short *)(obj + Y) + sVar3;
  *(undefined2 *)(obj + QUADRO) = *(undefined2 *)(pbVar4 + 5);
  return;
}

/* $0BEB0  Indice do passo vezes 8. */
short indice_x8(void)

{
  short in_D0w;
  int obj;
  
  *(char *)(obj + PASSO_DO_SCRIPT) = (char)in_D0w;
  return in_D0w * 8;
}

/* $0BEBE  Quadro da arma ou montaria no mesmo passo do script do dono. */
void script_acoplado(void)

{
  ushort uVar1;
  char cVar2;
  short sVar3;
  short *extraout_A0;
  ushort *puVar4;
  byte *obj;
  
  *(undefined2 *)(obj + X) = *(undefined2 *)(obj + -0x70);
  *(undefined2 *)(obj + X_BASE) = *(undefined2 *)(obj + -0x70);
  *(undefined2 *)(obj + Z) = *(undefined2 *)(obj + -0x6c);
  *(undefined2 *)(obj + Z_BASE) = *(undefined2 *)(obj + -0x6c);
  *(undefined2 *)(obj + Y) = *(undefined2 *)(obj + -0x68);
  *(undefined2 *)(obj + Y_BASE) = *(undefined2 *)(obj + -0x68);
  indice_x12();
  obj[QUADRO] = 0;
  obj[7] = 0;
  if (*extraout_A0 == -1) {
    return;
  }
  puVar4 = (ushort *)((int)(short)((ushort)obj[-0x5d] << 2) + (int)extraout_A0);
  *obj = *obj & 0xfe;
  uVar1 = *puVar4;
  cVar2 = *(char *)((int)puVar4 + 3);
  sVar3 = (short)*(char *)(puVar4 + 1);
  if ((uVar1 & 0x8000) != 0) {
    *obj = *obj | 1;
  }
  if ((obj[-0x74] & 0x80) != 0) {
    *obj = *obj ^ 1;
    sVar3 = -sVar3;
  }
  *(ushort *)(obj + QUADRO) = uVar1 & 0x7fff;
  *(short *)(obj + X) = sVar3 + *(short *)(obj + X);
  *(short *)(obj + Y) = (short)cVar2 + *(short *)(obj + Y);
  return;
}
