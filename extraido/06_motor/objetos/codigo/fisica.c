/*
 * Golden Axe (Sega System 16B) - Fisica: velocidade, aceleracao, gravidade e aleatorio
 * Pseudo-C do Ghidra 12.1.3, ROM $0458E a $046AF. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define NUMERO_DO_SLOT             0x08
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define VEL_X                      0x40
#define VEL_Z                      0x46
#define VEL_Y                      0x4C

/* $0458E  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y. */
void integra_posicao(void)

{
  integra_x();
  integra_z();
  integra_y();
  return;
}

/* $04594 */
void integra_x(void)

{
  int obj;
  
  *(int *)(obj + X) = *(short *)(obj + VEL_X) * 0x100 + *(int *)(obj + X);
  return;
}

/* $045A2 */
void integra_z(void)

{
  int obj;
  
  *(int *)(obj + Z) = *(short *)(obj + VEL_Z) * 0x100 + *(int *)(obj + Z);
  return;
}

/* $045B0 */
void integra_y(void)

{
  int obj;
  
  *(int *)(obj + Y) = *(short *)(obj + VEL_Y) * 0x100 + *(int *)(obj + Y);
  return;
}

/* $045BE */
void sub_045BE(void)

{
  acelera_x();
  acelera_z();
  sub_045EC();
  return;
}

/* $045C4  Leva a velocidade X ate o alvo +$44 com passo +$42. */
void acelera_x(void)

{
  undefined2 uVar1;
  int obj;
  
  uVar1 = sub_04600();
  *(undefined2 *)(obj + VEL_X) = uVar1;
  return;
}

/* $045D8  Leva a velocidade Z ate o alvo +$4A com passo +$48. */
void acelera_z(void)

{
  undefined2 uVar1;
  int obj;
  
  uVar1 = sub_04600();
  *(undefined2 *)(obj + VEL_Z) = uVar1;
  return;
}

/* $045EC */
void sub_045EC(void)

{
  undefined2 uVar1;
  int obj;
  
  uVar1 = sub_04600();
  *(undefined2 *)(obj + VEL_Y) = uVar1;
  return;
}

/* $04600 */
short sub_04600(void)

{
  ushort uVar1;
  ushort uVar2;
  short in_D0w;
  ushort uVar3;
  short in_D1w;
  short unaff_D2w;
  
  uVar1 = in_D0w + 0x4000;
  uVar2 = unaff_D2w + 0x4000;
  uVar3 = uVar1;
  if (uVar2 != uVar1) {
    if (uVar2 < uVar1) {
      uVar3 = uVar1 - in_D1w;
      if ((ushort)(uVar1 - in_D1w) < uVar2) {
        uVar3 = uVar2;
      }
    }
    else {
      uVar3 = in_D1w + uVar1;
      if (uVar2 < (ushort)(in_D1w + uVar1)) {
        uVar3 = uVar2;
      }
    }
  }
  return uVar3 + 0xc000;
}

/* $04626  Soma $40 a velocidade Y, com teto em $800. */
void gravidade(void)

{
  ushort uVar1;
  int obj;
  
  uVar1 = *(short *)(obj + VEL_Y) + 0x40;
  if ((-1 < (short)uVar1) && (0x7ff < uVar1)) {
    uVar1 = 0x800;
  }
  *(ushort *)(obj + VEL_Y) = uVar1;
  return;
}

/* $04640  Soma $10 a velocidade Y, com teto em $200. */
void gravidade_leve(void)

{
  ushort uVar1;
  int obj;
  
  uVar1 = *(short *)(obj + VEL_Y) + 0x10;
  if ((-1 < (short)uVar1) && (0x1ff < uVar1)) {
    uVar1 = 0x200;
  }
  *(ushort *)(obj + VEL_Y) = uVar1;
  return;
}

/* $0465A  Gerador pseudoaleatorio. */
void aleatorio(void)

{
  uint uVar1;
  
  if (ram_EC14 == 0) {
    ram_EC14 = 0x2a6d365a;
  }
  uVar1 = ram_EC14 * 0x29;
  ram_EC14 = (uint)(ushort)((short)(uVar1 >> 0x10) + (short)uVar1) << 0x10 | uVar1 & 0xffff;
  return;
}

/* $04680 */
undefined2 sub_04680(void)

{
  int obj;
  
  return *(undefined2 *)
          ((short)((contador_de_quadros + (ushort)*(byte *)(obj + NUMERO_DO_SLOT) * 0x100) * 2) + 0x10000);
}
