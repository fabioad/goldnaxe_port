/*
 * Golden Axe (Sega System 16B) - Aviso GO!
 * Pseudo-C do Ghidra 12.1.3, ROM $0C390 a $0C42B. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define NUMERO_DO_SLOT             0x08
#define DIRECAO_B7_COSTAS_B4       0x0C

/* $0C390 */
void cria_aviso_go(void)

{
  char cVar1;
  byte bVar2;
  ushort uVar3;
  short sVar4;
  char *pcVar5;
  
  bVar2 = ram_F149;
  if ((ram_EC9A != 0x41) || (ram_DF80._0_1_ != '\0')) {
    return;
  }
  ram_DF80 = 0x8000;
  pcRamffffdf82 = aviso_go;
  ram_DF94 = 0x1000;
  ram_DF8E = 0;
  ram_DF8C = 0;
  ram_DF8D = 3;
  ram_DF8B = 0x49;
  ram_DF86 = 0x286;
  uVar3 = (ushort)ram_F149;
  if (0x3e < uVar3) {
    if (ram_F000 < 0x3f) {
      ram_F000 = ram_F000 + 1;
      sub_03FAC();
      FUN_0000402c();
      return;
    }
    if ((char)ram_F001 < '\0') {
      ram_DF8A = 0;
      return;
    }
    sub_03FAC();
    FUN_0000402c();
    return;
  }
  sVar4 = *(short *)((short)(uVar3 << 1) + -0xf80);
  ram_DF8A = ram_F149;
  if ((-1 < sVar4) && (sVar4 != 0x49)) {
    *(undefined1 *)(sVar4 + -0xf00) = 0xff;
  }
  *(undefined2 *)((short)(uVar3 << 1) + -0xf80) = 0x49;
  *(char *)((short)uVar3 + -0xfc0) = *(char *)((short)uVar3 + -0xfc0) + '\x01';
  if (bVar2 != ram_F001) {
    return;
  }
  sVar4 = 0x3e;
  pcVar5 = (char *)((short)uVar3 + -0xfbf);
  while ((uVar3 != 0x3e && (sVar4 = sVar4 + -1, sVar4 != -1))) {
LAB_00003fec:
    uVar3 = uVar3 + 1;
    cVar1 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    if (cVar1 == '\0') {
LAB_00004008:
      ram_F001 = (char)uVar3;
      return;
    }
  }
  if (uVar3 == 0x3e) {
    pcVar5 = &ram_F040;
    uVar3 = 0xffff;
    sVar4 = sVar4 + -1;
    if (sVar4 != -1) goto LAB_00003fec;
  }
  uVar3 = 0xffff;
  goto LAB_00004008;
}

/* $0C3D8  Manipulador de objeto. */
void aviso_go(void)

{
  undefined2 *obj;
  
  ram_EC9A = ram_EC9A - 1;
  if (ram_EC9A == 0) {
    *obj = 0;
    libera_paleta();
  }
  else {
    obj[NUMERO_DO_SLOT] = camera_x + 0x100;
    obj[DIRECAO_B7_COSTAS_B4] = ram_ED36 + 0x40;
    if ((ram_EC9A & 8) != 0) {
      if ((ram_EC9A & 7) == 7) {
                    /* WARNING: Subroutine does not return */
        toca_som();
      }
      desenha_centro();
      return;
    }
  }
  oculta_sprite();
  return;
}
