/*
 * Golden Axe (Sega System 16B) - Aviso do FBI: Winners Dont Use Drugs
 * Pseudo-C do Ghidra 12.1.3, ROM $37022 a $370B7. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */

/* $37022  Copia os dois blocos de $652FE e segura a imagem por 240 quadros. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void tela_aviso_fbi(void)

{
  controle_de_video = controle_de_video & 0xdf;
  espera_quadro();
  contador_de_quadros = 0;
  ram_EC2C = 0;
  ram_ECF4 = 0;
  ram_ECF6 = 0;
  ram_ECE2 = 0;
  ram_ECE4 = 0;
  ram_ECE8 = 0;
  ram_ECEA = 0;
  _DAT_00140000 = 0x6987;
  sub_37092();
  sub_37092();
  transicao_preenche();
  controle_de_video = controle_de_video | 0x20;
  espera_quadro();
  transicao_abre();
  espera_quadro();
  transicao_fecha();
  return;
}

/* $37092 */
void sub_37092(void)

{
  uint uVar1;
  uint uVar2;
  short sVar3;
  short sVar4;
  short *in_A0;
  short *psVar5;
  short *psVar6;
  short *psVar7;
  short *psVar8;
  
  psVar7 = (short *)(*in_A0 + 0x100000);
  psVar5 = in_A0 + 3;
  uVar1 = *(uint *)(in_A0 + 1);
  uVar2 = uVar1 << 0x10 | uVar1 >> 0x10;
  do {
    uVar2 = uVar2 << 0x10 | uVar2 >> 0x10;
    psVar6 = psVar5;
    psVar8 = psVar7;
    do {
      psVar5 = psVar6 + 1;
      *psVar8 = *psVar6;
      sVar4 = (short)(uVar2 >> 0x10);
      sVar3 = (short)uVar2 + -1;
      uVar2 = CONCAT22(sVar4,sVar3);
      psVar6 = psVar5;
      psVar8 = psVar8 + 1;
    } while (sVar3 != -1);
    psVar7 = psVar7 + 0x40;
    sVar4 = sVar4 + -1;
    uVar2 = CONCAT22((short)uVar1,sVar4);
  } while (sVar4 != -1);
  return;
}
