/*
 * Golden Axe (Sega System 16B) - Arma acoplada, corpos em zoom do bonus e apoio
 * Pseudo-C do Ghidra 12.1.3, ROM $0AEB0 a $0B097. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define QUADRO                     0x06
#define ORDEM_DE_DESENHO           0x09
#define PALETA                     0x0B
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define PASSO_DO_SCRIPT            0x23
#define VEL_X                      0x40
#define VEL_Z                      0x46
#define ALTURA_DO_CHAO             0x54
#define OBJETO_ACOPLADO            0x80

/* $0AEB0  Cria o objeto da arma no slot seguinte. */
void cria_arma(void)

{
  undefined1 in_D0b;
  int obj;
  
  *(undefined2 *)(obj + OBJETO_ACOPLADO) = 0x8000;
  *(code **)(obj + 0x82) = objeto_arma;
  *(undefined1 *)(obj + 0x86) = 0;
  *(undefined1 *)(obj + 0x8b) = in_D0b;
  *(undefined1 *)(obj + 0x89) = 2;
  *(undefined1 *)(obj + 0x8d) = 0x81;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0AEE2  Segue o dono e usa a lista acoplada do script. */
void objeto_arma(void)

{
  undefined2 *obj;
  
  if (*(char *)(obj + -0x40) < '\0') {
    script_acoplado();
    if ((((byte)contador_de_quadros & 1) == 0) && (magia_em_curso == '\0')) {
      desenha_base_centro();
      return;
    }
  }
  else {
    *obj = 0;
    libera_paleta();
  }
  oculta_sprite();
  return;
}

/* $0AF12  Mostra o cavaleiro sobre a montaria. */
void monta_cavaleiro(void)

{
  undefined1 in_D0b;
  int obj;
  
  *(undefined2 *)(obj + OBJETO_ACOPLADO) = 0x8000;
  *(code **)(obj + 0x82) = cavaleiro_da_montaria;
  *(undefined1 *)(obj + 0x8b) = in_D0b;
  *(undefined1 *)(obj + 0x89) = 2;
  *(undefined1 *)(obj + 0x8d) = 0x81;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0AF40  Manipulador de objeto. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cavaleiro_da_montaria(void)

{
  undefined2 uVar1;
  ushort uVar2;
  undefined2 in_D0w;
  byte *obj;
  
  uVar2 = contador_de_quadros;
  if ((-1 < (char)obj[-0x80]) || ((*obj & 4) != 0)) {
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  if ((magia_em_curso != '\0') && (7 < ram_ED09)) {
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
    return;
  }
  script_acoplado();
  desenha_base_centro();
  return;
}

/* $0AF7A */
void sub_0AF7A(void)

{
  ushort uVar1;
  short sVar2;
  int obj;
  
  *(undefined1 *)(obj + 0x5b) = 0;
  if ((magia_pedida == '\0') && ((ram_EC26 & 0x40) == 0)) {
    if (bonus_dos_gnomos == '\0') {
      sVar2 = camera_x + 0x30;
    }
    else {
      sVar2 = camera_x + 0x10;
    }
    if (*(short *)(obj + X) < sVar2) {
      *(short *)(obj + X) = sVar2;
      *(undefined2 *)(obj + VEL_X) = 0;
      *(byte *)(obj + 0x5b) = *(byte *)(obj + 0x5b) | 0x80;
    }
    else {
      if (bonus_dos_gnomos == '\0') {
        sVar2 = sVar2 + 0xe0;
      }
      else {
        sVar2 = sVar2 + 0x120;
      }
      if (sVar2 < *(short *)(obj + X)) {
        *(short *)(obj + X) = sVar2;
        *(undefined2 *)(obj + VEL_X) = 0;
        *(byte *)(obj + 0x5b) = *(byte *)(obj + 0x5b) | 0x40;
      }
    }
    if ((*(ushort *)(obj + ALTURA_DO_CHAO) < 0x1500) &&
       (uVar1 = (short)(((ram_ED36 + 0xdc) - *(short *)(obj + ALTURA_DO_CHAO)) * 4) / 3 + 0x1000,
       uVar1 < *(ushort *)(obj + Z))) {
      *(ushort *)(obj + Z) = uVar1;
      *(undefined2 *)(obj + VEL_Z) = 0;
      *(byte *)(obj + 0x5b) = *(byte *)(obj + 0x5b) | 4;
    }
    return;
  }
  return;
}

/* $0B014 */
/* WARNING: Control flow encountered bad instruction data */

void sub_0B014(void)

{
  short sVar1;
  undefined4 *puVar2;
  undefined1 auStackY_7ffd [32761];
  
  sVar1 = (fase & 7) * 4;
  if (*(short *)(sVar1 + 0xd02e) < 0) {
    return;
  }
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(fase & 7) {
  case 0:
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  case 1:
    objetos_pequenos = 0x8000;
    ram_E102 = mar;
    ram_E109 = 2;
    ram_E10B = 0x21;
    ram_E122 = 0;
    ram_E130 = 0x1100;
    ram_E134 = 0x13d0;
    ram_E128 = &DAT_0000ce4e;
    ram_E123 = 0;
    ram_E124 = 1;
                    /* WARNING: Subroutine does not return */
    aloca_paleta(0xf);
  case 5:
    (&stack0x00000003)[sVar1] = (&stack0x00000003)[sVar1];
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  if (fase == 4) {
    sub_0B046();
    FUN_0000b3e4();
    return;
  }
  objetos_pequenos = 0x8000;
  ram_E102 = olho_ou_pedra_do_cenario;
  sVar1 = (fase & 7) - 2;
  puVar2 = (undefined4 *)
           ((int)&PTR_PTR_0000d042 + (int)(short)(sVar1 * 8) + (int)(short)(sVar1 * 4));
  ram_E128 = (undefined *)*puVar2;
  ram_E12C = *(undefined2 *)(puVar2 + 1);
  ram_E130 = *(undefined2 *)((int)puVar2 + 6);
  ram_E134 = *(undefined2 *)(puVar2 + 2);
  ram_E10B = *(undefined1 *)((int)puVar2 + 10);
  ram_E10D = *(undefined1 *)((int)puVar2 + 0xb);
  ram_E109 = 2;
  ram_E123 = 0;
  ram_E124 = 1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0B030 */
void sub_0B030(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  if (fase == 4) {
    sub_0B046();
    FUN_0000b3e4();
    return;
  }
  objetos_pequenos = 0x8000;
  ram_E102 = olho_ou_pedra_do_cenario;
  sVar1 = (fase & 7) - 2;
  puVar2 = (undefined4 *)
           ((int)&PTR_PTR_0000d042 + (int)(short)(sVar1 * 8) + (int)(short)(sVar1 * 4));
  ram_E128 = *puVar2;
  ram_E12C = *(undefined2 *)(puVar2 + 1);
  ram_E130 = *(undefined2 *)((int)puVar2 + 6);
  ram_E134 = *(undefined2 *)(puVar2 + 2);
  ram_E10B = *(undefined1 *)((int)puVar2 + 10);
  ram_E10D = *(undefined1 *)((int)puVar2 + 0xb);
  ram_E109 = 2;
  ram_E123 = 0;
  ram_E124 = 1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0B046 */
void sub_0B046(void)

{
  short sVar1;
  undefined4 *puVar2;
  undefined2 *obj;
  
  *obj = 0x8000;
  *(code **)(obj + 1) = olho_ou_pedra_do_cenario;
  sVar1 = (fase & 7) - 2;
  puVar2 = (undefined4 *)
           ((int)&PTR_PTR_0000d042 + (int)(short)(sVar1 * 8) + (int)(short)(sVar1 * 4));
  *(undefined4 *)(obj + Z) = *puVar2;
  obj[0x16] = *(undefined2 *)(puVar2 + 1);
  obj[Y] = *(undefined2 *)((int)puVar2 + 6);
  obj[0x1a] = *(undefined2 *)(puVar2 + 2);
  *(undefined1 *)((int)obj + PALETA) = *(undefined1 *)((int)puVar2 + 10);
  *(undefined1 *)((int)obj + 0xd) = *(undefined1 *)((int)puVar2 + 0xb);
  *(undefined1 *)((int)obj + ORDEM_DE_DESENHO) = 2;
  *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
  *(undefined1 *)(obj + 0x12) = 1;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}
